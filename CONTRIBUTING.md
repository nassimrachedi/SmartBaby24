# Contributing to SmartBaby24

Thank you for helping! SmartBaby is about babies' health, so two things come first in every contribution: **safety** and **privacy**.

## Ways to help

- **Flutter app**: connect the login, role selection and password recovery screens, fix bugs, improve accessibility
- **Maintenance**: update the Flutter and Firebase dependencies, replace deprecated APIs
- **Translations**: Arabic, French and English
- **Tests**: unit and widget tests, continuous integration
- **Documentation**: setup guides and troubleshooting

## Before you start

- For anything bigger than a small fix, open an issue first so we can agree on the approach.
- Check the [roadmap](README.md#roadmap) and the existing issues.

## Workflow

1. Fork the repository and create a branch: `git checkout -b feature/short-description`
2. Set up the project as described in the [README](README.md#getting-started), using **your own** Firebase project.
3. Before opening a pull request, run:

   ```bash
   dart format .
   flutter analyze
   ```

   When you change logic, add or update tests for it.
4. Open a pull request that explains **what** changed, **why**, and **how you tested it** (device or emulator).

## Rules that matter here

- **No secrets in Git**: Firebase configuration files, service-account keys, passwords, keystores. Keep them in local files listed in `.gitignore`.
- **No real personal data**: never put a real person's or baby's data, name or photo in issues, screenshots, logs or test files. Use made-up values.
- **Be kind**: keep every discussion respectful and constructive.

## Reporting bugs

Open an issue with the steps to reproduce, what you expected, what happened, and your device and Flutter version.
For **security** problems, follow [SECURITY.md](SECURITY.md) instead.
