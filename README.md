# ⚖️ ARA 5597 · Chronicler · Right to Water

[![CI](https://github.com/allyxzs/ara5597/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara5597/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara5597/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara5597/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara5597/)

## About
A local-first, trilingual water agent for **Right to Water** in the **Chronicler** role. Run the day: timeline, welcome and plan B.

- ⚖️ Right to Water map
- ⚖️ Right to Water diary
- ⚖️ Right to Water questions
- ⚖️ Right to Water next steps

## Screenshot
![ARA 5597 screenshot](docs/screenshot.png)

## Demo
![ARA 5597 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: general guidance that does not replace official agencies and professionals.

## Development
Crystal is the primary language: the tested core lives in `src/ara5597.cr` with specs in `spec/ara5597_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
