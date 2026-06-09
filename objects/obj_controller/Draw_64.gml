if (global.pausado) {

    var gui_w = display_get_gui_width();
    var gui_h = display_get_gui_height();

    // ==========================
    // OVERLAY ESCURO SOBRE O JOGO
    // ==========================

    draw_set_alpha(0.65);
    draw_set_color(c_black);
    draw_rectangle(0, 0, gui_w, gui_h, false);
    draw_set_alpha(1);

    // ==========================
    // PAINEL DO PAUSE
    // ==========================

    var painel_w = 300;
    var painel_h = 380;
    var painel_x = gui_w / 2 - painel_w / 2;
    var painel_y = gui_h / 2 - painel_h / 2;

    // sombra
    draw_set_alpha(0.4);
    draw_set_color(c_black);
    draw_rectangle(painel_x + 7, painel_y + 7, painel_x + painel_w + 7, painel_y + painel_h + 7, false);

    // fundo do painel
    draw_set_alpha(0.9);
    draw_set_color(make_color_rgb(12, 14, 35));
    draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, false);

    // borda principal
    draw_set_alpha(1);
    draw_set_color(make_color_rgb(70, 110, 230));
    draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + painel_h, true);

    // linha decorativa no topo do painel
    draw_set_color(make_color_rgb(70, 110, 230));
    draw_set_alpha(0.4);
    draw_rectangle(painel_x, painel_y, painel_x + painel_w, painel_y + 55, false);
    draw_set_alpha(1);

    // ==========================
    // TÍTULO PAUSADO
    // ==========================

    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);

    // sombra do título
    draw_set_color(make_color_rgb(30, 60, 180));
    draw_text_transformed(gui_w / 2 + 2, painel_y + 28 + 2, "PAUSADO", 1.6, 1.6, 0);

    // texto principal
    draw_set_color(c_white);
    draw_text_transformed(gui_w / 2, painel_y + 28, "PAUSADO", 1.6, 1.6, 0);

    // ==========================
    // BOTÕES DO PAUSE COM HOVER
    // ==========================

    var mx = device_mouse_x_to_gui(0);
    var my = device_mouse_y_to_gui(0);

    // --- CONTINUAR ---
    var b1_x1 = gui_w / 2 - 110;
    var b1_y1 = painel_y + 75;
    var b1_x2 = gui_w / 2 + 110;
    var b1_y2 = painel_y + 115;
    var hover1 = point_in_rectangle(mx, my, b1_x1, b1_y1, b1_x2, b1_y2);

    draw_set_alpha(hover1 ? 0.9 : 0.6);
    draw_set_color(hover1 ? make_color_rgb(40, 120, 60) : make_color_rgb(15, 50, 25));
    draw_rectangle(b1_x1, b1_y1, b1_x2, b1_y2, false);
    draw_set_alpha(1);
    draw_set_color(hover1 ? make_color_rgb(80, 220, 100) : make_color_rgb(40, 140, 60));
    draw_rectangle(b1_x1, b1_y1, b1_x2, b1_y2, true);
    draw_set_color(c_white);
    draw_text_transformed(gui_w / 2, (b1_y1 + b1_y2) / 2, "CONTINUAR", 1.15, 1.15, 0);

    // --- REINICIAR ---
    var b2_x1 = gui_w / 2 - 110;
    var b2_y1 = painel_y + 130;
    var b2_x2 = gui_w / 2 + 110;
    var b2_y2 = painel_y + 170;
    var hover2 = point_in_rectangle(mx, my, b2_x1, b2_y1, b2_x2, b2_y2);

    draw_set_alpha(hover2 ? 0.9 : 0.6);
    draw_set_color(hover2 ? make_color_rgb(120, 90, 10) : make_color_rgb(50, 35, 5));
    draw_rectangle(b2_x1, b2_y1, b2_x2, b2_y2, false);
    draw_set_alpha(1);
    draw_set_color(hover2 ? make_color_rgb(240, 180, 40) : make_color_rgb(140, 100, 20));
    draw_rectangle(b2_x1, b2_y1, b2_x2, b2_y2, true);
    draw_set_color(c_white);
    draw_text_transformed(gui_w / 2, (b2_y1 + b2_y2) / 2, "REINICIAR", 1.15, 1.15, 0);

    // --- SAIR ---
    var b3_x1 = gui_w / 2 - 110;
    var b3_y1 = painel_y + 185;
    var b3_x2 = gui_w / 2 + 110;
    var b3_y2 = painel_y + 225;
    var hover3 = point_in_rectangle(mx, my, b3_x1, b3_y1, b3_x2, b3_y2);

    draw_set_alpha(hover3 ? 0.9 : 0.6);
    draw_set_color(hover3 ? make_color_rgb(160, 30, 30) : make_color_rgb(60, 10, 10));
    draw_rectangle(b3_x1, b3_y1, b3_x2, b3_y2, false);
    draw_set_alpha(1);
    draw_set_color(hover3 ? make_color_rgb(255, 80, 80) : make_color_rgb(160, 40, 40));
    draw_rectangle(b3_x1, b3_y1, b3_x2, b3_y2, true);
    draw_set_color(hover3 ? c_white : make_color_rgb(220, 160, 160));
    draw_text_transformed(gui_w / 2, (b3_y1 + b3_y2) / 2, "SAIR", 1.15, 1.15, 0);

    // ==========================
    // DIVISOR
    // ==========================

    draw_set_color(make_color_rgb(50, 70, 130));
    draw_set_alpha(0.7);
    draw_line_width(painel_x + 20, painel_y + 240, painel_x + painel_w - 20, painel_y + 240, 1);
    draw_set_alpha(1);

    // ==========================
    // CONTROLES DE VOLUME
    // ==========================

    draw_set_color(make_color_rgb(150, 170, 220));
    draw_set_halign(fa_center);
    draw_set_valign(fa_middle);
    draw_set_alpha(0.85);
    draw_text(gui_w / 2, painel_y + 262, "(M) Mute   (+) Vol+   (-) Vol-");

    // barra de volume
    var vol = volume_musica;
    var bar_x = painel_x + 30;
    var bar_y = painel_y + 290;
    var bar_w = painel_w - 60;
    var bar_h = 10;

    // fundo da barra
    draw_set_color(make_color_rgb(20, 20, 50));
    draw_set_alpha(1);
    draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, false);

    // preenchimento da barra
    var cor_vol = make_color_rgb(
        lerp(60, 255, vol),
        lerp(200, 80, vol),
        lerp(255, 40, vol)
    );
    draw_set_color(cor_vol);
    draw_rectangle(bar_x, bar_y, bar_x + bar_w * vol, bar_y + bar_h, false);

    // borda da barra
    draw_set_color(make_color_rgb(70, 90, 160));
    draw_rectangle(bar_x, bar_y, bar_x + bar_w, bar_y + bar_h, true);

    // label volume
    draw_set_color(make_color_rgb(180, 190, 230));
    draw_set_halign(fa_center);
    draw_text(gui_w / 2, painel_y + 318, "Volume: " + string(round(volume_musica * 100)) + "%");

    draw_set_alpha(1);

    // reset
    draw_set_halign(fa_left);
    draw_set_valign(fa_top);
}
