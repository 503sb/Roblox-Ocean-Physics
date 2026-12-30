--!strict
-- BoatBuoyancy: Samples 4 hull points using WaveMath to stabilize yacht pitch & roll

local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local WaveMath = require(ReplicatedStorage:WaitForChild("WaveMath"))

local BoatBuoyancy = {}
BoatBuoyancy.__index = BoatBuoyancy

export type BuoyancyController = {
	Model: Model,
	HalfLength: number,
	HalfWidth: number,
	BaseWaterLevel: number,
	Smoothness: number,
	_connection: RBXScriptConnection?,
}

function BoatBuoyancy.new(model: Model, baseWaterLevel: number?): BuoyancyController
	local size = model:GetExtentsSize()
	local self = setmetatable({
		Model = model,
		HalfLength = size.Z * 0.4,
		HalfWidth = size.X * 0.4,
		BaseWaterLevel = baseWaterLevel or 0,
		Smoothness = 6,
		_connection = nil,
	}, BoatBuoyancy)
	return (self :: any) :: BuoyancyController
end

function BoatBuoyancy:Start()
	local primary = self.Model.PrimaryPart
	assert(primary, "Boat model must have a PrimaryPart assigned.")

	self._connection = RunService.Heartbeat:Connect(function(dt: number)
		local t = workspace:GetServerTimeNow()
		local cf = primary.CFrame

		local frontPos = (cf * CFrame.new(0, 0, -self.HalfLength)).Position
		local backPos = (cf * CFrame.new(0, 0, self.HalfLength)).Position
		local leftPos = (cf * CFrame.new(-self.HalfWidth, 0, 0)).Position
		local rightPos = (cf * CFrame.new(self.HalfWidth, 0, 0)).Position

		local hFront = WaveMath.GetHeight(frontPos.X, frontPos.Z, t, self.BaseWaterLevel)
		local hBack = WaveMath.GetHeight(backPos.X, backPos.Z, t, self.BaseWaterLevel)
		local hLeft = WaveMath.GetHeight(leftPos.X, leftPos.Z, t, self.BaseWaterLevel)
		local hRight = WaveMath.GetHeight(rightPos.X, rightPos.Z, t, self.BaseWaterLevel)

		local avgHeight = (hFront + hBack + hLeft + hRight) * 0.25
		local pitch = math.atan2(hFront - hBack, self.HalfLength * 2)
		local roll = math.atan2(hLeft - hRight, self.HalfWidth * 2)

		local _, yaw, _ = cf:ToOrientation()
		local targetCF = CFrame.new(cf.Position.X, avgHeight, cf.Position.Z)
			* CFrame.fromOrientation(pitch, yaw, roll)

		primary.CFrame = cf:Lerp(targetCF, math.clamp(dt * self.Smoothness, 0, 1))
	end)
end

function BoatBuoyancy:Stop()
	if self._connection then
		self._connection:Disconnect()
		self._connection = nil
	end
end

return BoatBuoyancy
