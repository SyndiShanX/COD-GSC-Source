/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_177814a24639f88a.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\common\equipment\monkey_bomb.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\equipment;
#using scripts\mp\outofbounds;

#namespace br_monkey_bomb;

function init() {
  monkey_bomb::monkey_bomb_init();
  level.var_546d1ce59a4bfdc5 = utility::getsharedfunc(#"equipment", #"hash_e0ab82e8a3d12d1d");
  level.monkey_bomb_name = "sat_monkey_bomb_wz";
  level.var_8c94fee7994936ba = "t10_zm_monkey_bomb_dance_01";
  level.var_d49f16537ce71aee = undefined;
  level.var_546d1ce59a4bfdc5 = &function_2429348c666fc4af;
  level.var_b75db25d44709ee = 1;
  utility::registersharedfunc(#"gametype", #"ongrenadeused", &ongrenadeused);
  level callback::add(#"on_ai_killed_medal", &on_killed_medal);
  level callback::add(#"hash_87cda323aeaa1d00", &function_2efc9df90a015b25);
  level callback::add(#"grenade_fire", &function_11351e498adfad02);
}

function private on_killed_medal(params) {
  if((params.victim.aicategory == "normal" || params.victim.aicategory == "special") && !params.victim.var_e85287a13ff33eba) {
    params.victim.var_2d2edd3d69cd5c3d = 1;
    params.victim.var_61902caaf7e51ea = 1;
    var_a75f2542aa4a8e6a = params.eattacker function_4a017065e05cffea(gettime());

    if(params.eattacker.var_8ca3c83ea107b728[var_a75f2542aa4a8e6a].kills == 10) {
      params.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_monkeybusiness");

      if(utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0) && !params.eattacker utility::ent_flag("disable_monkey_bomb_multikill_vo")) {
        utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", params.eattacker, #"bc_equipment_monkey_bomb_multikill");
      }

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        params.eattacker utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_monkeybusiness");
      }
    }
  }

  if(!params.victim.var_2d2edd3d69cd5c3d && params.victim.target_attractor.source.model === "wm_jup_2h_zmb_monkey_bomb" && params.eattacker === params.victim.target_attractor.source.owner && isnumber(params.victim.target_attractor.source.fuse_start_time)) {
    var_7fe2e6deb11c17ec = params.victim.target_attractor.source.fuse_start_time;

    if(!isDefined(params.eattacker.var_8ca3c83ea107b728)) {
      params.eattacker.var_8ca3c83ea107b728 = [];
    }

    if(!isDefined(params.eattacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec])) {
      params.eattacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec] = {
        #var_65038bd913503b62: var_7fe2e6deb11c17ec, #kills: 0
      };
    }

    if(params.eattacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec].kills == 0) {
      params.eattacker thread function_8aa3a0e19ccc7213(var_7fe2e6deb11c17ec, params.victim.target_attractor.source.fuse_end_time + 100);
    }

    params.eattacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec].kills++;
    params.victim.var_61902caaf7e51ea = 1;

    if(params.eattacker.var_8ca3c83ea107b728[var_7fe2e6deb11c17ec].kills == 10) {
      params.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_monkeybusiness");

      if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
        params.eattacker utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_monkeybusiness");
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

function ongrenadeused(weaponname, grenade) {
  if(issubstr(weaponname, "monkey_bomb")) {
    thread monkey_bomb::monkey_bomb_used(grenade);
  }
}

function function_2429348c666fc4af(checkloc) {
  return !outofbounds::ispointinoutofbounds(checkloc, self.team);
}