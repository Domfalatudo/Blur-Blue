
<p align="center">
  <img src="https://img.shields.io/badge/Blur%20Blue-1.0-6441a5?style=for-the-badge&labelColor=1a1a2e"/>
  <br>
  <img src="https://img.shields.io/badge/Rainmeter-4.5%2B-00d4ff?style=flat-square&labelColor=0d1117"/>
  <img src="https://img.shields.io/badge/Windows-10%20%7C%2011-00ff88?style=flat-square&labelColor=0d1117"/>
  <img src="https://img.shields.io/badge/licença-CC%20BY--NC--SA%203.0-ff6b6b?style=flat-square&labelColor=0d1117"/>
</p>

<h1 align="center" style="font-weight: 600; letter-spacing: -0.5px;">Blur Blue Suite</h1>

<p align="center" style="max-width: 700px; margin: 0 auto; line-height: 1.6; color: #8b949e;">
  Uma coleção de widgets elegantes para Rainmeter baseada em Glassmorphism, com design system unificado e paleta minimalista de tons azuis.
</p>

<p align="center" style="margin-top: 20px;">
  <a href="#widgets" style="text-decoration: none; margin: 0 10px; color: #58a6ff; font-weight: 500;">Widgets</a> •
  <a href="#design-system" style="text-decoration: none; margin: 0 10px; color: #58a6ff; font-weight: 500;">Design System</a> •
  <a href="#instalacao" style="text-decoration: none; margin: 0 10px; color: #58a6ff; font-weight: 500;">Instalação</a> •
  <a href="#personalizacao" style="text-decoration: none; margin: 0 10px; color: #58a6ff; font-weight: 500;">Personalização</a> •
  <a href="#requisitos" style="text-decoration: none; margin: 0 10px; color: #58a6ff; font-weight: 500;">Requisitos</a>
</p>

<hr style="border: 0; height: 1px; background: #30363d; margin: 40px 0;">

<h2 id="widgets" align="center" style="font-weight: 500;">Lista de Widgets</h2>

<div align="center">
  <table style="width: 100%; max-width: 800px; border-collapse: collapse; text-align: center; margin: 20px 0;">
    <thead>
      <tr style="border-bottom: 2px solid #30363d;">
        <th style="padding: 12px; font-weight: 600; color: #f0f6fc;">Widget</th>
        <th style="padding: 12px; font-weight: 600; color: #f0f6fc;">Descrição</th>
      </tr>
    </thead>
    <tbody>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">Configuração</td>
        <td style="padding: 12px; color: #8b949e;">Painel central de controle de cores com 6 presets e atalhos para todos os widgets.</td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">PlayerBlur</td>
        <td style="padding: 12px; color: #8b949e;">Player de música com capa do álbum, controles essenciais, shuffle e repeat.</td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">RelógioBlur</td>
        <td style="padding: 12px; color: #8b949e;">Relógio digital minimalista com exibição precisa de hora e data.</td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">Google</td>
        <td style="padding: 12px; color: #8b949e;">Barra de busca rápida na web direto do seu desktop.</td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">MinhaBar</td>
        <td style="padding: 12px; color: #8b949e;">Dock com atalhos para Discord, Spotify, Opera, VS Code, WhatsApp e Calculadora.</td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">MinhasTarefas</td>
        <td style="padding: 12px; color: #8b949e;">Lista de tarefas integrada com persistência de dados local.</td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-weight: 600; color: #58a6ff;">Porta-Retratos</td>
        <td style="padding: 12px; color: #8b949e;">5 widgets independentes para exibição de imagens com cantos arredondados.</td>
      </tr>
    </tbody>
  </table>
</div>

<hr style="border: 0; height: 1px; background: #30363d; margin: 40px 0;">

<h2 id="design-system" align="center" style="font-weight: 500;">Design System</h2>
<p align="center" style="color: #8b949e; margin-bottom: 20px;">Variáveis globais centralizadas no diretório <code>@Resources/Variables.inc</code></p>

