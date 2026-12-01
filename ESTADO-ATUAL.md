# Estado atual — VItoriaBR 2.0

## Identidade
- Nome: **VItoriaBR**
- Base: **VitoriaBR v1.0.0** (`0e1d6f3d`)
- Linhagem: VitoriaBR → VitoriaBR-NVIDIA → VitoriaBR
- Idioma: PT-BR

## Commits do VItoriaBR
```text
37977fc9  Launcher e README: identidade visual VItoriaBR
7bf8185a  Menu F1: identidade visual VItoriaBR (GTA VI / Vice City), rotulos PT-BR e advisor automatico desligado
0e1d6f3d  VitoriaBR v1.0.0
```

Branch no repositório original: `VitoriaBR-port`.

## O que foi verificado
- Build MSVC do motor: **OK**.
- Build MSVC do launcher: **OK**.
- Menu F1 aberto ao vivo no jogo: **OK** (captura em `capturas/menu-f1.png`).
- Launcher aberto: **OK**, título da janela `VItoriaBR` (captura em `capturas/launcher.png`).
- Testes do menu: 15/15 (validação anterior).
- Testes de valores do `play`: 28/28 (validação anterior).

## Binários gerados
```text
G:\VitoriaBR-work\vitoriabr-VitoriaBR-target\x86_64-pc-windows-msvc\release\VitoriaBR.exe
G:\VitoriaBR-work\vitoriabr-VitoriaBR-target\x86_64-pc-windows-msvc\release\VitoriaBR.exe
```

## O que mudou nesta versão
### Menu F1
- Visual GTA VI / Vice City.
- Cabeçalho VITORIABR / CONFIGURAÇÕES.
- Emblema VI, moldura Art Déco, paleta roxo/ciano/magenta/dourado.
- Rótulos em PT-BR.
- Advisor automático de primeiro start desligado (`VitoriaBR_ADVISOR_FIRST=1` reativa).
- F2 continua abrindo o painel técnico sob demanda.

### Launcher
- Título e logo VItoriaBR.
- Badge VI.
- Mensagens e atalhos com a marca.
- README atualizado.
- Nome interno `VitoriaBR.exe` mantido para o updater/assinatura.

## O que NÃO mudou
- Chaves `VitoriaBR_MENU_*`.
- Valores do menu.
- Bindings.
- Save e localização de dados.
- Updater, repositório e chave pública.
- VitoriaBR original em `G:\VitoriaBR-work\VitoriaBR`.

## Pendências
- Testar todas as abas e os dois modais do F1 ao vivo.
- Testar o launcher completo com `engine\VitoriaBR.exe`.
- Empacotar distribuição portátil.
- Medir FPS/frame time no save atual.
- Opcional: aplicar identidade ao launcher WPF externo e ao servidor de licenças.

## Backup do trabalho anterior
```text
G:\VitoriaBR-work\backup-oficial-pre-VitoriaBR-20261201-010551\
stash@{0} (repositório original)
```
