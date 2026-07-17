#!/usr/bin/env bash
set -e

echo "🚀 Starting dotfiles bootstrap..."

# 1. Update apt and install base utilities
echo "📦 Installing base utilities via apt..."
sudo apt update
sudo apt install -y stow git curl build-essential fzf tmux tar

# 2. Install Starship prompt binary if missing
if ! command -v starship &> /dev/null; then
    echo "🚀 Installing Starship prompt binary..."
    curl -sS https://starship.rs/install.sh | sh -s -- -y
else
    echo "✅ Starship binary is already installed!"
fi

# 3. Install latest stable Neovim binary if missing or too old
if ! command -v nvim &> /dev/null; then
    echo "⚡ Downloading latest stable Neovim release from GitHub..."
    curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
    sudo rm -rf /opt/nvim
    sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
    rm nvim-linux-x86_64.tar.gz
    sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
    echo "✅ Neovim installed to /usr/local/bin/nvim!"
else
    echo "✅ Neovim binary is already installed!"
fi

# 4. Ensure ~/.config directory exists
mkdir -p ~/.config

# 5. Backup default .bashrc if present (Debian creates a default one)
if [ -f ~/.bashrc ] && [ ! -L ~/.bashrc ]; then
    echo "⚠️  Backing up default .bashrc to ~/.bashrc.bak..."
    mv ~/.bashrc ~/.bashrc.bak
fi

# 6. Run Stow for all packages
cd "$(dirname "$0")"
echo "🔗 Stowing dotfiles packages..."
stow bash nvim starship tmux

echo "🎉 All done! Dotfiles and development binaries successfully deployed."
echo "💡 Launch Neovim ('nvim') now to let Lazy.nvim & Mason automatically download your plugins and LSPs."
