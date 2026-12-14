# Fluxo de voz à prova de falha (Android real)

Falhas observadas em aparelho real e a correção de cada uma.

## 1. Gravou, mas nunca respondeu

- **Causa**: o `audio_url` entregue ao agente era um caminho relativo
  interno (`./blobs/...`) que o agente não consegue baixar. O comando fica
  pendente para sempre, em silêncio.
- **Correção**: ação do servidor que entrega os **bytes do áudio** ao
  agente (base64), dispatch imediato ao enviar o comando e checagem
  periódica só como rede de segurança. Resposta idempotente contra corrida
  entre dispatch e checagem.
- **Regra**: comando preso em silêncio é proibido. Se o áudio não chegar
  legível, responda pedindo repetição e avise o operador.

## 2. A voz não saiu (TTS mudo)

- **Causa**: `speechSynthesis` bloqueado sem interação, vozes ainda não
  carregadas ou voz preferida inexistente no aparelho.
- **Correção**: destrave no primeiro toque (utterance curta/silenciosa),
  `voiceschanged` + retry, fala em pedaços, retry com voz padrão, texto da
  resposta sempre na tela e botão grande **"Ouvir resposta"**.

## 3. Microfone falhou

- **Causa**: permissão negada/ocupada, gravação vazia, mimeType não
  suportado ou reconhecimento de palavra de ativação quebrando o fluxo.
- **Correção**: explicação antes da permissão, estado de gravando com
  tempo e nível ao vivo, Enviar/Cancelar grandes, detecção de gravação
  curta/muda, fallbacks de mimeType (webm/opus → mp4 → ogg), erros em
  pt-BR simples, campo de texto sempre visível e "Ei, Theo" desativado com
  aviso onde o aparelho não suporta — nunca bloqueando o botão de gravar.
