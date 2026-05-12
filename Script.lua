--[[
    🔥 TELEPORTE 3.3 - EDIÇÃO DARK PREMIUM 🔥
    Estrutura 100% segura, com rotação 180° e minimizar funcional
]]

local player = game:GetService("Players").LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()
local TweenService = game:GetService("TweenService")

-- Variáveis principais
local posicaoBase = nil
local posicaoDestino = nil
local minimizado = false

-- Carregar posições salvas
local function carregarPosicoes()
    if player:GetAttribute("Teleport_Base") then
        local x = player:GetAttribute("Teleport_Base_X")
        local y = player:GetAttribute("Teleport_Base_Y")
        local z = player:GetAttribute("Teleport_Base_Z")
        if x and y and z then
            posicaoBase = Vector3.new(x, y, z)
        end
    end
    if player:GetAttribute("Teleport_Destino") then
        local x = player:GetAttribute("Teleport_Destino_X")
        local y = player:GetAttribute("Teleport_Destino_Y")
        local z = player:GetAttribute("Teleport_Destino_Z")
        if x and y and z then
            posicaoDestino = Vector3.new(x, y, z)
        end
    end
    atualizarUI()
end

local function salvarPosicoes()
    if posicaoBase then
        player:SetAttribute("Teleport_Base", true)
        player:SetAttribute("Teleport_Base_X", posicaoBase.X)
        player:SetAttribute("Teleport_Base_Y", posicaoBase.Y)
        player:SetAttribute("Teleport_Base_Z", posicaoBase.Z)
    else
        player:SetAttribute("Teleport_Base", false)
    end
    if posicaoDestino then
        player:SetAttribute("Teleport_Destino", true)
        player:SetAttribute("Teleport_Destino_X", posicaoDestino.X)
        player:SetAttribute("Teleport_Destino_Y", posicaoDestino.Y)
        player:SetAttribute("Teleport_Destino_Z", posicaoDestino.Z)
    else
        player:SetAttribute("Teleport_Destino", false)
    end
end

local function teleportTo(position)
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp then
        hrp.CFrame = CFrame.new(position)
        return true
    end
    return false
end

-- ==============================================
-- INTERFACE GRÁFICA
-- ==============================================
local screen = Instance.new("ScreenGui")
screen.Name = "TeleportPremium"
screen.Parent = player:WaitForChild("PlayerGui")
screen.ResetOnSpawn = false

-- FRAME PRINCIPAL
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 280, 0, 340)
mainFrame.Position = UDim2.new(0, 15, 0, 100)
mainFrame.BackgroundColor3 = Color3.fromRGB(12, 12, 18)
mainFrame.BackgroundTransparency = 0.05
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screen

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 16)
corner.Parent = mainFrame

-- BARRA DE TÍTULO
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 16)
titleCorner.Parent = titleBar

-- ÍCONE
local icon = Instance.new("TextLabel")
icon.Size = UDim2.new(0, 40, 1, 0)
icon.Position = UDim2.new(0, 15, 0, 0)
icon.Text = "🌀"
icon.TextColor3 = Color3.fromRGB(150, 100, 255)
icon.BackgroundTransparency = 1
icon.Font = Enum.Font.GothamBold
icon.TextSize = 24
icon.Parent = titleBar

-- TÍTULO
local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(0, 130, 1, 0)
titleText.Position = UDim2.new(0, 60, 0, 0)
titleText.Text = "TELEPORTE"
titleText.TextColor3 = Color3.fromRGB(255, 255, 255)
titleText.BackgroundTransparency = 1
titleText.Font = Enum.Font.GothamBold
titleText.TextSize = 18
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

-- BOTÕES minimizar e fechar
local minBtn = Instance.new("TextButton")
minBtn.Size = UDim2.new(0, 35, 0, 35)
minBtn.Position = UDim2.new(1, -85, 0, 8)
minBtn.Text = "−"
minBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
minBtn.Font = Enum.Font.GothamBold
minBtn.TextSize = 22
minBtn.BorderSizePixel = 0
minBtn.Parent = titleBar

local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 8)
minCorner.Parent = minBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 35, 0, 35)
closeBtn.Position = UDim2.new(1, -45, 0, 8)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 50)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 16
closeBtn.BorderSizePixel = 0
closeBtn.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeBtn

closeBtn.MouseButton1Click:Connect(function()
    screen:Destroy()
end)

-- CONTAINER DOS BOTÕES
local container = Instance.new("Frame")
container.Size = UDim2.new(1, -30, 1, -70)
container.Position = UDim2.new(0, 15, 0, 60)
container.BackgroundTransparency = 1
container.Parent = mainFrame

-- FUNÇÃO CRIAR BOTÃO
local function criarBotao(texto, cor, y, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 48)
    btn.Position = UDim2.new(0, 0, 0, y)
    btn.Text = texto
    btn.BackgroundColor3 = cor
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 15
    btn.BorderSizePixel = 0
    btn.Parent = container

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn

    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- CRIAR BOTÕES FUNCIONAIS
local btnBase = criarBotao("🏠 SALVAR BASE", Color3.fromRGB(30, 30, 45), 0, function()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp then
        posicaoBase = hrp.Position
        salvarPosicoes()
        atualizarUI()
        btnBase.Text = "✅ BASE SALVA!"
        task.wait(0.5)
        btnBase.Text = "🏠 SALVAR BASE"
    end
end)

local btnDestino = criarBotao("🎯 SALVAR DESTINO", Color3.fromRGB(30, 30, 45), 55, function()
    local hrp = character:FindFirstChild("HumanoidRootPart")
    if hrp then
        posicaoDestino = hrp.Position
        salvarPosicoes()
        atualizarUI()
        btnDestino.Text = "✅ DESTINO SALVO!"
        task.wait(0.5)
        btnDestino.Text = "🎯 SALVAR DESTINO"
    end
end)

