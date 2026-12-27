# Desktop Linux — Ryzen 5 5600GT + GTX 660 (MS-7C96)

## Hardware
- CPU/iGPU: AMD Ryzen 5 5600GT (Cezanne 1002:1638)
- GPU: NVIDIA GTX 660 (GK106 10de:11c0)
- Kernel: 7.0.0-56-generic

## Correcao de Video
- Erro: nouveau SCHED_ERROR 0a [CTXSW_TIMEOUT] derrubando o Xorg.
- Script: scripts/corrigirvideo.sh (opcao 1: nvidia-driver-470; opcao 2: blacklist nouveau + amdgpu).

## i3wm
- scripts/i3/tiling-menu.py: layouts 50/50, 70/30, 3 colunas, 2x2 e cheia.
- scripts/i3/window-controls.py: botoes —, □ (hover 450 ms abre tiling-menu), ×.
