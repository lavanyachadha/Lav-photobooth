# Turn on real emails (about 10 minutes, free, no coding)

GitHub can only show your website. It cannot send email. So we use a free Google tool called **Apps Script** that sends the strip **from your own Gmail address**. You paste in some code once and copy one web address back into the site.

What people will receive: a pretty email from "LAV photobooth" with the strip shown inside it **and attached as a picture file** they can save.

**Before you start:** decide which Gmail account should send the emails. People will see that address as the sender. A separate Gmail just for this (for example `lavphotobooth@gmail.com`) is a good idea.

## Part 1: Create the sender

1. Open **script.google.com** in your browser, signed in to the Gmail account you chose.
2. Click **New project** (top left). A code editor opens with a few lines like `function myFunction() {}`.
3. Click inside the code, press **Ctrl+A** (Cmd+A on Mac) to select all, and press **Delete**.
4. Open the file `email-setup/Code.gs` from this folder in Notepad or TextEdit. Select everything, copy it, and paste it into the empty editor.
5. Click the **Save** icon (disk) at the top. If it asks for a project name, type `LAV photobooth email`.

## Part 2: Give it permission to send

6. In the toolbar there is a drop-down showing a function name. Choose **authorizeOnce**, then click **Run**.
7. A box says **Authorization required**. Click **Review permissions** and choose your Gmail account.
8. Google shows a warning, "Google hasn't verified this app". This is normal because you wrote it yourself. Click **Advanced**, then **Go to LAV photobooth email (unsafe)**, then **Allow**.
9. The run finishes and shows "Execution completed" at the bottom. In the log just above it you will see a line `Your usage sheet: https://docs.google.com/spreadsheets/...`. **Click that link and bookmark it.** That is your usage sheet (see "Seeing how many people use it" below). It also appears in your Google Drive as **LAV photobooth usage**.

## Part 3: Make it reachable from the website

10. Click the blue **Deploy** button (top right), then **New deployment**.
11. Click the little **gear** next to "Select type" and choose **Web app**.
12. Fill in:
    - **Description:** `v1`
    - **Execute as:** **Me**
    - **Who has access:** **Anyone**
13. Click **Deploy**. Copy the **Web app URL**. It starts with `https://script.google.com/macros/s/` and ends with `/exec`.
14. **Test it:** paste that address into a new browser tab. You should see `"LAV photobooth email service is running."`. If you see a Google sign-in page instead, step 12 was not set to **Anyone**. Go to Deploy, Manage deployments, click the pencil, fix it, and choose **New version**.

## Part 4: Connect your website

15. Open `config.js` (it is in the top folder of the website). It contains one line:
    `window.LAV_EMAIL_URL = '';`
16. Paste your address between the two quote marks, so it looks like:
    `window.LAV_EMAIL_URL = 'https://script.google.com/macros/s/AKfy.../exec';`
17. **Test on your own computer first:** save `config.js`, run the start-preview script, go through the booth to the email screen, type your own address, and press **Email me the strip**. The email should arrive within a minute. Check spam too.
18. **Put it online:** on GitHub, open `config.js`, click the **pencil icon**, paste the same line, and click **Commit changes**. Wait 1 to 2 minutes, then hard refresh your live site (Ctrl+Shift+R).

## Seeing how many people use it

Every time a strip is emailed, the sender adds one row to a Google Sheet called **LAV photobooth usage** in your Drive. Open it any time:

- **Summary tab:** strips emailed (all time), people emailed, strips today, strips in the last 7 days, and how many were Together vs Apart (live or by link).
- **Log tab:** one row per strip with the time, booth type, number of people emailed, frames, paper colour, filter and whether a caption was used.

**Privacy:** by default the sheet does **not** store anyone's email address, only counts and style choices. If you also want the addresses (for example to message people later), open the code in Apps Script, change `var LOG_EMAILS = false;` to `true`, and add a line on your site telling visitors you keep their address. Many countries require that.

## Counting into your own Google Sheet

By default the sender creates a new sheet called **LAV photobooth usage**. If you would rather use a sheet you already made:

1. **Make the sheet private first.** Open it, click **Share**, and under **General access** choose **Restricted**. If it says "Anyone with the link", anyone who gets the link can read your numbers.
2. Open the sheet and copy the long ID from its address. It is the part between `/d/` and `/edit`.
3. In Apps Script, near the top of the code, find `var SHEET_ID = '';` and paste the ID between the quotes. **Do this only in Apps Script, never in the copy of the code you put on GitHub**, because GitHub is public.
4. Create the Apps Script project while signed in to the **same Google account that owns the sheet** (or one you have shared it with as an editor). It also needs permission to edit it.
5. Run **authorizeOnce**, allow the permissions, then **Deploy, Manage deployments, pencil, New version, Deploy**.

