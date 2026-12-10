# NOVA AI

Offline-first AI assistant and productivity PWA for chat, lesson planning, exam questions, letters, personal finance, inventory, and a searchable library.

## Run locally

Serve the repository root with any static HTTP server (for example `python -m http.server 8000`) and open `http://localhost:8000`. Install it from the browser menu on supported devices. The app shell and static assets are cached for offline use.

## Configure integrations

Open **Settings** in the app to optionally configure an OpenAI-compatible chat-completions endpoint and API key, plus Supabase project URL and anon key. Keys stay in this browser's local storage. Do not use a privileged Supabase service-role key in a client app. Without an AI endpoint, chat uses honest local utilities and templates; this is useful offline but is not a downloaded language model. Supabase setup SQL is in `supabase/schema.sql`.

## Current scope

The PWA includes local chat/history, offline detection, prompt templates, lesson-note and exam-question generators, letter writer, finance and donation inventory ledgers, library, export/copy/share, theme and preferences, and optional Supabase email authentication/sync. Browser speech recognition/synthesis and file reading depend on device/browser support. Offline pack size choices are informational/configuration placeholders until a licensed on-device model is bundled.

## Privacy

Local data is stored in this browser profile. Clearing site data removes local-only records. Cloud sync is opt-in and requires configuring Supabase. Review the schema and RLS policies before deployment. A static PWA cannot promise native fingerprint/PIN security, reliable background push, cross-device sync without backend setup, or offline generative AI without shipping a model.
