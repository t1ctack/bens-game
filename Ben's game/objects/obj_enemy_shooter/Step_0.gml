// ==========================
// PAUSA
// ==========================

if (global.pausado) exit;


// ==========================
// PEGO O PLAYER MAIS PRÓXIMO
// ==========================

var player = instance_nearest(x, y, obj_player);


// ==========================
// SE O PLAYER EXISTIR
// ==========================

if (instance_exists(player)) {

    // calculo distância e direção
    var dist = point_distance(x, y, player.x, player.y);
    var dir = point_direction(x, y, player.x, player.y);

    // variáveis para saber para onde estou andando
    var h = 0;
    var v = 0;


    // ==========================
    // MOVIMENTO
    // ==========================

    // se eu estiver longe eu me aproximo
    if (dist > 200) {

        h = lengthdir_x(1.5, dir);
        v = lengthdir_y(1.5, dir);

        x += h;
        y += v;

        // ==========================
        // SPRITES ANDANDO
        // ==========================

        if (abs(h) > abs(v)) {

            if (h > 0) {
                sprite_index = spr_enemy_shooter_d;
            } else {
                sprite_index = spr_enemy_shooter_a;
            }

        } else {

            if (v > 0) {
                sprite_index = spr_enemy_shooter_s;
            } else {
                sprite_index = spr_enemy_shooter_w;
            }
        }

        image_speed = 0.2;
    }

    // ==========================
    // PARADO ATIRANDO
    // ==========================

    else {

        image_speed = 0;

        if (abs(player.x - x) > abs(player.y - y)) {

            if (player.x > x) {
                sprite_index = spr_enemy_shooter_parado_d;
            } else {
                sprite_index = spr_enemy_shooter_parado_a;
            }

        } else {

            if (player.y > y) {
                sprite_index = spr_enemy_shooter_parado_s;
            } else {
                sprite_index = spr_enemy_shooter_parado_w;
            }
        }
    }


    // ==========================
    // CONTROLE DE TIRO
    // ==========================

    tempo_tiro--;

    if (tempo_tiro <= 0) {

        // faço a bala nascer um pouco à frente do inimigo
        var spawn_x = x + lengthdir_x(12, dir);
        var spawn_y = y + lengthdir_y(12, dir);

        var b = instance_create_layer(
            spawn_x,
            spawn_y,
            "Entities",
            obj_bullet_enemy
        );

        b.direction = dir;

        tempo_tiro = 100;
    }
}