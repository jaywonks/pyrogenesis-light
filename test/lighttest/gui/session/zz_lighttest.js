registerPlayersInitHandler(() => {
	const lights = {
		"day": { "SunElevation": 0.9, "SunColor": { "r": 1, "g": 0.95, "b": 0.85 }, "AmbientColor": { "r": 0.45, "g": 0.48, "b": 0.52 } },
		"sunset": { "SunElevation": 0.15, "SunColor": { "r": 1.1, "g": 0.5, "b": 0.2 }, "AmbientColor": { "r": 0.35, "g": 0.3, "b": 0.35 } },
		"night": { "SunElevation": 0.7, "SunColor": { "r": 0.15, "g": 0.2, "b": 0.35 }, "AmbientColor": { "r": 0.1, "g": 0.14, "b": 0.25 } }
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
		warn("LIGHTTEST " + name);
	};
});
