// Smart push notifications on top of the existing FCM setup.
//
//   POST { "campaign": "year_in_travel" | "weekly_streak", "dryRun": true|false }
//   header  x-edible-cron-secret: <SMART_NOTIFICATION_CRON_SECRET or DAILY_NOTIFICATION_CRON_SECRET>
//
// Targets come from the SQL function public.smart_push_targets (see migration
// 20261016000001): only users with an enabled device, never the same campaign
// twice, at most one smart push per user per 48 h. Each user is "claimed" by
// inserting the inbox row (unique dedupe_key) BEFORE sending, so running the
// function twice can never send twice.
//
// dryRun=true only counts targets (no inbox rows, no pushes); use it to test.
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';
import {
  getAccessToken,
  parseServiceAccount,
  sendPush,
  shouldDisableToken,
} from '../_shared/fcm.ts';

const corsHeaders = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type, x-edible-cron-secret',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
};

const supabaseUrl = Deno.env.get('SUPABASE_URL') ?? '';
const serviceRoleKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? '';
const admin = createClient(supabaseUrl, serviceRoleKey, {
  auth: { persistSession: false, autoRefreshToken: false },
});

/// Must match CalculateWeeklyGoal.defaultGoal in the app.
const WEEKLY_GOAL = 3;
const MAX_USERS_PER_RUN = 2000;

type Campaign = 'year_in_travel' | 'weekly_streak';

/// Which user setting controls each campaign (public.notification_preferences).
const PREFERENCE_CATEGORY: Record<Campaign, string> = {
  year_in_travel: 'memory_throwbacks',
  weekly_streak: 'achievement_alerts',
};

const ROUTES: Record<Campaign, string> = {
  year_in_travel: '/visits',
  weekly_streak: '/passport',
};

// Placeholders: {year} {weeks} {done} {goal}
const COPY: Record<Campaign, Record<string, [string, string]>> = {
  year_in_travel: {
    en: ['Your {year} in travel is ready ✈️', 'See your countries, cities and travel days, and share your year.'],
    tr: ['{year} seyahat özetin hazır ✈️', 'Ülkelerini, şehirlerini ve seyahat günlerini gör, yılını paylaş.'],
    de: ['Dein Reisejahr {year} ist da ✈️', 'Sieh dir deine Länder, Städte und Reisetage an und teile dein Jahr.'],
    fr: ['Votre année {year} en voyage est prête ✈️', 'Découvrez vos pays, vos villes et vos jours de voyage, et partagez votre année.'],
    es: ['Tu {year} viajando ya está listo ✈️', 'Mira tus países, ciudades y días de viaje, y comparte tu año.'],
    it: ['Il tuo {year} in viaggio è pronto ✈️', 'Guarda i tuoi paesi, le tue città e i giorni di viaggio, e condividi il tuo anno.'],
    ar: ['ملخص رحلاتك لعام {year} جاهز ✈️', 'اطّلع على دولك ومدنك وأيام سفرك، وشارك عامك.'],
    zh: ['你的 {year} 年旅行回顾已生成 ✈️', '查看你去过的国家、城市和旅行天数，并分享你的这一年。'],
    ru: ['Итоги вашего {year} года в путешествиях готовы ✈️', 'Посмотрите свои страны, города и дни в пути и поделитесь итогами года.'],
    ko: ['{year}년 나의 여행 요약이 준비되었어요 ✈️', '다녀온 국가, 도시, 여행일을 확인하고 한 해를 공유해 보세요.'],
    ja: ['{year}年の旅のまとめができました ✈️', '訪れた国や都市、旅行日数を見て、あなたの1年をシェアしましょう。'],
    pt: ['Seu {year} em viagens está pronto ✈️', 'Veja seus países, cidades e dias de viagem e compartilhe seu ano.'],
    nl: ['Je reisjaar {year} is klaar ✈️', 'Bekijk je landen, steden en reisdagen en deel je jaar.'],
  },
  weekly_streak: {
    en: ['Keep your {weeks}-week streak 🔥', 'This week: {done}/{goal} discoveries. Reach your weekly goal to keep it going.'],
    tr: ['{weeks} haftalık serini koru 🔥', 'Bu hafta {done}/{goal} keşif yaptın. Seriyi sürdürmek için haftalık hedefine ulaş.'],
    de: ['Halte deine {weeks}-Wochen-Serie 🔥', 'Diese Woche: {done}/{goal} Entdeckungen. Erreiche dein Wochenziel, um die Serie fortzusetzen.'],
    fr: ['Gardez votre série de {weeks} semaines 🔥', 'Cette semaine : {done}/{goal} découvertes. Atteignez votre objectif hebdomadaire pour la prolonger.'],
    es: ['Mantén tu racha de {weeks} semanas 🔥', 'Esta semana: {done}/{goal} descubrimientos. Alcanza tu meta semanal para mantenerla.'],
    it: ['Mantieni la tua serie di {weeks} settimane 🔥', 'Questa settimana: {done}/{goal} scoperte. Raggiungi l’obiettivo settimanale per continuare la serie.'],
    ar: ['حافظ على سلسلة {weeks} أسابيع 🔥', 'هذا الأسبوع: {done}/{goal} اكتشافات. حقّق هدفك الأسبوعي لتستمر السلسلة.'],
    zh: ['保持你的 {weeks} 周连续记录 🔥', '本周已发现 {done}/{goal} 个。完成每周目标即可延续记录。'],
    ru: ['Сохраните серию: {weeks} нед. 🔥', 'На этой неделе: {done}/{goal} открытий. Выполните недельную цель, чтобы продолжить серию.'],
    ko: ['{weeks}주 연속 기록을 지켜요 🔥', '이번 주 발견 {done}/{goal}개. 주간 목표를 달성하면 연속 기록이 이어져요.'],
    ja: ['{weeks}週連続を守ろう 🔥', '今週の発見は {done}/{goal} 件。週間目標を達成して連続記録を続けましょう。'],
    pt: ['Mantenha sua sequência de {weeks} semanas 🔥', 'Esta semana: {done}/{goal} descobertas. Alcance sua meta semanal para continuar.'],
    nl: ['Houd je reeks van {weeks} weken vol 🔥', 'Deze week: {done}/{goal} ontdekkingen. Haal je weekdoel om de reeks voort te zetten.'],
  },
};

