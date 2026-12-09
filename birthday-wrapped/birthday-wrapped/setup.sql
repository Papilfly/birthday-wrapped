create table public.wrapped_pages (id bigint primary key, kicker text not null, title text not null, body text not null, bg text not null, ink text not null, duration integer not null default 10, media jsonb not null default '[]');
alter table public.wrapped_pages enable row level security;
create table public.birthday_admins (id uuid primary key references auth.users(id));
alter table public.birthday_admins enable row level security;
create policy "own admin record" on public.birthday_admins for select to authenticated using (id=auth.uid());
create policy "public stories" on public.wrapped_pages for select using (true);
create policy "admin edits" on public.wrapped_pages for all to authenticated using (exists(select 1 from public.birthday_admins where id=auth.uid())) with check (exists(select 1 from public.birthday_admins where id=auth.uid()));
insert into storage.buckets (id,name,public) values ('birthday-media','birthday-media',true);
create policy "admin uploads" on storage.objects for insert to authenticated with check (bucket_id='birthday-media' and exists(select 1 from public.birthday_admins where id=auth.uid()));
alter publication supabase_realtime add table public.wrapped_pages;

insert into public.wrapped_pages (id,kicker,title,body,bg,ink,duration) values
(1,'THE BIRTHDAY EDITION','Your life. Wrapped.','A celebration of you. Ready to relive the highlights?','#b8f52b','#181818',10),
(2,'YOUR SIGNATURE ENERGY','One of a kind.','Add the personality traits that make him unforgettable.','#6639e8','#ffffff',10),
(3,'ON REPEAT','The funniest moments.','Add inside jokes, legendary quotes and chaotic memories.','#ff79b9','#241037',10),
(4,'TOP PEOPLE','The inner circle.','Group name: [name]
Members: [names]
His role in the group: [role]
How it started: [story]
Favorite group memory: [memory]','#ff713d','#23110b',10),
(5,'THE HIGHLIGHT REEL','Memories unlocked.','Add your favorite pictures and videos together.','#1b3dff','#ffffff',10),
(6,'THE STATS','A year worth replaying.','Add your own funny statistics and milestones.','#f8e74d','#181818',10),
(7,'FROM YOUR PEOPLE','You are loved.','Add birthday messages from friends.','#b98cff','#23103d',10),
(8,'THE NEXT ERA','Happy birthday!','Here’s to more memories, more laughs, and another year of being you.','#1ed760','#102a17',10);
