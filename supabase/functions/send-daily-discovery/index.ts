import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';
import { SignJWT, importPKCS8 } from 'npm:jose@6.1.0';

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
};

const supabaseUrl = Deno.env.get('SUPABASE_URL')!;
const serviceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
const serviceAccountRaw = Deno.env.get('FCM_SERVICE_ACCOUNT_JSON') ?? '';
const admin = createClient(supabaseUrl, serviceRoleKey, {
  auth: { persistSession: false, autoRefreshToken: false },
});

const copy: Record<string, [string, string]> = {
  tr: ['Bugün Edible’da ✨', 'Bugün yeni bir yer keşfet, kültürünü öğren ve bir sonraki yolculuğuna ilham kat.'],
  en: ['Today on Edible ✨', 'Discover a new place, learn its culture and find inspiration for your next journey.'],
  de: ['Heute auf Edible ✨', 'Entdecke einen neuen Ort, lerne seine Kultur kennen und plane deine nächste Reise.'],
  fr: ['Aujourd’hui sur Edible ✨', 'Découvre un nouvel endroit, sa culture et prépare ta prochaine escapade.'],
  es: ['Hoy en Edible ✨', 'Descubre un lugar nuevo, conoce su cultura y prepara tu próximo viaje.'],
  it: ['Oggi su Edible ✨', 'Scopri un nuovo luogo, conosci la sua cultura e prepara il tuo prossimo viaggio.'],
  ar: ['اليوم في Edible ✨', 'اكتشف مكانًا جديدًا، وتعرّف على ثقافته، واستلهم رحلتك القادمة.'],
  zh: ['今天在 Edible ✨', '发现一个新地方，了解它的文化，为下一次旅行找些灵感。'],
  ru: ['Сегодня в Edible ✨', 'Откройте новое место, узнайте его культуру и найдите вдохновение для следующей поездки.'],
  ko: ['오늘의 Edible ✨', '새로운 장소를 발견하고 그곳의 문화를 알아보며 다음 여행의 영감을 얻어 보세요.'],
  ja: ['今日の Edible ✨', '新しい場所を見つけて、その文化を知り、次の旅のヒントを見つけましょう。'],
  pt: ['Hoje no Edible ✨', 'Descubra um lugar novo, conheça sua cultura e inspire sua próxima viagem.'],
  nl: ['Vandaag op Edible ✨', 'Ontdek een nieuwe plek, leer de cultuur kennen en laat je inspireren voor je volgende reis.'],
};

/// A token is only dead when FCM says so (HTTP 404 / UNREGISTERED). Temporary
/// problems (429, 5xx, network) and payload errors must NOT switch a user's
/// notifications off for good.
export function shouldDisableToken(status: number, bodyText: string): boolean {
  if (status === 404) return true;
  try {
    const details = JSON.parse(bodyText)?.error?.details;
    return Array.isArray(details) && details.some((d) => d?.errorCode === 'UNREGISTERED');
  } catch {
    return false;
  }
}

async function getAccessToken() {
  if (!serviceAccountRaw) return null;
  const account = JSON.parse(serviceAccountRaw);
  const key = await importPKCS8(account.private_key.replace(/\\n/g, '\n'), 'RS256');
  const now = Math.floor(Date.now() / 1000);
  const assertion = await new SignJWT({
    iss: account.client_email,
    scope: 'https://www.googleapis.com/auth/firebase.messaging',
    aud: 'https://oauth2.googleapis.com/token',
  })
    .setProtectedHeader({ alg: 'RS256', typ: 'JWT' })
    .setIssuer(account.client_email)
    .setAudience('https://oauth2.googleapis.com/token')
    .setIssuedAt(now)
    .setExpirationTime(now + 3600)
    .sign(key);

  const response = await fetch('https://oauth2.googleapis.com/token', {
    method: 'POST',
    headers: { 'content-type': 'application/x-www-form-urlencoded' },
    body: new URLSearchParams({
      grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
      assertion,
    }),
  });
  if (!response.ok) throw new Error(`FCM OAuth failed: ${await response.text()}`);
  return (await response.json()).access_token as string;
}

