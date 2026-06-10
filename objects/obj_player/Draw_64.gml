// ================================================================
// obj_player — Draw_64 (GUI Layer)
// Responsável por desenhar toda a interface do jogador:
//   - Corações de vida
//   - HUD de onda
//   - Texto animado de nova onda
//   - Flash de dano
//   - Tela de GAME OVER
//   - HUD de energia
// ================================================================


// ================================================================
// REFERÊNCIA AO SPAWNER (usado para onda e texto animado)
// ================================================================

var spawner = instance_find(obj_spawner, 0);


// ================================================================
// HUD — CORAÇÕES DE VIDA
// ================================================================

for (var i = 0; i < vida; i++) {
    draw_sprite(spr_heart, 0, 20 + (i * 40), 20);
}


// ================================================================
// HUD — NÚMERO DA ONDA ATUAL
// ================================================================

if (spawner != noone) {
    draw_set_color(c_white);
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
    draw_text(20, 70, "Onda: " + string(spawner.onda));
}


// ================================================================
// TEXTO ANIMADO DE NOVA ONDA (aparece no centro da tela)
// ================================================================

if (spawner != noone && spawner.mostrar_texto) {

    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_color(c_white);

    draw_text_transformed(
        gui_w / 2,
        gui_h / 2,
        "ONDA " + string(spawner.onda),
        spawner.escala_texto,
        spawner.escala_texto,
        0
    );
}

// reset alinhamento após texto de onda
draw_set_halign(fa_left);
draw_set_valign(fa_top);


// ================================================================
// EFEITO DE DANO — flash vermelho na tela toda
// ================================================================

if (efeito_dano > 0) {

    draw_set_color(c_red);
    draw_set_alpha(0.3);
    draw_rectangle(0, 0, display_get_gui_width(), display_get_gui_height(), false);
    draw_set_alpha(1);
}


// ================================================================
// TELA DE GAME OVER
// Só é desenhada quando morto = true
// ================================================================

