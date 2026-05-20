# Superfile Windows Configuration - CLIDOCS Theme

Este projeto contém arquivos de configuração personalizados para o **Superfile** (terminal file manager) com um tema baseado nas cores do programa **CLIDOCS**. O tema segue o esquema de cores do GitHub Dark, proporcionando uma aparência consistente e moderna.

## 📋 Sobre o Superfile

O Superfile é um gerenciador de arquivos terminal moderno e elegante com múltiplos painéis, suporte a temas, keybindings estilo Vim, visualizador de clipboard e lista de processos. Disponível para Linux, macOS e Windows.

## 🎨 Tema CLIDOCS

Este tema foi criado para combinar com o esquema de cores do programa CLIDOCS, que utiliza o tema GitHub Dark. As cores foram cuidadosamente mapeadas para proporcionar uma experiência visual consistente entre os dois programas.

### 🎯 Características do Tema

- **Esquema de cores**: GitHub Dark
- **Fundo**: Cinza muito escuro para reduzir fadiga visual
- **Texto**: Alto contraste para melhor legibilidade
- **Destaques**: Cores vibrantes para elementos importantes
- **Indicadores**: Cores intuitivas para diferentes estados (sucesso, erro, aviso)

## 📁 Arquivos do Projeto

```
spf-config/
├── README.md                    # Esta documentação
├── clidocs-theme.toml           # Arquivo de tema personalizado
└── superfile-config.toml        # Arquivo de configuração principal
```

## 🚀 Instalação no Windows

### Pré-requisitos

