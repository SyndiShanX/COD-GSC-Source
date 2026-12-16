/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d59c90cd0791757.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using script_53600bb9c82cbdf2;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_589ae4efe3ba85ad;

function init() {
  level.var_70a8f1f223df0ff5 = {
    #var_bd844df41dc333e5: getdvarint(@ "hash_a40ab26900c96528", 0), #var_8f6ae9782c211e64: getdvarint(@ "hash_f92d2a7e425f4b63", 50), #var_3b4886bf8b6e1cb2: getdvarint(@ "hash_ac72df6d6d18bd3", 950), #var_b7495b947564d29a: getdvarfloat(@ "hash_3602c3a0e541b743", 1), #var_ca70d7f094a6992: getdvarfloat(@ "hash_4ed36cc73b6d7445", 1), #var_5642fdda94827df7: getdvarfloat(@ "hash_ec5aeb64e815290a", 50), #var_51e5b3c2fb68959c: getdvarfloat(@ "hash_45bf6354ba52ee5", 1), #var_b23e3516c966f449: getdvarfloat(@ "hash_1b5b213d6c1ccbbe", 5), #var_e9b78c701ef2f30b: getdvarfloat(@ "hash_4fc81edb80cf4da0", 1), #var_4801b090b89242dc: undefined, #var_2b9c6d9df6cb7899: [], #var_660696eda3fae781: [], #var_3fffcec324ffd967: [], #var_abf4c6f35169da9d: [], #var_c71ebeffbde62e9: undefined, #var_800286aff6c4430f: [], #var_e19e209fa68a652a: [], #var_d8096b4fa18bf4bb: [], #var_cec4966fcbb9a712: [], #var_e919bed0c1d0ed1b: self
  };
  level.var_70a8f1f223df0ff5.var_e19e209fa68a652a = ["left", "center", "right"];
  level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899["left"] = [];
  level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899["center"] = [];
  level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899["right"] = [];
  level.var_70a8f1f223df0ff5.var_483061583f36ab5f = 20;
  level.var_70a8f1f223df0ff5.var_d8492c3ae0555f0 = 40;
  utility::ent_flag_set("flag_virgil_attack_charge_bomb_require_cooldown");
  utility::ent_flag_set("flag_virgil_attack_charge_bomb_require_players");
  thread function_d2d05108201c27c4();

  level thread function_c274b627f00bf402();
}

