// ================================================================
// obj_boss — Draw_0 (World Layer)
// Sombra maior condizente com o tamanho do boss.
// Pulsa levemente para dar sensação de peso/ameaça.
//
// Para ajustar: sombra_rx_base, sombra_ry_base, sombra_offset_y, sombra_alpha
// Para desativar o pulso, troque a linha do pulso por: var pulso = 1.0;
// ================================================================

var sombra_rx_base  = 20;  // raio horizontal base (boss é maior)
var sombra_ry_base  = 9;   // raio vertical base
var sombra_offset_y = 18;  // mais abaixo por ser maior
var sombra_alpha    = 0.40;

// pulso suave na sombra para dar sensação de ameaça
var pulso = 1.0 + 0.08 * sin(current_time / 300.0);
var sombra_rx = sombra_rx_base * pulso;
var sombra_ry = sombra_ry_base * pulso;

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
