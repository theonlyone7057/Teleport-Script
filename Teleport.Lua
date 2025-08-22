local button = script.Parent
local folder = button.Parent 
local teleportPart = folder:WaitForChild("Teleport")

-- Table to store debounce per player so the part doesnt spam
local debounce = {}
local cooldown = 2 -- seconds for the cooldown

local function onTouch(otherPart)
	local character = otherPart.Parent
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	if humanoid then
		local player = game.Players:GetPlayerFromCharacter(character)
		if not player then return end

		-- Debounce check
		if debounce[player] and tick() - debounce[player] < cooldown then
			return
		end
		debounce[player] = tick()

		local root = character:FindFirstChild("HumanoidRootPart")
		if root then
			local size = teleportPart.Size
			local randomX = math.random(-size.X/2, size.X/2)
			local randomZ = math.random(-size.Z/2, size.Z/2)

			-- Make sure they appear just above the teleport part so u know they dont go spasming underground 
			local newPos = teleportPart.Position + Vector3.new(randomX, size.Y/2 + 3, randomZ)

			root.CFrame = CFrame.new(newPos)
		end
	end
end

button.Touched:Connect(onTouch)
