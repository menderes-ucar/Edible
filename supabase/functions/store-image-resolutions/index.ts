import { serve } from 'https://deno.land/std@0.224.0/http/server.ts';
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

// One-off helper used by the local image pre-warm tool. It is protected by a
// secret token (PREWARM_TOKEN). Delete this function and the secret when the
// pre-warm is finished.

const supabaseAdmin = createClient(
  Deno.env.get('SUPABASE_URL') ?? '',
  Deno.env.get('SUPABASE_SERVICE_ROLE_KEY') ?? '',
  { auth: { persistSession: false, autoRefreshToken: false } },
);

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json' },
  });

const str = (v: unknown, max: number) =>
  typeof v === 'string' ? v.trim().slice(0, max) : '';

serve(async request => {
  if (request.method !== 'POST') return json({ error: 'method not allowed' }, 405);

  const expected = Deno.env.get('PREWARM_TOKEN') ?? '';
  const given = request.headers.get('x-prewarm-token') ?? '';
  if (expected.length < 16 || given !== expected) return json({ error: 'forbidden' }, 403);

  let body: any;
  try { body = await request.json(); } catch (_) { return json({ error: 'bad json' }, 400); }
  const rows = Array.isArray(body?.rows) ? body.rows : [];
  if (!rows.length || rows.length > 300) return json({ error: 'rows must be 1..300' }, 400);

  const clean: Record<string, unknown>[] = [];
  for (const r of rows) {
    const cache_key = str(r?.cache_key, 500);
    const image_url = str(r?.image_url, 2000);
    const title = str(r?.title, 300);
    if (!cache_key || !title || !image_url.startsWith('https://')) continue;
    clean.push({
      cache_key,
      title,
      city: str(r?.city, 200) || null,
      country: str(r?.country, 200) || null,
      image_url,
      provider: str(r?.provider, 60) || 'prewarm',
      source_url: str(r?.source_url, 2000) || null,
      attribution: str(r?.attribution, 500) || null,
      score: Number.isFinite(Number(r?.score)) ? Number(r.score) : 0.5,
      updated_at: new Date().toISOString(),
    });
  }
  if (!clean.length) return json({ stored: 0 });

  const { error } = await supabaseAdmin
    .from('image_resolutions')
    .upsert(clean, { onConflict: 'cache_key' });
  if (error) return json({ error: error.message }, 500);
  return json({ stored: clean.length });
});
