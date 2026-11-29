local Players = game:GetService("Players")
local player = Players.LocalPlayer
local frame = script.Parent
local leaderstats = player:WaitForChild("leaderstats")
local money = leaderstats:WaitForChild("Money")
local moneyLabel = frame:WaitForChild("MoneyLabel")
moneyLabel.Text = "Money: " .. money.Value

money.Changed:Connect(function(value)
	moneyLabel.Text = "Money: " .. value
end)
