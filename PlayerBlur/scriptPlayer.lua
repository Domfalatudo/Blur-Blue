function Initialize()
end

function RedimensionarScroll(direcao)
    local atual = tonumber(SKIN:GetVariable('Escala'))
    local novo = atual

    if direcao == 'aumentar' then
        novo = atual + 0.05
    elseif direcao == 'diminuir' then
        novo = atual - 0.05
    end

    if novo < 0.5 then novo = 0.5 end
    if novo > 2.0 then novo = 2.0 end

    SKIN:Bang('!SetVariable', 'Escala', string.format('%.2f', novo))
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Escala', string.format('%.2f', novo), SKIN:GetVariable('CURRENTPATH') .. 'Player.ini')
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end