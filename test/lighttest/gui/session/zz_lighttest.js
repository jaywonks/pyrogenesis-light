registerPlayersInitHandler(() => {
	const lights = {
		"day": { "SunElevation": 0.9, "FogColor": { "r": 0.8, "g": 0.85, "b": 0.9, "a": 1 }, "WaterColor": { "r": 0.05, "g": 0.3, "b": 0.4, "a": 1 }, "Bloom": 0.2, "SunColor": { "r": 1, "g": 0.95, "b": 0.85, "a": 1 }, "AmbientColor": { "r": 0.45, "g": 0.48, "b": 0.52, "a": 1 } },
		"sunset": { "SunElevation": 0.15, "SunColor": { "r": 1.1, "g": 0.5, "b": 0.2, "a": 1 }, "AmbientColor": { "r": 0.35, "g": 0.3, "b": 0.35, "a": 1 } },
		"night": { "SunElevation": 0.7, "SunColor": { "r": 0.15, "g": 0.2, "b": 0.35, "a": 1 }, "AmbientColor": { "r": 0.1, "g": 0.14, "b": 0.25, "a": 1 } }
	};
	const names = Object.keys(lights);
	const begin = Date.now();
	let last;
	const native = onTick;
	onTick = function() {
		native();
		const name = names[Math.floor((Date.now() - begin) / 20000) % names.length];
		if (name == last)
			return;
		last = name;
		Engine.Renderer_SetLightEnvironment(lights[name]);
		warn("LIGHTTEST " + name + " at " + GetSimState().timeElapsed + " ms, " + Engine.GetFPS() + " fps");
	};
});