<div align="center">
  <table style="width: 100%; max-width: 800px; border-collapse: collapse; text-align: center; margin: 20px 0;">
    <thead>
      <tr style="border-bottom: 2px solid #30363d;">
        <th style="padding: 12px; font-weight: 600; color: #f0f6fc;">Variável</th>
        <th style="padding: 12px; font-weight: 600; color: #f0f6fc;">Função</th>
        <th style="padding: 12px; font-weight: 600; color: #f0f6fc;">Valor Padrão</th>
        <th style="padding: 12px; font-weight: 600; color: #f0f6fc;">Preview</th>
      </tr>
    </thead>
    <tbody>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-family: monospace; color: #ff7b72;">CorFundo</td>
        <td style="padding: 12px; color: #8b949e;">Fundo do Widget</td>
        <td style="padding: 12px; font-family: monospace;">210,230,250,90</td>
        <td style="padding: 12px;"><img src="https://via.placeholder.com/15/d2e6fa/000000?text=+" valign="middle"/></td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-family: monospace; color: #ff7b72;">CorBorda</td>
        <td style="padding: 12px; color: #8b949e;">Contorno</td>
        <td style="padding: 12px; font-family: monospace;">255,255,255,70</td>
        <td style="padding: 12px;"><img src="https://via.placeholder.com/15/ffffff/000000?text=+" valign="middle"/></td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-family: monospace; color: #ff7b72;">CorTexto</td>
        <td style="padding: 12px; color: #8b949e;">Tipografia Principal</td>
        <td style="padding: 12px; font-family: monospace;">20,100,190,255</td>
        <td style="padding: 12px;"><img src="https://via.placeholder.com/15/1464be/000000?text=+" valign="middle"/></td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-family: monospace; color: #ff7b72;">CorSub</td>
        <td style="padding: 12px; color: #8b949e;">Tipografia Secundária</td>
        <td style="padding: 12px; font-family: monospace;">100,130,165,180</td>
        <td style="padding: 12px;"><img src="https://via.placeholder.com/15/6482a5/000000?text=+" valign="middle"/></td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-family: monospace; color: #ff7b72;">CorDestaque</td>
        <td style="padding: 12px; color: #8b949e;">Elementos Ativos</td>
        <td style="padding: 12px; font-family: monospace;">222,79,44,255</td>
        <td style="padding: 12px;"><img src="https://via.placeholder.com/15/de4f2c/000000?text=+" valign="middle"/></td>
      </tr>
      <tr style="border-bottom: 1px solid #21262d;">
        <td style="padding: 12px; font-family: monospace; color: #ff7b72;">FonteNano</td>
        <td style="padding: 12px; color: #8b949e;">Família Tipográfica</td>
        <td style="padding: 12px; font-family: monospace;">Courier New</td>
        <td style="padding: 12px; color: #8b949e;">—</td>
      </tr>
    </tbody>
  </table>
</div>

<p align="center" style="color: #8b949e; margin-top: 15px;">
  <b>Presets Integrados:</b> Azul Bebê · Verde · Roxo · Rosa · Dark · Sunset
</p>

<hr style="border: 0; height: 1px; background: #30363d; margin: 40px 0;">

<h2 id="instalacao" align="center" style="font-weight: 500;">Instalação</h2>

