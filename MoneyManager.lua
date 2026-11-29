--***********************************************
-- MoneyManager.lua old
--***********************************************
--local Players = game:GetService("Players")

--Players.PlayerAdded:Connect(function(player)
--	local leaderstats = Instance.new("Folder")
--	leaderstats.Name = "leaderstats"
--	leaderstats.Parent = player
--
--	local money = Instance.new("IntValue")
--	money.Name = "Money"
--	money.Value = 100
--	money.Parent = leaderstats
--end)
--***********************************************
--***********************************************
--************************************************
--by nono015016
--update by nono015016
--#############################################
--start
--#############################################
local Players = game:GetService("Players")
local DSS = game:GetService("DataStoreService")
local moneyStore = DSS:GetDataStore("PlayerMoney")

Players.PlayerAdded:Connect(function(player)

	local success, result = pcall(function()
		return moneyStore:GetAsync(tostring(player.UserId))
	end)

	if not success then
		warn(result)
		return
	end

	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"

	local money = Instance.new("IntValue")
	money.Name = "Money"

	if result == nil then
		money.Value = 100
	else
		money.Value = result
	end

	money.Parent = leaderstats
	leaderstats.Parent = player

	print("Load successful!", money.Value)

end)

Players.PlayerRemoving:Connect(function(player)

	local leaderstats = player:FindFirstChild("leaderstats")

	if not leaderstats then
		return
	end

	local money = leaderstats:FindFirstChild("Money")

	if not money then
		return
	end

	local success, err = pcall(function()
		moneyStore:SetAsync(tostring(player.UserId), money.Value)
	end)

	if not success then
		warn(err)
	else
		print("Save successful!", money.Value)
	end

end)
