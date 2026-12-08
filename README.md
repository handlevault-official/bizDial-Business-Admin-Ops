<p align="center">
  <img src="assets/bizdial-banner.svg" alt="HandleVault BizAdmin & Ops Wheel Banner" width="100%" />
</p>

# HandleVault · BizAdmin & Ops Wheel (`bizDial`)

A local-first, double-wheel operational pacing dial for **Business Administration & Operations** (`No. 2 · Business & Ops`). Built as a zero-dependency client-side web app served via Node.js/Express, it calculates backward milestone schedules from any target date with adjustable safety buffers and generates ready-to-paste status briefs.

## Features

- **4 Business & Operations Pacing Modes**:
  - **01 Ops Targets (`Monthly 30d` / `Quarterly 90d`)**: Scope lock, early trajectory check, mid-period course adjustment, and target period completion.
  - **02 KPI Review (`14d KPI Pulse` / `30d KPI Audit`)**: KPI baseline & definitions, data pull & validation, variance & root-cause prep, and KPI review session.
  - **03 Vendor & Process (`21d Check` / `45d Deep Check`)**: Vendor SLA & terms check, process & SOP walkthrough, compliance & exception fix, and sign-off.
  - **04 Cycle Close (`15d Cycle` / `30d Close`)**: Cycle cutoff & prep, ledger & record tie-out, pre-close exception check, and cycle close & archive.
- **Dual-Wheel Interactive Dial**:
  - **Outer Wheel**: Drag to rotate or use keyboard arrows (`←` / `→` / `↑` / `↓`), step buttons (`-1 Day` / `+1 Day`), date picker, or tap the center hub (`+1d`) to shift the target anchor date.
  - **Inner Ring & Slider**: Drag the inner checkpoint ring or use the Safety Buffer slider (`-7d` to `+14d`) to shift lead-time buffers.
- **5 Surface Palette Themes**: `Slate Teal`, `Navy Ops`, `Amber Ledger`, `Indigo Studio`, and `Forest Field`.
- **Tactile Feedback & Local Persistence**: Optional synthesized Web Audio soft dial ticks, one-click **Ops & Admin Status Brief** copy, and automatic state persistence via `localStorage`.

## Project Structure

```text
.
├── .github/
│   └── FUNDING.yml          # Ko-fi funding configuration
├── assets/
│   └── bizdial-banner.svg   # Project SVG banner
├── scripts/
│   ├── check.sh             # Syntax, lint, build, and asset verification
│   ├── dev.sh               # Start the local server on port 3000
│   └── setup.sh             # Install dependencies and verify Node.js runtime
├── .editorconfig             # Consistent editor formatting rules
├── .env.example             # Example environment variables (PORT)
├── .gitattributes           # Cross-platform line-ending normalization
├── .gitignore               # Ignored files and directories
├── index.html               # Self-contained BizAdmin & Ops Wheel application
├── LICENSE                  # MIT License
├── package.json             # Node.js metadata, scripts, and Express dependency
├── README.md                # Project documentation
└── server.js                # Express static file server (0.0.0.0:3000)
```

## Quick Start

### Prerequisites

- **Node.js** 18+ (tested on Node.js 22) and **npm**

### Setup & Run

```bash
# 1. Run setup script (installs dependencies and checks environment)
bash scripts/setup.sh

# 2. Start the server on http://0.0.0.0:3000
bash scripts/dev.sh
```

Or run directly with npm:

```bash
npm install
npm run dev
```

Open `http://localhost:3000` in your browser.

### Verification & Checks

Run the verification script to validate Node scripts, Bash syntax, and required assets:

```bash
bash scripts/check.sh
```

Or use npm scripts:

```bash
npm run lint
npm run build
```

## Environment Variables

Copy `.env.example` to `.env` if you want to customize the listening port:

```bash
cp .env.example .env
```

| Variable | Default | Description |
| --- | --- | --- |
| `PORT` | `3000` | Port bound by `server.js` on `0.0.0.0` |

## License

Licensed under the [MIT License](LICENSE).