<div align="center">
  <table style="width: 100%; max-width: 800px; border-collapse: collapse; text-align: left; margin: 20px 0;">
    <tr>
      <td style="padding: 20px; width: 50%; vertical-align: top; border: 1px solid #30363d; border-radius: 6px;">
        <h3 align="center" style="margin-top: 0; font-weight: 500; color: #58a6ff;">Método 1: Automático</h3>
        <p style="color: #8b949e; line-height: 1.5; font-size: 14px;">
          1. Execute o arquivo <code>Blur Blue_1.0.rmskin</code>.<br>
          2. Clique no botão <b>Install</b>.<br>
          3. No Gerenciador do Rainmeter, carregue as skins através da pasta instalada.
        </p>
        <p style="color: #8b949e; font-size: 12px; line-height: 1.4; margin-top: 15px;">
          <b>Ordem sugerida:</b> Configuração → Relógio → Player → Bar → Tarefas → Google → Porta-Retratos
        </p>
      </td>
      <td style="padding: 20px; width: 50%; vertical-align: top; border: 1px solid #30363d; border-radius: 6px;">
        <h3 align="center" style="margin-top: 0; font-weight: 500; color: #58a6ff;">Método 2: Manual</h3>
        <p style="color: #8b949e; line-height: 1.5; font-size: 14px;">
          1. Mova a pasta <code>Blur Blue</code> para o diretório de Skins: <br>
          <code style="font-size: 12px;">Documents\Rainmeter\Skins\</code><br>
          2. Abra o Rainmeter e clique em <b>Refresh All</b>.<br>
          3. Ative os widgets desejados individualmente.
        </p>
      </td>
    </tr>
  </table>
</div>

<hr style="border: 0; height: 1px; background: #30363d; margin: 40px 0;">

<h2 id="personalizacao" align="center" style="font-weight: 500;">Personalização</h2>

<div align="center" style="max-width: 800px; margin: 0 auto; text-align: left;">
  <ul style="list-style-type: none; padding: 0; color: #8b949e; line-height: 1.8;">
    <li style="margin-bottom: 12px; padding-left: 15px; border-left: 3px solid #58a6ff;"><b>Cores:</b> Edite diretamente pelo widget de Configuração clicando sobre o valor correspondente (formato RGBA) ou realize as alterações manualmente em <code>@Resources/Variables.inc</code>.</li>
    <li style="margin-bottom: 12px; padding-left: 15px; border-left: 3px solid #58a6ff;"><b>Redimensionamento:</b> Posicione o ponteiro do mouse sobre qualquer estrutura de widget e utilize a roda de rolagem (scroll) para ajustar a escala.</li>
    <li style="margin-bottom: 12px; padding-left: 15px; border-left: 3px solid #58a6ff;"><b>Porta-Retratos:</b> Clique sobre o widget para selecionar um novo arquivo de imagem. Utilize o clique direito para acionar a opção de gerar um novo elemento dinâmico.</li>
    <li style="margin-bottom: 12px; padding-left: 15px; border-left: 3px solid #58a6ff;"><b>Atalhos de Aplicativos:</b> Os caminhos executáveis da dock de utilitários podem ser reconfigurados no arquivo <code>MinhaBar/Widget.ini</code>.</li>
  </ul>
</div>

<hr style="border: 0; height: 1px; background: #30363d; margin: 40px 0;">

<h2 id="requisitos" align="center" style="font-weight: 500;">Requisitos de Sistema</h2>

<p align="center" style="margin-bottom: 30px;">
  <img src="https://img.shields.io/badge/Win-10%20%7C%2011-00aaff?style=flat-square"/>
  <img src="https://img.shields.io/badge/Rainmeter-4.5%2B-ff6600?style=flat-square"/>
  <img src="https://img.shields.io/badge/FrostedGlass-✓-00ff88?style=flat-square"/>
  <img src="https://img.shields.io/badge/WebNowPlaying-✓-00ff88?style=flat-square"/>
  <img src="https://img.shields.io/badge/InputText-✓-00ff88?style=flat-square"/>
</p>

<hr style="border: 0; height: 1px; background: #30363d; margin: 40px 0;">

<p align="center">
  <img src="https://img.shields.io/badge/CC%20BY--NC--SA%203.0-ff6b6b?style=for-the-badge&labelColor=1a1a2e"/>
  <br>
  <span style="color: #8b949e; font-size: 13px;">Desenvolvido por <a href="https://github.com/domfa" style="color: #58a6ff; text-decoration: none; font-weight: 500;">Domfalatudo</a></span>
</p>
