# THEO — Assistente estilo J.A.R.V.I.S. (Agent Skill)

Skill para operar o **Theo**, um assistente de voz original em pt-BR no
espírito de um mordomo tecnológico cinematográfico: interface HUD escura
azulada com núcleo luminoso, voz masculina calma e formal que chama o
usuário de **"senhor"**, confirmação falada imediata ("Pois não, senhor.
Processando."), comandos rápidos como **protocolos** e execução real por
trás do teatro.

## O que a skill ensina

- **Personalidade e voz** — tom, estrutura de resposta falada, limites.
- **Nunca deixar o usuário no silêncio** — confirmação imediata, status ao
  vivo, aviso honesto de espera, "Tentar de novo" sem duplicar.
- **Roteamento de comandos** — funções do celular (assistente padrão do
  Android), operação/trabalho, informação e ações que exigem confirmação.
- **Interface HUD** — núcleo, anéis, varredura, waveform reativa, boot
  curto pulável, telemetria só com dados reais.
- **Fluxo de voz à prova de falha** — lições reais de Android: microfone,
  caminho do áudio para transcrição e destrave de TTS.
- **Desempenho** — resposta rápida, animações leves, polling eficiente.
- **Checklist de testes** — só o celular real do usuário confirma.

## Estrutura

- `SKILL.md` — a skill principal (formato Agent Skills).
- `skill.yaml` — metadados para catálogos de skills.
- `references/voice-flow.md` — falhas reais de voz e como evitar.
- `references/performance.md` — desempenho percebido e real.
- `examples/commands.md` — exemplos de comandos e respostas do Theo.

## Limites honestos

- A palavra de ativação **"Ok Google" continua sendo do Google**.
- **"Ei, Theo" com a tela apagada** não está disponível para apps comuns;
  dentro do app aberto, onde suportado, funciona.
- Persona e visual são **originais**, inspirados no formato — sem falas,
  vozes, logos ou assets de filmes.
