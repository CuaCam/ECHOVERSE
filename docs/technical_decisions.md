# Technical decisions

1. GL Compatibility renderer: suits integrated graphics (Radeon Vega 8) and supports 2D lights.
2. 480x270 base resolution, nearest filtering, `canvas_items` stretch.
3. Physics interpolation on, so movement stays smooth above 60 Hz.
4. The test map is a hand-placed scene with a tiled background. TileMapLayer arrives in Phase 1.