Deno.serve(async (request) => {
  if (request.method === 'OPTIONS') {
    return new Response('ok', { headers: corsHeaders });
  }

  try {
    const secret = Deno.env.get('DAILY_NOTIFICATION_CRON_SECRET') ?? '';
    const supplied = request.headers.get('x-edible-cron-secret') ?? '';
    if (!secret || supplied !== secret) {
      return new Response(JSON.stringify({ error: 'Unauthorized' }), {
        status: 401,
        headers: { ...corsHeaders, 'content-type': 'application/json' },
      });
    }

    const today = new Date().toISOString().slice(0, 10);
    const { data: devices, error } = await admin
      .from('device_push_tokens')
      .select('id,user_id,token,language_code')
      .eq('enabled', true);
    if (error) throw error;

    if (!serviceAccountRaw || !devices?.length) {
      return new Response(JSON.stringify({ sent: 0, reason: !serviceAccountRaw ? 'fcm_not_configured' : 'no_devices' }), {
        headers: { ...corsHeaders, 'content-type': 'application/json' },
      });
    }

    const account = JSON.parse(serviceAccountRaw);
    const accessToken = await getAccessToken();
    if (!accessToken) throw new Error('FCM service account is not configured');

    const byUser = new Map<string, typeof devices>();
    for (const device of devices) {
      const list = byUser.get(device.user_id) ?? [];
      list.push(device);
      byUser.set(device.user_id, list);
    }

    // Respect each user's notification settings (category switch + quiet hours).
    // Fail closed: if the check cannot run, nothing is sent, so an opt-out is
    // never ignored. (Needs migration 20261019000001_push_preferences_guard.)
    const { data: allowedIds, error: preferenceError } = await admin.rpc('users_allowing_push', {
      p_user_ids: Array.from(byUser.keys()),
      p_category: 'discovery_alerts',
      p_now: new Date().toISOString(),
    });
    if (preferenceError) throw preferenceError;
    const allowedUsers = new Set<string>((allowedIds ?? []) as string[]);
    for (const userId of Array.from(byUser.keys())) {
      if (!allowedUsers.has(userId)) byUser.delete(userId);
    }

    let sent = 0;
    for (const [userId, userDevices] of byUser) {
      const language = String(userDevices[0].language_code ?? 'en').toLowerCase();
      const [title, body] = copy[language] ?? copy.en;

      await admin.from('app_notifications').upsert({
        user_id: userId,
        type: 'daily_discovery',
        title,
        body,
        data: { route: '/', type: 'daily_discovery' },
        dedupe_key: `daily:${today}:${userId}`,
      }, { onConflict: 'dedupe_key' });

      for (const device of userDevices) {
        const response = await fetch(
          `https://fcm.googleapis.com/v1/projects/${account.project_id}/messages:send`,
          {
            method: 'POST',
            headers: {
              authorization: `Bearer ${accessToken}`,
              'content-type': 'application/json',
            },
            body: JSON.stringify({
              message: {
                token: device.token,
                notification: { title, body },
                data: { route: '/', type: 'daily_discovery' },
                android: { priority: 'normal' },
                apns: { payload: { aps: { sound: 'default', badge: 1 } } },
              },
            }),
          },
        );

        if (response.ok) {
          sent += 1;
        } else {
          const failure = await response.text().catch(() => '');
          if (shouldDisableToken(response.status, failure)) {
            await admin.from('device_push_tokens').update({ enabled: false }).eq('id', device.id);
          } else {
            console.error('[send-daily-discovery] transient FCM error', response.status);
          }
        }
      }
    }

    return new Response(JSON.stringify({ sent, users: byUser.size }), {
      headers: { ...corsHeaders, 'content-type': 'application/json' },
    });
  } catch (error) {
    console.error('[send-daily-discovery]', error);
    return new Response(JSON.stringify({ error: 'internal_error' }), {
      status: 500,
      headers: { ...corsHeaders, 'content-type': 'application/json' },
    });
  }
});
