# Changelog

All notable changes to **RetireMate** will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added — Sub-Phase 1.1: Project Governance, Tooling & Core Foundation
- Added GNU Affero General Public License v3.0 (`LICENSE`), `AGENTS.md`, `docs/requirements.md`, `docs/implementation_plan.md`, and `docs/user_guide.md`.
- Installed the official **Dart and Flutter** workspace plugin (`v1.0.7`, BSD-3-Clause, from `flutter/agent-plugins`) locally under `.agents/plugins/dart-flutter/` bundling all 25 official Flutter & Dart skills, proactive hot-reload rules, and the Dart MCP server.
- Configured Flutter/Dart dependencies: Riverpod (`flutter_riverpod`), Drift (native SQLite + SQLite WASM for Web), `go_router`, `fl_chart`, `url_launcher`, `flutter_localizations` (`en_AU`), CSV/Excel/PDF packages, and strict linting.
- Built 3NF Drift core database (`schemaVersion = 1`) with enforced foreign keys (`PRAGMA foreign_keys = ON`) for `household_profiles`, `members`, `regulatory_rate_tables`, `regulatory_rate_values`, and `app_settings`, plus local backup/restore and JSON export services.
- Defined core architectural interfaces (`BankStatementParser`, `LegacySpreadsheetImporter`, `MarketPriceProvider`, `RegulatoryRatesProvider`, `HelpContentProvider`, `ReportExporter`).
- Implemented bundled Australian regulatory rates provider (`ABS`, `ATO`, `Services Australia`, `RBA`, `ASFA`) and centralised in-app Help & Australian Retirement Glossary with curated Australian Government/industry HTTPS links.
- Built responsive adaptive shell (Compact, Medium, Expanded breakpoints) with Overview Dashboard, Module workspaces, Searchable Glossary, and Settings (Household Profile, Backup/Restore, Regulatory Rates).
- Added automated >= 90% coverage verification script (`tool/check_coverage.dart`, `tool/verify.ps1`) and deterministic living-screenshot test harness outputting PNGs to `docs/images/`.
