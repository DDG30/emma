local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local highlightsEnabled = false

-- Function to add highlight
local function addHighlight(character)
    if character:FindFirstChild("PlayerHighlight") then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "PlayerHighlight"
    highlight.Adornee = character
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.Parent = character
end

-- Function to remove highlight
local function removeHighlight(character)
    local highlight = character:FindFirstChild("PlayerHighlight")
    if highlight then
        highlight:Destroy()
    end
end

-- Toggle highlights for all players
local function toggleHighlights()
    highlightsEnabled = not highlightsEnabled

    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            if highlightsEnabled then
                addHighlight(player.Character)
            else
                removeHighlight(player.Character)
            end
        end
    end
end

-- Handle key press
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.B then
        toggleHighlights()
    end
end)

-- Handle respawns
Players.PlayerAdded:Connect(function(player)
    player.CharacterAdded:Connect(function(character)
        task.wait(1)
        if highlightsEnabled then
            addHighlight(character)
        end
    end)
end)

for _, player in ipairs(Players:GetPlayers()) do
    player.CharacterAdded:Connect(function(character)
        task.wait(1)
        if highlightsEnabled then
            addHighlight(character)
        end
    end)
end
