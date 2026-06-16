function Initialize()
    VerificarFoto()
end

function Update()
    return
end

function VerificarFoto()
    local caminho = SKIN:GetVariable('CaminhoDaFoto')
    if caminho == nil or caminho == '' then
        SKIN:Bang('!SetOption', 'MeterFundo', 'Hidden', '0')
        SKIN:Bang('!SetOption', 'MeterTextoMais', 'Hidden', '0')
        SKIN:Bang('!SetOption', 'MeterImagem', 'Hidden', '1')
        SKIN:Bang('!SetOption', 'MeterContainerBorda', 'Hidden', '1')
    else
        SKIN:Bang('!SetOption', 'MeterFundo', 'Hidden', '1')
        SKIN:Bang('!SetOption', 'MeterTextoMais', 'Hidden', '1')
        SKIN:Bang('!SetOption', 'MeterImagem', 'Hidden', '0')
        SKIN:Bang('!SetOption', 'MeterContainerBorda', 'Hidden', '0')
    end
    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end

function EscolherFoto()
    local currentPath = SKIN:GetVariable('CURRENTPATH')
    SKIN:Bang('["powershell.exe" "-Command" "Add-Type -AssemblyName System.Windows.Forms; $f = New-Object System.Windows.Forms.OpenFileDialog; $f.Filter = \'Imagens|*.jpg;*.png;*.jpeg;*.gif\'; if($f.ShowDialog() -eq \'OK\'){ & \'' .. SKIN:GetVariable('PROGRAMPATH') .. 'Rainmeter.exe\' \'!WriteKeyValue\' \'Variables\' \'CaminhoDaFoto\' $f.FileName \'' .. currentPath .. 'Widget.ini\'; & \'' .. SKIN:GetVariable('PROGRAMPATH') .. 'Rainmeter.exe\' \'!Refresh\' }"]')
end

function Redimensionar(direcao)
    local largura = tonumber(SKIN:GetVariable('Largura'))
    if direcao == 'aumentar' then largura = largura + 20
    elseif direcao == 'diminuir' then largura = largura - 20
        if largura < 100 then largura = 100 end
    end
    SKIN:Bang('!WriteKeyValue', 'Variables', 'Largura', largura)
    SKIN:Bang('!SetVariable', 'Largura', largura)
    SKIN:Bang('!UpdateMeter', 'MeterImagem')
    SKIN:Bang('!UpdateMeter', 'MeterContainerBorda')
    SKIN:Bang('!Redraw')
end

function CriarNovoWidget()
    local skinsPath = SKIN:GetVariable('SKINSPATH')
    skinsPath = string.gsub(skinsPath, "\\\\", "\\")
    local currentFolder = SKIN:GetVariable('SkinName')
    currentFolder = string.match(currentFolder, "([^\\]+)$") or currentFolder
    local i = 2
    while true do
        local checkPath = skinsPath .. currentFolder .. "_" .. i .. "\\Widget.ini"
        local f = io.open(checkPath, "r")
        if f then
            f:close()
            i = i + 1
        else
            break
        end
    end
    local novaPastaName = currentFolder .. "_" .. i
    local origem = skinsPath .. currentFolder
    local destino = skinsPath .. novaPastaName
    local comandoCopia = 'xcopy "' .. origem .. '" "' .. destino .. '" /E /I /Y'
    local comandoLimpeza = 'powershell -Command "(Get-Content \'' .. destino .. '\\Widget.ini\') -replace \'CaminhoDaFoto=.*\', \'CaminhoDaFoto=\' | Set-Content \'' .. destino .. '\\Widget.ini\'"'
    os.execute(comandoCopia)
    os.execute(comandoLimpeza)
    SKIN:Bang('!RefreshApp')
    SKIN:Bang('!ActivateConfig', novaPastaName, 'Widget.ini')
end