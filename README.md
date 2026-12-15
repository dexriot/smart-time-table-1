# GCET AI Timetable Planner

The official B.Tech First Year 2026-27 timetable (25 groups, 109 faculty, labs and batches) with three pages:

- **Student**: pick branch → class → weekly timetable, clash check and class highlights.
- **Faculty portal**: a teacher types or picks their name and gets their own weekly timetable, today's classes (with NOW/NEXT), free periods, hours per week, subjects and groups, plus CSV download and print. The last chosen name is remembered on that browser.
- **AI Studio**: **upload** an Excel/CSV sheet to generate a full timetable, and a **prompt** box to ask the AI to change or query the timetable.

Switch pages with the tabs at the top or the icons on the left rail (⌂ Student, ◎ Faculty, ✦ AI Studio). Direct links also work: `http://localhost:3000/#faculty`, `#ai`.

## Windows quick start
1. Install Node.js LTS from https://nodejs.org (tick the default options).
2. Unzip the planner folder anywhere (for example `C:\GCET-Planner`). Do not run it from inside the zip.
3. Double-click **`start-online.bat`**. It checks Node, installs Excel support the first time, starts the server and opens http://localhost:3000 in your browser. Keep the black window open; closing it stops the planner.
4. For AI, create `openai.key` next to `server.js` (Notepad → Save as → "All files") and paste your `sk-...` key. Without it the planner still works, with AI off.

From a terminal instead: `npm install` then `npm start`. In Command Prompt chain with `&&`; in PowerShell run them one per line. To use another port: `set PORT=3001 && npm start` (Command Prompt) or `$env:PORT=3001; npm start` (PowerShell).

If Windows SmartScreen says "Windows protected your PC", choose **More info → Run anyway**. If a firewall prompt appears, allow Node.js on private networks so other PCs on the college network can open `http://<this-pc-ip>:3000`.

## Run with your OpenAI key (online)
1. Install Node.js 18+ (https://nodejs.org).
2. Create a file named `openai.key` next to `server.js` and paste your key into it (just the `sk-...` line).
   - On Windows, Notepad often saves it as `openai.key.txt`. That is accepted too, as is a line like `OPENAI_API_KEY=sk-...`.
   - Or set the `OPENAI_API_KEY` environment variable instead.
3. Double-click `start-online.bat` (Windows) or run `./start-online.sh` (Mac/Linux). The first run installs Excel support automatically (`npm install`, needs internet once).
4. Open http://localhost:3000. The terminal should say `AI enabled: OpenAI model gpt-4o-mini (key from openai.key, ending ...abcd)` and `Excel upload: ready`. AI Studio shows a green "AI ready" badge.

The key stays on the server and is never sent to the browser. Change the model with `OPENAI_MODEL` (for example `gpt-4o`). Never share `openai.key` or upload it anywhere. It is in `.gitignore`.

**If the badge is red:** "OpenAI rejected the API key" means the key was revoked or mistyped. Create a new one at platform.openai.com → API keys. "insufficient_quota" means the OpenAI account needs billing or credit.

## Generate a timetable from Excel (AI Studio)
1. Open **AI Studio** and drop your `.xlsx`, `.xls` or `.csv` file on the upload box (max 7 MB).
2. Optionally write instructions for the AI, e.g. *"Dr. Anita Alaria is not available on Wednesday. Keep Friday afternoon free for CS-A. Put labs after lunch."*
3. Keep **Let AI read my sheet** on and press **Generate timetable**.

With AI on, the sheet can use **any column layout** (Class/Course/Teacher/Hours…), or it can even be an **existing timetable grid** (days × times). The AI turns it into requirement rows and applies your instructions as fixed slots or teacher-unavailable times. The generator then places every period Monday–Friday, keeps 12:25 as lunch and labs as consecutive blocks, and makes sure no teacher, room, group or lab batch is double-booked. It retries up to 60 different arrangements before giving up. The current timetable only changes when a complete timetable is generated. The result card shows the AI's notes, any skipped rows, and the rows used.

With AI off (or no key), the sheet must use the template headings: required `Group`, `SubjectCode` (or `Subject`), `Faculty`, `PeriodsPerWeek`; optional `SubjectName`, `Room`, `Type`, `Batch`, `Duration`, `PreferredDay`, `PreferredTime`, `Fixed`. Separate several teachers with semicolons. `Duration` defaults to 2 for labs and 1 for lectures and must divide `PeriodsPerWeek`. `Fixed=Yes` pins the first session to `PreferredDay` + `PreferredTime`. **Download template** gives a ready example. A clean template sheet is read without using the AI at all (no cost) unless you add instructions.

Classes with no teacher in the sheet are marked `TBA` and are not counted as teacher clashes.

## What you can type (AI Studio → Ask the AI)
- Show: `show CS-A`, `show Dr. Amit Singh`, `show room D-312`
- Look up: `who is free Monday 11:35`, `which rooms are free Friday 10:45`, `where is <teacher> Tuesday 10:45`
- Change: `swap CS-A Monday 9:00 with Tuesday 9:00`, `change faculty of AAS103D to <teacher> in CS-A`, `replace <teacher> with <teacher>`, `change room of CS-A Monday 9:00 to D-310`
- Rename: `rename Dr. Amit Singh to Dr. Amit Kumar Singh`
- Work hours: `faculty workload report`, `working hours of <teacher>`, `who is overloaded` (each has a Download CSV button)
- `undo`, or the ↶ button. ↻ on the left rail restores the official timetable.

With AI on you can type naturally ("please move CS-A's Monday first period to Tuesday and show the workload report"), up to 3 actions per message. Every change is checked for teacher and room clashes across all groups and is refused if it would add one. Use the **Working on class** selector to choose which group your requests apply to, and **View timetable** to see it.

## Work-hours report
Counted by the planner, not guessed by the AI. One period = 50 minutes; a multi-batch lab counts once per time slot. Teachers above 18 hours a week get a ⚠. Change `MAXH` (and `PMIN` for period length) in `index.html`.

## Offline with Ollama (no key)
Delete `openai.key`, install Ollama, run `setup-model.bat` / `./setup-model.sh`, then `start-offline.bat` / `./start-offline.sh`. Default model `qwen2.5:7b` (use `DEEPSEEK_MODEL=qwen2.5:3b` on 8 GB RAM). Local models are slower at reading large Excel sheets.

## Online with DeepSeek instead
`DEEPSEEK_API_KEY=sk-xxxx node server.js` (with no `openai.key` present).

## Deploying (Render, Railway…)
Set `OPENAI_API_KEY` as a secret, start command `node server.js`. Do not upload `openai.key`.

## Notes
- Changes live in the browser and are lost on refresh; the official timetable is the starting point each time.
- The Faculty portal has no password: anyone on the network can view any teacher's timetable (it is the same data students can see). The server has no login, so keep it on your own network.
- Opening `index.html` directly (without the server) works for viewing and typed commands, but not for AI or Excel upload.
