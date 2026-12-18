# CHANDAN SHAYARI

A premium dark-and-gold shayari website.

## Files
- `index.html` — responsive public website and admin interface.
- `schema.sql` — database table and row-level security policies.

## Current status
The public interface is committed. The backend is intentionally not connected yet. No sample shayari or fake dashboard figures are included.

## Backend setup (dedicated Supabase project required)
1. Create a separate Supabase project for CHANDAN SHAYARI. Do not reuse the ZYVARQ-AI project.
2. Run `schema.sql` in the Supabase SQL Editor.
3. Create an administrator user in Supabase Authentication.
4. Set that user's server-controlled `app_metadata.role` to `admin`. Never use editable user metadata for authorization.
5. Add the Supabase project URL and publishable key to the two constants in `index.html`.
6. Enable GitHub Pages: Settings → Pages → Deploy from branch → main → /(root).

Never put a Supabase service-role/secret key in public browser code.

## Security
Row Level Security is enabled. Anonymous visitors can read published shayari only. Only authenticated users whose server-controlled app metadata has `role: admin` can manage entries.
