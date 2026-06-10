// ================================================================
// obj_player — Draw_0 (World Layer)
// Desenha a sombra circular ANTES do sprite do player.
// A sombra fica "no chão", embaixo do personagem.
//
// Para ajustar o tamanho da sombra, mude sombra_rx e sombra_ry.
// Para ajustar a posição vertical, mude sombra_offset_y.
// Para ajustar a opacidade, mude sombra_alpha (0.0 a 1.0).
// ================================================================

// ----------------------------------------------------------
// CONFIGURAÇÕES DA SOMBRA — ajuste aqui
// ----------------------------------------------------------
var sombra_rx      = 10;   // raio horizontal da elipse
var sombra_ry      = 5;    // raio vertical (mais achatado = mais realista)
var sombra_offset_y = 10;  // quanto abaixo do centro do sprite
var sombra_alpha   = 0.35; // opacidade (0 = invisível, 1 = sólido)

// ----------------------------------------------------------
// DESENHAR SOMBRA
// ----------------------------------------------------------
draw_set_color(c_black);
draw_set_alpha(sombra_alpha);
draw_ellipse(
    x - sombra_rx,
    y + sombra_offset_y - sombra_ry,
    x + sombra_rx,
    y + sombra_offset_y + sombra_ry,
    false
);
draw_set_alpha(1);

// ----------------------------------------------------------
// DESENHAR SPRITE NORMALMENTE
// (obrigatório quando se usa Draw_0, senão o sprite some)
// ----------------------------------------------------------
draw_self();
