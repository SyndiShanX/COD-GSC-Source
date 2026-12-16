/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6148f48a602d9ec2.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\loot\common_item;

#namespace namespace_1538088e27c877a6;

function private autoexec __init__system__() {
  system::register(#"hash_627937302bfec48a", undefined, &function_8a787e0cfdebd4a, undefined);
}

function function_8a787e0cfdebd4a() {
  level thread function_1226e8d06f6b817f();
}

function function_1226e8d06f6b817f() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_a9ca76ba59ad45f0", &function_fd9f7ad97be38537, &function_c1c3f3c2bd19ce52);
}

function function_fd9f7ad97be38537() {
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("on_relic_challenge_objective_updated", &function_3f9a443247354954);
  callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  common_item::function_5734400f32ca9803("armor", &function_59dcbcf15bc70812);
  level.var_9f033af857d26bea = level.bgb["armor_gettin"].var_866744e27c70eb1c;
  level.bgb["armor_gettin"].var_866744e27c70eb1c = &function_b045395aa92f278a;
  setomnvar("ui_show_armor_plates_crafting_bench", 0);

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player thread function_fadc18c2d96d5073();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c1c3f3c2bd19ce52() {
  level notify(#"hash_1b0b13cfdc18040a");
  callback::remove("on_relic_challenge_objective_updated", &function_3f9a443247354954);
  callback::remove(#"player_spawned", &on_player_spawned);
  callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  common_item::function_134b9624f3886a06("armor", &function_59dcbcf15bc70812);
  level.bgb["armor_gettin"].var_866744e27c70eb1c = level.var_9f033af857d26bea;
  setomnvar("ui_show_armor_plates_crafting_bench", 1);

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player thread function_e8cd1b831889eec6();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x58>");
}

function private on_player_spawned(params) {
  self notify(#"hash_380df535fa8d52e3");
  self endon(#"hash_380df535fa8d52e3");
  self endon(#"death_or_disconnect");
  wait 0.5;
  thread function_fadc18c2d96d5073();
}

function private function_fadc18c2d96d5073() {
  self notify(#"hash_e0b09e19d85a2ab1");
  self endon(#"hash_e0b09e19d85a2ab1");
  level endon(#"hash_1b0b13cfdc18040a");
  level endon(#"game_ended");
  player_id = self getentitynumber();
  level.var_d1aa1d2e51a969bb[player_id] = {};
  level.var_d1aa1d2e51a969bb[player_id].armor = self.platecarrierlevel;
  level.var_d1aa1d2e51a969bb[player_id].var_17efbf78667c0ed1 = self.var_a1faa64d8c07872e;
  self.maxarmorhealth = 0;
  armor::setarmorhealth(0);
  self setclientomnvar("ui_armor_current_level", 0);
  self setclientomnvar("ui_show_armor_global", 0);
  self.var_cdbf0145adf184dc = 1;
  utility::callsharedfunc(#"zombie", #"hash_6ed9310e5ce3c062");

  while(level.var_65cedb384457695e) {
    if(isalive(self) && !self.inlaststand) {
      if(self.health >= self.maxhealth - 50) {
        self.health = self.maxhealth - 50;
        var_f863ff75e2b4ee91 = level.var_a7ab4a7d847b718a ?? #"damage";
        self notify(var_f863ff75e2b4ee91);
      }
    }

    waitframe();
  }
}

function private function_b045395aa92f278a() {
  return false;
}

function function_59dcbcf15bc70812(params) {
  if(level.var_65cedb384457695e && params.itembundle.subtype == "armor") {
    waittillframeend();
    common_item::function_869d7676e359a627(params.item);
  }
}

function function_e8cd1b831889eec6() {
  player_id = self getentitynumber();
  function_fdbe2cad6d8bb7e7(level.var_d1aa1d2e51a969bb[player_id].armor);
  self.var_a1faa64d8c07872e = level.var_d1aa1d2e51a969bb[player_id].var_17efbf78667c0ed1;
  self.var_cdbf0145adf184dc = undefined;
  self setclientomnvar("ui_show_armor_global", 1);

  if(self.var_a1faa64d8c07872e) {
    utility::callsharedfunc(#"zombie", #"set_golden_armor");
  }
}

function function_fdbe2cad6d8bb7e7(platecarrierlevel) {
  var_219886ad4a381968 = level.var_1e9e024bcfca2274.var_3839236eb9dabdc4 ?? 50;
  var_554023bac16105cf = level.var_1e9e024bcfca2274.var_ba2fc513d06dd9d5 ?? 100;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 150;
  platecarrierlevel = minint(3, platecarrierlevel);
  self.platecarrierlevel = platecarrierlevel;

  if(platecarrierlevel == 1) {
    self.maxarmorhealth = var_219886ad4a381968;
    armor::setarmorhealth(var_219886ad4a381968);
  } else if(platecarrierlevel == 2) {
    self.maxarmorhealth = var_554023bac16105cf;
    armor::setarmorhealth(var_554023bac16105cf);
  } else if(platecarrierlevel == 3) {
    self.maxarmorhealth = var_3dc0c4e27d22d986;
    armor::setarmorhealth(var_3dc0c4e27d22d986);
  }

  self setclientomnvar("ui_armor_current_level", platecarrierlevel);
}

function function_3f9a443247354954(params) {
  if(level.timetravel && level.var_65cedb384457695e.var_3a04ef2068c13fc9 == 3 && !level.var_65cedb384457695e.var_31c1cd6a7fdda018) {
    if(!isDefined(level.var_65cedb384457695e.var_31c1cd6a7fdda018)) {
      level.var_65cedb384457695e.var_31c1cd6a7fdda018 = 0;
    }

    level.var_65cedb384457695e.var_31c1cd6a7fdda018++;

    if(utility::issharedfuncdefined(#"hash_35a8a38414b22d5", #"timetravel")) {
      level utility::callsharedfunc(#"hash_35a8a38414b22d5", #"timetravel");
    }
  }
}

function on_zombie_ai_spawned(params) {
  wait 1;

  if(self && isalive(self) && isDefined(self.subclass) && issubstr(self.subclass, "zombie_base") && utility::cointoss()) {
    speed = "run";
    utility::callsharedfunc(#"zombie_utils", #"setmovespeed", speed, "relic_challenge", 9);
  }
}