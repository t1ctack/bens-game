var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

// ==========================
// FUNDO COM GRADIENTE
// ==========================

// gradiente manual do topo (azul escuro) ao fundo (preto)
var linhas = 40;
for (var i = 0; i < linhas; i++) {
    var t = i / linhas;
    var r = lerp(0, 10, t);
    var g = lerp(10, 5, t);
    var b = lerp(40, 0, t);
    draw_set_color(make_color_rgb(r, g, b));
    var y1 = (gui_h / linhas) * i;
    var y2 = (gui_h / linhas) * (i + 1);
    draw_rectangle(0, y1, gui_w, y2, false);
}

// ==========================
// ESTRELAS DE FUNDO
// ==========================

// uso seed fixa pra estrelas não piscarem aleatoriamente
random_set_seed(42);
for (var s = 0; s < 80; s++) {
    var sx = random(gui_w);
    var sy = random(gui_h);
    var brilho = 100 + irandom(155);
    // pulsar com o tempo
    var pulso = 0.5 + 0.5 * sin((current_time / 1000.0) + s * 0.7);
    draw_set_alpha(pulso * 0.8);
    draw_set_color(make_color_rgb(brilho, brilho, brilho));
    draw_circle(sx, sy, 1, false);
}
draw_set_alpha(1);

// ==========================
// PAINEL CENTRAL TRANSLÚCIDO
// ==========================

var painel_w = 320;
var painel_h = 280;
var painel_x = gui_w / 2 - painel_w / 2;
var painel_y = 110;

// sombra do painel
draw_set_alpha(0.3);
draw_set_color(c_black);
draw_rectangle(painel_x + 6, painel_y + 6, painel_x + painel_w + 6, painel_y + painel_h + 6, false);

// fundo do painel
draw_set_alpha(0.55);
draw_set_color(make_color_rgb(5, 10, 35));
draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, false);

// borda do painel
draw_set_alpha(0.9);
draw_set_color(make_color_rgb(60, 100, 220));
draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, true);

draw_set_alpha(1);

// ==========================
// TÍTULO COM EFEITO PULSE
// ==========================

var pulse = 1.0 + 0.06 * sin(current_time / 400.0);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// sombra do título
draw_set_color(make_color_rgb(30, 60, 180));
draw_text_transformed(gui_w / 2 + 3, 175 + 3, "BEN's Game", pulse * 2.2, pulse * 2.2, 0);

// título principal (branco brilhante)
draw_set_color(c_white);
draw_text_transformed(gui_w / 2, 175, "BEN's Game", pulse * 2.2, pulse * 2.2, 0);

// linha decorativa abaixo do título
draw_set_color(make_color_rgb(60, 100, 220));
draw_set_alpha(0.8);
draw_line_width(gui_w / 2 - 110, 205, gui_w / 2 + 110, 205, 2);
draw_set_alpha(1);

// ==========================
// BOTÃO JOGAR
// ==========================

var mx = device_mouse_x_to_gui(0);
var my = device_mouse_y_to_gui(0);

var btn_jogar_x1 = gui_w / 2 - 100;
var btn_jogar_y1 = 240;
var btn_jogar_x2 = gui_w / 2 + 100;
var btn_jogar_y2 = 285;

var hover_jogar = point_in_rectangle(mx, my, btn_jogar_x1, btn_jogar_y1, btn_jogar_x2, btn_jogar_y2);

if (hover_jogar) {
    draw_set_color(make_color_rgb(60, 130, 255));
    draw_set_alpha(0.9);
} else {
    draw_set_color(make_color_rgb(20, 60, 160));
    draw_set_alpha(0.75);
}
draw_rectangle(btn_jogar_x1, btn_jogar_y1, btn_jogar_x2, btn_jogar_y2, false);
draw_set_alpha(1);

// borda do botão jogar
draw_set_color(hover_jogar ? make_color_rgb(120, 180, 255) : make_color_rgb(60, 100, 220));
draw_rectangle(btn_jogar_x1, btn_jogar_y1, btn_jogar_x2, btn_jogar_y2, true);

// texto JOGAR
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(gui_w / 2, (btn_jogar_y1 + btn_jogar_y2) / 2, "JOGAR", 1.3, 1.3, 0);

// ==========================
// BOTÃO SAIR
// ==========================

var btn_sair_x1 = gui_w / 2 - 100;
var btn_sair_y1 = 305;
var btn_sair_x2 = gui_w / 2 + 100;
var btn_sair_y2 = 350;

var hover_sair = point_in_rectangle(mx, my, btn_sair_x1, btn_sair_y1, btn_sair_x2, btn_sair_y2);

if (hover_sair) {
    draw_set_color(make_color_rgb(180, 40, 40));
    draw_set_alpha(0.9);
} else {
    draw_set_color(make_color_rgb(80, 15, 15));
    draw_set_alpha(0.75);
}
draw_rectangle(btn_sair_x1, btn_sair_y1, btn_sair_x2, btn_sair_y2, false);
draw_set_alpha(1);

draw_set_color(hover_sair ? make_color_rgb(255, 100, 100) : make_color_rgb(160, 40, 40));
draw_rectangle(btn_sair_x1, btn_sair_y1, btn_sair_x2, btn_sair_y2, true);

draw_set_color(hover_sair ? c_white : make_color_rgb(220, 160, 160));
draw_set_halign(fa_center);
draw_set_valign(fa_middle);
draw_text_transformed(gui_w / 2, (btn_sair_y1 + btn_sair_y2) / 2, "SAIR", 1.1, 1.1, 0);

// ==========================
// RODAPÉ
// ==========================

draw_set_color(make_color_rgb(80, 80, 120));
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);
draw_set_alpha(0.6);
draw_text(gui_w / 2, gui_h - 15, "WASD para mover  |  Clique para atirar  |  ESC = Pause");
draw_set_alpha(1);

// reset alinhamento
draw_set_halign(fa_left);
draw_set_valign(fa_top);
