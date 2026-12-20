# Contributing

Thanks for taking a look! This is a personal homelab, but ideas and fixes are very welcome.

**ES:** ¡Gracias por pasarte! Es un homelab personal, pero las ideas y correcciones son bienvenidas. Puedes escribir en español o en inglés.

## Ways to help

- 💡 **Suggest an improvement**: open an issue with the *Idea / improvement* template.
- 🐛 **Report a mistake** in the docs or a bug in a script.
- 🔧 **Pick an issue** labelled `help wanted` or `good first issue`.

## Pull requests

1. Fork the repo and create a branch: `git switch -c docs/my-change`.
2. Keep changes small and focused.
3. Scripts must pass [ShellCheck](https://www.shellcheck.net/) — CI runs it on every PR.
4. Use example addresses only (`10.10.<VLAN>.0/24`). **Never** include real IPs, hostnames, tokens or passwords.
5. Describe *why* the change helps.

## Style

- Docs in English; the README is bilingual.
- Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/): `docs:`, `feat:`, `fix:`, `ci:`.