if (morto) {

    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();

    // ----------------------------------------------------------
    // OVERLAY ESCURO sobre o jogo (igual ao pause)
    // ----------------------------------------------------------

    draw_set_alpha(0.72);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gui_w, gui_h, false);
    draw_set_alpha(1);

    // ----------------------------------------------------------
    // PAINEL CENTRAL
    // Ajuste painel_w / painel_h se quiser mudar o tamanho
    // ----------------------------------------------------------

    var painel_w = 320;
    var painel_h = 300;
    var painel_x = gui_w / 2 - painel_w / 2;
    var painel_y = gui_h / 2 - painel_h / 2;

    // sombra do painel
    draw_set_alpha(0.4);
    draw_set_color(c_black);
    draw_rectangle(painel_x + 7, painel_y + 7, painel_x + painel_w + 7, painel_y + painel_h + 7, false);

    // fundo do painel
    draw_set_alpha(0.92);
    draw_set_color(make_color_rgb(25, 5, 5)); // vermelho bem escuro
    draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, false);

    // borda vermelha do painel
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(180, 30, 30));
    draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, true);

    // faixa de cabeçalho no topo do painel
    draw_set_alpha(0.45);
    draw_set_color(make_color_rgb(160, 20, 20));
    draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + 65, false);
    draw_set_alpha(1);

    // ----------------------------------------------------------
    // TÍTULO "GAME OVER" com efeito pulse
    // Para desativar o pulse, troque a linha do pulse por: var pulse = 1.0;
    // ----------------------------------------------------------

    var pulse = 1.0 + 0.05 * sin(current_time / 350.0);

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // sombra do título
    draw_set_color(make_color_rgb(80, 0, 0));
    draw_text_transformed(gui_w / 2 + 3, painel_y + 33 + 3, "GAME OVER", pulse * 1.8, pulse * 1.8, 0);

    // título principal
    draw_set_color(make_color_rgb(255, 60, 60));
    draw_text_transformed(gui_w / 2, painel_y + 33, "GAME OVER", pulse * 1.8, pulse * 1.8, 0);

    // linha decorativa abaixo do título
    draw_set_color(make_color_rgb(180, 30, 30));
    draw_set_alpha(0.6);
    draw_line_width(painel_x + 20, painel_y + 66, painel_x + painel_w - 20, painel_y + 66, 1);
    draw_set_alpha(1);

    // ----------------------------------------------------------
    // ONDA QUE O JOGADOR CHEGOU
    // Só aparece se o spawner existir
    // ----------------------------------------------------------

    if (spawner != noone) {
        draw_set_color(make_color_rgb(200, 130, 130));
        draw_set_halign(fa_center);
        draw_set_valign(fa_middle);
        draw_text(gui_w / 2, painel_y + 95, "Você chegou na onda " + string(spawner.onda));
    }

    // ----------------------------------------------------------
    // BOTÃO REINICIAR
    // Hitbox: gui_w/2 - 110 até gui_w/2 + 110, painel_y+120 até painel_y+160
    // Se mudar aqui, mude também no Step_0 do obj_player!
    // ----------------------------------------------------------

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    var b1_x1 = gui_w / 2 - 110;
    var b1_y1 = painel_y + 120;
    var b1_x2 = gui_w / 2 + 110;
    var b1_y2 = painel_y + 160;
    var hover_reiniciar = point_in_rectangle(mx, my, b1_x1, b1_y1, b1_x2, b1_y2);

    draw_set_alpha(hover_reiniciar ? 0.95 : 0.65);
    draw_set_color(hover_reiniciar ? make_color_rgb(40, 120, 60) : make_color_rgb(15, 50, 25));
    draw_rectangle(b1_x1, b1_y1, b1_x2, b1_y2, false);
    draw_set_alpha(1);
    draw_set_color(hover_reiniciar ? make_color_rgb(80, 220, 100) : make_color_rgb(40, 140, 60));
    draw_rectangle(b1_x1, b1_y1, b1_x2, b1_y2, true);
    draw_set_color(c_white);
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text_transformed(gui_w / 2, (b1_y1 + b1_y2) / 2, "REINICIAR", 1.15, 1.15, 0);

    // ----------------------------------------------------------
    // BOTÃO SAIR
    // Hitbox: gui_w/2 - 110 até gui_w/2 + 110, painel_y+175 até painel_y+215
    // Se mudar aqui, mude também no Step_0 do obj_player!
    // ----------------------------------------------------------

    var b2_x1 = gui_w / 2 - 110;
    var b2_y1 = painel_y + 175;
    var b2_x2 = gui_w / 2 + 110;
    var b2_y2 = painel_y + 215;
    var hover_sair = point_in_rectangle(mx, my, b2_x1, b2_y1, b2_x2, b2_y2);

    draw_set_alpha(hover_sair ? 0.95 : 0.65);
    draw_set_color(hover_sair ? make_color_rgb(160, 30, 30) : make_color_rgb(60, 10, 10));
    draw_rectangle(b2_x1, b2_y1, b2_x2, b2_y2, false);
    draw_set_alpha(1);
    draw_set_color(hover_sair ? make_color_rgb(255, 80, 80) : make_color_rgb(160, 40, 40));
    draw_rectangle(b2_x1, b2_y1, b2_x2, b2_y2, true);
    draw_set_color(hover_sair ? c_white : make_color_rgb(220, 160, 160));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_text_transformed(gui_w / 2, (b2_y1 + b2_y2) / 2, "SAIR", 1.15, 1.15, 0);

    // ----------------------------------------------------------
    // DICA NO RODAPÉ DO PAINEL
    // ----------------------------------------------------------

    draw_set_color(make_color_rgb(120, 80, 80));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(0.7);
    draw_text(gui_w / 2, painel_y + painel_h - 22, "R = Reiniciar rápido");
    draw_set_alpha(1);
}


// ================================================================
// HUD — ENERGIA
// Mostra o ícone e a quantidade de cargas disponíveis
// ================================================================

if (energia_uso > 0) {

    // ícone da energia (escala 2x)
    draw_sprite_ext(spr_energia, 0, 20, 120, 2, 2, 0, c_white, 1);

    // contador em roxo ao lado do ícone
    draw_set_color(make_color_rgb(150, 0, 255));
    draw_text(50, 110, string(energia_uso) + "x");

    // reset de cor
    draw_set_color(c_white);
}


// ================================================================
// RESET FINAL DE ALINHAMENTO
// Sempre deixar assim no final para não afetar outros draws
// ================================================================

draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_set_alpha(1);
