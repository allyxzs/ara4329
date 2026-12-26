# 🍿 ARA 4329 · Curator · Streaming & Personal Catalog

[![CI](https://github.com/allyxzs/ara4329/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4329/actions/workflows/ci.yml)
[![Pages](https://github.com/allyxzs/ara4329/actions/workflows/pages.yml/badge.svg)](https://allyxzs.github.io/ara4329/)
![Crystal](https://img.shields.io/badge/Crystal-core-000000?logo=crystal)
![License](https://img.shields.io/badge/license-MIT-green)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md) · [Live page](https://allyxzs.github.io/ara4329/)

## About
A local-first, trilingual screen agent for **Streaming & Personal Catalog** in the **Curator** role. Explore traditions, etiquette and budget ideas.

- 🍿 Watchlist
- 🍿 Mood picks
- 🍿 Offline notes
- 🍿 Family profiles

## Screenshot
![ARA 4329 screenshot](docs/screenshot.png)

## Demo
![ARA 4329 demo](docs/demo.gif)

## How to use
Open the live page, pick English, Português or Español (your choice is saved), and use the tools on the page. Your entries are saved automatically in this browser.

## Privacy & limits
Everything runs locally: data stays in your browser (localStorage), with no accounts and no tracking. Educational tool only: it does not download or redistribute protected works.

## Development
Crystal is the primary language: the tested core lives in `src/ara4329.cr` with specs in `spec/ara4329_spec.cr`; `index.html` is the local-first web interface mirroring that logic.

```sh
crystal spec
node tests/run.mjs
```
