local Players = game:GetService("Players")
local DSS = game:GetService("DataStoreService")
local SS = game:GetService("ServerStorage")
local RS = game:GetService("ReplicatedStorage")

local playerData = DSS:GetDataStore("PlayerData")
local items = SS:WaitForChild("Items")
local Remote = RS:WaitForChild("BuyEvent")

local prices = {
	Sword = 50,
	Shield = 30,
	Potion = 25
}

local loadedPlayers = {}
local cooldowns = {}

local function save(player)
	local id = tostring(player.UserId)
	if not loadedPlayers[id] then
		return
	end

	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then
		return
	end

	local money = leaderstats:FindFirstChild("Money")
	if not money then
		return
	end

	local myItems = {}
	for _, tool in pairs(player.StarterGear:GetChildren()) do
		table.insert(myItems, tool.Name)
	end

	local data = {
		Money = money.Value,
		LastDate = player:GetAttribute("LastDate") or "",
		Items = myItems
	}

	local success, err = pcall(function()
		playerData:SetAsync(id, data)
	end)

	if not success then
		warn(err)
	else
		print("Save successful!", money.Value)
	end
end

Players.PlayerAdded:Connect(function(player)
	local id = tostring(player.UserId)

	local success, result = pcall(function()
		return playerData:GetAsync(id)
	end)

	if not success then
		warn(result)
		player:Kick("Data load failed, please rejoin.")
		return
	end

	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local money = Instance.new("IntValue")
	money.Name = "Money"

	local lastDate = ""
	local savedItems = {}

	if type(result) == "table" then
		money.Value = result.Money or 100
		lastDate = result.LastDate or ""
		savedItems = result.Items or {}
	elseif type(result) == "number" then
		money.Value = result
	else
		money.Value = 100
	end

	money.Parent = leaderstats
	leaderstats.Parent = player

	for _, itemName in pairs(savedItems) do
		local tool = items:FindFirstChild(itemName)
		if tool then
			local copy1 = tool:Clone()
			copy1.Parent = player.StarterGear

			local copy2 = tool:Clone()
			copy2.Parent = player.Backpack
		end
	end

	loadedPlayers[id] = true

	print("Load successful!", money.Value)

	local today = os.date("!%Y-%m-%d")
	if lastDate ~= today then
		money.Value += 100
		player:SetAttribute("LastDate", today)
		print("Daily reward received!")
	else
		player:SetAttribute("LastDate", lastDate)
	end

	while player.Parent == Players do
		task.wait(5)
		if player.Parent ~= Players then
			break
		end
		money.Value += 1
	end
end)

Players.PlayerRemoving:Connect(function(player)
	save(player)
	local id = tostring(player.UserId)
	loadedPlayers[id] = nil
	cooldowns[id] = nil
end)

game:BindToClose(function()
	for _, player in pairs(Players:GetPlayers()) do
		save(player)
	end
	task.wait(2)
end)

Remote.OnServerEvent:Connect(function(player, item)
	if typeof(item) ~= "string" then
		return
	end

	local id = tostring(player.UserId)
	if cooldowns[id] then
		return
	end
	cooldowns[id] = true
	task.delay(0.5, function()
		cooldowns[id] = nil
	end)

	local leaderstats = player:FindFirstChild("leaderstats")
	if not leaderstats then
		return
	end

	local money = leaderstats:FindFirstChild("Money")
	if not money then
		return
	end

	local tool = items:FindFirstChild(item)
	local price = prices[item]

	if not price then
		Remote:FireClient(player, "error:Product does not exist, or the returned product has been disabled.")
		return
	end

	if not tool then
		Remote:FireClient(player, "error:Item does not exist, or the returned item has been disabled.")
		return
	end

	if money.Value >= price then
		money.Value -= price

		local copy1 = tool:Clone()
		copy1.Parent = player.Backpack

		local copy2 = tool:Clone()
		copy2.Parent = player.StarterGear

		Remote:FireClient(player, "Purchase successful!")
	else
		Remote:FireClient(player, "error:You do not have enough money.")
	end
end)
