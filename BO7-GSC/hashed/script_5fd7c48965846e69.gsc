/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fd7c48965846e69.gsc
**********************************************/

#namespace namespace_8b4a2937a2edfd26;

function function_51abc721712b72ce(var_d826062f780a4888) {
  if(getdvarint(@ "hash_6979a78a1820ac18", 0) != 0) {
    return;
  }

  level waittill(#"prematch_started");
  wait 3;

  while(!isDefined(level.br_ac130)) {
    wait 0.1;
  }

  fwd_ang = level.br_ac130.angles;
  fwd_ang += (0, -90, 0);
  level.name_fx = [];

  foreach(var_f25fd84b90cf5d2b in var_d826062f780a4888) {
    function_c074953abc4ec497(var_f25fd84b90cf5d2b.name, (var_f25fd84b90cf5d2b.x, var_f25fd84b90cf5d2b.y, var_f25fd84b90cf5d2b.z), fwd_ang);
  }

  level thread function_93d284f8edaeccc();
}

function function_c074953abc4ec497(scriptablestate, loc, fwd_ang) {
  level thread function_457eaf3c24f41679(scriptablestate, loc, fwd_ang, "name_fx");
}

function function_457eaf3c24f41679(scriptablestate, loc, fwd_ang, scriptablepart) {
  loc += (0, 0, 500);
  var_452bb0539eb7deba = spawn("script_model", loc);
  var_452bb0539eb7deba setModel("t10_tag_origin_area99_floating_name_fx");
  var_452bb0539eb7deba.angles = fwd_ang;
  level.name_fx[level.name_fx.size] = var_452bb0539eb7deba;
  var_452bb0539eb7deba setscriptablepartstate(scriptablepart, scriptablestate);
  var_452bb0539eb7deba forcenetfieldhighlod(1);
}

function function_93d284f8edaeccc() {
  level thread function_a4bba34f3e67ffaf();

  while(isDefined(level.br_ac130)) {
    wait 0.1;
  }

  wait 90;
  level notify(#"hash_1c918d0a4ce43118");

  foreach(element in level.name_fx) {
    element delete();
  }
}

function function_a4bba34f3e67ffaf() {
  level endon(#"game_ended");
  level endon(#"hash_1c918d0a4ce43118");
  throttle = 10;
  throttle_wait = 0.25;

  while(level.name_fx.size > 0) {
    player_list = level.players;

    for(i = 0; i < player_list.size; i++) {
      test_player = player_list[i];

      if(isalive(test_player)) {
        if(isDefined(test_player.vehicle)) {
          for(j = 0; j < level.name_fx.size; j++) {
            level.name_fx[j] hidefromplayer(test_player);
          }
        }
      }

      if(i % throttle == 0) {
        wait throttle_wait;
      }
    }

    wait 0.1;
  }
}