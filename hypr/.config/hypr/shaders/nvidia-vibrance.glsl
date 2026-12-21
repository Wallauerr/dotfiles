#version 300 es
// Digital Vibrance equivalente ao slider do painel da NVIDIA (Windows).
// Slider em 50% = 1.0 (sem efeito); 100% = 2.0.
// 70% ~= 1.40. Ajuste SATURATION abaixo se quiser mais ou menos intensidade.

precision mediump float;
in vec2 v_texcoord;
layout(location = 0) out vec4 fragColor;
uniform sampler2D tex;

const float SATURATION = 1.40;
const vec3 LUMA = vec3(0.2126, 0.7152, 0.0722); // Rec. 709 / sRGB

void main() {
    vec4 pixColor = texture(tex, v_texcoord);
    vec3 color = pixColor.rgb;

    // Preserva o brilho (luma) percebido ao aumentar a saturação; cinzas não mudam.
    float luma = dot(color, LUMA);
    color = mix(vec3(luma), color, SATURATION);

    fragColor = vec4(clamp(color, 0.0, 1.0), pixColor.a);
}
