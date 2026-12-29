# Gliss for Claude

Build apps for your company with Claude and [Gliss](https://glissando.dev), without being an engineer. You say what the app should do; Claude sets up Gliss with you, builds the app, and explains each step in plain words.

Your company needs to use Gliss already. If you're not sure, ask your IT team.

## Install it

**In the Claude app or on claude.ai:** open [Plugins](https://claude.ai/customize/plugins), choose **Add**, then **Add marketplace**, and paste `Incredibuild-RND/gliss-plugins`. Then add **gliss** from the list. It reaches Claude Code the next time you start it with the same account.

**In a terminal, with Claude Code:**

```sh
claude plugin marketplace add https://github.com/Incredibuild-RND/gliss-plugins.git
claude plugin install gliss@gliss
```

This way needs Git on your computer.

## Use it

Open Claude Code on your own computer (in the Claude desktop app, the **Code** tab) and say what you want:

- "I want a Gliss app where my team can book the meeting room equipment."
- "Add a due date to my Gliss app."
- "My Gliss app isn't working. What's wrong?"

Claude picks up the skill by itself. To start it yourself, type `/gliss:gliss`.

Claude asks you before it installs anything, and before your testers see a change. Only you can approve your sign-in, enter keys and passwords, or publish the app to everyone.

## Update it

If you installed it in a terminal, run `claude plugin update gliss@gliss`, or turn on automatic updates for the marketplace under `/plugin`, **Marketplaces**.

## Help

The docs are at [docs.glissando.dev](https://docs.glissando.dev), and [Get help](https://docs.glissando.dev/troubleshooting/get-help) says how to reach Gliss support.

## For maintainers

The skill is written and tested in the Gliss client's repository. Don't edit it here: change it there, then run `scripts/sync-skill.sh <checkout>` and commit. The plugin has no version number, so each commit here is an update for the people who have it.

## Licence

[Apache License 2.0](LICENSE). It covers the plugin in this repository, not the Gliss service or the Gliss name.
