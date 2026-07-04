local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
	Name = "Nft buyer",
	LoadingTitle = "By arafscripts",
	LoadingSubtitle = "Nft buyer",
	ConfigurationSaving = {Enabled = false}
})

-- Tabs
local BuyTab = Window:CreateTab("Buy Items", 4483362458)
local DropTab = Window:CreateTab("Drop Items", 4483362458)
local SellTab = Window:CreateTab("Sell Items", 4483362458)
local MiniBoxTab = Window:CreateTab("Mini Box", 4483362458)
local NFTTab = Window:CreateTab("NFT Buyer", 4483362458)

-- Variables
local buyItem = ""
local dropItem = ""
local sellItem = ""

local buyLoop = false
local dropLoop = false
local sellLoop = false
local xoxBuyLoop = false
local lenayBuyLoop = false

local nftDelay = 0.08  -- Fixed fast speed

local remotes = game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents")

-------------------------------------------------
-- BUY TAB
-------------------------------------------------

BuyTab:CreateInput({
	Name = "Item To Buy",
	PlaceholderText = "Example: 8Bit Pineapple",
	RemoveTextAfterFocusLost = false,
	Callback = function(text)
		buyItem = text
	end
})

BuyTab:CreateButton({
	Name = "Buy Item",
	Callback = function()
		if buyItem ~= "" then
			remotes:WaitForChild("BuyItemCash"):FireServer(buyItem)
		end
	end
})

BuyTab:CreateToggle({
	Name = "Auto Buy Loop",
	CurrentValue = false,
	Callback = function(v)
		buyLoop = v
		while buyLoop do
			if buyItem ~= "" then
				remotes:WaitForChild("BuyItemCash"):FireServer(buyItem)
			end
			task.wait(0.5)
		end
	end
})

-------------------------------------------------
-- DROP TAB
-------------------------------------------------

DropTab:CreateInput({
	Name = "Item To Drop",
	PlaceholderText = "Example: Simple Dimple",
	RemoveTextAfterFocusLost = false,
	Callback = function(text)
		dropItem = text
	end
})

DropTab:CreateToggle({
	Name = "Auto Drop Loop",
	CurrentValue = false,
	Callback = function(v)
		dropLoop = v
		while dropLoop do
			if dropItem ~= "" then
				remotes:WaitForChild("Equip"):FireServer(dropItem)
				task.wait(0.1)
				remotes:WaitForChild("Drop"):FireServer(dropItem)
			end
			task.wait(0.5)
		end
	end
})

-------------------------------------------------
-- SELL TAB
-------------------------------------------------

SellTab:CreateInput({
	Name = "Item To Sell",
	PlaceholderText = "Example: Simple Dimple",
	RemoveTextAfterFocusLost = false,
	Callback = function(text)
		sellItem = text
	end
})

SellTab:CreateButton({
	Name = "Sell Item",
	Callback = function()
		if sellItem ~= "" then
			remotes:WaitForChild("Equip"):FireServer(sellItem)
			task.wait(0.1)
			remotes:WaitForChild("Sell"):FireServer(sellItem)
		end
	end
})

SellTab:CreateToggle({
	Name = "Auto Sell Loop",
	CurrentValue = false,
	Callback = function(v)
		sellLoop = v
		while sellLoop do
			if sellItem ~= "" then
				remotes:WaitForChild("Equip"):FireServer(sellItem)
				task.wait(0.1)
				remotes:WaitForChild("Sell"):FireServer(sellItem)
			end
			task.wait(0.5)
		end
	end
})

-------------------------------------------------
-- MINI BOX TAB
-------------------------------------------------

local burstCount = 5

MiniBoxTab:CreateSlider({
	Name = "Drop Amount",
	Range = {1,10},
	Increment = 1,
	Suffix = "Times",
	CurrentValue = 5,
	Callback = function(v)
		burstCount = v
	end
})

MiniBoxTab:CreateButton({
	Name = "Float + Drop Mini Box",
	Callback = function()
		local player = game.Players.LocalPlayer
		local char = player.Character or player.CharacterAdded:Wait()
		local hrp = char:WaitForChild("HumanoidRootPart")

		local bodyVel = Instance.new("BodyVelocity")
		bodyVel.Velocity = Vector3.new(0,30,0)
		bodyVel.MaxForce = Vector3.new(0,10000,0)
		bodyVel.Parent = hrp

		task.wait(0.5)

		for i = 1, burstCount do
			remotes:WaitForChild("Equip"):FireServer("Mini Box")
			task.wait(0.12)
			remotes:WaitForChild("Drop"):FireServer("Mini Box")
		end

		bodyVel:Destroy()
	end
})

-------------------------------------------------
-- NFT BUYER TAB (Fixed 0.08 speed)
-------------------------------------------------

NFTTab:CreateToggle({
	Name = "XOX Buyer",
	CurrentValue = false,
	Callback = function(v)
		xoxBuyLoop = v
		while xoxBuyLoop do
			local args = {
				[1] = "XOX",
				[2] = 0,
				[3] = 1
			}
			remotes:WaitForChild("BuyItemCash"):FireServer(unpack(args))
			task.wait(nftDelay)
		end
	end
})

NFTTab:CreateToggle({
	Name = "Lenay Buyer",
	CurrentValue = false,
	Callback = function(v)
		lenayBuyLoop = v
		while lenayBuyLoop do
			local args = {
				[1] = "Lenay",
				[2] = 0,
				[3] = 1
			}
			remotes:WaitForChild("BuyItemCash"):FireServer(unpack(args))
			task.wait(nftDelay)
		end
	end
}) 