1. **Superfile instalado**: Se você ainda não tem o Superfile instalado, siga as instruções oficiais em [superfile.dev](https://superfile.dev/getting-started/installation/)

2. **Verificar instalação**: Execute o comando para confirmar que está instalado:
   ```bash
   spf --version
   ```

### Passo 1: Localizar Diretório de Configuração

No Windows, os arquivos de configuração do Superfile ficam em:
```
%LOCALAPPDATA%\superfile\
```

Para encontrar o caminho exato no seu sistema, execute:
```bash
spf path-list
```

Isso mostrará algo como:
```
[Configuration file path]     C:\Users\SEU_USUARIO\AppData\Local\superfile\config.toml
[Hotkeys file path]           C:\Users\SEU_USUARIO\AppData\Local\superfile\hotkeys.toml
[Log file path]               C:\Users\SEU_USUARIO\AppData\Local\superfile\superfile.log
[Configuration directory]    C:\Users\SEU_USUARIO\AppData\Local\superfile
[Theme directory]             C:\Users\SEU_USUARIO\AppData\Local\superfile\theme
```

### Passo 2: Fazer Backup da Configuração Atual

Antes de instalar, é recomendável fazer backup da sua configuração atual:

```bash
copy %LOCALAPPDATA%\superfile\config.toml %LOCALAPPDATA%\superfile\config.toml.backup
```

### Passo 3: Instalar o Tema

Copie o arquivo `clidocs-theme.toml` para o diretório de temas:

```bash
copy clidocs-theme.toml %LOCALAPPDATA%\superfile\theme\clidocs-theme.toml
```

### Passo 4: Instalar a Configuração

Copie o arquivo `superfile-config.toml` para o diretório de configuração:

```bash
copy superfile-config.toml %LOCALAPPDATA%\superfile\config.toml
```

### Passo 5: Verificar Instalação

Execute o Superfile para verificar se o tema foi carregado corretamente:

```bash
spf
```

Para testar as cores, pressione `?` para abrir o menu de ajuda. Você deve ver as cores do tema CLIDOCS aplicadas.

## 🎨 Detalhes das Cores Definidas

### Cores Base (do CLIDOCS styles.go)

| Nome da Cor | Hex Code | Uso no CLIDOCS | Mapeamento Superfile |
|-------------|----------|----------------|---------------------|
| Background Principal | `#0d1117` | Fundo principal | `full_screen_bg`, `file_panel_bg`, `modal_bg` |
| Foreground Principal | `#c9d1d9` | Texto principal | `full_screen_fg`, `file_panel_fg`, `modal_fg` |
| Foreground Muted | `#6e7681` | Texto secundário | `sidebar_divider` |
| Accent Color | `#e6edf3` | Cor de destaque | `file_panel_item_selected_fg`, `sidebar_item_selected_fg` |
| Accent Blue | `#58a6ff` | Azul para destaques | `file_panel_border_active`, `file_panel_top_path`, `help_menu_hotkey` |
| Border Color | `#30363d` | Bordas | `file_panel_border`, `footer_border` |
| Orange | `#e8912d` | Indicadores/setas | `sidebar_border_active`, `help_menu_title` |
| Green | `#3fb950` | Sucesso/confirmação | `file_panel_top_directory_icon`, `footer_border_active`, `modal_confirm_bg`, `correct` |
| Error | `#ff7b72` | Erros | `modal_cancel_bg`, `error`, `cancel` |

### Mapeamento Completo de Cores

#### Full Screen (Tela Cheia)
```toml
full_screen_fg = "#c9d1d9"  # Texto principal
full_screen_bg = "#0d1117"  # Fundo escuro
```

#### File Panel (Painel de Arquivos)
```toml
file_panel_fg = "#c9d1d9"              # Texto dos itens
file_panel_bg = "#0d1117"              # Fundo do painel
file_panel_border = "#30363d"           # Cor da borda
file_panel_border_active = "#58a6ff"   # Borda quando ativo
file_panel_top_directory_icon = "#3fb950"  # Ícone do diretório
file_panel_top_path = "#58a6ff"        # Caminho do diretório
file_panel_item_selected_fg = "#e6edf3" # Item selecionado (texto)
file_panel_item_selected_bg = "#0d1117" # Item selecionado (fundo)
```

#### Footer (Rodapé)
```toml
footer_fg = "#c9d1d9"           # Texto do rodapé
footer_bg = "#0d1117"           # Fundo do rodapé
footer_border = "#30363d"       # Borda do rodapé
footer_border_active = "#3fb950"  # Borda quando ativo
```

#### Sidebar (Barra Lateral)
```toml
sidebar_fg = "#c9d1d9"              # Texto da sidebar
sidebar_bg = "#0d1117"              # Fundo da sidebar
sidebar_title = "#58a6ff"           # Título da sidebar
sidebar_border = "#0d1117"          # Borda da sidebar
sidebar_border_active = "#e8912d"   # Borda quando ativo
sidebar_item_selected_fg = "#e6edf3"  # Item selecionado (texto)
sidebar_item_selected_bg = "#0d1117"  # Item selecionado (fundo)
sidebar_divider = "#6e7681"         # Divisor
```

#### Modals (Janelas Modais)
```toml
modal_fg = "#c9d1d9"              # Texto do modal
modal_bg = "#0d1117"              # Fundo do modal
modal_border_active = "#58a6ff"   # Borda quando ativo
modal_cancel_fg = "#0d1117"       # Texto do botão cancelar
modal_cancel_bg = "#ff7b72"       # Fundo do botão cancelar
modal_confirm_fg = "#0d1117"     # Texto do botão confirmar
modal_confirm_bg = "#3fb950"      # Fundo do botão confirmar
```

#### Help Menu (Menu de Ajuda)
```toml
help_menu_hotkey = "#58a6ff"  # Atalhos
help_menu_title = "#e8912d"    # Título
```

#### Special (Especiais)
```toml
cursor = "#e6edf3"     # Cursor
correct = "#3fb950"     # Correto/sucesso
error = "#ff7b72"       # Erro
hint = "#58a6ff"        # Dica
cancel = "#ff7b72"      # Cancelar
```

#### Gradient (Gradiente)
```toml
gradient_color = ["#58a6ff", "#e6edf3"]  # Gradiente azul para branco
```

### Paleta de Cores Visual

```
Background:     #0d1117  █████████████████████████████████████████
Foreground:     #c9d1d9  █████████████████████████████████████████
Muted:          #6e7681  █████████████████████████████████████████
Accent:         #e6edf3  █████████████████████████████████████████
Accent Blue:    #58a6ff  █████████████████████████████████████████
Border:         #30363d  █████████████████████████████████████████
Orange:         #e8912d  █████████████████████████████████████████
Green:          #3fb950  █████████████████████████████████████████
Error:          #ff7b72  █████████████████████████████████████████
```

## ⚙️ Configuração Adicional

O arquivo `superfile-config.toml` inclui configurações adicionais além do tema:

### Editor de Arquivos
```toml
editor = ""  # Usa $EDITOR ou padrão do sistema
```

### Editor de Diretórios
```toml
dir_editor = ""  # Usa padrão: explorer (Windows)
```

### Funcionalidades
```toml
auto_check_update = true           # Verificar atualizações ao sair
cd_on_quit = false                 # Mudar diretório ao sair
default_open_file_preview = true   # Abrir preview por padrão
show_panel_footer_info = true      # Mostrar info no rodapé
file_size_use_si = false          # Usar unidades binárias (KiB, MiB)
transparent_background = false    # Fundo transparente (false para consistência)
```

## 🔧 Personalização

### Modificar Cores

Para personalizar as cores, edite o arquivo `clidocs-theme.toml`:

1. Abra o arquivo em um editor de texto
2. Modifique os valores hex das cores desejadas
3. Salve o arquivo
4. Reinicie o Superfile

### Adicionar Novo Tema

Se você quiser criar um novo tema baseado neste:

1. Copie `clidocs-theme.toml` com um novo nome
2. Modifique as cores conforme desejado
3. Copie para `%LOCALAPPDATA%\superfile\theme\`
4. Atualize `superfile-config.toml` para usar o novo nome do tema

### Reverter para Tema Original

Para voltar ao tema original:

1. Restaure o backup da configuração:
   ```bash
   copy %LOCALAPPDATA%\superfile\config.toml.backup %LOCALAPPDATA%\superfile\config.toml
   ```

2. Ou edite `config.toml` e mude `theme = "clidocs-theme"` para o tema desejado

## 🐛 Solução de Problemas

### Tema não carrega

1. Verifique se o arquivo `clidocs-theme.toml` está no diretório correto:
   ```
   %LOCALAPPDATA%\superfile\theme\clidocs-theme.toml
   ```

2. Verifique se o nome do tema em `config.toml` está correto:
   ```toml
   theme = "clidocs-theme"
   ```

3. Reinicie o Superfile após fazer alterações

### Cores não aparecem corretamente

1. Verifique se seu terminal suporta cores True Color
2. Tente desabilitar transparência definindo `transparent_background = false`
3. Verifique se não há conflitos com outros temas ou configurações

### Localizar arquivos de configuração

Use o comando `spf path-list` para encontrar todos os caminhos de configuração no seu sistema.

## 📚 Recursos Adicionais

- **Superfile Documentation**: [https://superfile.dev](https://superfile.dev)
- **Superfile GitHub**: [https://github.com/yorukot/superfile](https://github.com/yorukot/superfile)
- **Theme List**: [https://superfile.dev/list/theme-list](https://superfile.dev/list/theme-list)
- **Custom Theme Guide**: [https://superfile.dev/configure/custom-theme](https://superfile.dev/configure/custom-theme)

## 🤝 Contribuindo

Se você encontrar problemas ou tiver sugestões de melhorias para este tema:

1. Faça um fork deste repositório
2. Crie uma branch para sua feature (`git checkout -b feature/nova-feature`)
3. Commit suas mudanças (`git commit -m 'Adiciona nova feature'`)
4. Push para a branch (`git push origin feature/nova-feature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto é fornecido como está, sem garantias. Os arquivos de configuração podem ser usados e modificados livremente para configurar o Superfile.

## 🙏 Agradecimentos

- **Superfile**: Por criar um excelente gerenciador de arquivos terminal
- **CLIDOCS**: Por inspirar o esquema de cores deste tema
- **GitHub**: Pelo tema Dark que serviu de base para este projeto

---

**Nota**: Este tema foi criado para uso pessoal e pode não ser oficialmente suportado pelo projeto Superfile. Para temas oficiais, consulte a lista de temas no site do Superfile.