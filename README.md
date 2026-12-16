<div align="center">

# Summa Mobile

**Cross-platform mobile client for the [Summa](https://github.com/Project-Summa) personal finance platform.**

[![License: AGPL-3.0](https://img.shields.io/badge/license-AGPL--3.0-blue.svg)](LICENSE)

</div>

---

## About

Flutter application for Android and iOS. Local-first: all financial data stays on the device. No account required for core use.

**Status:** Phase 1 in progress — Milestone 1.2 data layer (DAOs, repositories, bootstrap) complete. UI shell present; screens not yet bound to live data.

---

## Planned Scope (Phase 1)

- Profiles and financial accounts (cash, bank, cards)
- Transactions: expense, income, transfers
- Categories and budgets
- Dashboard with balances and net worth
- Statistics, export and local backup
- App lock (PIN / biometrics)

---

## Technology Stack

- **Framework:** Flutter (Dart) + `material_ui`
- **Architecture:** MVVM
- **State / DI:** Riverpod
- **Navigation:** GoRouter
- **Database:** drift (SQLite)

---

## Other Repositories

| Repository | Description |
|---|---|
| [`summa-docs`](https://github.com/Project-Summa/summa-docs) | Documentation, architecture and project governance |
| [`summa`](https://github.com/Project-Summa/summa) | Synchronization backend (Phase 3) |
| [`summa-website`](https://github.com/Project-Summa/summa-website) | Official website |

---

## Getting Involved

- Read the [Contributing Guide](https://github.com/Project-Summa/.github/blob/main/CONTRIBUTING.md)
- Review the [Security Policy](https://github.com/Project-Summa/.github/blob/main/SECURITY.md)
- Check the [Code of Conduct](https://github.com/Project-Summa/.github/blob/main/CODE_OF_CONDUCT.md)

---

## License

See [LICENSE](LICENSE) for details (AGPL-3.0).
