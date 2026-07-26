# Mastermind

Mastermind is a cross-platform desktop AI development environment built with Electron, React and TypeScript. It brings a Monaco-powered code editor, an integrated terminal, a file explorer, a built-in web browser and an AI agent together in one window. The agent can read, write and reason about your codebase through OpenAI-compatible providers.

> "Hello, friend."

## Requirements

- Node.js 18 or newer
- npm

## Run in development

```bash
npm install
npm run dev
```

## Build a production package

```bash
npm run build
npm run package:win    # Windows installer
npm run package:mac    # macOS dmg/zip
npm run package:linux  # Linux AppImage/deb
```

The build output is written to `out/`, and installers are written to `dist/`.

## Configure the AI provider

Open Settings inside the app and add an OpenAI-compatible provider: set the base URL, model and API key. Keys are stored locally on your machine and are never bundled with the project.

## Project structure

```
src/
  main/      Electron main process: windowing, filesystem, terminal, agent, MCP, LSP
  preload/   Secure contextBridge IPC surface exposed to the renderer
  renderer/  React UI: editor, chat, files, terminal, browser, settings
```

Mastermind is a fork of [Crab-Code-IDE](https://github.com/csanelo/Crab-Code-IDE) (MIT).

## License

MIT
