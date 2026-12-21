# nvim-config

Configuração mínima do Neovim para revisar alterações de agentes, navegar e buscar arquivos.

- Tema: [solarized-osaka](https://github.com/craftzdog/solarized-osaka.nvim)
- Sintaxe: highlighting nativo do Vim (Java, Go e outras), sem Treesitter
- Busca e árvore de arquivos: [snacks.nvim](https://github.com/folke/snacks.nvim) (usa `rg` e `fd`)
- Diffs: [diffview.nvim](https://github.com/sindrets/diffview.nvim) e [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim)
- LSP nativo do Neovim (sem plugins) para Go (`gopls`) e Java (`jdtls`), só navegação: sem autocomplete nem formatação
- Arquivos alterados fora do Neovim (por agentes) são recarregados sozinhos

## Estrutura

```
init.lua                  carrega os módulos de lua/config
lua/config/options.lua    opções do editor e leader
lua/config/lazy.lua       bootstrap do lazy.nvim, importa lua/plugins
lua/config/keymaps.lua    atalhos gerais (salvar, buffers, abas, wrap)
lua/config/autocmds.lua   autocomandos (tab em Go, recarregar arquivos)
lua/config/lsp.lua        liga gopls e jdtls e os atalhos de navegação
lsp/*.lua                 configuração de cada servidor LSP
lua/plugins/*.lua         um arquivo por grupo de plugins
```

Para adicionar um plugin, crie um arquivo em `lua/plugins/` que retorne a spec do lazy.nvim.

## Instalação

```sh
brew install neovim ripgrep fd jdtls openjdk@25
go install golang.org/x/tools/gopls@latest
ln -s /Users/furqas/projects/professional/nvim-config ~/.config/nvim
nvim
```

Os plugins e o `lazy-lock.json` ficam em `~/.local/share/nvim` de cada usuário, então a mesma pasta serve para mais de um usuário do Mac.

## Atalhos

`<leader>` é a barra de espaço.

| Atalho | Ação |
|---|---|
| `<leader><space>` ou `<leader>ff` | Buscar arquivo / classe pelo nome |
| `<leader>/` | Buscar texto no projeto |
| `<leader>fw` | Buscar a palavra sob o cursor |
| `<leader>fb` | Arquivos abertos |
| `<leader>fr` | Arquivos recentes |
| `<leader>e` | Árvore de arquivos à esquerda |
| `<leader>gs` | Lista de arquivos alterados no git |
| `<leader>gd` | Revisar todas as alterações (diffview) |
| `<leader>gD` | Revisar o último commit |
| `<leader>gh` | Histórico do arquivo atual |
| `<leader>gq` | Fechar a revisão |
| `<leader>gm` | Escolher uma branch e revisar tudo o que mudou desde ela |
| `gd` | Ir para a definição |
| `gr` | Quem usa (referências) |
| `gI` / `gy` | Implementações / definição do tipo |
| `K` | Documentação sob o cursor |
| `<leader>ss` / `<leader>sS` | Símbolos do arquivo / classes e métodos do projeto |
| `<leader>cd` | Ver o erro da linha |
| `Ctrl+o` / `Ctrl+i` | Voltar / avançar depois de pular para uma definição |
| `]c` / `[c` | Próxima / anterior alteração no arquivo |
| `<leader>gp` | Ver a alteração sob o cursor |
| `<leader>gr` | Desfazer a alteração sob o cursor |
| `<leader>gb` | Blame da linha |
| `<leader>w` / `<leader>q` | Salvar / fechar |
| `Shift+l` / `Shift+h` | Próximo / anterior arquivo aberto |
| `<leader>bd` / `<leader>bo` | Fechar o arquivo atual / os outros |
| `zl` / `zh` (ou `zL` / `zH`) | Rolar para a direita / esquerda (meia tela) |
| `<leader>uw` | Quebrar linhas longas (liga/desliga) |
| `]t` / `[t` | Próxima / anterior aba |
| `<leader>tn` / `<leader>tc` / `<leader>to` | Nova aba / fechar aba / fechar as outras |

Dentro do diffview: `Tab` / `Shift+Tab` passam de arquivo, `-` adiciona ou tira do stage, `<leader>e` alterna o painel de arquivos.
