/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cb594e3972c9e47.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\equipment\monkey_bomb.gsc;
#using scripts\mp\zm\systems\zm_equipment_oob.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\equipment;

#namespace namespace_91b9a818a26025be;

function private autoexec __init__system__() {
  system::register(#"hash_fa1ae5737c821899", undefined, &init, undefined);
}

function init() {
  monkey_bomb::monkey_bomb_init();
  level.var_546d1ce59a4bfdc5 = &namespace_9fef9c96e2cb928b::function_22c557fc0817e9f3;
  level.var_d49f16537ce71aee = &function_9a474ca6b420c099;
  weaponname = utility::function_d0cb6b33aff40a94(#"monkey_bomb");
  level.monkey_bomb_name = weaponname;
  level.var_8c94fee7994936ba = "t10_zm_monkey_bomb_dance_01";
  level thread register_on_kill_medal();
  level callback::add(#"on_ai_killed_medal", &function_f24ca47ec442468f);
  level callback::add(#"hash_87cda323aeaa1d00", &function_2efc9df90a015b25);
  level callback::add(#"grenade_fire", &function_11351e498adfad02);
  level callback::add("on_round_end", &on_round_end);
}

function private function_9a474ca6b420c099(monkey_bomb) {
  if(self.var_86a92c8c1a46b058) {
    println("<dev string:x24>");
    return 0;
  }

  if(self.owner utility::ent_flag("is_usurped_power_grabbed") || self.owner.var_87522aee8be7890b.ref || self.owner.var_819dfee5ff9a56d6) {
    return;
  }

  if(monkey_bomb.owner.var_966a8c354456247d) {
    return 0;
  }

  if(isPlayer(monkey_bomb.owner)) {
    monkey_bomb.owner.var_966a8c354456247d = 1;
  }

  return 1;
}

function private on_round_end(params) {
  foreach(player in level.players) {
    player.var_966a8c354456247d = undefined;
  }
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", level.monkey_bomb_name, &function_9c37dab83025b0c2);
  }
}

function private function_9c37dab83025b0c2(victim, einflictor, smeansofdeath, sweapon) {
  if((victim.aicategory == "normal" || victim.aicategory == "special") && !victim.var_e85287a13ff33eba) {
    victim.var_2d2edd3d69cd5c3d = 1;
    victim.var_61902caaf7e51ea = 1;
    var_a75f2542aa4a8e6a = function_4a017065e05cffea(gettime());

    if(self.var_8ca3c83ea107b728[var_a75f2542aa4a8e6a].kills == 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_monkeybusiness");

      if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0) && !utility::ent_flag("disable_monkey_bomb_multikill_vo")) {
        utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_equipment_monkey_bomb_multikill");
      }

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_monkeybusiness");
      }
    }
  }
}

function private function_f24ca47ec442468f(params) {
  if(!params.victim.var_2d2edd3d69cd5c3d && params.victim.target_attractor.source.model === "wm_jup_2h_zmb_monkey_bomb" && params.attacker === params.victim.target_attractor.source.owner && isnumber(params.victim.target_attractor.source.fuse_start_time)) {
    var_7fe2e6deb11c17ec = params.victim.target_attractor.source.fuse_start_time;

    if(!isDefined(params.attacker.var_8ca3c83ea107b728)) {
      params.attacker.var_8ca3c83ea107b728 = [];
    }

    if(!isDefined(params.attacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec])) {
      params.attacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec] = {
        #var_65038bd913503b62: var_7fe2e6deb11c17ec, #kills: 0
      };
    }

    if(params.attacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec].kills == 0) {
      params.attacker thread function_8aa3a0e19ccc7213(var_7fe2e6deb11c17ec, params.victim.target_attractor.source.fuse_end_time + 100);
    }

    params.attacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec].kills++;
    params.victim.var_61902caaf7e51ea = 1;

    if(params.attacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec].kills == 10) {
      params.attacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_monkeybusiness");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        params.attacker utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_monkeybusiness");
      }
    }
  }
}

function private function_8aa3a0e19ccc7213(birthtime, endtime) {
  self endon(#"disconnect");
  waitduration = (endtime - gettime()) / 1000;
  wait waitduration;
  self.var_8ca3c83ea107b728[birthtime] = undefined;
}

function private function_4a017065e05cffea(current_time) {
  var_a75f2542aa4a8e6a = int(current_time - 8500);

  if(!isDefined(self.var_8ca3c83ea107b728)) {
    self.var_8ca3c83ea107b728 = [];
  }

  foreach(killstruct in self.var_8ca3c83ea107b728) {
    if(abs(killstruct.var_65038bd913503b62 - var_a75f2542aa4a8e6a) < 200) {
      killstruct.kills++;
      return killstruct.var_65038bd913503b62;
    }
  }

  if(!isDefined(self.var_8ca3c83ea107b728[var_a75f2542aa4a8e6a])) {
    self.var_8ca3c83ea107b728[var_a75f2542aa4a8e6a] = {
      #var_65038bd913503b62: var_a75f2542aa4a8e6a, #kills: 0
    };
  }

  thread function_8aa3a0e19ccc7213(var_a75f2542aa4a8e6a, current_time + 100);
  self.var_8ca3c83ea107b728[var_a75f2542aa4a8e6a].kills++;
  return var_a75f2542aa4a8e6a;
}

function private function_2efc9df90a015b25(params) {
  if(params.objweapon.basename === level.monkey_bomb_name) {
    thread function_b6605e6c0d73b0da(params.objweapon);
  }
}

function private function_b6605e6c0d73b0da(weapon) {
  self endon(#"death");
  b_success = 0;

  if(randomint(100) < 25) {
    equipmentbundle = equipment_mp::getequipmentbundlefromweaponname(weapon.basename);
    b_success = battlechatter_mp::trysaylocalsound(self, equipmentbundle.var_cf29f1d5de231a0f);
  }

  if(b_success) {
    utility::ent_flag_set("disable_monkey_bomb_multikill_vo");
    return;
  }

  self playsoundonmovingent("dx_zm_aimb_bomb_mnky_monkeyraise");
}

function private function_11351e498adfad02(params) {
  monkey_bomb = params.grenade;

  if(monkey_bomb.weapon_name != level.monkey_bomb_name || !isPlayer(monkey_bomb.owner)) {
    return;
  }

  player = monkey_bomb.owner;
  player endon(#"disable_monkey_bomb_multikill_vo");
  monkey_bomb waittill(#"explode");
  wait 1;

  if(isDefined(player) && player utility::ent_flag("disable_monkey_bomb_multikill_vo")) {
    player utility::ent_flag_clear("disable_monkey_bomb_multikill_vo");
  }
}