shader_type sky;
// Процедурные движущиеся облака для неба.
// Оптимизация: один проход скай-шейдера и ОДНА выборка текстуры на пиксель —
// три слоя шума заранее испечены в каналы R/G/B картинки cloud_noise.png
// (256x256, бесшовная). Генерации шума в рантайме и расчётов на CPU нет:
// движение облаков — это просто сдвиг UV по TIME.

uniform sampler2D cloud_noise : repeat_enable, filter_linear_mipmap;

uniform vec3 sky_top : source_color = vec3(0.55, 0.58, 0.62);
uniform vec3 sky_horizon : source_color = vec3(0.82, 0.82, 0.85);
uniform vec3 ground_color : source_color = vec3(0.45, 0.45, 0.5);
uniform vec3 cloud_light : source_color = vec3(0.94, 0.94, 0.97);
uniform vec3 cloud_shadow : source_color = vec3(0.44, 0.47, 0.56);

// Направление ветра уже нормализовано (0.94386, 0.33035) — не тратим
// normalize() на каждый пиксель.
uniform vec2 wind_direction = vec2(0.94386, 0.33035);
uniform float cloud_speed : hint_range(0.0, 0.2, 0.001) = 0.014;
uniform float cloud_scale : hint_range(0.01, 1.0, 0.001) = 0.11;
uniform float coverage : hint_range(0.0, 1.0, 0.001) = 0.47;
uniform float softness : hint_range(0.01, 0.5, 0.001) = 0.12;
uniform float cloud_opacity : hint_range(0.0, 1.0, 0.001) = 0.92;

void sky() {
	// EYEDIR уже единичный вектор — normalize() не нужен.
	vec3 dir = EYEDIR;

	// Основа неба: горизонт -> зенит (sqrt вместо pow — дешевле),
	// ниже горизонта — земля.
	vec3 col;
	if (dir.y >= 0.0) {
		col = mix(sky_horizon, sky_top, sqrt(dir.y));
	} else {
		col = mix(sky_horizon, ground_color, clamp(-dir.y * 3.0, 0.0, 1.0));
	}

	// У горизонта и ниже облака не видны (растворяются в дымке) — сразу
	// пропускаем выборку текстуры и всю математику облаков.
	if (dir.y > 0.015) {
		// Плоский облачный слой на высоте: перспективная проекция направления
		// взгляда на плоскость. Слой бесконечный, не зависит от камеры.
		float plane_y = max(dir.y, 0.06);
		vec2 uv = dir.xz / plane_y;
		vec2 wind = wind_direction * (cloud_speed * TIME);

		// Одна выборка текстуры: R — крупный слой, G — средний, B — мелкая деталь.
		vec3 n = texture(cloud_noise, uv * cloud_scale + wind).rgb;
		float density = n.r * 0.62 + n.g * 0.26 + n.b * 0.12;

		// core — насколько облако толстое (по нему красим тень/свет).
		float core = smoothstep(coverage + 0.08, coverage + 0.40, density);
		float mask = smoothstep(coverage, coverage + softness, density);

		// У горизонта облака растворяются в дымке.
		float horizon_fade = smoothstep(0.015, 0.20, dir.y);

		// Толстые части светлее, края темнее; ближе к горизонту чуть темнее.
		vec3 cloud_col = mix(cloud_shadow, cloud_light, core);
		cloud_col *= mix(0.82, 1.0, smoothstep(0.05, 0.5, dir.y));

		col = mix(col, cloud_col, mask * horizon_fade * cloud_opacity);
	}
	COLOR = col;
}
