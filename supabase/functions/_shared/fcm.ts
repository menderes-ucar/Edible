// Shared Firebase Cloud Messaging helpers (HTTP v1) for Edge Functions.
import { SignJWT, importPKCS8 } from 'npm:jose@6.1.0';

export type ServiceAccount = {
  project_id: string;
  client_email: string;
  private_key: string;
};

export function parseServiceAccount(raw: string): ServiceAccount | null {
  if (!raw) return null;
  try {
    const account = JSON.parse(raw);
    if (account?.project_id && account?.client_email && account?.private_key) return account;
  } catch {
    // fall through
  }
  return null;
}

export async function getAccessToken(account: ServiceAccount): Promise<string> {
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
  if (!response.ok) throw new Error(`FCM OAuth failed: ${response.status}`);
  return (await response.json()).access_token as string;
}

/// A token is only dead when FCM says so (HTTP 404 / UNREGISTERED). Temporary
/// problems (429, 5xx, network) and payload errors must NOT switch a user's
/// notifications off for good.
export function shouldDisableToken(status: number, bodyText: string): boolean {
  if (status === 404) return true;
  try {
    const details = JSON.parse(bodyText)?.error?.details;
    return Array.isArray(details) && details.some((d: { errorCode?: string }) => d?.errorCode === 'UNREGISTERED');
  } catch {
    return false;
  }
}

export async function sendPush(
  accessToken: string,
  projectId: string,
  message: {
    token: string;
    title: string;
    body: string;
    data: Record<string, string>;
  },
): Promise<{ ok: boolean; status: number; bodyText: string }> {
  const response = await fetch(
    `https://fcm.googleapis.com/v1/projects/${projectId}/messages:send`,
    {
      method: 'POST',
      headers: { authorization: `Bearer ${accessToken}`, 'content-type': 'application/json' },
      body: JSON.stringify({
        message: {
          token: message.token,
          notification: { title: message.title, body: message.body },
          data: message.data,
          android: { priority: 'normal' },
          apns: { payload: { aps: { sound: 'default', badge: 1 } } },
        },
      }),
    },
  );
  return {
    ok: response.ok,
    status: response.status,
    bodyText: response.ok ? '' : await response.text().catch(() => ''),
  };
}
