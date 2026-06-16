-- Inicializa o índice da primeira tarefa que aparece no topo da lista (começa na 1)
local indiceTopo = 1

function Update()
    return
end

function CarregarLista()
    local filePath = SKIN:GetVariable('CURRENTPATH') .. 'Tarefas.txt'
    local file = io.open(filePath, "r")
    local tarefas = {}
    
    -- Lê as cores do Design System
    local corSub = SKIN:GetVariable('CorSub')
    local corTexto = SKIN:GetVariable('CorTexto')
    
    if file then
        for line in file:lines() do
            if line ~= "" then table.insert(tarefas, line) end
        end
        file:close()
    end
    
    -- Limita o índice do topo para não passar do limite de tarefas existentes
    local total = #tarefas
    if indiceTopo > total - 5 then indiceTopo = total - 5 end
    if indiceTopo < 1 then indiceTopo = 1 end
    
    -- Oculta todas as 6 linhas visíveis para limpar o painel antes de renderizar
    for i = 1, 6 do
        SKIN:Bang('!SetOption', 'MeterTarefa'..i, 'Hidden', '1')
        SKIN:Bang('!SetOption', 'IconeTarefa'..i, 'Hidden', '1')
    end
    
    if total == 0 then
        SKIN:Bang('!SetOption', 'MeterTarefa1', 'Text', 'Nenhuma tarefa pendente!')
        SKIN:Bang('!SetOption', 'MeterTarefa1', 'InlinePattern', '.*')
        SKIN:Bang('!SetOption', 'MeterTarefa1', 'InlineSetting', 'Color | ' .. corSub)
        SKIN:Bang('!SetOption', 'MeterTarefa1', 'Hidden', '0')
        SKIN:Bang('!SetOption', 'MeterSetas', 'Hidden', '1')
    else
        local exibidas = 0
        for i = indiceTopo, total do
            exibidas = exibidas + 1
            if exibidas > 6 then break end
            
            local line = tarefas[i]
            local limpa = line:gsub("^%[ %] ", ""):gsub("^%[X%] ", "")
            
            SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'Text', limpa)
            SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'Hidden', '0')
            SKIN:Bang('!SetOption', 'IconeTarefa'..exibidas, 'Hidden', '0')
            
            SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'LeftMouseUpAction', '[!CommandMeasure ScriptLua "AlternarTarefa('..i..')"]')
            SKIN:Bang('!SetOption', 'IconeTarefa'..exibidas, 'LeftMouseUpAction', '[!CommandMeasure ScriptLua "AlternarTarefa('..i..')"]')
            
            if line:sub(1,3) == "[X]" then
                SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'InlinePattern', '.*')
                SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'InlineSetting', 'Strikethrough')
                SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'FontColor', corSub)
                SKIN:Bang('!SetOption', 'IconeTarefa'..exibidas, 'Shape', 'Ellipse 5,5,4 | Fill Color 100,180,140,200 | Stroke Width 0')
            else
                SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'InlinePattern', '.*')
                SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'InlineSetting', 'None')
                SKIN:Bang('!SetOption', 'MeterTarefa'..exibidas, 'FontColor', corTexto)
                SKIN:Bang('!SetOption', 'IconeTarefa'..exibidas, 'Shape', 'Ellipse 5,5,4 | Fill Color 0,0,0,0 | Stroke Width 1.5 | Stroke Color ' .. corTexto)
            end
        end
        
        if total > 6 then
            SKIN:Bang('!SetOption', 'MeterSetas', 'Hidden', '0')
        else
            SKIN:Bang('!SetOption', 'MeterSetas', 'Hidden', '1')
        end
    end
    
    AjustarTamanho()
    
    for i = 1, 6 do
        SKIN:Bang('!SetOption', 'MeterTarefa'..i, 'W', (tonumber(SKIN:GetVariable('Largura')) - 75))
    end
    
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

