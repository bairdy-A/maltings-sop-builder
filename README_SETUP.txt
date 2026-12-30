# Maltings SOP Builder – setup guide

This is a starter Progressive Web App (PWA). It is designed for free static hosting and a Supabase free-tier backend. It is not yet deployed or connected to a cloud project.

## Included
- Email/password account sign-in
- Private per-user SOP records (Supabase Row Level Security)
- Categories: Production, Engineering & Maintenance, Health & Safety, Quality, Site Operations
- SOP drafts with purpose, responsibilities, safety controls, steps, escalation and handback
- Photograph uploads to a private Supabase Storage bucket
- Word-compatible `.doc` export with embedded photographs (open in Word; use Save As `.docx`)

## Setup

1. Create a free Supabase project at https://supabase.com/.
2. In Supabase, open SQL Editor and run all of `supabase_setup.sql`.
3. In Project Settings → API, copy the Project URL and anon/public key. Never use the service_role key.
4. Host this folder using GitHub Pages:
   - Create a private or public GitHub repository (GitHub Pages availability depends on repository/account settings).
   - Upload `index.html`, `manifest.json`, `icon.svg`, and `sw.js`.
   - Enable Pages in repository Settings → Pages.
   - Open the HTTPS Pages URL on Android Chrome.
5. On the app's first screen, paste the Supabase Project URL and anon/public key. Create an account.
6. On Android Chrome, use ⋮ → Add to Home screen (or Install app if offered).

## Important notes
- The project URL and anon key are public client credentials; access is protected by Supabase Auth and the included RLS policies. Do not add a service-role key.
- Use the same Supabase project details on each device to access the same cloud workspace.
- Free service limits and availability can change. Review current provider terms before relying on this for operational records.
- This starter is not a validated document-control system. It has no approval workflow, audit trail, electronic signatures, automatic revision control, backups, or regulatory compliance certification.
- The “Approved” status is only a label. It does not constitute formal approval.
- Confirm procedures against site risk assessments, permits, isolation standards, manufacturer instructions and competent-person review before issue.
- The app requires an internet connection for account access, cloud saving and photo upload. The shell may cache, but offline editing/sync is not implemented.
- Word export currently uses a Word-compatible HTML `.doc` file. Open it in Microsoft Word and save as `.docx` where needed.
