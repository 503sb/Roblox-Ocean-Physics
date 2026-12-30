# Roblox-Ocean-Physics
# 🌊 Roblox Ocean Physics & Dynamic Weather Toolkit

A lightweight, modular **Luau** physics and environmental simulation library for **Roblox Studio**. Built to provide realistic multi-layered ocean waves, boat buoyancy, dynamic storm atmospheres, and spatial cabin audio occlusion with minimal performance overhead.

![License](https://img.shields.io/badge/license-MIT-blue.svg)
![Language](https://img.shields.io/badge/language-Luau-00A2FF.svg)
![Status](https://img.shields.io/badge/status-Active%20Development-brightgreen.svg)

## ✨ Key Features

- **Multi-Directional Wave Math (`WaveMath`):** Combines three directional wave layers (`w1`, `w2`, `w3`) for organic, non-repeating ocean motion using skinned mesh bones (tested smoothly at 77–106 FPS with 225 ocean bones).
- **Realistic Boat Buoyancy (`BoatBuoyancy`):** Real-time surface height sampling and pitch/roll alignment for yachts and small vessels.
- **Cabin Audio Occlusion (`CabinZone`):** Dynamically muffles exterior storm, wind, and thunder audio while emphasizing interior rain-on-glass effects using `EqualizerSoundEffect` and `TweenService`.
- **Dynamic Storm & Lighting:** Modular atmosphere controller for rain, lightning flashes, and water reflections (`OceanReflections`).

## 🚀 Quick Start

1. Download or clone the modules from the `/src` directory.
2. Place `WaveMath` inside `ReplicatedStorage`.
3. Place `BoatBuoyancy` and `CabinZone` scripts in their respective vehicle/environment hierarchies.
4. Configure wave amplitude, frequency, and audio dampening values in the module headers.

## 🛠️ Roadmap

- [x] Core 3-layer directional wave math & height sampling
- [x] Yacht buoyancy & pitch/roll stabilization
- [x] Cabin audio occlusion & rain-on-glass transitions
- [ ] Client-server wave synchronization optimization for high-ping players
- [ ] Automated unit tests and full API documentation

## 📄 License

Distributed under the **MIT License**. See `LICENSE` for more information.
