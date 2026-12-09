# Birthday Wrapped
Preview: run `python -m http.server 8000` in this folder and visit http://localhost:8000. No account needed for preview.
Shared website setup:
1. Create a Supabase project. Run setup.sql once in its SQL editor.
2. In Authentication > Users create your editor account with email and password. Disable public signups in authentication settings. Copy the user's UUID and run `insert into public.birthday_admins (id) values ('YOUR-USER-UUID');` in SQL editor.
3. In config.js enter the project URL and public publishable (or anon) key. Never use a service role key.
4. Deploy this folder to a static web host such as Netlify using its manual deploy feature. Share the resulting HTTPS URL. Open Edit website and sign in to upload media and edit each page. Save publishes immediately. Visitors already viewing the site can refresh if needed.
5. Use JPEG/PNG/WebP photos and H.264/AAC MP4 videos for broad compatibility. Upload limits depend on your Supabase plan. No transcoding is included. Removing a media item from a page does not delete the stored file; delete unwanted files from Supabase storage separately.
Privacy: anyone with the site URL can read published stories and media; the media bucket is public. Only explicitly authorized admins can edit. Obtain consent before sharing personal photos. Do not upload sensitive material. This is a starter website, not a deployed service; cloud integration has not been live tested.
