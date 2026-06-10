// ================================================================
// obj_enemy_shooter — Draw_0 (World Layer)
// Sombra circular desenhada antes do sprite do atirador.
//
// Para ajustar: sombra_rx, sombra_ry, sombra_offset_y, sombra_alpha
// ================================================================

var sombra_rx       = 10;
var sombra_ry       = 5;
var sombra_offset_y = 10;
var sombra_alpha    = 0.30;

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

draw_self();
