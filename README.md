# CHANDAN SHAYARI

A premium dark-and-gold shayari website.

## Files
- `index.html` — responsive public website and admin interface.
- `appwrite.js` — Appwrite Web SDK client configuration and one startup ping.
- `schema.sql` — legacy Supabase schema; do not use it for this Appwrite project.

## Appwrite project
- Project: CHANDAN SHAYARI
- Project ID: `6b2516dd00212f997fdd`
- Endpoint: `https://nyc.cloud.appwrite.io/v1`
- Database: `Chandan Shayari`
- Table ID: `shayari`

The website is a static HTML project, so the SDK is imported as an ES module from esm.sh; no package manager or starter clone is required for this existing project.

## Connection check
When the website is served from a hostname registered in Appwrite:
1. Open the website.
2. Open the browser developer console.
3. Look for `CHANDAN SHAYARI: Appwrite connection successful.`
4. The document root will have `data-appwrite-connection="connected"` on success, or `"error"` if the ping fails.

The SDK client runs `client.ping()` once at startup.

## Remaining integration
The SDK client and ping are configured. Appwrite Authentication and TablesDB CRUD operations are not wired yet. The existing admin login and save controls therefore remain inactive until those steps are implemented.

## Security
Never put an Appwrite API key or other server secret in browser code. Use the Appwrite Web SDK with the registered Web platform hostname and configure row-level permissions carefully so public visitors can read only published entries.
