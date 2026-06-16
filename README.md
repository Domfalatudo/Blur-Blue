<div align="center">

# ✦ Blur Blue ✦

### *Uma coleção de widgets elegantes para Rainmeter com efeito glassmorphism*

<br>

![Versão](https://img.shields.io/badge/vers%C3%A3o-1.0-6441a5?style=flat-square)
![Rainmeter](https://img.shields.io/badge/rainmeter-4.5%2B-3a6ea5?style=flat-square)
![Licença](https://img.shields.io/badge/licen%C3%A7a-CC%20BY--NC--SA%203.0-important?style=flat-square)

<br>

<img src="https://img.shields.io/badge/FEITO%20COM%20%E2%9D%A4%20POR-domfa-ff6b6b?style=for-the-badge&labelColor=1a1a2e" width="300"/>

<br>

---

### ✨ Design System Unificado • 🎨 Efeito Glass/Acrylic • 🖱️ Interatividade Total

---

</div>

<br>

## 📸 Preview

<div align="center">

[![Preview](@Resources/images/nocover.png)](#)

### *Uma suíte completa de widgets com estética minimalista e vidro fosco*

</div>

<br>

## 📋 Índice

- [Sobre o Projeto](#-sobre-o-projeto)
- [Widgets Inclusos](#-widgets-inclusos)
- [Design System](#-design-system)
- [Recursos](#-recursos)
- [Instalação](#-instalação)
  - [Método 1: Arquivo .rmskin (Recomendado)](#método-1-arquivo-rmskin-recomendado)
  - [Método 2: Instalação Manual](#método-2-instalação-manual)
- [Personalização](#-personalização)
- [Requisitos](#-requisitos)
- [Tecnologias Utilizadas](#-tecnologias-utilizadas)
- [Licença](#-licença)

<br>

---

## 💎 Sobre o Projeto

**Blur Blue** é um conjunto de widgets para [Rainmeter](https://www.rainmeter.net/) que transforma sua área de trabalho em um ambiente visualmente deslumbrante. Cada widget foi cuidadosamente projetado com:

- 🪟 **Efeito Glass/Acrylic** — Utiliza o plugin FrostedGlass para um autêntico efeito de vidro fosco (acrylic blur).
- 🎯 **Design System Unificado** — Todas as cores são centralizadas em um único arquivo de variáveis, garantindo consistência visual em toda a suíte.
- 🔄 **Redimensionamento por Scroll** — Passe o mouse e role o scroll para redimensionar a maioria dos widgets em tempo real.
- 🌈 **Presets de Cores** — Escolha entre temas prontos: Azul Bebê, Verde, Roxo, Rosa, Dark e Sunset.
- ⚡ **Performance Otimizada** — Scripts Lua leves e eficientes para animações e interatividade.

<br>

---

## 🧩 Widgets Inclusos

### 🎛️ Configuração Central (`Configuracao`)

| Ícone | Descrição |
|:---:|---|
| ⚙️ | **Painel de Controle Central** — O cérebro da suíte. A partir dele você gerencia **todas as cores**, atalhos para **todos os widgets**, e controle completo dos **porta-retratos**. |

- Edite cores em tempo real clicando nos valores (formato R,G,B,A)
- **6 presets** de cores: Azul Bebê, Verde, Roxo, Rosa, Dark, Sunset
- Atalhos para abrir/fechar qualquer widget
- Botões para ativar cada um dos 5 porta-retratos individualmente
- Botão "Fechar Todos os Porta-Retratos"

<br>

### 🎵 Player de Música (`PlayerBlur`)

| Ícone | Descrição |
|:---:|---|
| 🎶 | **Media Player Estiloso** — Controle suas músicas com estilo. Exibe capa do álbum, título e artista. |

- Capa do álbum com cantos arredondados via container mask
- Controles: ▶️ Play/Pause, ⏮️ Anterior, ⏭️ Próximo, 🔀 Shuffle, 🔁 Repeat
- Efeitos hover nos botões com realce nas cores do design system
- Redimensionável via scroll do mouse
- Utiliza [WebNowPlaying](https://github.com/keifufu/WebNowPlaying-Rainmeter) para integração com navegadores e players

<br>

### 🕐 Relógio Digital (`RelogioBlur`)

| Ícone | Descrição |
|:---:|---|
| 🕐 | **Relógio Minimalista** — Hora e data em estilo elegante com espaçamento refinado. |

- Exibição de hora no formato `HH:MM`
- Data completa com dia da semana (ex: `SEGUNDA . 15 JUNHO`)
- Caractere spacing personalizado para aparência premium
- Totalmente redimensionável via scroll

<br>

### 🔍 Busca Google (`Google`)

| Ícone | Descrição |
|:---:|---|
| 🔍 | **Busca Instantânea** — Pesquise no Google diretamente do seu desktop sem abrir o navegador. |

- Campo de input clicável com placeholder "Search..."
- Abre o navegador com a pesquisa do Google
- Redimensionável via scroll
- Interface limpa e minimalista

<br>

### 📱 Barra de Aplicativos (`MinhaBar`)

| Ícone | Descrição |
|:---:|---|
| 🚀 | **Lançador de Apps** — Acesso rápido aos seus aplicativos favoritos com ícones elegantes. |

| Aplicativo | Caminho |
|:---|---:|
| <img src="@Resources/Discord.jpg" width="16" height="16"> **Discord** | Atalho configurado via `%LOCALAPPDATA%` |
| <img src="@Resources/Spotify.jpg" width="16" height="16"> **Spotify** | Inicia diretamente o player |
| <img src="@Resources/Opera.jpg" width="16" height="16"> **Opera** | Navegador rápido |
| <img src="@Resources/Vscode.png" width="16" height="16"> **VS Code** | Seu editor de código |
| <img src="@Resources/Whatsapp.jpg" width="16" height="16"> **WhatsApp** | Mensagens instantâneas |
| <img src="@Resources/Calculadora.jpg" width="16" height="16"> **Calculadora** | Utilitário do Windows |

- Cada ícone tem cantos arredondados com container mask
- Efeito de escurecimento ao passar o mouse
- Redimensionável via scroll

<br>

### ✅ Lista de Tarefas (`MinhasTarefas`)

| Ícone | Descrição |
|:---:|---|
| ✅ | **Gerenciador de Tarefas** — Suas tarefas diárias sempre à vista no desktop. |

- Adicione tarefas clicando em "+ Adicionar tarefa"
- Marque/desmarque tarefas como concluídas
- Botão "Limpar marcadas" para remover concluídas
- Rolagem para listas maiores
- Persistência: as tarefas são salvas em arquivo de texto

<br>

### 🖼️ Porta-Retratos (`MeuPortaRetrato_0` a `_4`)

| Ícone | Descrição |
|:---:|---|
| 🖼️ | **5 Porta-Retratos Independentes** — Exiba suas fotos favoritas com cantos arredondados elegantes. |

- Cada widget pode exibir uma foto diferente
- Clique para escolher/alterar a foto
- Scroll para redimensionar
- Cantos arredondados com container mask
- Botão direito do mouse → "Criar Novo Porta-Retrato"
- Gerencie todos pelo painel de Configuração

<br>

---

## 🎨 Design System

Todas as cores da suíte são controladas por um arquivo central:

```
@Resources/Variables.inc
```

| Variável | Finalidade | Valor Padrão |
|:---|---:|---:|
| `CorFundo` | Fundo dos widgets (RGBA) | `210,230,250,90` |
| `CorBorda` | Borda dos widgets | `255,255,255,70` |
| `CorTexto` | Texto principal | `20,100,190,255` |
| `CorSub` | Texto secundário | `100,130,165,180` |
| `CorDestaque` | Elementos de destaque | `222,79,44,255` |
| `FonteNano` | Fonte padronizada | `Courier New` |

> **Como personalizar:** Abra o widget **Configuração** e clique sobre qualquer valor de cor para editá-lo diretamente. Ou edite manualmente o arquivo `@Resources/Variables.inc`.

### 🌈 Presets Disponíveis

| Preset | Fundo | Texto | Destaque |
|:---|---:|---:|---:|
| 🔵 **Azul Bebê** | Claro azulado | Azul escuro | Laranja |
| 🟢 **Verde** | Claro esverdeado | Verde escuro | Laranja |
| 🟣 **Roxo** | Lilás claro | Roxo | Rosa |
| 🩷 **Rosa** | Rosa claro | Rosa escuro | Azul |
| ⚫ **Dark** | Escuro acizentado | Azul claro | Ciano |
| 🟠 **Sunset** | Pêssego | Laranja escuro | Vermelho |

<br>

---

## ⚡ Recursos

| Funcionalidade | Descrição |
|:---|---:|
| 🪟 **FrostedGlass** | Efeito acrylic blur nativo do Windows 10/11 |
| 🎯 **Redimensionável** | Role o scroll do mouse sobre qualquer widget |
| 🎨 **Tema Unificado** | Altere uma cor e todos os widgets se atualizam |
| 📐 **Escala Proporcional** | Mantém proporções perfeitas em qualquer tamanho |
| 🖱️ **Interatividade** | Cliques, hovers, inputs, scroll — tudo responsivo |
| 📝 **Scripts Lua** | Lógica avançada para cada widget |
| 🔌 **Plugins** | WebNowPlaying, FrostedGlass, InputText |
| ⚙️ **Config Central** | Um único lugar para gerenciar tudo |

<br>

---

## 📥 Instalação

### Método 1: Arquivo .rmskin (Recomendado) ✅

O arquivo `Blur Blue_1.0.rmskin` está incluso no pacote e facilita a instalação de todos os widgets de uma só vez.

#### Passo a Passo:

1. **Baixe o arquivo** `Blur Blue_1.0.rmskin` da pasta do projeto.

2. **Execute o arquivo** clicando duas vezes sobre ele.

   > ⚠️ Se o Rainmeter solicitar permissão de administrador, confirme.

3. **Janela de instalação** do Rainmeter será exibida. Nela você pode:
   - ✅ Visualizar a descrição do pacote
   - ✅ Escolher o diretório de instalação (mantenha o padrão: `Documents\Rainmeter\Skins`)
   - ✅ Clicar em **"Install"**

4. **Pronto!** Após a instalação:
   - Abra o **Rainmeter Manager** (clique no ícone do Rainmeter na bandeja do sistema)
   - Navegue até a pasta **"Blur Blue"**
   - Selecione os skins desejados e clique em **"Load"**
   - **Ordem sugerida para carregar:**
     1. `Configuracao\Configuracao.ini` — Painel de controle
     2. `RelogioBlur\Relogio.ini` — Relógio
     3. `PlayerBlur\Player.ini` — Player de música
     4. `MinhaBar\Widget.ini` — Barra de apps
     5. `MinhasTarefas\Widget.ini` — Lista de tarefas
     6. `Google\Google.ini` — Busca Google
     7. `MeuPortaRetrato_0\Widget.ini` a `_4` — Porta-retratos

<br>

### Método 2: Instalação Manual 📁

Se preferir instalar manualmente (útil para desenvolvedores ou personalização avançada):

1. Navegue até a pasta de Skins do Rainmeter:
   ```
   C:\Users\SEU_USUARIO\Documents\Rainmeter\Skins\
   ```

2. Copie a pasta **`Blur Blue`** inteira para dentro da pasta `Skins`.

3. Abra o **Rainmeter Manager** e clique em **"Refresh All"**.

4. Agora você verá a pasta **"Blur Blue"** na lista. Carregue os widgets desejados.

<br>

### 📦 Estrutura de Pastas

```
Blur Blue/
├── Blur Blue_1.0.rmskin          ← Pacote de instalação
├── @Resources/                    ← Recursos compartilhados
│   ├── Variables.inc             ← Design System (cores)
│   ├── mask.png                  ← Máscara genérica
│   ├── *.jpg / *.png             ← Ícones dos apps
│   ├── fonts/                    ← Fontes extras
│   └── images/                   ← Imagens dos botões do player
├── Configuracao/                 ← Painel de configuração
├── PlayerBlur/                   ← Widget de música
├── RelogioBlur/                  ← Widget de relógio
├── Google/                       ← Busca Google
├── MinhaBar/                     ← Barra de aplicativos
├── MinhasTarefas/                ← Lista de tarefas
├── MeuPortaRetrato_0/            ← Porta-retrato 1
├── MeuPortaRetrato_1/            ← Porta-retrato 2
├── MeuPortaRetrato_2/            ← Porta-retrato 3
├── MeuPortaRetrato_3/            ← Porta-retrato 4
└── MeuPortaRetrato_4/            ← Porta-retrato 5
```

<br>

---

## 🛠️ Personalização

### 🎨 Alterar Cores

**Opção 1 — Painel de Configuração (Recomendado):**
1. Carregue o widget `Configuracao\Configuracao.ini`
2. Clique sobre qualquer valor de cor (ex: `210,230,250,90`)
3. Digite o novo valor no formato `R,G,B,A` (Vermelho, Verde, Azul, Alpha)
4. Pressione Enter — todos os widgets serão atualizados automaticamente!

**Opção 2 — Edição Direta:**
1. Abra o arquivo `@Resources\Variables.inc` em qualquer editor de texto
2. Altere os valores das variáveis
3. Salve o arquivo
4. No Rainmeter, clique com botão direito em qualquer widget → **"Refresh skin"**

### 📐 Redimensionar Widgets

Passe o mouse sobre qualquer widget e role o scroll do mouse para cima (aumentar) ou para baixo (diminuir). O redimensionamento mantém as proporções perfeitas.

### 🖼️ Configurar Porta-Retratos

1. Carregue um dos widgets `MeuPortaRetrato_[0-4]\Widget.ini`
2. Clique sobre o widget para selecionar uma foto
3. Use o scroll para redimensionar
4. Para criar mais porta-retratos: clique com botão direito → "Criar Novo Porta-Retrato"

### 📋 Configurar Caminhos dos Apps

Edite o arquivo `MinhaBar\Widget.ini` e ajuste as variáveis de caminho conforme sua instalação:
```ini
AppDiscord="%LOCALAPPDATA%\Discord\Update.exe" --process-start Discord
AppSpotify="%APPDATA%\Spotify\Spotify.exe"
AppOpera="C:\Program Files\Opera\launcher.exe"
AppVsCode="%LOCALAPPDATA%\Programs\Microsoft VS Code\Code.exe"
AppWhatsapp="%LOCALAPPDATA%\WhatsApp\WhatsApp.exe"
AppCalculadora="calc.exe"
```

<br>

---

## 📋 Requisitos

| Requisito | Mínimo | Recomendado |
|:---|---:|---:|
| **Sistema** | Windows 10 | Windows 11 |
| **Rainmeter** | v4.5 | v4.5+ |
| **Plugins** | FrostedGlass, WebNowPlaying, InputText | — |
| **Resolução** | 1366×768 | 1920×1080+ |

### 📦 Plugins Necessários

O pacote .rmskin já inclui os plugins necessários. Para instalação manual, você precisará:

- **FrostedGlass** — Efeito acrylic blur (nativo do pacote)
- **WebNowPlaying** — Controle de mídia (nativo do pacote)
- **InputText** — Campos de entrada de texto (nativo do Rainmeter)

<br>

---

## 🔧 Tecnologias Utilizadas

| Tecnologia | Finalidade |
|:---|---:|
| [Rainmeter](https://www.rainmeter.net/) | Plataforma de customização do desktop |
| **Lua 5.1** | Scripts de lógica e interatividade |
| **FrostedGlass Plugin** | Efeito acrylic blur do Windows |
| **WebNowPlaying Plugin** | Integração com players de música |
| **InputText Plugin** | Campos de texto editáveis |
| **Ini** | Configuração dos skins Rainmeter |

<br>

---

## 📜 Licença

Este projeto está licenciado sob a licença **Creative Commons Attribution-NonCommercial-ShareAlike 3.0**.

```
CC BY-NC-SA 3.0 — Você pode compartilhar e adaptar o material,
desde que atribua o crédito, não use para fins comerciais,
e distribua sob a mesma licença.
```

---

<br>

<div align="center">

### ⭐ Gostou do projeto?

Se este conjunto de widgets tornou seu desktop mais bonito, considere deixar uma estrela ⭐ no repositório!

<br>

---

**Criado com 💙 por [domfa](https://github.com/domfa)** • 2026

*Feito para o Rainmeter — transforme seu desktop em uma obra de arte*

</div>
