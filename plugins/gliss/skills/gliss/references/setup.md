# Getting someone set up with Gliss

One-time setup on the person's computer. It needs three things: Git, the `gliss` client and a sign-in. Nothing else:
no Python, Node.js, Docker, GitHub account or administrator rights. Don't check for those or use them if they are there:
Gliss builds, tests and runs the app.

The current install commands for each system are in step 1 of https://docs.glissando.dev/for-ai-agents.md. Read that
page as raw text (for example with `curl -fsSL`), because a summary can lose an exact command, and use its commands as
written. Below is what to tell the person, and what tends to go wrong.

## Before anything

- **Their company must already use Gliss.** Installing the client doesn't give them access. If they don't know, ask:
  "Did someone at your company invite you to Gliss?" If not, point them to their IT team, or to
  https://glissando.dev for a company that doesn't have it yet.
- **You must be running on their computer.** If you are in a web chat or a sandbox, the sign-in and the app's folder
  would not be theirs to keep. Say so, and offer what works from here: agree on the plan together and write it up so
  they can paste it into Claude Code (the Code tab of the Claude desktop app is the easiest way in).

## 1. Install

Check `git --version` and `gliss version`. For what is missing, ask once for everything:

> To build this I need to add two small free tools to your computer: Git, which keeps track of versions of your app,
> and Gliss, which connects it to your company. It takes a couple of minutes. OK to go ahead?

If their request already asked you to install Gliss, don't ask again for that part.

- If `gliss` is there, run `gliss update --check` and update it if it is behind.
- A system window may ask them to approve Git. Tell them before it appears. Only they can click it.
- If your tool won't let you run the installer, give them the one command to paste, say how to open a terminal
  (Mac: press Command and Space, type Terminal; Windows: press Start, type PowerShell), and what it prints when it worked.
- "Not found" right after an install usually means that this session hasn't noticed it yet. Use the full path the
  installer printed. Don't install it again.

## 2. Sign in

`gliss login` prints a web address and a code, opens the browser, and then waits. Run it in the background, or in
whatever way lets you read its output while it waits; otherwise the person sits in front of a page asking for a code
that you haven't shown them. Then:

> A Gliss page just opened in your browser. Sign in with your work account and type this code: **ABCD-EFGH**
> Only approve it because we just started this together.

Never approve it for them, and never ask for a password. If the code expires, run it again for a new one.

Then check with `gliss whoami` and `gliss apps`. If they turn out not to belong to any organization, they need an
invitation from their company's Gliss administrator: offer a short message they can send.

## 3. Where the app's folder goes

`gliss create` and `gliss clone` make the folder inside the current one. Move somewhere sensible first, such as a
`gliss-apps` folder in their home folder, never inside another project, and tell them where it is. Continue working in
the new folder. If your tool ties a session to one folder, tell them to open the new folder next time.

The first time you save a version, Git may say it doesn't know who the author is. Set the name and work email for this
folder only (`git config user.name` and `user.email`, without `--global`), after asking which name to use.

## 4. Gliss tools (optional)

`claude mcp add gliss -- gliss mcp` lets you check on apps directly. It takes effect in the next session, and
everything also works without it, so don't interrupt their first app for it.

## When creating the app is refused

`gliss create` explains refusals in plain words. A name that is taken or not allowed: suggest another.

When the message names an administrator (GitHub not connected, no cluster for new apps, a limit reached), stop there.
Tell the person who has to act, and write the message for them to forward. Pass on what Gliss said about what exists now:

- **Nothing was created:** say so only when the message does.
- **Something was left behind, or Gliss isn't sure:** say that, and include the cleanup or next step it gives, with any
  link, in the message to the administrator. Don't delete anything yourself, and don't try again to get around it.
- **It is still being created:** the message gives a `gliss create --status` command. Check with that; don't create the
  app a second time.

Use the time to talk through what the app should do. Don't start building somewhere else meanwhile.
