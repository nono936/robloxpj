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
