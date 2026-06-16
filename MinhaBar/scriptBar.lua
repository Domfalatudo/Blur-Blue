function Update()
    return
end

function AjustarTamanho()
    local escala = tonumber(SKIN:GetVariable('Escala'))
    
    local larguraBase = 310
    local alturaBase = 64
    
    local larguraFinal = larguraBase * escala
    local alturaFinal = alturaBase * escala
    local raio = 12 * escala
    
    local corFundo = SKIN:GetVariable('CorFundo')
    local corBorda = SKIN:GetVariable('CorBorda')
    
    -- Redesenha o fundo com as cores padronizadas
    SKIN:Bang('!SetOption', 'MeterFundo', 'Shape', 
        'Rectangle 0,0,' .. larguraFinal .. ',' .. alturaFinal .. ',' .. raio .. 
        ' | Fill Color ' .. corFundo .. 
        ' | Stroke Color ' .. corBorda .. 
        ' | StrokeWidth ' .. (1 * escala))
    
    SKIN:Bang('!SetOption', 'MeterFundo', 'W', larguraFinal)
    SKIN:Bang('!SetOption', 'MeterFundo', 'H', alturaFinal)
    
    -- Reposiciona e redimensiona os ícones
    local iconW = 40 * escala
    local iconH = 40 * escala
    local padding = 12 * escala
    local spacing = 6 * escala
    
    local icones = {'IconDiscord', 'IconSpotify', 'IconOpera', 'IconVsCode', 'IconWhatsapp', 'IconCalculadora'}
    
    for i, icone in ipairs(icones) do
        local x = padding + (iconW + spacing) * (i - 1)
        local y = (alturaFinal - iconH) / 2
        
        SKIN:Bang('!SetOption', icone, 'X', x)
        SKIN:Bang('!SetOption', icone, 'Y', y)
        SKIN:Bang('!SetOption', icone, 'W', iconW)
        SKIN:Bang('!SetOption', icone, 'H', iconH)
    end
    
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
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Escala', escala, '#CURRENTPATH#Widget.ini')
    
    AjustarTamanho()
end