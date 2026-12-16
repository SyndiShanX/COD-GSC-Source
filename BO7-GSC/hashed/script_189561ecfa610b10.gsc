/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_189561ecfa610b10.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\perks\zombie\perk_y_mod.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\mp_agent;

#namespace namespace_bb937db428286773;

function private autoexec __init__system__() {
  system::register(#"hash_cd06716554f573e0", undefined, &function_2d461cb4f023a998, undefined);
}

function function_2d461cb4f023a998() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  callback::add("zm_perk_obtained", &function_288f120db5b6defb);
  callback::add("zm_perk_lost", &function_9e09844df6bf44c7);
  callback::add("y_mod_proc", &function_52876ab7233d0711);
  callback::add(#"player_death", &on_player_death);
  callback::add("on_zombie_ai_damaged", &on_zombie_ai_damaged);
  callback::add(#"on_ai_killed", &on_zombie_ai_killed);
}

function function_288f120db5b6defb(params) {}

function function_9e09844df6bf44c7(params) {}

function function_52876ab7233d0711(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_2e6d8d4ba0bb588")) {
    thread function_38ba0f9fd2923b01();
  }

  if(utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_3e927067b70622c2")) {
    thread function_19cbf1e0efa92149();
  }
}

function function_19cbf1e0efa92149() {
  if(self.var_561bd39910820548 && isalive(self.var_561bd39910820548)) {
    return;
  }

  forward_vec = anglesToForward(self.angles);
  forward_vec = vectorNormalize(forward_vec);
  var_74d883279d6458f2 = forward_vec * 256;
  var_74d882279d6456bf = forward_vec * 128;
  var_6141d8658ee57bd8 = getclosestpointonnavmesh(self.origin + var_74d883279d6458f2);
  var_6141db658ee58271 = getclosestpointonnavmesh(self.origin + var_74d882279d6456bf);
  var_b8fccbfa62bc6dd6 = istrue(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_6141d8658ee57bd8));
  spawn_pos = var_6141d8658ee57bd8;

  if(!var_b8fccbfa62bc6dd6) {
    var_b8fccbfa62bc6dd6 = istrue(utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", var_6141db658ee58271));
    spawn_pos = var_6141db658ee58271;
  }

  if(!var_b8fccbfa62bc6dd6) {
    spawn_pos = self.origin;
  }

  if(var_b8fccbfa62bc6dd6) {
    if(!isDefined(angles)) {
      angles = (0, 0, 0);
    }

    team = self.team;
    duration = level.zombie_augments[#"hash_3e927067b70622c2"].duration ?? 15;
    var_bc661ad67960c4e3 = function_b3988325430ce242("zombie_loom_minion");
    zombie = mp_agent::spawnnewagentaitype(var_bc661ad67960c4e3, spawn_pos, angles, team);

    if(isDefined(zombie)) {
      playFX(utility::getfx("y_mod_proc"), spawn_pos);
      playworldsound(spawn_pos, #"hash_fcc544c13d0e93ab");
      zombie.var_a13bed1ac47e1b2c = 1;
      zombie.ignore_enemy_count = 1;
      var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", zombie zombie_utils::function_4bf8f8029470b1a());
      zombie zombie_utils::function_f2e381737e46096(self, duration, 1);
      zombie.var_cab75db7e9e5b64c = var_1a1c333cb875e7e1 * 1;
      zombie.var_b7d346480d1fc488 = 1;
      self.var_561bd39910820548 = zombie;
    }
  }
}

function on_player_death(sparams) {
  if(self.var_4530bbcc704a0955) {
    utility::function_7c10ea82c1e305b8("y_mod", "off");
  }
}

function function_38ba0f9fd2923b01() {
  self endon(#"death_or_disconnect");
  wait 0.5;
  duration = level.zombie_augments[#"hash_2e6d8d4ba0bb588"].duration ?? 5;
  duration *= 1000;
  radius = level.zombie_augments[#"hash_2e6d8d4ba0bb588"].radius ?? 96;
  var_2f697cc2bd1c8df3 = gettime();
  utility::function_7c10ea82c1e305b8("y_mod", "web_field_on");
  self.var_4530bbcc704a0955 = 1;

  while(gettime() - var_2f697cc2bd1c8df3 < duration) {
    zombies = getaiarrayinradius(self.origin, radius);

    foreach(zombie in zombies) {
      if(zombie.type == "zombie" && zombie.team != self.team && !zombie_utils::function_bf1464d09f4e4b40() && !zombie status_effects::function_fa35fc2723e956eb("slow", "y_mod_cocoon")) {
        var_3a8611c5875e8704 = 1;
        var_13552415056c9dda = self.var_8704cc35a218223e ?? 0.5;
        zombie namespace_ca83577203a8205d::function_56c6dff04506a52e(self, var_3a8611c5875e8704, var_13552415056c9dda);
      }
    }

    waitframe();
  }

  utility::function_7c10ea82c1e305b8("y_mod", "off");
  self playsoundonmovingent(#"hash_e62980c6b9996ede");
  self.var_4530bbcc704a0955 = undefined;
}

function on_zombie_ai_damaged(sparams) {
  if(isPlayer(sparams.eattacker) && sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_60fc1b7dd874df02") && sparams.smeansofdeath == "MOD_MELEE") {
    var_1366510eae0e65d7 = level.zombie_augments[#"hash_2e6d8d4ba0bb588"].procchance ?? 0.05;
    var_1366510eae0e65d7 *= 100;

    if(utility::percent_chance(var_1366510eae0e65d7)) {
      sparams.eattacker namespace_ca83577203a8205d::function_bc2f9e6df47d0692(1);
    }
  }
}

function on_zombie_ai_killed(sparams) {
  if(isPlayer(sparams.eattacker) && sparams.eattacker utility::callsharedfunc(#"zombie", #"hash_3930894d8d2f0ee6", "specialty_y_mod", #"hash_60fc1b7dd874df02") && sparams.smeansofdeath == "MOD_MELEE") {
    if(status_effects::function_fa35fc2723e956eb("slow", "y_mod_cocoon")) {
      var_9388e27410be0c02 = level.zombie_augments[#"hash_60fc1b7dd874df02"].var_96c2f5bdf5f40eb0 ?? 50;
      namespace_3b8461e49e1c492b::function_f6da758a8ee4c988(sparams.eattacker, "y_mod_widows_bite_heal", var_9388e27410be0c02);
    }
  }
}