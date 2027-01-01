# StockRoom AI Agent

A full-stack inventory management application built with React + TypeScript, Flask, SQLite for local development, PostgreSQL (Neon) for Vercel deployment, and Groq AI tool calling.

## Features

- Inventory dashboard and stock summaries
- Product creation and catalogue
- Stock addition/removal with validation
- Low-stock and out-of-stock alerts
- Transaction history and reports view
- AI chat for product search, inventory summaries, product creation/update and stock operations
- Explicit confirmation before AI-requested product deletion
- Persistent SQLite database

## Prerequisites

- Node.js 22 LTS (or a supported current LTS)
- Python 3.10+
- Internet access for initial package installation and Groq API use
- A Groq API key from https://console.groq.com/keys

## Quick Start (Windows)

1. Extract this folder.
2. Double-click `INSTALL.bat` once.
3. Add your Groq API key in `backend/.env` and save.
4. Double-click `RUN_STOCKROOM.bat`.
5. Open http://localhost:5173.

The launcher waits for the Flask backend health check before starting Vite.

## Manual Start

Backend terminal:

```bat
cd backend
venv\Scripts\activate
python app.py
```

Frontend terminal (from the project root):

```bat
npm install
npm run dev
```

## Environment Configuration

`backend/.env`:

```env
GROQ_API_KEY=your_complete_groq_api_key
GROQ_MODEL=openai/gpt-oss-20b
CORS_ORIGINS=http://localhost:5173,http://127.0.0.1:5173
```

The Groq API key must remain in the backend `.env` file. Never put it in React source code or commit it.

The frontend can use a different backend origin by setting `VITE_API_BASE_URL` in a root `.env.local` file. Example:

```env
VITE_API_BASE_URL=http://127.0.0.1:5000
```

The URL is the backend origin only; the app appends `/api` automatically.

## API Overview

- `GET /api/health`
- `GET /api/products?search=...`
- `POST /api/products`
- `PATCH /api/products/<id>`
- `DELETE /api/products/<id>`
- `GET /api/transactions`
- `POST /api/transactions`
- `GET /api/summary`
- `POST /api/chat`
- `POST /api/test-groq`

## Test Commands

- `TEST_BACKEND.bat` runs database/API unit tests without using the live Groq service.
- `TEST_GROQ.bat` checks whether the Groq key can access the configured model listing.

## Data Storage

For local development, SQLite is stored at `backend/inventory.db`; back up this file to preserve local records. For Vercel deployment, use Neon PostgreSQL through `DATABASE_URL`. The first backend launch seeds 24 sample products if the selected database is empty.

## Deploy to Vercel

This project is prepared for a two-project Vercel deployment from one GitHub repository:

- Frontend Vercel project: repository root (`.`), Vite framework, build `npm run build`, output `dist`.
- Backend Vercel project: root directory `backend`, Flask/Python runtime, using `backend/requirements.txt` and `backend/app.py`.
- Database: Neon PostgreSQL. Set `DATABASE_URL` in the backend Vercel project's Environment Variables. When `DATABASE_URL` is present, Flask uses PostgreSQL; otherwise it uses local SQLite.
- Frontend environment variable: `VITE_API_BASE_URL` must be the backend Vercel origin only, without `/api`.
- Backend environment variables: `GROQ_API_KEY`, `GROQ_MODEL`, `DATABASE_URL`, and `CORS_ORIGINS`.

Follow `README_VERCEL_ROMAN_URDU.txt` for exact beginner-friendly steps. It covers Neon setup, GitHub Desktop publishing, both Vercel projects, environment variables, CORS, and final testing.

Vercel Functions have temporary instance filesystems; SQLite must not be used as the deployed persistent database. Use the hosted PostgreSQL connection instead.

## Figma Make Preview

Figma Make's hosted preview has a different browser origin from localhost. To connect it to this backend, expose the local Flask API through a temporary HTTPS tunnel, add the exact Figma preview origin to `CORS_ORIGINS`, and set the frontend API base to the tunnel URL. Follow `FIGMA_MAKE_BACKEND_GUIDE_ROMAN_URDU.txt`.

Quick tunnels are temporary development links, not a production deployment. Anyone with an unprotected tunnel URL may be able to reach the API. Use sample data only and stop the tunnel after a demonstration. For a public deployment, add authentication/authorization and a production database before exposing it.

## Submission Files

- `PROJECT_REPORT.md` — project report draft
- `FIGMA_MAKE_BACKEND_GUIDE_ROMAN_URDU.txt` — Figma/backend connection instructions
- `README.md` — project setup and API reference

## Project Structure

```text
StockRoom_Submission_Ready/
├── src/                    # React + TypeScript frontend
├── public/                 # Static assets
├── backend/
│   ├── app.py              # Flask REST API and AI tool execution
│   ├── requirements.txt    # Flask, Groq and PostgreSQL dependencies
│   ├── .python-version     # Vercel Python runtime version
│   ├── .env.example        # Safe environment template
│   └── inventory.db        # Created automatically at runtime
├── INSTALL.bat             # One-time Windows installation
├── RUN_STOCKROOM.bat       # Starts backend then frontend
├── TEST_BACKEND.bat        # Local backend/database tests
├── TEST_GROQ.bat           # Groq API test
├── PROJECT_REPORT.md       # Academic report draft
├── README_VERCEL_ROMAN_URDU.txt # Vercel deployment walkthrough
└── FIGMA_MAKE_BACKEND_GUIDE_ROMAN_URDU.txt
```
