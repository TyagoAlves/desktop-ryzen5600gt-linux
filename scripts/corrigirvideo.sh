#!/usr/bin/env bash
set -e

echo "========================================"
echo "  Corrigir Video (GTX 660 / nouveau)"
echo "========================================"
echo "1) Instalar driver proprietario nvidia-driver-470 (Recomendado p/ cabo na GTX 660)"
echo "2) Desativar nouveau no boot (p/ usar cabo na placa-mae AMD Cezanne)"
echo "0) Cancelar"
echo ""
read -rp "Escolha uma opcao [1/2/0]: " OP

case "$OP" in
  1)
    echo ""
    echo "==> Atualizando repositorios e instalando nvidia-driver-470..."
    sudo apt update
    sudo apt install -y nvidia-driver-470
    echo ""
    echo "==> OK! Instalacao concluida."
    read -rp "Deseja reiniciar o PC agora? [s/N]: " REB
    if [[ "$REB" =~ ^[sS]$ ]]; then
      sudo reboot
    fi
    ;;
  2)
    echo ""
    echo "==> Desativando nouveau no boot..."
    printf "blacklist nouveau\noptions nouveau modeset=0\n" | sudo tee /etc/modprobe.d/blacklist-nouveau.conf > /dev/null
    sudo update-initramfs -u
    echo ""
    echo "==> OK! nouveau desativado."
    echo "    Agora desligue o PC, passe o cabo HDMI/DP para a saida da placa-mae (AMD) e ligue novamente."
    ;;
  0)
    echo "Cancelado."
    exit 0
    ;;
  *)
    echo "Opcao invalida."
    exit 1
    ;;
esac
