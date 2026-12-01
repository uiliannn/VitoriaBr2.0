VItoriaBR
Camada de tradução Xbox→PC do VIctory no Windows, com foco em desempenho, menu em português e instalação simples.

Versão atual: VItoriaBR 2.0.
Licença: GPL-3.0-or-later.
Não inclui arquivos do jogo. Você precisa da sua própria cópia.

O que é
O VItoriaBR traduz o jogo do console Xbox Series X|S para Direct3D 12 no PC:

carrega o executável do jogo;
traduz shaders DXIL;
implementa os serviços de sistema do console;
traduz comandos de GPU, memória, texturas e fila de comandos;
adiciona DLSS, Frame Generation, menu F1, painel F2 e launcher.
Não é um emulador de console. É uma camada de compatibilidade que roda o executável do jogo no Windows.

Destaques
Launcher VItoriaBR: escolhe a pasta do jogo, baixa o DLSS/FG oficial da NVIDIA, prepara shaders e abre o jogo.
Menu F1 em português: abas Gráficos, Tela, Controles, Avançado e Sistema, com descrição de cada opção.
Identidade visual GTA VI / Vice City: moldura Art Déco, emblema VI, paleta roxo/ciano/magenta/dourado.
Desempenho: otimizações de thread de envio, write watch em lote, memória/texturas e fila de comandos.
Teclado e mouse: ícones nativos de teclas e botões no lugar dos botões de controle.
Windows 10: instala automaticamente o Direct3D 12 Agility SDK oficial da Microsoft quando necessário.
DLSS: Qualidade, Equilibrado, Desempenho e DLAA.
Frame Generation: 2x em RTX 40; acima de 2x em RTX 50.
Preload: prepara shaders e pipelines antes de jogar, reduzindo stutter.
Requisitos
Windows 10 64 bits (1909+) ou Windows 11.
GPU NVIDIA RTX com Direct3D 12, shader model 6.6 e mesh shaders.
CPU com AVX2.
16 GB de RAM no mínimo; 32 GB recomendado.
SSD para o jogo e para o cache.
Sua própria cópia do jogo (Xbox Series, versão 1.0.2.1).
Para compilar: Rust (toolchain fixa no repositório), Visual Studio 2022 com ferramentas C++ e Windows SDK.
Início rápido (launcher)
Mantenha esta estrutura:

VItoriaBR\
 <launcher>.exe
 engine\
 victory.exe
Abra o launcher.
Em INSTALAÇÃO, escolha a pasta do jogo.
Baixe os arquivos da NVIDIA.
Prepare os shaders.
Vá em INÍCIO → JOGAR.
O launcher fecha sozinho quando o jogo abre. Se o jogo cair logo no início, ele permanece aberto para mostrar o erro.

Build manual
powershell

call "C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars64.bat"
cd '<pasta do projeto>'

cargo build --release
Saem o motor e o launcher em:

target\release\victory.exe
target\release\<launcher>.exe
Para rodar direto, sem launcher:

powershell

$env:VICTORY_STREAMLINE_DIR='...\nvidia-sdk\Streamline\bin\x64'
.\target\release\victory.exe play 'C:\Jogo\game_scarlett_master.exe' `
 --res 1080to1440 --dlss quality --fg-type auto --fps 1000
Controles
Tecla	Ação
F1	abre/fecha o menu de configurações
F2	abre/fecha o painel técnico
F3	HUD compacto
Tab	troca de aba no F1
↑ ↓	navega
← →	muda o valor
Enter	confirma
Esc	fecha
Problemas conhecidos
Árvores, placas e objetos distantes podem cintilar.
Iluminação pode ficar clara ou escura demais em interiores até o jogo se estabilizar.
Texturas recém-chegadas à tela podem aparecer atrasadas durante streaming.
O primeiro start de um build novo engasga enquanto o driver compila pipelines; use o preload.
Gravar um frame no mundo pode acionar o watchdog do jogo.
Créditos
VIctory, de Marvisak e contribuidores: loader, runtime, D3D12 e shader recompiler.
VIctory-NVIDIA: a linhagem afinada para NVIDIA.
sixmoon: desenho do menu F1 com as fontes do Windows.
Contribuidores de forks públicos citados no histórico e na documentação.
NVIDIA Streamline, DLSS e Reflex são da NVIDIA, sob as licenças dela.
Licença
GPL-3.0-or-later. Veja LICENSE.

O único arquivo fora dessa licença está indicado em docs/asset-policy.md. O carregador traz código portado do XCL (GPL-2.0-only), declarado nos cabeçalhos.

Aviso legal
O VItoriaBR não é afiliado à Rockstar Games, à Take-Two, à Microsoft nem à NVIDIA. Todas as marcas pertencem aos seus donos. Nenhum arquivo do jogo é distribuído.