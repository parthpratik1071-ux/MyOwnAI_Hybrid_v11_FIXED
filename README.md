# MyOwnAI v11

This is the corrected hybrid architecture.

## Manual modes

OFFLINE:
- local text model
- local image generation
- SVG
- local files

ONLINE:
- live web search
- Supabase sync/storage
- local AI still remains local
- generated images can be uploaded to Supabase

There is NO automatic mode switching.

## Supabase

Stores:
- chat messages
- app settings
- generated images

No Auth is used, because you requested no login.

Run:
supabase/schema.sql

## Real model runtime integration

Official runtimes are tracked as Git submodules:
- llama.cpp for local GGUF text inference
- MNN for local diffusion image inference

Run:
scripts/setup_runtimes.ps1

Then configure the native runtime for your device/NDK.

The Kotlin UI will not claim that a model is running if the native runtime is
missing.

## Important limitation

I can provide the complete integration boundary and build configuration here,
but I cannot compile the entire third-party native runtime + multi-GB model
inside this response environment. The project therefore fetches the official
runtime source and loads model files separately.

That is the honest way to make the APK maintainable instead of shipping a
fake "AI" implementation.