The sender adds three tabs (**Summary**, **Log**, **Visits**) and never changes anything that is already in your sheet. If the sheet has a single blank tab, that tab becomes the Log tab.

## Counting visitors

The same sender also counts visitors, anonymously. No cookies, no tracking across sites, no personal data, just numbers. The **Summary** tab shows:

- **Visits** today, in the last 7 days, and all time
- **New visitors** (first time on that phone or computer)
- **Started a booth** (pressed "Step into the booth" and reached the camera)
- **Finished a strip**
- **Strips emailed vs. visits** (what share of visitors ended up emailing a strip)

The **Visits** tab has one row per day.

Things to know:
- It only counts on your real website address, not on `localhost` or when you open the file from your computer, so your own testing does not inflate the numbers.
- **To leave yourself out:** open your live site once on each of your devices with `#nocount` on the end of the address (for example `https://yourname.github.io/lav-photobooth/#nocount`). That browser is never counted again.
- Refreshing the page does not count twice. It counts once per browser tab session.
- Anyone who really wanted to could inflate the numbers by sending fake requests, so treat them as a good estimate, not an audit.
- To switch visitor counting off but keep email: add the line `window.LAV_COUNT_VISITS = false;` to `config.js`.
- Google limits free Apps Script accounts to about 90 minutes of running time a day. Each count takes about a second, so this is fine for thousands of visits a day. If the site ever goes viral, move to a proper analytics tool.

## Already set this up before? Update it (3 minutes)

If you deployed the first version, do this once to add the usage sheet:

1. Open your project at script.google.com and replace all the code with the new `email-setup/Code.gs`, then **Save**. Do the same update whenever I send you a new `Code.gs`.
2. Choose **authorizeOnce** in the drop-down and click **Run**. Google asks for one extra permission (your Sheets). Allow it, the same way as before. The log shows your usage sheet link.
3. Click **Deploy**, then **Manage deployments**, the **pencil icon**, **Version: New version**, **Deploy**. Your web address stays the same, so `config.js` needs no change.

## Emails only (no sheet, no counting)

If you do not want any usage sheet, open the code in Apps Script and change `var USAGE_SHEET = true;` to `var USAGE_SHEET = false;`. The sender then only sends emails. It never creates or touches a Google Sheet, and Google will not ask for the Sheets permission. The copy `Code-emails-only.gs` that I send you already has this set.

## Still seeing "Prototype: no email was actually sent"?

That message only appears when the website has no sender address yet. Check these in order:
1. Open `https://YOUR-SITE-ADDRESS/config.js` in your browser. It should show your `https://script.google.com/macros/s/.../exec` address between quote marks. If it shows empty quotes `''`, the address was not saved: edit `config.js` on GitHub and commit.
2. Make sure the address is inside the quotes and the line ends with a semicolon, exactly like the example.
3. Wait 2 minutes after committing, then hard refresh (Ctrl+Shift+R, or Cmd+Shift+R on a Mac). Phones may need the browser tab closed and reopened.
4. Open the sender address by itself in a new tab. It must say "LAV photobooth email service is running." If it shows a Google sign-in page, redeploy with **Who has access: Anyone**.

## Good to know

- **Gmail keeps a copy of every strip it sends.** Emails sent this way appear in the **Sent** folder of the Gmail account you used, with the picture attached, so you (and anyone with access to that account) can see every strip. That is another reason to use a separate Gmail just for this, to keep it private, and to tell visitors in a short privacy note that strips pass through it. You can delete old ones from the Sent folder any time.

- **Daily limit:** a normal Gmail can send about 100 emails a day. The sender stops at 80 a day and at 3 per recipient per day, so nobody can use your address to send lots of mail.
- **First emails may land in spam.** Open one, click **Not spam**, and later emails go to the inbox. Ask friends to do the same.
- **Anyone can see your web address** by viewing the site's source. That is normal for this kind of setup, and the daily limits above are what protect you.
- **If you change the code later:** edit it in Apps Script, then **Deploy, Manage deployments, pencil icon, Version: New version, Deploy**. The address stays the same.
- **To switch emails off:** empty the quotes in `config.js` again. The site goes back to showing a sample email.
- **Later upgrade:** when you have your own domain you can move to a proper email service so emails come from a branded address like hello@yourname.com. Ask me and I will switch it for you.
