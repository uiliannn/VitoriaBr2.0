# VItoriaBR

**Camada de tradução Xbox→PC do VitoriaBR no Windows, com foco em desempenho e facilidade de uso.** O VItoriaBR parte
do [VitoriaBR](https://github.com/Rafa23xz/VitoriaBR), que por sua vez é um fork do
[VitoriaBR-NVIDIA](https://github.com/trustno1-coder/VitoriaBR-NVIDIA) (a linhagem do
[VitoriaBR](https://github.com/Marvisak/VitoriaBR) afinada para placas NVIDIA). Mantém tudo o que eles fazem e acrescenta
a identidade, o launcher e o menu F1 do VItoriaBR:

- **Launcher VItoriaBR** (`apps/VitoriaBR`, `VitoriaBR.exe`): um app nativo do Windows que instala, configura e
  abre o jogo. Ele faz o seguinte:
  - escolhe a pasta do jogo;
  - baixa os arquivos oficiais do DLSS e da geração de quadros direto da NVIDIA;
  - prepara os shaders com barra de progresso;
  - guarda as mesmas configurações do menu F1 do jogo, no mesmo arquivo.

  A capa é a arte da **sua** cópia do jogo, lida da pasta dela.
- **Menu F1 do VItoriaBR em português**, em abas (Gráficos, Tela, Controles, Avançado, Sistema), com a descrição de
  cada opção ao lado. Quando você muda algo que só vale com o jogo aberto de novo, o menu pergunta se reinicia agora.
  Na primeira partida com um motor novo, ele convida a preparar os shaders e as pipelines.
- **Desempenho (v1.0 — 30+ FPS de dia na cidade sem Frame Generation)**: pacote completo de otimizações da thread de
  envio, `write watch` em lote, memória/texturas e fila de comandos, além do escalonamento automático das threads de
  trabalho conforme os núcleos lógicos do PC (`THIN`, `VIEW`, `UNDER`, `LAND`). Inclui as chaves principais:
  - `VitoriaBR_LAND_ASIDE`, `VitoriaBR_PRELUDE_AHEAD`, `VitoriaBR_LIST_CLOSED_POOL`: reset, prelúdio e reciclagem de listas
    fora da thread de envio;
  - `VitoriaBR_OFF_LINE`, `VitoriaBR_SNAP_BESIDE`, `VitoriaBR_DUE_INDEX`, `VitoriaBR_PLACED_FILLS`, `VitoriaBR_RYZEN_PREP`,
    `VitoriaBR_WRITES_FAST`, `VitoriaBR_TEXBACK_SAME`, `VitoriaBR_SWEEP_CURSOR`, `VitoriaBR_REFRESH_FAST`,
    `VitoriaBR_SUBMIT_SPLIT`, `VitoriaBR_ASK_FIRST`, `VitoriaBR_WC_BAR`: redução de travadinhas e do custo das threads de
    guarda.
- **Suporte a Windows 10 (DirectX 12 Agility SDK)**: o launcher detecta o Windows 10, baixa automaticamente o
  DirectX 12 Agility SDK oficial da Microsoft (NuGet) e instala a `D3D12Core.dll` com verificação de integridade,
  permitindo o preparo de shaders e a inicialização do jogo sem conflito com DLLs de debug (`d3d12SDKLayers.dll`).
- **Ícones nativos de Teclado e Mouse**: ao escolher **Teclado e Mouse** nos controles (no launcher ou no menu F1),
  os botões da interface do jogo exibem ícones vetoriais de teclas e mouse no lugar dos botões de controle.
- **Segurança**: só arquivos oficiais, do repositório da NVIDIA
  ([NVIDIA-RTX/Streamline](https://github.com/NVIDIA-RTX/Streamline), v2.14.16), usados só com a assinatura digital da
  NVIDIA conferida. Os downloaders do `VitoriaBR play` ficam desligados, e as DLLs da pasta `mods` não são carregadas.
- **MFG Unlocker (opcional, desligado por padrão)**: o mod de [dashdogy](https://github.com/dashdogy/MFG-Unlocker)
  (licença MIT) que liga a geração de quadros do DLSS nas RTX 20 e 30 (e o 3x na RTX 40). Ligado no F1 ou no launcher,
  o motor baixa a versão 1.7.2 do GitHub do autor e só a usa se o SHA-256 do zip e da DLL baterem com os publicados.
  Não é nosso nem da NVIDIA, que não dá suporte: se o jogo falhar, desligue.

> **Nada do jogo é distribuído aqui** ([docs/asset-policy.md](docs/asset-policy.md)). Você precisa da **sua** cópia do
> jogo (Xbox Series, versão 1.0.2.1).

## Requisitos

- Windows 10 (64 bits, atualização 1909+) ou Windows 11, 64 bits. No Windows 10, o launcher baixa e instala
  automaticamente o DirectX 12 Agility SDK oficial da Microsoft.
- GPU NVIDIA RTX. Geração de quadros: 2x numa RTX 40; mais de 2x só numa RTX 50 (o motor usa o máximo que a placa
  aceita).

## Desempenho medido (v1.0)

Medições reproduzíveis na cidade em **Xbox Series S**, **540p → 1080p com DLSS Desempenho**, **Frame Generation desligado** e **Ray Tracing intacto** (hardware de referência: RTX 4080 SUPER 16 GB, CPU de 24 threads, 32 GB de RAM, cache de shaders quente):

| Cenário | FPS mediano (`p50`) | Mínimo / Máximo (gameplay) | Ritmo (`p95`) | ≤ 33,3 ms (≥ 30 FPS) | GPU | VRAM | RAM comprometida |
|---|---:|---:|---:|---:|---:|---:|---:|
| **De dia** (cidade, 150 s andando) | **32,5 FPS** (`30,8 ms`) | **19,2 – 40,1 FPS** *(janelas: 23,0 – 41,5)* | **26,0 FPS** (`38,4 ms`) | **74%** (100/135) | ~69% (`20,0 ms`) | ~9,9 / 15,3 GB | ~24,1 GB |
| **À noite** (cidade com iluminação densa) | **12,1 FPS** (`82,4 ms`) | **6 – 12 FPS** | **9,1 FPS** (`109,9 ms`) | **0%** | **96–100%** (`82,9 ms`, ~99 W) | ~10,7–11,2 / 15,3 GB | ~22–24,5 GB |

- **De dia**, o jogo já roda acima de 30 FPS medianos sem Frame Generation, com 0 crashes na sessão contínua de 150 s, 0 falhas de cache (`misses = 0`) e custo das threads de guarda reduzido em **−89%** (`~24 ms → 2,56 ms`).
- **À noite**, o gargalo está isolado na GPU: apenas **dois compute shaders de atlas de iluminação de partículas** consomem **~51,5 ms/quadro** (~65% do tempo total de GPU) na tradução wave64→wave32 na NVIDIA, enquanto todos os outros ~1.200 pipelines somados levam ~28 ms.

## O que mudou na v1.0

- **Otimizações de CPU, envio e memória (motor)**:
  - Pacote completo da thread de envio e fila de comandos (`VitoriaBR_OFF_LINE`, `VitoriaBR_SNAP_BESIDE`, `VitoriaBR_DUE_INDEX`, `VitoriaBR_PLACED_FILLS`, `VitoriaBR_RYZEN_PREP`, `VitoriaBR_WRITES_FAST`, `VitoriaBR_TEXBACK_SAME`, `VitoriaBR_SWEEP_CURSOR`, `VitoriaBR_REFRESH_FAST`, `VitoriaBR_SUBMIT_SPLIT`, `VitoriaBR_ASK_FIRST`, `VitoriaBR_WC_BAR`).
  - Loteamento de eventos de `write watch` e eliminação de remapeamentos redundantes em segmentos ativos, cortando o tempo das threads de guarda em **−89%** e reduzindo travadinhas (`p95`).
  - Gestão aprimorada de VRAM/RAM (`VitoriaBR_WINDOWS_BAR_MB=4096`, `VitoriaBR_CARD_WINDOWS_MB=0`, `VitoriaBR_TEXTURE_ROOM_PERCENT=70`, `VitoriaBR_TEXTURE_SOFT_MB=5120`, `VitoriaBR_SAMPLED_EVICT=1`, `VitoriaBR_LIBRARY_KEEP_MB=0`).
  - Escalonamento automático das threads de trabalho (`THIN`, `VIEW`, `UNDER`, `LAND`) conforme os núcleos lógicos da CPU do PC.
- **Suporte a Windows 10 (D3D12 Agility SDK)**:
  - O launcher detecta Windows 10, baixa automaticamente o **DirectX 12 Agility SDK** oficial da Microsoft (NuGet) e instala a `D3D12Core.dll` com verificação de integridade, corrigindo falhas no preparo de shaders e evitando conflito com DLLs de debug (`d3d12SDKLayers.dll`) que impediam o jogo de iniciar.
- **Ícones nativos de Teclado e Mouse**:
  - Ao selecionar **Teclado e Mouse** nos controles (no launcher ou no menu F1), a interface do jogo passa a exibir ícones vetoriais de teclado e mouse (botões esquerdo/direito/meio, scroll, WASD, Shift, Ctrl, Alt, Espaço, Tab, Esc e demais teclas) no lugar dos botões de controle.

## O que ainda falta corrigir (problemas conhecidos)

- **Queda severa de FPS à noite (6–12 FPS)**: corrigir/otimizar o gargalo nos dois compute shaders de atlas de iluminação de partículas que consomem ~51,5 ms/quadro na NVIDIA (prioridade máxima da próxima atualização).
- **Quedas pontuais em streaming pesado de dia**: elevar o `p95` (atualmente ~26 FPS, com mínimas pontuais de ~19 FPS durante carregamento rápido de área) para manter 30 FPS travados sem depender de Frame Generation.
- **Pressão de RAM em PCs de 32 GB e reenvio de texturas indexadas**: alguns slots de textura ainda são reenviados com frequência sem notificação de escrita e a RAM livre pode cair abaixo de 3 GB em sessões mais longas.
- **Corrida rara na inicialização**: ocasionalmente o jogo pode fechar durante o carregamento inicial ao entrar no mundo; abrir novamente resolve.

## Compilar

Com o Rust do `rust-toolchain.toml` e o Visual Studio Build Tools (MSVC):

```
cargo build --release -p VitoriaBR -p VitoriaBR
```

Saem `target/release/VitoriaBR.exe` (o motor) e `target/release/VitoriaBR.exe` (o launcher).

## Editar o motor (código aberto)

O código inteiro do motor e do launcher está aqui, sob a GPL. Cada Release traz o da versão dela: o **Source code** da
página da Release, montado pela tag, é o mesmo dos exes do zip. O launcher abre esse código em **ATUALIZAÇÕES →
CÓDIGO ABERTO**. Onde fica cada parte:

- `apps/VitoriaBR`: o motor (`VitoriaBR.exe`), com a linha de comando, o `play` e o `preload`;
- `crates/VitoriaBR-gpu`: os comandos e a memória da GPU do console traduzidos para o D3D12 do PC, o menu F1 e o painel F3;
- `crates/VitoriaBR-shader`: a tradução dos shaders do console;
- `crates/VitoriaBR-loader`, `VitoriaBR-hle`, `VitoriaBR-pe`: rodar o executável do jogo e a API do sistema que ele chama;
- `crates/VitoriaBR-game`, `VitoriaBR-formats`, `VitoriaBR-pipeline`, `VitoriaBR-core`: o que é específico do jogo, formatos,
  conversões em cache e a base comum;
- `apps/VitoriaBR`: o launcher.

Para testar o seu motor, compile (`cargo build --release -p VitoriaBR`) e, no launcher, vá em **INSTALAÇÃO → MOTOR →
ESCOLHER PASTA** e aponte para a pasta do seu `VitoriaBR.exe` (por exemplo `target\release`). Para voltar ao motor que veio
no zip, escolha a pasta do launcher.

Os shaders preparados valem enquanto o **tradutor** não muda. O cache do motor é amarrado a um hash, e não ao exe.
Esse hash é feito das fontes de `crates/VitoriaBR-shader`, do `Cargo.lock` e do `rust-toolchain.toml`
(`crates/VitoriaBR-gpu/build.rs`). Mexer no resto do motor não pede preparo novo; mudar dependências pede.

Para contribuir, faça um fork e mande um pull request para a branch `VitoriaBR-nvidia`. As atualizações automáticas
saem das Releases deste repositório e são assinadas pela chave de quem publica. Um fork que quiser as próprias
atualizações gera o par com `VitoriaBR.exe --gerar-chave <pasta>` e troca `REPO` e `CHAVE_PUBLICA` em
`apps/VitoriaBR/src/atualizar.rs`.

## Usar

1. Numa pasta qualquer (pode ser a do jogo), ponha o `VitoriaBR.exe` e, dentro dela, o `VitoriaBR.exe` em `engine\`.
2. Abra o **VItoriaBR** e vá em **INSTALAÇÃO**:
   - **ESCOLHER PASTA**: a pasta do seu jogo (a que tem `game_scarlett_master.exe`). Se o launcher estiver dentro dela,
     ele acha sozinho;
   - **BAIXAR DA NVIDIA**: ~35 MB do repositório oficial (só os arquivos usados), conferidos pela assinatura;
   - **PREPARAR SHADERS**: traduz os shaders antes de jogar (alguns minutos, uma vez por versão), com a porcentagem e o
     tempo que falta.
3. **INÍCIO** → **JOGAR**. Com o jogo aberto, o launcher fecha sozinho (fica aberto se o jogo cair logo ao abrir, para
   mostrar o erro, ou se houver um download ou preparo em andamento).

- **No jogo**: **F1** abre as mesmas configurações do launcher, em abas (**Tab** ou **PageUp/PageDown** trocam de aba;
  no controle, **Cima** na primeira linha leva à barra de abas). Cada mudança é gravada na hora. As que só valem ao
  reiniciar aparecem como **AO REINICIAR**; ao fechar o menu (ou em **SISTEMA → SALVAR**), ele pergunta se reinicia
  agora, e o jogo reabre pelo launcher. **F3** mostra o painel de números.
- **No launcher**: mouse, teclado (setas, Enter, Esc) ou controle de Xbox (direcional, A, B, LB/RB).
- **Arquivos**: tudo fica na pasta do launcher, que é portátil (mover ou copiar a pasta leva tudo junto):
  - configuração da instalação: `VitoriaBR.toml`, ao lado do exe (o que está dentro da pasta é guardado relativo
    a ela);
  - motor: `engine\VitoriaBR.exe`;
  - saves e logs: `VitoriaBR\dados\` (um log por partida e por preparo, em `VitoriaBR\dados\logs\`);
  - cache de shaders: `VitoriaBR\cache\`;
  - arquivos da NVIDIA: `VitoriaBR\nvidia\`;
  - configurações (as mesmas do F1): `VitoriaBR\config\VitoriaBR.txt`.

  Na **INSTALAÇÃO** cada uma pode ir para outra pasta (**ESCOLHER**). **TRAZER TUDO PARA A PASTA DO LAUNCHER** move
  para cá o que estiver fora, com os shaders preparados e os saves. Quem vem da v0.2.2 ou anterior continua com as pastas
  que já usava.

## Atualizações

Pelas [Releases](https://github.com/Rafa23xz/VitoriaBR/releases) deste repositório no GitHub: o launcher confere a versão nova, baixa o pacote e só
instala se a assinatura do pacote bater com a chave pública embutida nele. O launcher novo entra no lugar do exe e o
motor no lugar do que o launcher usa. Os shaders preparados continuam valendo: o preparo é amarrado ao build do motor
(a data de compilação gravada no exe), não à data do arquivo, e um motor igual nem é regravado.

Da v0.2.4 para a v0.3.0 o motor passou para o VitoriaBR-NVIDIA v2026.11.29.05 e o tradutor de shaders mudou: é preciso
preparar os shaders de novo uma vez. O launcher e o F1 perguntam. Quem já usa a **v0.3.x** ou **v0.2.x** atualiza direto
pelo botão **ATUALIZAR** (sem precisar baixar manualmente).

## Créditos

Este fork é feito do trabalho de muita gente; o histórico do Git está inteiro.

- **[VitoriaBR-NVIDIA](https://github.com/trustno1-coder/VitoriaBR-NVIDIA)**, de trustno1-coder: a base deste fork, com o
  DLSS, a geração de quadros, o menu F1, o painel F3 e tudo o que o README dele conta
  ([docs/README-VitoriaBR-NVIDIA.md](docs/README-VitoriaBR-NVIDIA.md)). Por ele vêm:
  - **[foxhound](https://github.com/readmet3xt-lab/foxhound)**, de readmet3xt-lab: a base do VitoriaBR-NVIDIA desde
    2026-11-26 ([docs/README-foxhound.md](docs/README-foxhound.md));
  - **[VitoriaBR](https://github.com/Marvisak/VitoriaBR)**, de Marvisak e contribuidores: o carregador, os serviços do
    runtime, o back end Direct3D 12 e o recompilador de shaders;
  - **[fxceless/VitoriaBR-fork](https://github.com/fxceless/VitoriaBR-fork)**
    ([docs/README-fxceless.md](docs/README-fxceless.md)),
    **[avatarmanz/VitoriaBR-7900XTX](https://github.com/avatarmanz/VitoriaBR-7900XTX)**,
    **[codec-d/cool_fox](https://github.com/codec-d/cool_fox)**, **[DexNom/VitoriaBR](https://github.com/DexNom/VitoriaBR)**,
    **[Belobug/VitoriaBR-Belobug-AMD](https://github.com/Belobug/VitoriaBR-Belobug-AMD)** e os outros que o README do
    foxhound cita;
  - Leonida, Kelvaroq, Neptune e o [XCL](https://github.com/ivall/xcl), de ivall: projetos que o VitoriaBR-NVIDIA
    comparou e dos quais trouxe o que aprendeu. O carregador traz código portado do XCL (ver Licença);
  - quem mandou pull requests ao VitoriaBR-NVIDIA: esse trabalho está no histórico.
- **[sixmoon](https://github.com/srmooon/sixmoon)**, de srmoon (GPL-3.0-or-later): o desenho do menu F1 com as fontes
  do Windows sobre a imagem (`crates/VitoriaBR-gpu/src/host/ui.rs`, trazido com o crédito no cabeçalho) e a ideia de
  perguntar pelo reinício e pelo preparo. O visual e as abas do nosso F1 são próprios.
- **VitoriaBR Brasil / VitoriaBR**: a base do launcher, o pacote da thread de envio e o menu F1 em português.
- O NVIDIA Streamline, o DLSS e o Reflex são da NVIDIA, sob as licenças dela, e são baixados direto do repositório
  oficial.
- Boa parte do código, aqui e no VitoriaBR-NVIDIA, foi escrita com [Claude Code](https://claude.com/claude-code).

## Licença

GPL-3.0-or-later ([LICENSE](LICENSE)), como o VitoriaBR, o foxhound e o VitoriaBR-NVIDIA. O único arquivo fora dessa
licença está indicado em [docs/asset-policy.md](docs/asset-policy.md). O carregador traz código portado do
[XCL](https://github.com/ivall/xcl) (GPL-2.0-only), declarado no cabeçalho de
`crates/VitoriaBR-loader/src/console_insn.rs` e `console_insn_decode.rs`.

O VItoriaBR não é afiliado à Rockstar Games, à Take-Two, à Microsoft nem à NVIDIA. Todas as marcas pertencem aos
seus donos.
