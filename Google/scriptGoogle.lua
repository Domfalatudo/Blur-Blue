function Update()
    return
end

function AjustarTamanho()
    local escala = tonumber(SKIN:GetVariable('Escala'))
    
    local larguraBase = 280
    local alturaBase = 80
    
    local larguraFinal = larguraBase * escala
    local alturaFinal = alturaBase * escala
    local raio = 18 * escala
    
    local corFundo = SKIN:GetVariable('CorFundo')
    local corBorda = SKIN:GetVariable('CorBorda')
    local corTexto = SKIN:GetVariable('CorTexto')
    local corSub = SKIN:GetVariable('CorSub')
    
    -- Redesenha o fundo com as cores padronizadas
    SKIN:Bang('!SetOption', 'MeterFundo', 'Shape', 
        'Rectangle 0,0,' .. larguraFinal .. ',' .. alturaFinal .. ',' .. raio .. 
        ' | Fill Color ' .. corFundo .. 
        ' | Stroke Color ' .. corBorda .. 
        ' | StrokeWidth ' .. (1 * escala))
    
    SKIN:Bang('!SetOption', 'MeterFundo', 'W', larguraFinal)
    SKIN:Bang('!SetOption', 'MeterFundo', 'H', alturaFinal)
    
    -- Reposiciona o título
    SKIN:Bang('!SetOption', 'MeterTituloGoogle', 'X', larguraFinal / 2)
    SKIN:Bang('!SetOption', 'MeterTituloGoogle', 'Y', 16 * escala)
    SKIN:Bang('!SetOption', 'MeterTituloGoogle', 'FontSize', 12 * escala)
    SKIN:Bang('!SetOption', 'MeterTituloGoogle', 'CharacterSpacing', 3 * escala)
    
    -- Reposiciona o campo de busca
    SKIN:Bang('!SetOption', 'MeterSearch', 'X', 12 * escala)
    SKIN:Bang('!SetOption', 'MeterSearch', 'Y', 52 * escala)
    SKIN:Bang('!SetOption', 'MeterSearch', 'FontSize', 9 * escala)
    SKIN:Bang('!SetOption', 'MeterSearch', 'CharacterSpacing', 1.5 * escala)
    
    -- Reposiciona o input text
    SKIN:Bang('!SetOption', 'measureInput', 'X', 16 * escala)
    SKIN:Bang('!SetOption', 'measureInput', 'Y', 50 * escala)
    SKIN:Bang('!SetOption', 'measureInput', 'W', 248 * escala)
    SKIN:Bang('!SetOption', 'measureInput', 'H', 16 * escala)
    SKIN:Bang('!SetOption', 'measureInput', 'FontSize', 10 * escala)
    
    
    
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

function RedimensionarScroll(direcao)
    local escala = tonumber(SKIN:GetVariable('Escala'))
    
    if direcao == "aumentar" then
        escala = escala + 0.1
    elseif direcao == "diminuir" then
        escala = escala - 0.1
        if escala < 0.5 then escala = 0.5 end
    end
    
    SKIN:Bang('!SetVariable', 'Escala', escala)
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Escala', escala, '#CURRENTPATH#Google.ini')
    
    AjustarTamanho()
end