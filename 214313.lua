-- Script Agressivo de Busca "Dragon"
local player = game.Players.LocalPlayer
local backpack = player:FindFirstChild("Backpack")

-- Lista de lugares que o seu PC consegue acessar
local locais = {
    game.Workspace,
    game.ReplicatedStorage,
    game.Lighting,
    game.StarterPack,
    game.Teams
}

print("Iniciando busca profunda por 'Dragon'...")

for _, servico in pairs(locais) do
    for _, obj in pairs(servico:GetDescendants()) do
        -- Procura "Dragon" no nome (ignorando letras maiúsculas/minúsculas)
        if string.find(string.lower(obj.Name), "dragon") then
            pcall(function()
                -- Se for um item de usar (Tool), ele move para você
                if obj:IsA("Tool") then
                    obj.Parent = backpack
                    print("Sucesso: Item " .. obj.Name .. " movido para Backpack!")
                else
                    -- Se for um modelo/efeito, ele tenta clonar para você
                    local clone = obj:Clone()
                    clone.Parent = backpack
                    print("Sucesso: Objeto " .. obj.Name .. " clonado!")
                end
            end)
        end
    end
end

print("Busca finalizada. Verifique sua mochila!")
