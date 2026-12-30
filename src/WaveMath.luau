--!strict
-- WaveMath: Multi-directional 3-layer ocean wave height & surface normal module

local WaveMath = {}

export type WaveConfig = {
	Direction: Vector2,
	Amplitude: number,
	Frequency: number,
	Speed: number,
}

WaveMath.Layers = {
	w1 = { Direction = Vector2.new(1, 0.35).Unit, Amplitude = 1.8, Frequency = 0.045, Speed = 1.4 },
	w2 = { Direction = Vector2.new(-0.4, 0.9).Unit, Amplitude = 0.95, Frequency = 0.085, Speed = 2.1 },
	w3 = { Direction = Vector2.new(0.6, -0.8).Unit, Amplitude = 0.45, Frequency = 0.14, Speed = 2.8 },
}

local function evaluateLayer(x: number, z: number, t: number, layer: WaveConfig): number
	local phase = (x * layer.Direction.X + z * layer.Direction.Y) * layer.Frequency + (t * layer.Speed)
	return math.sin(phase) * layer.Amplitude
end

function WaveMath.GetHeight(x: number, z: number, t: number, baseLevel: number?): number
	local y = baseLevel or 0
	y += evaluateLayer(x, z, t, WaveMath.Layers.w1)
	y += evaluateLayer(x, z, t, WaveMath.Layers.w2)
	y += evaluateLayer(x, z, t, WaveMath.Layers.w3)
	return y
end

function WaveMath.GetNormal(x: number, z: number, t: number, sampleOffset: number?): Vector3
	local eps = sampleOffset or 1.0
	local hL = WaveMath.GetHeight(x - eps, z, t)
	local hR = WaveMath.GetHeight(x + eps, z, t)
	local hD = WaveMath.GetHeight(x, z - eps, t)
	local hU = WaveMath.GetHeight(x, z + eps, t)
	return Vector3.new(hL - hR, 2 * eps, hD - hU).Unit
end

return WaveMath
