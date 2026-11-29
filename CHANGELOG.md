# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [1.6.0] - 2026-11-29

### Added

- Realistic signal model: terrain diffraction, ground reflection, foliage, buildings, vehicle hulls and rain
- Video resolution based on the link's data rate
- Interference between UAVs on the same frequency
- Jammers and signal relays, with Zeus Enhanced modules and functions for mission makers
- Relay mode for UAVs
- Slow fading, static and dropped frames as the signal weakens, and a black screen when the link is lost
- Lost link channel search: the terminal steps through the UAV's channels at full power to find it again, then after the timeout the UAV holds position, returns home or lands
- Satellite links depend on how much sky the operator can see
- Signal difficulty settings: range, weather, ambient noise, interference
- ISR link page with received power, SNR, noise and route
- ISR camera point readout, map marking and sharing on the map
- ISR loiter at camera point, laser code setting, targets sorted by distance
- ISR shows the UAV's waypoints, loiter circles and landing points
- ISR flight menu for the gunner when nobody is flying the UAV: move, loiter, altitude, speed, hold, return home and land
- Watch a friendly UAV's feed through your own terminal
- Battery hot swapping and charging in vehicles
- Swarm: single use attack drones, sent at targets one at a time, and moved, held or recalled together
- Air burst for kamikaze attacks with `arc_burstHeight`, Drone40 HE bursts at 1.5m
- Press Escape on the no signal screen to stop the search and disconnect
- Drones: fly any of your other UAVs from its own flight menu
- Dispatch: pick which of your UAVs attacks a sensor target
- ISR menu for the remote designators
- "Show Sensor Targets" ISR setting
- Unlock camera option in the ISR camera menu
- Localization for compat item names, actions and keybinds
- GitHub release workflow

### Changed

- Auto adjust now evaluates every frequency and power setting and picks the one with the best picture, instead of stepping up and down on signal thresholds
- Changing frequency or power manually turns auto adjust off
- "Move to grid" is now released when the camera is moved, "Lock to grid" stays locked
- Cases go into the vest or uniform when the backpack is full, before being dropped on the ground

### Fixed

- Deploying a UAV now connects the terminal to it
- Signal was calculated from near ground level instead of the terminal
- Rain attenuation only applied to the last segment of the signal path
- Sensor targets and laser codes not showing in ISR
- Disabling ISR had no effect on UAVs
- ISR not working for the gunner when another player is flying the UAV
- UAVs without ARC config never losing signal, and auto adjust choosing the wrong frequency and power
- Switching directly between UAVs kept tracking the first one
- Mini UAVs being lost when grabbed with a full inventory
- RC40 battery charge increasing every time it was fired
- RC40 UAVs possibly spawning on every machine in multiplayer
- Two players being able to pack the same UAV, and cases duplicating when moved while deploying
- UAV crew being left behind after packing
- IED drone pylons not updating on servers that restrict remote execution
- Entering the gunner view resetting marker channels for everyone
- Pack action showing on UAVs that can't be packed
- JIP clients resetting UAV frequency and power

## [1.5.3] - 2026-09-14

### Added

- Proper power settings added to the Bustard

### Fixed

- Packing issues with the Bustard
