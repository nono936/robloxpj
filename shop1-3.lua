local frame = script.Parent
local RS = game:GetService("ReplicatedStorage")
local Remote = RS:WaitForChild("BuyEvent")
local statusLabel = frame:WaitForChild("StatusLabel")
Remote.OnClientEvent:Connect(function(message)
	statusLabel.Text = "message: " .. message
end)