function private function_d2d05108201c27c4() {
  level endon(#"game_ended");
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");

  while(true) {
    var_89f0d9134d705559 = function_3ad7c267dc0a1dd7();

    if(isDefined(var_89f0d9134d705559)) {
      function_caa813b1b18fec04(var_89f0d9134d705559);
      continue;
    }

    waitframe();
  }
}

function private function_3ad7c267dc0a1dd7() {
  if(utility::ent_flag("flag_virgil_totems_state_active") || !utility::ent_flag("flag_virgil_charge_bomb_enabled") || utility::ent_flag("flag_virgil_stop_attacking")) {
    return;
  }

  if(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a.size == 0) {
    return;
  }

  var_ed2fa69dcee2078a = !isDefined(level.var_70a8f1f223df0ff5.var_c71ebeffbde62e9) || gettime() - level.var_70a8f1f223df0ff5.var_c71ebeffbde62e9 >= level.var_70a8f1f223df0ff5.var_483061583f36ab5f * 1000;

  if(utility::ent_flag("flag_virgil_attack_charge_bomb_require_cooldown") && !var_ed2fa69dcee2078a) {
    return;
  }

  var_89f0d9134d705559 = function_76ecceee1d5e4314();

  if(!isDefined(var_89f0d9134d705559) && !utility::ent_flag("flag_virgil_attack_charge_bomb_require_players")) {
    var_89f0d9134d705559 = utility::array_random(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a);
  }

  if(!namespace_1fa982e622ce60e2::function_8fc422943bc5c65a()) {
    var_7a377a9575f91cca = !isDefined(level.var_70a8f1f223df0ff5.var_c71ebeffbde62e9) || gettime() - level.var_70a8f1f223df0ff5.var_c71ebeffbde62e9 >= level.var_70a8f1f223df0ff5.var_d8492c3ae0555f0 * 1000;

    if(var_89f0d9134d705559 && var_7a377a9575f91cca && utility::ent_flag("flag_virgil_attack_runic_volley") && !utility::ent_flag("flag_virgil_attack_charge_bomb_interrupt_requested") && utility::ent_flag("flag_virgil_attack_charge_bomb_require_players")) {
      utility::ent_flag_set("flag_virgil_attack_charge_bomb_interrupt_requested");
      utility::delaythread(5, &utility::ent_flag_clear, "flag_virgil_attack_charge_bomb_interrupt_requested");
    }

    return;
  }

  return var_89f0d9134d705559;
}

function function_76ecceee1d5e4314() {
  var_9b436a05da976452 = utility::get_alive_players(0);

  if(var_9b436a05da976452.size > 0) {
    var_f8f29b8ca21d49e6 = utility::function_54fdde0a73217354(var_9b436a05da976452, 0, 1);
  }

  var_10fe86183f38417c = [];

  if(var_f8f29b8ca21d49e6) {
    foreach(var_89f0d9134d705559 in level.var_70a8f1f223df0ff5.var_e19e209fa68a652a) {
      var_fcc00b7b3342b0b7 = function_79e03fe1bf7f6ed4(var_89f0d9134d705559);
      radius = level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2 * 1.2;
      var_e47183602f810870 = getplayersinradius(var_fcc00b7b3342b0b7, radius);

      if(var_e47183602f810870.size > 0) {
        var_10fe86183f38417c[var_10fe86183f38417c.size] = var_89f0d9134d705559;
      }
    }
  }

  return utility::array_random(var_10fe86183f38417c);
}

function function_ff6f5eec67006c66() {
  return utility::array_random(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a);
}

function function_e0c1b431307f92cf(params) {
  if(getdvarint(@ "hash_ec565fb5cfd84b8c", 0) == 0) {
    return anim.failure;
  }

  if(!utility::ent_flag("zombie_asm_init_finished")) {
    return anim.failure;
  }

  if(utility::ent_flag("flag_virgil_totems_state_active") || !utility::ent_flag("flag_virgil_charge_bomb_enabled")) {
    return anim.failure;
  }

  var_89f0d9134d705559 = utility::array_random(level.var_70a8f1f223df0ff5.var_b70debf8194e005d);

  if(!isDefined(var_89f0d9134d705559)) {
    return anim.failure;
  }

  if(!function_caa813b1b18fec04(var_89f0d9134d705559)) {
    return anim.failure;
  }

  ai::function_b60d6069848011a2("charge_bomb_cooldown", self.charge_bomb_cooldown);
  return anim.success;
}

function private function_a745aeb63d0f9d09(spawn_pos) {
  var_9c2f327f029305e9 = utility::spawn_model(%"sat_zm_virgil_ice_bomb_02", spawn_pos);
  var_9c2f327f029305e9 show();
  var_9c2f327f029305e9 setscriptablepartstate(#"fx", #"spawned");
  var_9c2f327f029305e9 setscriptablepartstate(#"sfx", #"spawned");
  var_9c2f327f029305e9.var_127a9a0c4adae6cf = {
    #var_c464a2d2aa68df50: 0, #var_89f0d9134d705559: undefined, #var_bed1ea7499af545b: undefined, #var_9ff32d869d5a6630: 0
  };
  return var_9c2f327f029305e9;
}

function private function_5aa824c0fc842d9b(var_9c2f327f029305e9) {
  var_9c2f327f029305e9 endon(#"death", #"destroyed");
  var_9c2f327f029305e9 notify(#"hash_5f835d4d2fafa150");
  level notify(#"hash_5f835d4d2fafa150");
  var_9c2f327f029305e9.var_837e40021d3786b8 setscriptablepartstate(#"fx", #"off");
  level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712[var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_89f0d9134d705559] = undefined;
  level notify(#"hash_e799917d282bb6cd", var_9c2f327f029305e9);
  wait 3;

  if(var_9c2f327f029305e9.var_837e40021d3786b8) {
    var_9c2f327f029305e9.var_837e40021d3786b8 freescriptable();
  }

  if(var_9c2f327f029305e9.var_cffce2687bac339d) {
    var_9c2f327f029305e9.var_cffce2687bac339d delete();
  }

  var_9c2f327f029305e9 delete();
}

function function_85e6976821acc952() {
  return level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712.size;
}

function function_b2faf7a00597031(var_89f0d9134d705559) {
  return level.var_70a8f1f223df0ff5.var_e19e209fa68a652a[var_89f0d9134d705559];
}

function function_caa813b1b18fec04(var_89f0d9134d705559) {
  level endon(#"game_ended");
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b utility::ent_flag_set("flag_virgil_attack_charge_bomb");
  var_5d688a3a07787d72 = level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b gettagorigin("tag_accessory_right");
  var_9c2f327f029305e9 = function_a745aeb63d0f9d09(var_5d688a3a07787d72);
  assert(isDefined(var_9c2f327f029305e9), "<dev string:x24>");
  var_9c2f327f029305e9.var_cffce2687bac339d = utility::spawn_model("tag_origin", var_5d688a3a07787d72);
  var_9c2f327f029305e9.var_cffce2687bac339d linkTo(level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b, "tag_accessory_right", (400.036, -96.2863, 512.747), (0, 0, 0));
  var_9c2f327f029305e9 linkTo(var_9c2f327f029305e9.var_cffce2687bac339d, "tag_origin");
  level thread function_a0ee919ae787a784(var_9c2f327f029305e9, var_89f0d9134d705559);
  scene_name = "virgil_ice_bomb";

  if(var_89f0d9134d705559 == "left") {
    scene_name = "virgil_ice_bomb_right";
  } else if(var_89f0d9134d705559 == "right") {
    scene_name = "virgil_ice_bomb_left";
  }

  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b namespace_1fa982e622ce60e2::function_682e7757f916b296(scene_name);
  level.var_70a8f1f223df0ff5.var_c71ebeffbde62e9 = gettime();
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b utility::ent_flag_clear("flag_virgil_attack_charge_bomb");
}

function private function_a0ee919ae787a784(var_9c2f327f029305e9, var_89f0d9134d705559) {
  var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_89f0d9134d705559 = var_89f0d9134d705559;
  level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712[var_89f0d9134d705559] = var_9c2f327f029305e9;
  level.var_70a8f1f223df0ff5.var_e19e209fa68a652a = arrayremove(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a, var_89f0d9134d705559);
  level notify(#"hash_d1b96c38eb3bb123", var_9c2f327f029305e9);
  var_4f384a1e24da708f = function_79e03fe1bf7f6ed4(var_89f0d9134d705559);

  if(var_89f0d9134d705559 == "center") {
    var_a00e9991d1f66d7b = vectornormalize2(level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b.origin - var_4f384a1e24da708f);
    var_4f384a1e24da708f += var_a00e9991d1f66d7b * 300;
  }

  var_9c2f327f029305e9.var_837e40021d3786b8 = spawnscriptable(%"sat_zombie_virgil_charge_bomb_warning", var_4f384a1e24da708f);
  var_4f384a1e24da708f = function_79e03fe1bf7f6ed4(var_89f0d9134d705559);
  var_9c2f327f029305e9 game_utility::questcircle_create("Airstrike", var_4f384a1e24da708f, level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2);
  var_9c2f327f029305e9 game_utility::questcircle_showtoall();
  level thread function_af3a581a9b337e60(var_9c2f327f029305e9);
  level thread function_4b1c72faaf649ab1(var_9c2f327f029305e9, 1000);
  level thread function_db69205449846a6(var_9c2f327f029305e9);
}

function private function_db69205449846a6(var_9c2f327f029305e9) {
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");
  var_9c2f327f029305e9 endon(#"hash_5f835d4d2fafa150", #"death", #"destroyed");
  current_angle = 0;
  var_1cef78ce4063dc8e = gettime();
  var_c910bf3474005992 = gettime();

  while(isDefined(var_9c2f327f029305e9)) {
    var_c910bf3474005992 = gettime();
    var_485197559e458c74 = (var_c910bf3474005992 - var_1cef78ce4063dc8e) * 0.001;
    var_1cef78ce4063dc8e = gettime();
    current_angle = math::wrap(0, 360, current_angle + var_485197559e458c74 * var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_c464a2d2aa68df50);
    x = cos(current_angle) + var_9c2f327f029305e9.origin[0];
    y = sin(current_angle) + var_9c2f327f029305e9.origin[1];
    vector = (x, y, 0) - (var_9c2f327f029305e9.origin[0], var_9c2f327f029305e9.origin[1], 0);
    new_angles = vectortoangles(vector);
    var_9c2f327f029305e9.angles = new_angles;
    waitframe();
  }
}

function private function_4b1c72faaf649ab1(var_9c2f327f029305e9, new_speed, immediate = 0) {
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");
  var_9c2f327f029305e9 endon(#"hash_5f835d4d2fafa150", #"death", #"destroyed");

  if(immediate) {
    var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_c464a2d2aa68df50 = new_speed;
    return;
  }

  var_b98be413fcf64e12 = 0;
  var_a5cf3d3c65f1eb42 = var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_c464a2d2aa68df50;
  var_1cef78ce4063dc8e = gettime();
  var_c910bf3474005992 = gettime();

  while(var_b98be413fcf64e12 < 1) {
    var_c910bf3474005992 = gettime();
    var_485197559e458c74 = (var_c910bf3474005992 - var_1cef78ce4063dc8e) * 0.001;
    var_1cef78ce4063dc8e = gettime();
    var_b98be413fcf64e12 = clamp(var_b98be413fcf64e12 + 3 * var_485197559e458c74, 0, 1);
    var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_c464a2d2aa68df50 = math::lerp(var_a5cf3d3c65f1eb42, new_speed, var_b98be413fcf64e12);
    waitframe();
  }
}

function function_af3a581a9b337e60(var_9c2f327f029305e9) {
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");
  var_9c2f327f029305e9 endon(#"hash_5f835d4d2fafa150", #"death", #"destroyed");
  start_time_ms = gettime();
  end_time_ms = gettime() + level.var_70a8f1f223df0ff5.var_b23e3516c966f449 * 1000;
  var_89f0d9134d705559 = var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_89f0d9134d705559;

  while(gettime() < end_time_ms) {
    var_732aad8d52bae6ff = math::lerp_fraction(start_time_ms, end_time_ms, gettime());
    var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_9ff32d869d5a6630 = clamp(math::lerp(0, 1, var_732aad8d52bae6ff), 0, 1);
    waitframe();
  }

  var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_9ff32d869d5a6630 = 1;
  var_9c2f327f029305e9.var_cffce2687bac339d unlink();
  var_9c2f327f029305e9 setscriptablepartstate(#"sfx", #"released");
  end_location = level.var_70a8f1f223df0ff5.var_3fffcec324ffd967[var_89f0d9134d705559];
  end_location = (end_location[0], end_location[1], var_9c2f327f029305e9.origin[2]);
  var_9c2f327f029305e9.var_cffce2687bac339d moveTo(end_location, level.var_70a8f1f223df0ff5.var_e9b78c701ef2f30b, level.var_70a8f1f223df0ff5.var_e9b78c701ef2f30b, 0);
  wait level.var_70a8f1f223df0ff5.var_e9b78c701ef2f30b;
  level thread function_4268ec65442d96f4(var_9c2f327f029305e9);
}

function private function_4268ec65442d96f4(var_9c2f327f029305e9) {
  var_89f0d9134d705559 = var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_89f0d9134d705559;
  origin = var_9c2f327f029305e9.origin + anglestoup(var_9c2f327f029305e9.angles) * 150;
  var_4f384a1e24da708f = function_79e03fe1bf7f6ed4(var_89f0d9134d705559);
  var_9c2f327f029305e9 setscriptablepartstate(#"fx", #"exploded");
  var_9c2f327f029305e9 setscriptablepartstate(#"sfx", #"exploded");
  mapcircle = var_9c2f327f029305e9.mapcircle;
  level thread function_5aa824c0fc842d9b(var_9c2f327f029305e9);
  level thread function_e63fee8ab75d47ff(origin, var_89f0d9134d705559, var_4f384a1e24da708f, mapcircle);
}

function private function_e63fee8ab75d47ff(origin, var_89f0d9134d705559, var_4f384a1e24da708f, mapcircle) {
  var_7319158b7beb9866 = level.var_70a8f1f223df0ff5.var_8f6ae9782c211e64;
  level utility::delaythread(1, &namespace_1fa982e622ce60e2::function_9c386609d0280bef, #"hash_eb58dc52e70d6047");
  level thread function_1b3b1e19edd93973(origin, var_89f0d9134d705559, var_4f384a1e24da708f, var_7319158b7beb9866);
  wait level.var_70a8f1f223df0ff5.var_ca70d7f094a6992;
  var_dde3ef5d936325e2 = level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2;

  if(!level.var_70a8f1f223df0ff5.var_bd844df41dc333e5) {
    var_919dd0b20808d248 = level.var_70a8f1f223df0ff5.var_4801b090b89242dc ?? level.var_70a8f1f223df0ff5.var_5642fdda94827df7;
    level thread function_9c7e33594e7bde33(var_4f384a1e24da708f, var_dde3ef5d936325e2, var_919dd0b20808d248, var_89f0d9134d705559, mapcircle);
    return;
  }

  if(isDefined(mapcircle)) {
    var_f3517ca4bbc066cc = {
      #mapcircle: mapcircle
    };
    var_f3517ca4bbc066cc game_utility::questcircle_delete();
  }

  level.var_70a8f1f223df0ff5.var_e19e209fa68a652a = arraycombineunique(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a, [var_89f0d9134d705559]);
}

function function_19acc91d6a304892() {
  level.var_70a8f1f223df0ff5.var_bd844df41dc333e5 = 1;
}

function function_56921e1013df3e11() {
  level.var_70a8f1f223df0ff5.var_bd844df41dc333e5 = 0;
}

function function_41f5e51182a17fdc(var_919dd0b20808d248) {
  level.var_70a8f1f223df0ff5.var_4801b090b89242dc = var_919dd0b20808d248;
}

function function_467c4559cdf2ff63(duration) {
  var_cd028f734e0b4b5e = ["left", "center", "right"];

  foreach(section in var_cd028f734e0b4b5e) {
    level thread function_b2001ff146fd19db(section, duration);
  }
}

function function_b2001ff146fd19db(section, duration) {
  var_4f384a1e24da708f = function_79e03fe1bf7f6ed4(section);
  level thread function_9c7e33594e7bde33(var_4f384a1e24da708f, level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2, duration, section);
}

function function_9c7e33594e7bde33(spawn_position, radius, duration, var_89f0d9134d705559 = undefined, mapcircle = undefined) {
  var_4c8067abeed44ee5 = utility::spawn_model("tag_origin", spawn_position);
  var_4c8067abeed44ee5.radius = radius;
  var_4c8067abeed44ee5.var_89f0d9134d705559 = var_89f0d9134d705559 ?? "other";
  var_4c8067abeed44ee5.mapcircle = mapcircle;
  var_4c8067abeed44ee5.scriptable = spawnscriptable(%"sat_zombie_virgil_charge_bomb_ice_cloud", spawn_position, (0, 0, 0), undefined);
  var_4c8067abeed44ee5.scriptable utility::scriptable_setparententity(var_4c8067abeed44ee5);
  var_4c8067abeed44ee5 thread callback::callback(#"hash_70700a7ae0ffa528", {
    #var_89f0d9134d705559: var_89f0d9134d705559, #duration: duration, #radius: radius, #position: spawn_position
  });
  level thread function_17137dc16656398(var_4c8067abeed44ee5, duration);
  return var_4c8067abeed44ee5;
}

function function_239425f180f5a7fe(var_4c8067abeed44ee5) {
  level.var_70a8f1f223df0ff5.var_d8096b4fa18bf4bb = arrayremove(level.var_70a8f1f223df0ff5.var_d8096b4fa18bf4bb, var_4c8067abeed44ee5);
  level notify(#"hash_f9bc3f7054a8f401", var_4c8067abeed44ee5);

  if(var_4c8067abeed44ee5.var_89f0d9134d705559 != "other") {
    level.var_70a8f1f223df0ff5.var_e19e209fa68a652a = arraycombineunique(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a, [var_4c8067abeed44ee5.var_89f0d9134d705559]);
  }

  if(isDefined(var_4c8067abeed44ee5.mapcircle)) {
    var_4c8067abeed44ee5 game_utility::questcircle_delete();
  }

  var_4c8067abeed44ee5.scriptable freescriptable();
  var_4c8067abeed44ee5 delete();
}

function function_950d4585ce2b2a46() {
  foreach(var_4c8067abeed44ee5 in level.var_70a8f1f223df0ff5.var_d8096b4fa18bf4bb) {
    level thread function_239425f180f5a7fe(var_4c8067abeed44ee5);
  }
}

function private function_17137dc16656398(var_4c8067abeed44ee5, duration) {
  level endon(#"game_ended");
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");
  var_4c8067abeed44ee5 endon(#"death");
  level.var_70a8f1f223df0ff5.var_d8096b4fa18bf4bb[var_4c8067abeed44ee5.var_89f0d9134d705559] = var_4c8067abeed44ee5;

  var_4c8067abeed44ee5 thread function_2a761b15842e14d6(var_4c8067abeed44ee5.origin, var_4c8067abeed44ee5.radius);

  level thread function_f25b7407f96c0ccd();
  wait duration;
  function_239425f180f5a7fe(var_4c8067abeed44ee5);
}

function function_2a761b15842e14d6(origin, radius) {
  self endon(#"death");

  while(true) {
    sphere(origin, radius, (0, 0.3, 1), 1);
    waitframe();
  }
}

function function_7ed660c91ba7ca82(player) {
  return level.var_70a8f1f223df0ff5.var_800286aff6c4430f[player.entnum];
}

function private function_f25b7407f96c0ccd() {
  self notify(#"hash_9ee025cad3ca4bc");
  self endon(#"hash_9ee025cad3ca4bc");
  level endon(#"game_ended");

  while(level.var_70a8f1f223df0ff5.var_d8096b4fa18bf4bb.size > 0) {
    var_d484283622dca01c = [];

    foreach(cloud in level.var_70a8f1f223df0ff5.var_d8096b4fa18bf4bb) {
      var_abc7d89aaa45b1cc = getplayersinradius(cloud.origin, cloud.radius);

      foreach(player in var_abc7d89aaa45b1cc) {
        var_a7b0c92db5d80a70 = player callback::response(0, #"hash_890a266bc5d64b1b", {
          #cloud: cloud, #player: player
        });

        if(!level.var_70a8f1f223df0ff5.var_800286aff6c4430f[player.entnum]) {
          level.var_70a8f1f223df0ff5.var_800286aff6c4430f[player.entnum] = player;
        }

        if(!var_a7b0c92db5d80a70 && !player.var_e5557a1483620915) {
          level thread function_8c7b9b9da0fc6edf(player);
        } else if(var_a7b0c92db5d80a70 && player.var_e5557a1483620915 && !level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b utility::ent_flag("flag_virgil_freeze_effects_active")) {
          level thread function_a09504af23da06b0(player);
        }

        var_d484283622dca01c[player.entnum] = player;
      }
    }

    foreach(player in level.var_70a8f1f223df0ff5.var_800286aff6c4430f) {
      if(!var_d484283622dca01c[player.entnum]) {
        if(!level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b utility::ent_flag("flag_virgil_freeze_effects_active")) {
          level thread function_a09504af23da06b0(player);
        }

        level.var_70a8f1f223df0ff5.var_800286aff6c4430f[player.entnum] = undefined;
      }
    }

    wait level.var_70a8f1f223df0ff5.var_b7495b947564d29a;
  }

  foreach(player in level.var_70a8f1f223df0ff5.var_800286aff6c4430f) {
    if(!level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b utility::ent_flag("flag_virgil_freeze_effects_active")) {
      function_a09504af23da06b0(player);
    }
  }

  level.var_70a8f1f223df0ff5.var_800286aff6c4430f = [];
}

function private function_8c7b9b9da0fc6edf(player) {
  self notify(#"hash_5628041a5b17edf0");
  self endon(#"hash_5628041a5b17edf0");
  player thread namespace_1fa982e622ce60e2::function_8c7b9b9da0fc6edf(player);
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b utility::ent_flag_set("flag_virgil_freeze_periodic_damage_active");
  player notify(#"hash_d7f88093ff5337b");
}

function private function_a09504af23da06b0(player) {
  player thread namespace_1fa982e622ce60e2::function_a09504af23da06b0(player);
  player notify(#"hash_8ff6d3fdcb20e7c3");
}

function private function_f0b44d3e45c3ff2b(var_9c2f327f029305e9) {
  function_5aa824c0fc842d9b(var_9c2f327f029305e9);
  level.var_70a8f1f223df0ff5.var_e19e209fa68a652a = arraycombineunique(level.var_70a8f1f223df0ff5.var_e19e209fa68a652a, [var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_89f0d9134d705559]);
}

function private function_e362aa79fe014b72() {
  var_fb5d3c9269080a09 = 137.5;
  level endon(#"game_ended");
  level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b endon(#"death");
  var_cd028f734e0b4b5e = ["left", "center", "right"];

  foreach(section in var_cd028f734e0b4b5e) {
    if(section == "right" || "left") {
      var_638b1dc9f4f78c74 = level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2 * 0.7;
    } else {
      var_638b1dc9f4f78c74 = level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2;
    }

    var_fcc00b7b3342b0b7 = function_79e03fe1bf7f6ed4(section);
    var_81cb28a61e76c30d = level.var_70a8f1f223df0ff5.var_8f6ae9782c211e64;

    for(i = 1; i <= var_81cb28a61e76c30d; i++) {
      new_angle = i * var_fb5d3c9269080a09;
      new_radius = var_638b1dc9f4f78c74 * sqrt(i / var_81cb28a61e76c30d);
      x = new_radius * cos(new_angle);
      y = new_radius * sin(new_angle);
      target_pos = var_fcc00b7b3342b0b7 + (x, y, 0);
      level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899[section][level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899[section].size] = target_pos;
      waitframe();
    }
  }
}

function private function_1b3b1e19edd93973(var_a9fabced987bb0ad, var_89f0d9134d705559, var_4f384a1e24da708f, var_7319158b7beb9866) {
  if(var_7319158b7beb9866 > level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899[var_89f0d9134d705559].size) {
    var_7319158b7beb9866 = level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899[var_89f0d9134d705559].size;
  }

  var_b42c5d63ae066ddf = 25;
  var_3745ee66399ffa7 = 0;

  for(i = 0; i < var_7319158b7beb9866; i++) {
    var_48d36b4ddd33e307 = level.var_70a8f1f223df0ff5.var_2b9c6d9df6cb7899[var_89f0d9134d705559][i];
    vector = var_48d36b4ddd33e307 - var_a9fabced987bb0ad;
    projectile = magicbullet("sat_zombie_virgil_ice_spike_volley_attack", var_a9fabced987bb0ad, var_a9fabced987bb0ad + vector, level.var_70a8f1f223df0ff5.var_e919bed0c1d0ed1b);
    projectile missile_settargetpos(var_48d36b4ddd33e307);
    projectile missile_setflightmodedirect();
    var_3745ee66399ffa7++;

    if(var_3745ee66399ffa7 >= var_b42c5d63ae066ddf) {
      waitframe();
      var_3745ee66399ffa7 = 0;
    }
  }
}

function function_a0cc966f5ca655d9(var_cd1ebc270ee0cf32, var_66f59ae9c3642a1c, var_4abad88f286a8f32, var_26827aa210cb773e) {
  var_45993faa5d2faf05 = utility::getStructArray(var_cd1ebc270ee0cf32.target, "targetname");

  foreach(var_399a0f97e8cb8e0b in var_45993faa5d2faf05) {
    level.var_70a8f1f223df0ff5.var_abf4c6f35169da9d[var_399a0f97e8cb8e0b.script_noteworthy] = var_399a0f97e8cb8e0b.origin;
  }

  var_1b267a12c794f23b = utility::getStructArray(var_66f59ae9c3642a1c.target, "targetname");

  foreach(var_399a0f97e8cb8e0b in var_1b267a12c794f23b) {
    level.var_70a8f1f223df0ff5.var_3fffcec324ffd967[var_399a0f97e8cb8e0b.script_noteworthy] = var_399a0f97e8cb8e0b.origin;
  }

  var_aa2bc05ad18bdb99 = utility::getStructArray(var_4abad88f286a8f32.target, "targetname");

  foreach(var_399a0f97e8cb8e0b in var_aa2bc05ad18bdb99) {
    level.var_70a8f1f223df0ff5.var_660696eda3fae781[var_399a0f97e8cb8e0b.script_noteworthy] = var_399a0f97e8cb8e0b.origin;
  }

  level thread function_e362aa79fe014b72();
}

function private function_79e03fe1bf7f6ed4(var_89f0d9134d705559) {
  var_4f384a1e24da708f = level.var_70a8f1f223df0ff5.var_660696eda3fae781[var_89f0d9134d705559];
  var_5887294724d68aff = vectornormalize2(level.var_70a8f1f223df0ff5.var_660696eda3fae781[var_89f0d9134d705559] - level.var_70a8f1f223df0ff5.var_abf4c6f35169da9d[var_89f0d9134d705559]);
  var_4f384a1e24da708f += var_5887294724d68aff * 0;
  return var_4f384a1e24da708f;
}

function private function_c274b627f00bf402() {
  devgui::function_9082edeb5db93280("<dev string:x46>");
  devgui::function_cd4e263c1f3018ae("<dev string:x94>", "<dev string:x99>" + "<dev string:xbb>", &function_7ec988662988b6ec);
  devgui::function_cd4e263c1f3018ae("<dev string:xc1>", "<dev string:x99>" + "<dev string:xc8>", &function_7ec988662988b6ec);
  devgui::function_cd4e263c1f3018ae("<dev string:xd0>", "<dev string:x99>" + "<dev string:xd6>", &function_7ec988662988b6ec);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:xdd>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x94>", "<dev string:x13a>", &function_995b1fcfdb231f61);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc1>", "<dev string:x162>", &function_5cc8234636843619);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xd0>", "<dev string:x18c>", &function_3314016b70478842);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x1b5>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1f2>", "<dev string:x20b>", &function_70928de83febd9e8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x225>", "<dev string:x23a>", &function_8ee3fb485edeefc1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24f>", "<dev string:x264>", &function_a259efea1556dec4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x279>", "<dev string:x291>", &function_815f11518d93ca63);
  devgui::function_77df7fe7dd273e10();
  level thread function_7767a28b34c55fd1();
}

function private function_7ec988662988b6ec(params) {
  switch (params[0]) {
    case #"hash_c9b3133a17a3b2d0":
      level thread function_488410abe0f0070c();
      break;
    case #"hash_bf1a695c21e57fe4":
      level thread function_da3844bb35422870();
      break;
    case #"hash_96815ce4f2a3dbc5":
      level thread function_626ec70587f9a779();
      break;
  }
}

function private function_952ada68c7076267(var_89f0d9134d705559) {
  var_5fa86968ede09f8e = level.var_70a8f1f223df0ff5.var_3fffcec324ffd967[var_89f0d9134d705559];
  var_fcc00b7b3342b0b7 = function_79e03fe1bf7f6ed4(var_89f0d9134d705559);
  function_e63fee8ab75d47ff(var_5fa86968ede09f8e, var_89f0d9134d705559, var_fcc00b7b3342b0b7);
}

function private function_995b1fcfdb231f61() {
  function_952ada68c7076267("<dev string:x2a9>");
}

function private function_5cc8234636843619() {
  function_952ada68c7076267("<dev string:x2ae>");
}

function private function_3314016b70478842() {
  function_952ada68c7076267("<dev string:x2b5>");
}

function private function_a259efea1556dec4() {
  foreach(bomb in level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712) {
    function_3bf0ac1a8abdaae0(bomb);
    bomb.var_127a9a0c4adae6cf.var_9ff32d869d5a6630 = 1;
    wait 0.25;
    function_4268ec65442d96f4(bomb);
  }
}

function private function_815f11518d93ca63() {
  foreach(bomb in level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712) {
    function_3bf0ac1a8abdaae0(bomb);
    wait 0.25;
    level thread function_f0b44d3e45c3ff2b(bomb);
  }
}

function private function_3bf0ac1a8abdaae0(bomb) {
  end_pos = level.var_70a8f1f223df0ff5.var_3fffcec324ffd967[bomb.var_89f0d9134d705559];
  bomb.origin = end_pos;
}

function private function_488410abe0f0070c() {
  function_caa813b1b18fec04("<dev string:x2a9>");
}

function private function_da3844bb35422870() {
  function_caa813b1b18fec04("<dev string:x2ae>");
}

function private function_626ec70587f9a779() {
  function_caa813b1b18fec04("<dev string:x2b5>");
}

function private function_70928de83febd9e8() {
  foreach(bomb in level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712) {
    bomb.var_127a9a0c4adae6cf.var_9ff32d869d5a6630 = 1;
  }
}

function private function_8ee3fb485edeefc1() {
  foreach(bomb in level.var_70a8f1f223df0ff5.var_cec4966fcbb9a712) {
    function_5aa824c0fc842d9b(bomb);
  }
}

function private function_7767a28b34c55fd1() {
  self notify(#"hash_1db789d66fa6c8b6");
  self endon(#"hash_1db789d66fa6c8b6");
  level endon(#"game_ended");

  while(true) {
    level.var_70a8f1f223df0ff5.var_e9b78c701ef2f30b = getdvarfloat(@ "hash_4fc81edb80cf4da0", 1);
    level.var_70a8f1f223df0ff5.var_51e5b3c2fb68959c = getdvarfloat(@ "hash_45bf6354ba52ee5", 1);
    level.var_70a8f1f223df0ff5.var_5642fdda94827df7 = getdvarfloat(@ "hash_ec5aeb64e815290a", 50);
    level.var_70a8f1f223df0ff5.var_ca70d7f094a6992 = getdvarfloat(@ "hash_4ed36cc73b6d7445", 1);
    level.var_70a8f1f223df0ff5.var_b7495b947564d29a = getdvarfloat(@ "hash_3602c3a0e541b743", 1);
    level.var_70a8f1f223df0ff5.var_3b4886bf8b6e1cb2 = getdvarint(@ "hash_ac72df6d6d18bd3", 950);
    level.var_70a8f1f223df0ff5.var_b23e3516c966f449 = getdvarfloat(@ "hash_1b5b213d6c1ccbbe", 5);
    wait 0.5;
  }
}

function private function_dff5f1cddf54322e(var_9c2f327f029305e9) {
  var_9c2f327f029305e9 endon(#"death", #"destroyed");

  while(true) {
    if(getdvarint(@ "hash_ff24f99d40e48d83", 0)) {
      print3d(var_9c2f327f029305e9.origin + (0, 0, 200), "<dev string:x2bb>" + var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_9ff32d869d5a6630 * 100, (0, 1, 0), 1, 5);
      println("<dev string:x2cc>" + var_9c2f327f029305e9.var_127a9a0c4adae6cf.var_9ff32d869d5a6630 * 100);
    }

    waitframe();
  }
}

# /