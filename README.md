# rawfeed-jekyll

A starter project for [Rawfeed](https://rawfeed.github.io/rawfeed-jekyll) — a minimalist Jekyll theme.

Access the official installation and usage page at:
[https://rawfeed.github.io/rawfeed-jekyll](https://rawfeed.github.io/rawfeed-jekyll)

## Commands

Run the rawfeed commands with npm or with `bin/rawfeed`:

```bash
npm run build
npm run config:translate -- -a codex -m gpt-6.1-terra -e low   # options after --
bin/rawfeed config:translate -a codex -m gpt-6.1-terra -e low   # the same, without --
```

On Windows, use `bin\rawfeed` (it runs `bin\rawfeed.cmd`).

npm reads the options written before `--` as its own and stops (for example `Invalid abbreviated flag "--e"`),
so options for rawfeed always go after `--`. `bin/rawfeed` passes everything to `bundle exec rawfeed`.
Run `npm run help` for the list of commands.

## Translating with AI

With more than one language (`npm run lang:add pt-br`), the posts, pages and interface texts of the default
language can be translated by an AI CLI already installed and logged in on your machine
([Claude Code](https://code.claude.com/docs), [Codex](https://developers.openai.com/codex/cli) or
[OpenCode](https://opencode.ai/docs)):

```bash
npm run ai:status                              # which agents are installed and logged in
npm run blog:translate -- -a claude -n         # list the posts that are missing (dry run)
npm run blog:translate -- -a claude            # translate the posts (Haiku, medium effort)
npm run page:translate -- -a codex             # the pages (Luna, medium effort)
npm run config:translate -- -a opencode        # the interface texts (a free model)
npm run rawfeed -- -a codex -lm                # the models accepted by -m
```

Options: `-m MODEL`, `-e low|medium|high`, `-i file1.md,file2.md` (files to skip), `-l CODE` (one language),
`-u` (redo outdated translations) and `-y` (do not ask). `npm run translate` runs all of them. The `index.md`
at the root is never translated. Review the translations before publishing.