-- Redesenha o fundo com base na escala atual
function AjustarTamanho()
    local largura = tonumber(SKIN:GetVariable('Largura')) or 300
    local escala = tonumber(SKIN:GetVariable('Escala')) or 1.0
    local espacamento = tonumber(SKIN:GetVariable('EspacamentoLinha')) or 34
    local raio = tonumber(SKIN:GetVariable('RaioBorda')) or 18
    
    local novaAltura = math.floor((100 + (6 * espacamento)) * escala)
    local novaDimensao = math.floor(largura * escala)
    
    SKIN:Bang('!SetOption', 'MeterFundo', 'Shape', 'Rectangle 0,0,'..novaDimensao..','..novaAltura..','..raio..' | Fill Color #CorFundo# | Stroke Width 1 | Stroke Color #CorBorda#')
    SKIN:Bang('!SetOption', 'MeterBotaoAdd', 'Y', (novaAltura - 38))
    SKIN:Bang('!SetOption', 'MeterBotaoLimpar', 'X', (novaDimensao - 45))
    SKIN:Bang('!SetOption', 'MeterSetas', 'X', (novaDimensao - 22))
end

-- Redimensiona com scroll do mouse
function RedimensionarScroll(direcao)
    local escala = tonumber(SKIN:GetVariable('Escala')) or 1.0
    
    if direcao == 'aumentar' then
        escala = escala + 0.05
    elseif direcao == 'diminuir' then
        escala = escala - 0.05
        if escala < 0.5 then escala = 0.5 end
    end
    if escala > 2.0 then escala = 2.0 end
    
    SKIN:Bang('!SetVariable', 'Escala', escala)
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Escala', escala, '#CURRENTPATH#Widget.ini')
    AjustarTamanho()
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

-- Redimensionamento pelos botões + e -
function Redimensionar(direcao)
    local largura = tonumber(SKIN:GetVariable('Largura'))
    local espacamento = tonumber(SKIN:GetVariable('EspacamentoLinha'))
    
    if direcao == "aumentar" then
        largura = largura + 20
        espacamento = espacamento + 2
    elseif direcao == "diminuir" then
        largura = largura - 20
        espacamento = espacamento - 2
        if largura < 180 then largura = 180 end
        if espacamento < 24 then espacamento = 24 end
    end
    
    SKIN:Bang('!SetVariable', 'Largura', largura)
    SKIN:Bang('!SetVariable', 'EspacamentoLinha', espacamento)
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Largura', largura, '#CURRENTPATH#Widget.ini')
    SKIN:Bang('!WriteKeyValue', 'Variables', 'EspacamentoLinha', espacamento, '#CURRENTPATH#Widget.ini')
    
    CarregarLista()
end

function RolarLista(direcao)
    if direcao == "subir" then
        indiceTopo = indiceTopo - 1
    elseif direcao == "descer" then
        indiceTopo = indiceTopo + 1
    end
    CarregarLista()
end

function AlternarTarefa(index)
    local idx = tonumber(index)
    local filePath = SKIN:GetVariable('CURRENTPATH') .. 'Tarefas.txt'
    local file = io.open(filePath, "r")
    local linhas = {}
    
    if file then
        for line in file:lines() do table.insert(linhas, line) end
        file:close()
    end
    
    if #linhas == 0 or idx > #linhas then return end
    
    local linha = linhas[idx]
    if linha:sub(1,3) == "[ ]" then
        linhas[idx] = "[X]" .. linha:sub(4)
    else
        linhas[idx] = "[ ]" .. linha:sub(4)
    end
    
    local fileW = io.open(filePath, "w")
    for _, l in ipairs(linhas) do fileW:write(l .. "\n") end
    fileW:close()
    
    CarregarLista()
end

function AdicionarTarefa(novaTarefa)
    if novaTarefa == "" or novaTarefa == nil then return end
    local filePath = SKIN:GetVariable('CURRENTPATH') .. 'Tarefas.txt'
    
    local file = io.open(filePath, "a")
    if file then
        file:write("[ ] " .. novaTarefa .. "\n")
        file:close()
    end
    CarregarLista()
end

function LimparConcluidas()
    local filePath = SKIN:GetVariable('CURRENTPATH') .. 'Tarefas.txt'
    local file = io.open(filePath, "r")
    local mantidas = {}
    
    if file then
        for line in file:lines() do
            if line:sub(1,3) ~= "[X]" then table.insert(mantidas, line) end
        end
        file:close()
    end
    
    local fileW = io.open(filePath, "w")
    for _, l in ipairs(mantidas) do fileW:write(l .. "\n") end
    fileW:close()
    
    indiceTopo = 1
    CarregarLista()
end