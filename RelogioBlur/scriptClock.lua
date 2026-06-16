function Update()
    return
end

function AjustarTamanho()
    local escala = tonumber(SKIN:GetVariable('Escala'))
    
    local larguraBase = 260
    local alturaBase = 110
    
    local larguraFinal = larguraBase * escala
    local alturaFinal = alturaBase * escala
    local raio = 18 * escala
    
    local corFundo = SKIN:GetVariable('CorFundo')
    local corBorda = SKIN:GetVariable('CorBorda')
    
    -- Redesenha o fundo com as cores padronizadas
    SKIN:Bang('!SetOption', 'MeterFundo', 'Shape', 'Rectangle 0,0,'..larguraFinal..','..alturaFinal..','..raio..' | Fill Color '..corFundo..' | Stroke Color '..corBorda..' | StrokeWidth 1')
    
    SKIN:Bang('!SetOption', 'MeterFundo', 'W', larguraFinal)
    SKIN:Bang('!SetOption', 'MeterFundo', 'H', alturaFinal)
    
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

function RedimensionarScroll(direcao)
    local escala = tonumber(SKIN:GetVariable('Escala'))
    
    if direcao == "aumentar" then
        escala = escala + 0.1
    elseif direcao == "diminuir" then
        escala = escala - 0.1
        if escala < 0.6 then escala = 0.6 end
    end
    
    SKIN:Bang('!SetVariable', 'Escala', escala)
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Escala', escala, '#CURRENTPATH#Relogio.ini')
    
    AjustarTamanho()
end