local btnIr = criarBotao("🌀 IR AO DESTINO", Color3.fromRGB(80, 50, 150), 120, function()
    if not posicaoBase or not posicaoDestino then
        btnIr.Text = "❌ SALVE OS PONTOS!"
        task.wait(1)
        btnIr.Text = "🌀 IR AO DESTINO"
        return
    end
    if teleportTo(posicaoDestino) then
        btnIr.BackgroundColor3 = Color3.fromRGB(100, 80, 200)
        btnIr.Text = "✅ TELEPORTADO!"
        task.wait(1)
        btnIr.BackgroundColor3 = Color3.fromRGB(80, 50, 150)
        btnIr.Text = "🌀 IR AO DESTINO"
    end
end)

local btnVoltar = criarBotao("🏠 VOLTAR PARA BASE", Color3.fromRGB(180, 100, 30), 185, function()
    if not posicaoBase then
        btnVoltar.Text = "❌ SALVE A BASE!"
        task.wait(1)
        btnVoltar.Text = "🏠 VOLTAR PARA BASE"
        return
    end
    if teleportTo(posicaoBase) then
        btnVoltar.BackgroundColor3 = Color3.fromRGB(200, 130, 50)
        btnVoltar.Text = "✅ VOLTOU!"
        task.wait(1)
        btnVoltar.BackgroundColor3 = Color3.fromRGB(180, 100, 30)
        btnVoltar.Text = "🏠 VOLTAR PARA BASE"
    end
end)

-- STATUS
local statusFrame = Instance.new("Frame")
statusFrame.Size = UDim2.new(1, -30, 0, 36)
statusFrame.Position = UDim2.new(0, 15, 1, -46)
statusFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 26)
statusFrame.BackgroundTransparency = 0.3
statusFrame.BorderSizePixel = 0
statusFrame.Parent = mainFrame

local statusCorner = Instance.new("UICorner")
statusCorner.CornerRadius = UDim.new(0, 8)
statusCorner.Parent = statusFrame

local statusText = Instance.new("TextLabel")
statusText.Size = UDim2.new(1, -20, 1, 0)
statusText.Position = UDim2.new(0, 10, 0, 0)
statusText.Text = "⚪ Nenhum ponto salvo"
statusText.TextColor3 = Color3.fromRGB(150, 150, 150)
statusText.BackgroundTransparency = 1
statusText.Font = Enum.Font.Gotham
statusText.TextSize = 12
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.Parent = statusFrame

local statusIcon = Instance.new("TextLabel")
statusIcon.Size = UDim2.new(0, 25, 1, 0)
statusIcon.Position = UDim2.new(0, 0, 0, 0)
statusIcon.Text = "●"
statusIcon.TextColor3 = Color3.fromRGB(150, 150, 150)
statusIcon.BackgroundTransparency = 1
statusIcon.Font = Enum.Font.GothamBold
statusIcon.TextSize = 12
statusIcon.Parent = statusFrame

-- Atualizar UI
function atualizarUI()
    if posicaoBase and posicaoDestino then
        statusText.Text = "  Pontos salvos! Teleporte ativado"
        statusText.TextColor3 = Color3.fromRGB(100, 255, 100)
        statusIcon.TextColor3 = Color3.fromRGB(100, 255, 100)
        btnBase.BackgroundColor3 = Color3.fromRGB(40, 70, 40)
        btnDestino.BackgroundColor3 = Color3.fromRGB(40, 70, 40)
    elseif posicaoBase then
        statusText.Text = "  Base salva. Salve o destino!"
        statusText.TextColor3 = Color3.fromRGB(255, 200, 100)
        statusIcon.TextColor3 = Color3.fromRGB(255, 200, 100)
        btnBase.BackgroundColor3 = Color3.fromRGB(40, 70, 40)
        btnDestino.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    elseif posicaoDestino then
        statusText.Text = "  Destino salvo. Salve a base!"
        statusText.TextColor3 = Color3.fromRGB(255, 200, 100)
        statusIcon.TextColor3 = Color3.fromRGB(255, 200, 100)
        btnBase.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
        btnDestino.BackgroundColor3 = Color3.fromRGB(40, 70, 40)
    else
        statusText.Text = "  Nenhum ponto salvo"
        statusText.TextColor3 = Color3.fromRGB(150, 150, 150)
        statusIcon.TextColor3 = Color3.fromRGB(150, 150, 150)
        btnBase.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
        btnDestino.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    end
end

-- ==============================================
-- BOTÃO MINIMIZAR (COM TUDO QUE PRECISA JÁ CRIADO)
-- ==============================================
minBtn.MouseButton1Click:Connect(function()
    -- ROTAÇÃO DO ÍCONE
    local tween = TweenService:Create(icon, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Rotation = icon.Rotation + 360
    })
    tween:Play()

    minimizado = not minimizado
    if minimizado then
        mainFrame.Size = UDim2.new(0, 280, 0, 50)
        container.Visible = false
        statusFrame.Visible = false
        minBtn.Text = "+"
    else
        mainFrame.Size = UDim2.new(0, 280, 0, 340)
        container.Visible = true
        statusFrame.Visible = true
        minBtn.Text = "−"
    end
end)

-- ==============================================
-- FINALIZAÇÃO
-- ==============================================
carregarPosicoes()
atualizarUI()

print("✅ MENU TELEPORTE CORRIGIDO - Estrutura 100% segura carregada.")