export function renderCopy(
  campaign: Campaign,
  languageCode: string | null | undefined,
  values: { year: number; weeks: number; done: number; goal: number },
): { title: string; body: string } {
  const table = COPY[campaign];
  const [title, body] = table[String(languageCode ?? 'en').toLowerCase()] ?? table.en;
  const fill = (text: string) =>
    text
      .replaceAll('{year}', String(values.year))
      .replaceAll('{weeks}', String(values.weeks))
      .replaceAll('{done}', String(values.done))
      .replaceAll('{goal}', String(values.goal));
  return { title: fill(title), body: fill(body) };
}

/// A year-in-travel push is only allowed in the second half of December (UTC),
/// so a wrong cron entry cannot send it in July.
export function insideYearWindow(now: Date): boolean {
  return now.getUTCMonth() === 11 && now.getUTCDate() >= 15;
}

const json = (status: number, body: unknown) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, 'content-type': 'application/json' },
  });

Deno.serve(async (request) => {
  if (request.method === 'OPTIONS') return new Response('ok', { headers: corsHeaders });
  if (request.method !== 'POST') return json(405, { error: 'method_not_allowed' });

  try {
    const secret =
      Deno.env.get('SMART_NOTIFICATION_CRON_SECRET') ??
      Deno.env.get('DAILY_NOTIFICATION_CRON_SECRET') ??
      '';
    const supplied = request.headers.get('x-edible-cron-secret') ?? '';
    if (!secret || supplied !== secret) return json(401, { error: 'Unauthorized' });

    let body: { campaign?: string; dryRun?: boolean } = {};
    try {
      body = await request.json();
    } catch {
      return json(400, { error: 'invalid_json' });
    }
    const campaign = body.campaign as Campaign;
    if (campaign !== 'year_in_travel' && campaign !== 'weekly_streak') {
      return json(400, { error: 'unknown_campaign' });
    }
    const dryRun = body.dryRun === true;
    const now = new Date();

    if (!dryRun && campaign === 'year_in_travel' && !insideYearWindow(now)) {
      return json(400, { error: 'outside_send_window' });
    }

    const { data: targets, error: targetError } = await admin.rpc('smart_push_targets', {
      p_campaign: campaign,
      p_now: now.toISOString(),
      p_goal: WEEKLY_GOAL,
    });
    if (targetError) throw targetError;

    const candidates = (targets ?? []).slice(0, MAX_USERS_PER_RUN) as Array<{
      user_id: string;
      language_code: string | null;
      campaign_year: number;
      week_start: string | null;
      streak_weeks: number;
      done: number;
    }>;

    // Respect each user's notification settings (category switch + quiet hours).
    // Fail closed: if the check cannot run, nothing is sent.
    const { data: allowedIds, error: preferenceError } = await admin.rpc('users_allowing_push', {
      p_user_ids: candidates.map((row) => row.user_id),
      p_category: PREFERENCE_CATEGORY[campaign],
      p_now: now.toISOString(),
    });
    if (preferenceError) throw preferenceError;
    const allowedUsers = new Set<string>((allowedIds ?? []) as string[]);
    const rows = candidates.filter((row) => allowedUsers.has(row.user_id));

    if (dryRun) {
      const byLanguage: Record<string, number> = {};
      for (const row of rows) {
        const language = String(row.language_code ?? 'en').toLowerCase();
        byLanguage[language] = (byLanguage[language] ?? 0) + 1;
      }
      return json(200, { campaign, dryRun: true, targets: rows.length, byLanguage });
    }

    const account = parseServiceAccount(Deno.env.get('FCM_SERVICE_ACCOUNT_JSON') ?? '');
    if (!account) return json(200, { campaign, sent: 0, reason: 'fcm_not_configured' });
    if (rows.length === 0) return json(200, { campaign, sent: 0, users: 0 });

    const accessToken = await getAccessToken(account);

    const { data: devices, error: deviceError } = await admin
      .from('device_push_tokens')
      .select('id,user_id,token')
      .eq('enabled', true)
      .in('user_id', rows.map((row) => row.user_id));
    if (deviceError) throw deviceError;

    const devicesByUser = new Map<string, Array<{ id: string; token: string }>>();
    for (const device of devices ?? []) {
      const list = devicesByUser.get(device.user_id) ?? [];
      list.push({ id: device.id, token: device.token });
      devicesByUser.set(device.user_id, list);
    }

    let sent = 0;
    let users = 0;
    for (const row of rows) {
      const { title, body: text } = renderCopy(campaign, row.language_code, {
        year: row.campaign_year,
        weeks: row.streak_weeks,
        done: row.done,
        goal: WEEKLY_GOAL,
      });
      const dedupeKey =
        campaign === 'year_in_travel'
          ? `year_in_travel:${row.campaign_year}:${row.user_id}`
          : `weekly_streak:${row.week_start}:${row.user_id}`;
      const data = { route: ROUTES[campaign], type: campaign };

      // Claim first: if the row already exists, someone else already handled this user.
      const { data: claimed, error: claimError } = await admin
        .from('app_notifications')
        .upsert(
          { user_id: row.user_id, type: campaign, title, body: text, data, dedupe_key: dedupeKey },
          { onConflict: 'dedupe_key', ignoreDuplicates: true },
        )
        .select('id');
      if (claimError) {
        console.error('[send-smart-notifications] claim failed', campaign);
        continue;
      }
      if (!claimed || claimed.length === 0) continue;

      users += 1;
      for (const device of devicesByUser.get(row.user_id) ?? []) {
        const result = await sendPush(accessToken, account.project_id, {
          token: device.token,
          title,
          body: text,
          data,
        });
        if (result.ok) {
          sent += 1;
        } else if (shouldDisableToken(result.status, result.bodyText)) {
          await admin.from('device_push_tokens').update({ enabled: false }).eq('id', device.id);
        } else {
          console.error('[send-smart-notifications] transient FCM error', result.status);
        }
      }
    }

    return json(200, { campaign, sent, users });
  } catch (error) {
    console.error('[send-smart-notifications]', error instanceof Error ? error.message : 'unknown');
    return json(500, { error: 'internal_error' });
  }
});
