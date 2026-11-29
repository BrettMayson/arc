# ARC - Advanced Remote Control

[View on GitHub](https://github.com/BrettMayson/arc)

A comprehensive UAV control system for Arma 3 that revolutionizes how players interact with unmanned vehicles. ARC transforms UAV gameplay with battery management, realistic signal simulation, and an advanced ISR system.

## Features

### Deployable UAV Items

- UAVs are magazines that go in backpacks, not entire backpacks
- Extra backpack space for a few spare batteries

### Signal & Connectivity System

Vanilla UAVs have a perfect link at any range. In ARC, every link is simulated:

- **Line of Sight (LOS)** links are traced from the operator's terminal to the UAV
  - Free space loss, and ground reflection when antennas are low
  - Terrain diffraction over ridges, lower frequencies bend over hills better
  - Foliage and buildings absorb the signal, higher frequencies suffer more
  - Rain weakens the signal and soaks foliage
  - Operating from inside a vehicle's hull costs signal
- **Satellite (SAT)** links for large UAVs need the operator's terminal to see the sky
- Video resolution comes from the link's data rate, higher bands carry more but reach less far
- Other UAVs on the same frequency interfere with each other, and jammers can deny whole bands
- Relays, either UAVs in relay mode or placed objects, extend the range
- Auto adjust picks the frequency and power with the best picture, avoiding busy and jammed channels
- The picture degrades with static and dropped frames before the link is lost
- When the link is lost, the terminal searches the UAV's channels at full power to find it again, also when first connecting
- If nothing is found before the timeout, the UAV holds position, returns home or lands (configurable)

### Persistent Battery System

- Recoverable batteries when packing UAVs
- Battery level is retained when removing batteries from UAVs
- Swap a partly drained battery for a fresh one
- Spare batteries charge while you ride in a vehicle with its engine running

### Advanced ISR System

- Control UAV transmission settings (frequency, power, relay mode)
- Link page showing received power, SNR, noise and route
- Camera point (SPI) readout with grid, range and elevation, and mark it on the map
- Friendly camera points are shared on the map
- Loiter at the camera point
- The UAV's waypoints, loiter circles and landing points drawn in the view
- Flight menu for the gunner when nobody is in the pilot seat: move to or loiter at the camera point, loiter radius, altitude, speed, hold, return home and land
- Set the designator's ACE laser code
- Targets sorted by distance, snap to targets and grids, toggle markers, adjust units
- Watch a friendly UAV's feed through your own terminal, limited by your own link to it

### ACE3 Interaction

- Arm the Bustard with any weapon
- Arm the IED drone with any configuration

## Mission Makers

### Settings

Signal difficulty, interference, lost link behaviour and battery charging are CBA settings, under ARC - Signal, ARC - ISR and ARC - Batteries.

### Jammers and Relays

Zeus Enhanced modules are included under ARC, or use the functions from any machine:

```sqf
// Jam 2.4 GHz with 100 W
[jammer_1, true, 100, [2300, 2500]] call arc_signal_fnc_setJammer;
// Turn it off
[jammer_1, false] call arc_signal_fnc_setJammer;
// A radio mast relaying for BLUFOR, sideUnknown relays for anyone
[mast_1, true, west] call arc_signal_fnc_setRelay;
```

Jammers and relays only work while the object is in the world: destroying, deleting or hiding it (loading it into ACE cargo, for example) takes it off the air, and it comes back if it is unloaded.

### Config

| Property | Class | Description |
|---|---|---|
| `arc_mode` | UAV | `"LOS"` or `"SAT"` |
| `arc_freq[]` / `arc_defaultFreq` | UAV | Frequency options and default (MHz) |
| `arc_power[]` / `arc_defaultPower` | UAV | Power options and default (mW) |
| `arc_antennaLoss` | Vehicle | Loss (dB) for an operator inside, 0 or negative for vehicles with an external antenna |

## Contributing

Contributions are welcome!

Compats for any decently popular mods are appreciated!
