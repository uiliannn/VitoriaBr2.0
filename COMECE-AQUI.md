# VItoriaBR 2.0 — comece por aqui

Esta pasta é o snapshot do projeto com o port do VitoriaBR e a identidade VItoriaBR.

## Leia primeiro
1. `PROMPT-PROJETO-VITORIABR-2.0.md` — prompt completo para outra conversa.
2. `ESTADO-ATUAL.md` — commits, verificações e pendências.
3. `README.md` — documentação do projeto.

## Estrutura
```text
VitoriaBR.exe    launcher VItoriaBR (testado)
engine/VitoriaBR.exe    motor (testado)
apps/VitoriaBR/        código do launcher
apps/VitoriaBR/         código do motor (play/run/preload)
crates/VitoriaBR-gpu/   D3D12, menu F1, painel, shaders de GPU
crates/VitoriaBR-shader/ tradutor DXIL
crates/VitoriaBR-hle/   camada de sistema do console
crates/VitoriaBR-loader/
crates/VitoriaBR-game/  prompts/ícones
nvidia-sdk/           Streamline (DLSS/FG)
patches/              os dois commits em formato patch
capturas/             prints do menu F1 e do launcher
```

O launcher já abre nesta pasta e reconhece o motor em `engine\VitoriaBR.exe`; falta apenas escolher a pasta do jogo
em **INSTALAÇÃO**.

## Build
```powershell
call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
$env:CARGO_TARGET_DIR='G:\VitoriaBR-work\vitoriabr2.0-target'
cd 'G:\VitoriaBR-work\vitoriabr2.0'
cargo build --release --target x86_64-pc-windows-msvc -p VitoriaBR
cargo build --release --target x86_64-pc-windows-msvc -p VitoriaBR
```

## Rodar
```powershell
$env:VitoriaBR_STREAMLINE_DIR='G:\VitoriaBR-work\vitoriabr2.0\nvidia-sdk\Streamline\bin\x64'
& 'G:\VitoriaBR-work\vitoriabr2.0-target\x86_64-pc-windows-msvc\release\VitoriaBR.exe' play `
  'G:\GTA-VI\GAME\game_scarlett_master.exe' --res 1080to1440 --dlss quality --fg-type auto --fps 1000
```

## Atalhos no jogo
- **F1**: menu VItoriaBR.
- **F2**: painel técnico/advisor sob demanda.
- **F3**: HUD.

## Observações
- O save fica em `%LOCALAPPDATA%\VitoriaBR\data\7952987A\saves`.
- O launcher procura o motor em `engine\VitoriaBR.exe`.
- O aviso automático de “shaders compilando” foi desligado; use o preload se quiser evitar stutter.
- O VitoriaBR original não foi alterado.
