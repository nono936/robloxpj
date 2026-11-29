local SS = game:GetService("ServerStorage")
local items = SS:WaitForChild("Items")

local prices = {
	Sword = 50,
	Shield = 30,
	Potion = 25
}
local RS = game:GetService("ReplicatedStorage")
local Remote = RS:WaitForChild("BuyEvent")
Remote.OnServerEvent:Connect(function(player, item)
	if typeof(item) ~= "string" then
		return
	end
	local tool = items:FindFirstChild(item)
	local money = player.leaderstats.Money
	print(player.Name)
	local price = prices[item]
	if not price then
		print("error:Product does not exist, or the returned product has been disabled.")
		Remote:FireClient(player, "error:Product does not exist, or the returned product has been disabled.")
		return
	end
	if not tool then
		print("error:Item does not exist, or the returned item has been disabled.")
		Remote:FireClient(player, "error:Item does not exist, or the returned item has been disabled.")
		return
	end
	if money.Value >= price then
		money.Value -= price
	else
		print("error:You do not have enough money.")
		Remote:FireClient(player, "error:You do not have enough money.")
		return
	end

	local copy = tool:Clone()
	copy.Parent = player.Backpack
	print(price)
	Remote:FireClient(player, "Purchase successful!")

end)
