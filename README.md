# dotfiles

- `nvim/`: configuração do Neovim (detalhes em `nvim/README.md`)
- `ghostty/`: configuração e temas do Ghostty

## Instalação

```
git clone git@github.com:furqas/dotfiles.git ~/projects/personal/dotfiles
~/projects/personal/dotfiles/install.sh
```

O `install.sh` cria links em `~/.config/nvim` e `~/.config/ghostty` apontando para este repositório. O que já existir no lugar vira um backup `.bak-<data>`. No macOS, o config em `~/Library/Application Support/com.mitchellh.ghostty/` também vai para backup, para o Ghostty ler só o daqui.
