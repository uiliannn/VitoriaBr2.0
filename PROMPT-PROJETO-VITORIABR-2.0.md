# PROMPT — PROJETO VITORIABR 2.0

## Objetivo
Continuar o desenvolvimento do VItoriaBR 2.0: a camada Xbox→PC do VitoriaBR no Windows, agora baseada no
VitoriaBR v1.0.0, com o menu F1 e o launcher com identidade VItoriaBR.

Idioma de trabalho: **PT-BR**.
Não reescrever em C++. O projeto é Rust + D3D12/DXIL.

## Onde está o código
Snapshot pronto para outra conversa:

```text
G:\VitoriaBR-work\vitoriabr2.0
```

É uma cópia do código com as mudanças mais recentes, sem `target` e sem `.git`.
O repositório original, com histórico Git, fica em:

```text
G:\VitoriaBR-work\vitoriabr-nvidia-64
branch: VitoriaBR-port
```

O VitoriaBR original (referência, NÃO alterar):

```text
G:\VitoriaBR-work\VitoriaBR
```

## Hardware / ambiente de teste
```text
GPU:      NVIDIA GeForce RTX 5060 Ti 16 GB
CPU:      AMD Ryzen 7 5700X (8 núcleos / 16 threads)
RAM:      32 GB
Windows:  Windows 11
Jogo:     G:\GTA-VI\GAME\game_scarlett_master.exe
Save:     C:\Users\Uilian\AppData\Local\VitoriaBR\data\7952987A\saves
Logs:     C:\Users\Uilian\AppData\Local\VitoriaBR\logs
```

## O que é esta versão
- Base: **VitoriaBR v1.0.0** (`0e1d6f3d`), fork do VitoriaBR-NVIDIA.
- O VitoriaBR tem **1.810 commits** e **368 arquivos** de diferença sobre a base `64d4931b`.
- Inclui: launcher nativo, menu F1 em português, otimizações de submissão/guardas/memória, tradutor de shader,
  suporte a Windows 10 via D3D12 Agility SDK, ícones de teclado/mouse, DLSS/FG.
- O VItoriaBR adiciona por cima:
  - identidade visual do menu F1 (GTA VI / Vice City);
  - identidade do launcher e README;
  - advisor automático de primeiro start desligado.

## Commits do VItoriaBR (no repo original)
```text
37977fc9  Launcher e README: identidade visual VItoriaBR
7bf8185a  Menu F1: identidade visual VItoriaBR (GTA VI / Vice City), rotulos PT-BR e advisor automatico desligado
0e1d6f3d  VitoriaBR v1.0.0
```

## O que mudou no menu F1
Arquivos:

```text
crates/VitoriaBR-gpu/src/host/menu.rs
crates/VitoriaBR-gpu/src/host/ui.rs
crates/VitoriaBR-gpu/src/host/panel.rs
```

- Paleta GTA VI / Vice City: roxo-ameixa, ciano neon, magenta, dourado.
- Moldura Art Déco, emblema VI, cabeçalho **VITORIABR / CONFIGURAÇÕES**.
- Abas: **GRÁFICOS / TELA / CONTROLES / AVANÇADO / SISTEMA**.
- Rótulos em PT-BR: SUPER RESOLUÇÃO DLSS, ILUMINAÇÃO INDIRETA, PERFIL DO CONSOLE, RESOLUÇÃO DO SERIES X/S,
  PAINEL TÉCNICO (F3), MONITOR DE GARGALO (F2), MODO DE CONTROLE, CONFIGURAR TECLAS, REPASSE DE SUBMISSÃO.
- Todas as chaves `VitoriaBR_MENU_*`, valores e bindings foram mantidos.
- `host/ui.rs`: `Canvas::vline`, `Canvas::vgradient`, Segoe UI Light no `Face::Light`.
- `host/panel.rs`: `first_start_of_build()` só mostra o advisor se `VitoriaBR_ADVISOR_FIRST=1`; F2 continua
  abrindo o painel sob demanda.

## O que mudou no launcher/README
Arquivos:

```text
apps/VitoriaBR/src/ui/telas.rs
apps/VitoriaBR/src/main.rs
apps/VitoriaBR/src/ui/mod.rs
apps/VitoriaBR/src/icone.rs
apps/VitoriaBR/build.rs
apps/VitoriaBR/Cargo.toml
README.md
```

