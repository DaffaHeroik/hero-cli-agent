# Hero CLI Agent

Konfigurasi minimal [Hermes Agent](https://hermes-agent.nousresearch.com) untuk **CLI-only** — tanpa gateway, tanpa Telegram/Discord.

Dibuat oleh [Daffa Heroik](https://github.com/Daffaheroik)

## Prasyarat

- Hermes Agent terinstall: `curl -fsSL https://hermes-agent.nousresearch.com/install.sh | sh`
- API key dari [OpenModel.ai](https://console.openmodel.ai) (atau provider lain)

## Install

```bash
git clone https://github.com/Daffaheroik/hero-cli-agent.git
cd hero-cli-agent

# Copy & edit API key
cp .env.example .env
nano .env

# Install profile
bash install.sh
```

## Cara Pakai

```bash
# Langsung pake profile
hermes -p hero-cli-agent

# Buat alias biar tinggal ketik "hero"
hermes profile create-alias hero-cli-agent
hero
```

## Ganti Model

Edit `config.yaml`:

```yaml
model:
  provider: anthropic           # atau openrouter, openai, dll
  base_url: https://api.openmodel.ai
  model: deepseek-v4-flash      # ganti sesuai model
```

## Fitur

- **CLI-only** — ringan, tanpa background process
- **Retry 60x** — sabar nunggu rate limit, gak ganti model
- **OpenModel** — akses ke 7+ provider via 1 API key
