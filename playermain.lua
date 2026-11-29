local frame = script.Parent
local RS = game:GetService("ReplicatedStorage")
local Remote = RS.BuyEvent
local buttons = {
	SwordButton = "Sword",
	ShieldButton = "Shield",
	PotionButton = "Potion"
}
for buttonName, itemName in pairs(buttons) do

	local button = frame:WaitForChild(buttonName)

	button.MouseButton1Click:Connect(function()
		Remote:FireServer(itemName)
	end)

end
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
local frame = script.Parent
local RS = game:GetService("ReplicatedStorage")
local Remote = RS:WaitForChild("BuyEvent")
local statusLabel = frame:WaitForChild("StatusLabel")
local successSound = frame:WaitForChild("SuccessSound")
local errorSound = frame:WaitForChild("ErrorSound")

Remote.OnClientEvent:Connect(function(message)
	statusLabel.Text = "message: " .. message

	if message == "Purchase successful!" then
		successSound:Play()
	else
		errorSound:Play()
	end
end)


local closebutton = Players.LocalPlayer.PlayerGui.ShopGui.ShopFrame.CloseButton
closebutton.MouseButton1Click:Connect(function()
	frame.Visible = false
end)
local openbutton = Players.LocalPlayer.PlayerGui.ShopGui.openFrame.OpenButton
openbutton.MouseButton1Click:Connect(function()
	frame.Visible = true
end)
