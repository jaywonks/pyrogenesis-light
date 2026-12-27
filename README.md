# Pyrogenesis with changeable light

A small extension of Pyrogenesis, the engine of [0 A.D.](https://play0ad.com) by Wildfire Games, for Release 28
(commit `a2cae4d69f`). It adds one script function to the session interface:

```js
Engine.Renderer_SetLightEnvironment({ "SunElevation": 0.6, "SunRotation": 0.2, "SunColor": { "r": 1, "g": 0.8, "b": 0.5, "a": 1 } });
```

Accepted: `SunElevation`, `SunRotation`, `SunColor`, `AmbientColor`, `FogColor`, `FogFactor`, `FogThickness`,
`Brightness`, `Contrast`, `Saturation`, `Bloom`, `WaterColor`, `WaterTint`. A colour needs all four of `r`, `g`, `b` and `a`. Only what is given changes. It is purely
visual and never touches the simulation. The light is also handed to the sky shader.

`light.patch` is the whole change; `test` holds a few lines that try it out. The workflow fetches the official source, applies it, builds the 64-bit Windows
engine and stores the engine together with its complete modified source.

This is an unofficial build, not made or endorsed by Wildfire Games. GPL 2.0 or later, like the engine.
