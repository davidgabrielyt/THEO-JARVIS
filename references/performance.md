# Desempenho do Theo

Desempenho é real (tempo até responder) e percebido (o usuário nunca fica
no vazio). Otimize os dois.

## Resposta rápida

- **Dispatch imediato** ao enviar comando; nada de esperar o próximo ciclo
  de checagem. A checagem periódica é só rede de segurança.
- **Confirmação instantânea** na tela e falada: "Pois não, senhor.
  Processando." — antes de qualquer trabalho pesado.
- **Polling curto** (2–3s) só enquanto houver comando pendente; pare ao
  responder. Sem polling eterno gastando bateria/dados.
- **Texto responde em segundos; áudio pode levar até ~2 min** (transcrição).
  Mostre o tempo de espera e seja honesto sobre a diferença.
- Pré-carregue vozes do TTS na abertura e no primeiro toque.

## Interface leve (celular modesto)

- Animações com `transform`/`opacity` (GPU), sem layout thrashing.
- Pause giros/varredura quando a aba/app estiver oculto
  (`visibilitychange`) e respeite `prefers-reduced-motion`.
- Boot curto (~2s) e pulável; interface útil visível desde o primeiro
  frame — nunca tela preta esperando animação.
- Waveform com número fixo de barras e atualização limitada (não a cada
  frame se o aparelho sofrer); degrade com elegância.
- Sem imagens pesadas: núcleo, anéis e grade em CSS/SVG/canvas leve.
- Histórico paginado/curto na tela; painéis só com dados reais e leves.

## Bateria e dados

- Escuta contínua ("Ei, Theo") só com o app aberto e aviso claro; desligue
  ao sair da tela.
- Nada de wake word com tela apagada prometido — não é viável para apps
  comuns e drena bateria.

## Navegador dedicado do Theo

- Perfil de navegador próprio ("Theo") + janela própria: serviços web
  públicos rodam em paralelo, sem fila atrás de outras tarefas.
- Caminho rápido sem navegador para serviços simples (hora, cálculo,
  clima, fatos rápidos, alarmes, status já conhecido).
- Serviços com login usam janela dedicada no perfil padrão (mantém as
  sessões já abertas); perfil novo exigiria login de novo e atrasaria.
- Janela ociosa fecha sozinha; reabra sob demanda no perfil do Theo.
