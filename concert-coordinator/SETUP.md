# 🎵 Concert Coordinator — Setup Guide
### From zero to a live shareable link in ~20 minutes

---

## What you'll end up with

A link like **`https://concert-crew.vercel.app`** that you paste anywhere —
Telegram, WhatsApp, iMessage, email — and anyone who opens it can sign up
for concerts, coordinate ticket buying, and chat.

---

## The 3 things you need (all free)

| What | Why | Free tier |
|------|-----|-----------|
| **GitHub** | Stores your code | Free |
| **Supabase** | The database (where concerts are saved) | Free |
| **Vercel** | Hosts the app online | Free |

---

## STEP 1 — Create a GitHub account and upload the code

1. Go to **github.com** and sign up for a free account.

2. Once logged in, click the **"+"** button (top right) → **"New repository"**.

3. Name it `concert-coordinator`, set it to **Public**, click **Create repository**.

4. You'll see a page with upload options. Click **"uploading an existing file"**.

5. Drag the entire `concert-coordinator` folder onto the page.

6. Click **"Commit changes"** (green button at the bottom). Your code is now on GitHub.

---

## STEP 2 — Set up Supabase (the database)

### 2a — Create a project

1. Go to **supabase.com** → click **"Start your project"** → sign in with GitHub.

2. Click **"New project"**.

3. Fill in:
   - **Name:** `concert-coordinator`
   - **Database password:** pick anything (save it somewhere)
   - **Region:** pick the one closest to you (e.g. `West EU (Ireland)`)

4. Click **"Create new project"** and wait ~1 minute while it sets up.

### 2b — Create the concerts table

1. In your Supabase project, click **"SQL Editor"** in the left sidebar.

2. Click **"New query"**, paste the entire block below, then click **"Run"** (▶ button):

```sql
-- Create the concerts table
create table concerts (
  id           uuid primary key default gen_random_uuid(),
  created_at   timestamp with time zone default now(),
  code         text,
  artist       text not null,
  date         date not null,
  venue        text,
  price        numeric,
  url          text,
  notes        text,
  attendees    text[]   default '{}',
  ticket_buyer text,
  comments     jsonb    default '[]',
  created_by   text
);

-- Allow anyone to read and write (no login required)
alter table concerts enable row level security;

create policy "Public read"   on concerts for select using (true);
create policy "Public insert" on concerts for insert with check (true);
create policy "Public update" on concerts for update using (true);
create policy "Public delete" on concerts for delete using (true);

-- Enable real-time updates
alter publication supabase_realtime add table concerts;
```

3. You should see **"Success. No rows returned"** — that means it worked!

### 2c — Copy your API keys

1. In Supabase, click **"Project Settings"** (gear icon, bottom left).

2. Click **"API"** in the settings menu.

3. You'll see two values you need:
   - **Project URL** — looks like `https://abcdefgh.supabase.co`
   - **anon public key** — a long string starting with `eyJ...`

4. Keep this tab open — you'll paste these into Vercel in a moment.

---

## STEP 3 — Deploy on Vercel (makes it live on the internet)

1. Go to **vercel.com** → click **"Sign up"** → choose **"Continue with GitHub"**.

2. Once in, click **"Add New Project"**.

3. You'll see your GitHub repositories listed. Find `concert-coordinator` and click **"Import"**.

4. Vercel auto-detects it's a Vite project. Before clicking Deploy, scroll down to **"Environment Variables"** and add these two:

   | Name | Value |
   |------|-------|
   | `VITE_SUPABASE_URL` | Paste your Supabase Project URL |
   | `VITE_SUPABASE_ANON_KEY` | Paste your Supabase anon key |

5. Click **"Deploy"**. Wait ~1 minute.

6. 🎉 **You're live!** Vercel gives you a URL like `https://concert-coordinator-abc123.vercel.app`

---

## STEP 4 — Share the link!

Copy your Vercel URL and paste it anywhere:

- **Telegram group chat** → everyone taps the link and opens the app instantly
- **WhatsApp** → same
- **iMessage, email, anywhere** → it just works in any browser

The app works on phones and computers. No app store download needed.

---

## Optional: Get a nicer URL

Vercel lets you set a custom domain. In your Vercel project:
1. Go to **Settings → Domains**
2. Add something like `concert-crew.vercel.app` (free Vercel subdomain)
   or connect your own domain if you have one.

---

## Troubleshooting

**"Could not connect to database"** on the app screen
→ Double-check the two environment variables in Vercel (Settings → Environment Variables). Make sure there are no extra spaces.

**Changes aren't showing for other users**
→ Make sure you ran the full SQL script in Step 2b, especially the `supabase_realtime` line.

**The Vercel build failed**
→ Make sure all the files are uploaded to GitHub (you should see `src/`, `index.html`, `package.json`, `vite.config.js`).

---

## How the app works for your friends

1. You share the link
2. They open it in any browser (phone or computer)
3. They type a nickname — no account or password needed
4. They can see all concerts, join ones they're going to, chat, and check who owes what
5. Everything updates live for everyone at the same time

---

*Built with React + Vite + Supabase + Vercel*