- Janela e logo: **VItoriaBR**; badge **VI**; subtítulo **NVIDIA · VitoriaBR BRASIL**.
- Mensagens, atalhos e descrição do produto com a marca VItoriaBR.
- README com o novo nome, créditos à base VitoriaBR e links.
- O binário continua se chamando `VitoriaBR.exe` de propósito, para não quebrar o updater/assinatura.
- Configuração e pastas internas (`VitoriaBR.toml`, `VitoriaBR\...`) foram mantidas por compatibilidade.

## Build
Use MSVC (Visual Studio 2022):

```powershell
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
$env:CARGO_TARGET_DIR='G:\VitoriaBR-work\vitoriabr2.0-target'
cd 'G:\VitoriaBR-work\vitoriabr2.0'
cargo build --release --target x86_64-pc-windows-msvc -p VitoriaBR
cargo build --release --target x86_64-pc-windows-msvc -p VitoriaBR
```

Binários:

```text
G:\VitoriaBR-work\vitoriabr2.0-target\x86_64-pc-windows-msvc\release\VitoriaBR.exe
G:\VitoriaBR-work\vitoriabr2.0-target\x86_64-pc-windows-msvc\release\VitoriaBR.exe
```

O launcher espera o motor em `engine\VitoriaBR.exe` ao lado dele.

## Rodar
```powershell
$env:VitoriaBR_STREAMLINE_DIR='G:\VitoriaBR-work\vitoriabr2.0\nvidia-sdk\Streamline\bin\x64'
cd 'G:\VitoriaBR-work\vitoriabr2.0'
& 'G:\VitoriaBR-work\vitoriabr2.0-target\x86_64-pc-windows-msvc\release\VitoriaBR.exe' play `
  'G:\GTA-VI\GAME\game_scarlett_master.exe' --res 1080to1440 --dlss quality --fg-type auto --fps 1000
```

Depois, no jogo:
- **F1**: menu VItoriaBR em português;
- **F2**: painel técnico/advisor sob demanda;
- **F3**: HUD.

## Save e cache
- Save: `%LOCALAPPDATA%\VitoriaBR\data\7952987A\saves` (backup em `saves.bak-*`).
- Config F1: `%LOCALAPPDATA%\VitoriaBR\VitoriaBR-settings.txt` quando roda o motor direto.
- Config do launcher: `VitoriaBR\config\VitoriaBR.txt` quando roda pelo launcher.
- Logs: `%LOCALAPPDATA%\VitoriaBR\logs`.

## Observações de comportamento
- O aviso “SHADERS STILL COMPILING” **não aparece mais automaticamente**; ele era o advisor de primeiro start.
- F2 ainda mostra o painel; F1 abre o menu novo.
- Shaders ainda compilam no primeiro start de um build novo; o preload elimina o stutter.
- HAGS (agendamento de GPU) está desligado nesta máquina; para Frame Generation, ligar e reiniciar.
- O VitoriaBR removeu Ultra Performance/360p: Series S usa 540/626/720.

## Estado do trabalho anterior
Antes do port, o checkout oficial tinha 24 arquivos não commitados (cache de tabelas de descritores, texback, UI).
Eles foram preservados em:

```text
G:\VitoriaBR-work\backup-oficial-pre-VitoriaBR-20261201-010551\
stash@{0} no repositório original
```

Não foram mergeados no VitoriaBR. Se algum for necessário, portar por conceito, não por merge cego.

## Regras
- Não alterar `G:\VitoriaBR-work\VitoriaBR`.
- Não alterar o checkout oficial fora do que for pedido; preferir o snapshot `vitoriabr2.0`.
- Manter todas as chaves `VitoriaBR_MENU_*`, valores e bindings.
- Manter o menu e o launcher em PT-BR.
- Não quebrar o updater/assinatura do launcher (nome do exe, `REPO`, `CHAVE_PUBLICA`).
- Medir antes/depois no mesmo save, mesma cena e mesmos draws; comparar p50/p95/p99.
- Fechar o jogo antes de compilar.
- Sem reescrita em C++.

## Próximos passos sugeridos
1. Testar todas as abas e os dois modais do F1 ao vivo.
2. Testar o launcher completo com `engine\VitoriaBR.exe`.
3. Empacotar uma distribuição portátil (launcher + engine + assets + runtime).
4. Medir FPS/frame time no save atual e comparar com o VitoriaBR puro.
5. Opcional: aplicar a identidade VItoriaBR também ao launcher WPF externo
   (`G:\VitoriaBR-work\desc-ab\launcher-next`) e ao servidor de licenças.

## Entregável esperado
- Código compilando em MSVC.
- Menu F1 e launcher com identidade VItoriaBR.
- Testes de menu e de valores passando.
- Relatório curto do que mudou, com caminhos e comandos.
