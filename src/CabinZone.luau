--!strict
-- CabinZone: Smoothly muffles exterior storm audio and boosts interior rain-on-glass

local TweenService = game:GetService("TweenService")

local CabinZone = {}

local TWEEN_INFO = TweenInfo.new(0.8, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

function CabinZone.SetInteriorState(
	isInside: boolean,
	stormEqualizer: EqualizerSoundEffect,
	rainOnGlassSound: Sound
)
	local eqGoal = if isInside
		then { HighGain = -22, MidGain = -10, LowGain = 2 }
		else { HighGain = 0, MidGain = 0, LowGain = 0 }

	local glassVolumeGoal = { Volume = if isInside then 0.75 else 0.1 }

	TweenService:Create(stormEqualizer, TWEEN_INFO, eqGoal):Play()
	TweenService:Create(rainOnGlassSound, TWEEN_INFO, glassVolumeGoal):Play()
end

return CabinZone
