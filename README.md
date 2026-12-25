# LAV Photobooth

Built by Lavanya Chadha. "LAV" is the first three letters of Lavanya, and it sounds like "love".

A cute online photo booth. Take 3 or 4 frames on a countdown, together or from two different places, then get the strip by email.

This folder is a complete website. It has no build step and nothing to install: open `index.html` and it works.

## What is in this folder

| File | What it is |
|---|---|
| `index.html` | The whole website (design, camera, strips, everything) |
| `favicon.svg` | The little icon in the browser tab |
| `.nojekyll` | Tells GitHub to serve the files exactly as they are |
| `start-preview-windows.bat` | Double-click to preview on Windows |
| `start-preview-mac.command` | Double-click to preview on Mac |
| `start-preview-linux.sh` | Preview on Linux |
| `docs/live-mode-spec.md` | The plan for making two-person booths work across different devices |

---

## 1. Preview it on your own computer first

You will see exactly what visitors will see, at the address `http://localhost:8080`.

**Windows**
1. Unzip the folder (right-click, Extract All).
2. Double-click `start-preview-windows.bat`.
3. Your browser opens the site. Leave the black window open while you test. Close it to stop.

If it says Python was not found, install Python free from python.org (tick **Add python.exe to PATH**) and double-click the file again.

**Mac**
1. Unzip the folder.
2. Right-click `start-preview-mac.command`, choose **Open**, then **Open** again the first time (Mac asks once because the file came from the internet).
3. Your browser opens the site. Close the Terminal window to stop.

**No install at all:** you can also just double-click `index.html`. It opens in your browser and the camera works in Chrome and Edge. The preview scripts above are a little more reliable, and they behave exactly like the real website will.

### What to check in the preview
- The pink curtain opens on load, and closes and reopens when you step in.
- Together: allow the camera, press the big red button, and you get a strip.
- Apart, by link: shoot your half, then press **Open it as your friend (new tab)**. Play the friend in the new tab. The first tab completes by itself.
- Apart, live: you will see the invite waiting room. Use **Demo: let them in** (see "What works" below).
- Caption, white or black paper, filters, and the email screen at the end.

---

## 2. Put it on GitHub (free, about 10 minutes)

GitHub Pages gives you a free public website at `https://YOURNAME.github.io/REPONAME/`. It uses https, which the camera needs.

1. Make a free account at github.com and sign in.
2. Click the **+** at the top right, then **New repository**.
3. Give it a name (for example `photobooth`). Keep it **Public**. Click **Create repository**.
4. On the next page click **uploading an existing file**.
5. Open the unzipped folder on your computer, select everything inside it (`index.html`, `favicon.svg`, `docs`, the three start scripts and `README.md`) and drag it into the GitHub page. Do not drag the zip itself.
   - The file `.nojekyll` is hidden on some computers. If you cannot see it, skip it: the site works without it.
6. Scroll down and click **Commit changes**.
7. Go to **Settings**, then **Pages** (left menu).
8. Under **Build and deployment**, set **Source** to **Deploy from a branch**. Set **Branch** to `main` and the folder to `/ (root)`. Click **Save**.
9. Wait 1 to 2 minutes and refresh the Pages screen. A green box shows your live address.
10. Open it on your phone too. Camera permission will pop up the first time.

To change anything later: open the file on GitHub, click the pencil icon, edit, and **Commit changes**. The site refreshes by itself in a minute or two.

---

## 3. What works on GitHub, and what does not

GitHub Pages can only host files. It cannot run a server. That decides what is real today.

| Feature | Status |
|---|---|
| Curtain, design, all screens | Works |
| Camera on phone and laptop (front and back, flip) | Works (needs the https address) |
| Together booth: countdown, flash, sound, filters, black or white paper, caption, date | Works |
| Upload photos instead of using the camera | Works |
| Apart, by link: invite page and finishing the strip | Works only **inside one browser** (open the link in a second tab). The photos are kept in that browser. A friend on a different phone or computer will see "We can't find that booth". |
| Apart, live: waiting room | Screen works, but the other person is simulated with the demo button |
| Email delivery | Simulated. The screen shows what would arrive. No real email is sent. |
| Download button | Appears inside the simulated email and saves the PNG |

To make the last four rows real across devices, a small server is needed (storage for the photos, a way to match two people, and an email service). `docs/live-mode-spec.md` describes exactly what that is and the order to build it. That is the natural next project after the site is online.

Photos never leave the visitor's browser in this version.

---

## 4. Changing the name or the credit

The logo is a small pink "LAV ♥" tag followed by "photobooth". To change it, open `index.html` in any text editor (or the GitHub web editor, Ctrl+F) and search for `lavtag` (the pink tag), `LAV` and `Lavanya Chadha`. The credit line sits in the footer and at the bottom of the sample email.

## 5. If something looks wrong

- **Camera does not start:** use the https address (GitHub Pages) or `localhost` (preview scripts). Click the lock icon in the address bar and allow the camera.
- **Fonts look different:** the site loads three Google fonts (DM Sans, Instrument Serif, Caveat). It needs internet the first time.
- **Page shows an old version after an edit:** hard refresh (Ctrl+Shift+R, or Cmd+Shift+R on Mac).
- **Blank page on GitHub:** check that `index.html` is in the top level of the repository, not inside a folder.
