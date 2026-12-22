# 🎄 JESUS Christmas Bingo

A classroom-ready **5×10 Christmas JESUS Bingo** caller & printable PDF board generator built with plain HTML, CSS, and JavaScript—designed for **Visual Studio**, **GitHub Pages**, and **Supabase**.

## What's Included
- **`index.html`, `styles.css`, `app.js`** — The full 5×10 caller board (`J-E-S-U-S`), animated star tokens, random tile draw, random fun classroom action prompts, **Quiet Mode** toggle, **Undo**, **New Game**, **Last Called** strip, **Batch PDF Board Generator**, and **Card # Winner Verifier**.
- **`tiles/`** — All 50 centered 512×512 PNG square tiles (`J/`, `E/`, `S1/`, `U/`, `S2/`) + `manifest.json`.
- **`config.js`** — Supabase connection settings (works in **Local Mode** out of the box if left blank).
- **`supabase_schema.sql`** — Copy-paste SQL script to create your `themes`, `tiles`, `actions`, `games`, and `cards` tables in Supabase.

---

## Step 1: Add Files & Push to GitHub
1. Unzip this archive and copy all files (`index.html`, `styles.css`, `app.js`, `config.js`, `supabase_schema.sql`, `README.md`, and the `tiles/` folder) into your local **`bingo_game`** repository folder.
2. In **Visual Studio**, open the **Git Changes** window:
   - Enter a commit message (e.g., `Initial JESUS Christmas Bingo app`).
   - Click **Commit All** and **Push**.

---

## Step 2: Turn On GitHub Pages (Home & School Access)
1. Go to your `bingo_game` repository on GitHub.
2. Click **Settings → Pages**.
3. Under **Build and deployment → Source**, choose **Deploy from a branch**.
4. Select **`main`** and **`/ (root)`**, then click **Save**.
5. After ~1 minute, your live app will be available at:
   `https://<your-github-username>.github.io/bingo_game/`

---

## Step 3: Connect Supabase (Multi-Device Sync & Cloud Card # Verification)
1. Open your **Supabase** project dashboard.
2. Go to **SQL Editor → New query**, paste the contents of **`supabase_schema.sql`**, and click **Run**.
3. Go to **Project Settings → API** and copy:
   - **Project URL**
   - **`anon` `public` key** *(never use the `service_role` key in frontend code!)*
4. Open **`config.js`** in Visual Studio, paste both values, save, and push to GitHub.
5. Refresh your GitHub Pages site—the badge at the top will switch from **Local Mode** to **☁️ Supabase Synced**.
