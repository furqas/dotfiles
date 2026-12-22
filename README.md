# dotfiles

- `nvim/`: configuração do Neovim (detalhes em `nvim/README.md`)
- `ghostty/`: configuração e temas do Ghostty
- `claude/`: statusline e tema Solarized Osaka do Claude Code

## Instalação

```
git clone git@github.com:furqas/dotfiles.git ~/projects/personal/dotfiles
~/projects/personal/dotfiles/install.sh
```

O `install.sh` cria links em `~/.config/nvim` e `~/.config/ghostty` apontando para este repositório. O que já existir no lugar vira um backup `.bak-<data>`. No macOS, o config em `~/Library/Application Support/com.mitchellh.ghostty/` também vai para backup, para o Ghostty ler só o daqui.

No Claude Code, os links ficam em `~/.claude/statusline.sh` e `~/.claude/themes/solarized-osaka.json`, e o `settings.json` recebe só as chaves `statusLine` e `theme`. O resto dele não muda. Precisa do `jq` instalado (o statusline também usa).
