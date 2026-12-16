/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1774a1aa20349a63.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\ammomods\shadowvortex.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;

#namespace namespace_c7699dec839683a4;

function private autoexec __init__system__() {
  system::register(#"hash_8df0c06e5f74d497", undefined, &function_19d82a2a3898a6df, undefined);
}

function function_19d82a2a3898a6df() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level._effect["shadow_vortex_explosive"] = loadfxasset("vfx_jup_ob_gameplay_zm_weapons_perk_pdh_explo");
  level.var_e75bb34842f72ef0 = throttle::throttle_initialize("shadow_vortex_explosive", 2, level.framedurationseconds ?? 0.1);
  utility::registersharedfunc(#"zombie", #"hash_bb32c5fa4c281d15", &function_dec67658e57ac639);
  level callback::add("shadowvortex_zombiedropped", &function_982b65f2f58da758);
  level thread function_e95305f3bac2ffa9();
}

function function_e95305f3bac2ffa9() {
  level endon(#"game_ended");
  utility::flag_wait("shadowvortex_ready");
  shadowvortex::function_dd9a2cb5ff0911c7(&function_dec67658e57ac639);
}

function function_dec67658e57ac639(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_b8f3721c1cf18fb7) {
  level endon(#"game_ended");
  var_e5e377349bdef1e4 = 0;
  var_fb01fe2bccef07e4 = 0;

  if(isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_supermassive")) {
    var_e5e377349bdef1e4 = level.zombie_augments[#"shadowvortex_supermassive"].var_d4499f19f417ddeb ?? 2;
    var_fb01fe2bccef07e4 = level.zombie_augments[#"shadowvortex_supermassive"].var_2f2042c254dc618e ?? 0.5;
  }

  var_2cc6012f973d76e8 = 0;
  var_d0cdbed8690f0d14 = 0;

  if(isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_topple_danger")) {
    var_d0cdbed8690f0d14 = 1;
  }

  if(isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_targeted")) {
    var_2cc6012f973d76e8 = 1;
  }

  if(isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_blackhole")) {
    shadowvortex::function_c07a5519180aa421(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8);
    return;
  }

  shadowvortex::function_7ebadea72ea922fb(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_e5e377349bdef1e4, var_fb01fe2bccef07e4, var_d0cdbed8690f0d14, var_2cc6012f973d76e8, var_b8f3721c1cf18fb7);
}

function function_982b65f2f58da758(sparams) {
  if(isPlayer(sparams.player) && sparams.player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"shadowvortex_explosive_rain")) {
    if(isDefined(sparams.agent)) {
      var_d0a9d177707a4448 = sparams.agent.origin;
      var_9b6b45a8209e52b8 = level.gametypebundle.var_e039e3d3a8e46ee6 ?? "health_zombie_base";
      roundnumber = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_d0a9d177707a4448);
      var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a(var_9b6b45a8209e52b8, roundnumber);
      var_8d2325a3c1b80415 = level.zombie_augments[#"shadowvortex_explosive_rain"].var_537ee52a679ca5b ?? 1;
      damage_radius = level.zombie_augments[#"shadowvortex_explosive_rain"].var_4a7891415c08a229 ?? 75;
      damage = var_1a1c333cb875e7e1 * var_8d2325a3c1b80415;
      fx = utility::getfx("shadow_vortex_explosive");
      playFX(fx, var_d0a9d177707a4448);
      sparams.agent.var_f01e011f051b14b5 = 0;
      zombies = getaiarrayinradius(var_d0a9d177707a4448, damage_radius);

      foreach(zombie in zombies) {
        if(sparams.player && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
          if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](sparams.player, zombie)) {
            continue;
          }
        }

        if(isalive(zombie) && !zombie.magic_bullet_shield && !zombie.damageshield) {
          if(zombie.health - damage <= 0) {
            zombie.var_e797f68de73ece4e = "_svortex";
          }

          if(!zombie.magic_bullet_shield && !zombie.damageshield) {
            zombie dodamage(damage, var_d0a9d177707a4448, sparams.player, sparams.player, "MOD_ELEMENTAL_DARK", sparams.sweapon, "none", undefined, 65536);
          }

          if(!isalive(zombie) && sparams.agent.var_f01e011f051b14b5 < 5 && !zombie.var_33df89471a965163) {
            zombie.var_33df89471a965163 = 1;
            var_24ed309d808c077a = zombie getcorpseentity();
            v_dir = vectorNormalize(zombie.origin - var_d0a9d177707a4448);

            if(isDefined(var_24ed309d808c077a)) {
              var_12bed86b076c8833 = clamp(v_dir[0] * 5000, -5000, 5000);
              var_12bed76b076c8600 = clamp(v_dir[1] * 5000, -5000, 5000);
              var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * 5000, 0, 5000);
              v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
              var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch);
              sparams.agent.var_f01e011f051b14b5++;
            }
          }
        }

        throttle::throttle_wait_in_queue(level.var_e75bb34842f72ef0, zombie);
      }
    }
  }
}