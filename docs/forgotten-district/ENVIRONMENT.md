# Environment specification
## Vision
A fictional modern city abandoned for 20 years, surrounded by hills. Realistic weathered concrete, steel and glass, vegetation reclaiming roads and towers. Cinematic isolation rather than total destruction. FPV freestyle, racing, exploration and training.

## World
1500 x 1500 m, 2.25 km², 74 buildings, tallest 180 m. Flat urban core with surrounding hills. Late afternoon overcast/light fog default; optional morning fog, golden hour and dusk. Main boulevards 25–35 m wide; racing streets 12–20 m.

## Districts
- A northwest: skyscraper district, 12 towers, 60–180 m; rooftop helipads, broken windows, skybridges, accessible mechanical floors.
- B northeast: 20 residential towers, 25–50 m; balconies, courtyards, alleys.
- C west-central: five-storey mall, 100 x 80 m, central atrium, escalators, broken glass roof, underground parking.
- D east-central: three unfinished towers, 60–100 m, exposed floors, cranes, scaffolding, elevator shafts.
- E southwest: elevated four-lane highway, ramps, abandoned cars, damaged barriers and partial collapse.
- F southeast: warehouses, factories, shipping containers, chimneys and ventilation pipes.
- Distribute commercial and small buildings throughout districts. Maintain continuous road network and navigable airspace.

## Building schedule
|Type|Count|Height m|Footprint m|
|---|---:|---|---|
|Landmark|1|180|45 x 45|
|Office tower|11|80–140|35 x 40|
|Apartment|20|25–50|25 x 35|
|Commercial|15|12–25|25 x 30|
|Unfinished tower|3|60–100|40 x 40|
|Mall|1|25|100 x 80|
|Warehouse|8|8–15|60 x 40|
|Small building|15|5–12|15 x 20|

Landmark: 45 floors at 4 m each; partially missing facade, rooftop helipad and antennas, accessible mechanical floors, elevator shaft and skybridge. Only selected floors need detailed interiors.

## Flight clearances
Broken windows 1.5–3 m; narrow building gaps 3–6 m; wide gaps 10–20 m; corridors 2–4 m; elevator shafts 3–5 m; highway underpasses 5–8 m. Verify against actual drone collider and speed. Include rooftop dives, skybridge loops, crane orbits, indoor atrium routes, low altitude highway racing and beginner warehouse routes.

## Visual direction
PBR weathered concrete #85857B, dark steel #41474A, dirty glass #53696D, rust #86583E, vegetation #536044, asphalt #343638. Cracks, moss, water stains, broken glass, debris, abandoned vehicles. Preserve structural variety; not every building should be destroyed. Ambient wind, birds, metal creaks and indoor echoes.

## Modular assets (104 proposed variants)
Walls 12; windows 8; pillars/beams 6; floor/ceiling 6; rooftop structures 8; stairs/escalators 5; roads/intersections 10; vehicles 8; street/traffic lights 6; vegetation 12; rubble 10; industrial equipment 8; bridges 5. Reuse modular pieces with material and damage variations.

## Technical targets
Godot 4 Forward+, Blender Python, GLB/glTF, 1 unit = 1 m, 250 m world chunks, 3–4 LOD levels, 1K–2K standard textures and up to 4K landmark textures, simplified static collision, MultiMesh vegetation, occlusion and distance culling, hybrid baked/dynamic lighting. Target 60–120 FPS subject to hardware testing. Avoid detailed inaccessible interiors.

## Build sequence
1. Blockout terrain, roads and tower geometry in 500 x 500 m prototype.
2. Test existing drone controller, routes and collisions.
3. Build reusable architecture modules.
4. Add landmark, mall, construction and highway assets.
5. Add materials, vegetation, vehicles, debris and lighting.
6. Add races, spawn points and freestyle challenges.
7. Expand to full city and optimize chunk loading and LODs.
