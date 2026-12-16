/*****************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base_toxic\zombie_base_toxic.gsc
*****************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\ai\aitypes\shared\zombie\zombie_toxic_gas.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_base_toxic;

function precache(classname, aitypescriptbundle) {
  if(utility::flag("init_zombie_base_toxic")) {
    return;
  }

  utility::flag_set("init_zombie_base_toxic");
  callback::add("on_" + aitypescriptbundle.subclass + "_spawned", &function_c96663b844d1bd03);
}

function private function_c96663b844d1bd03(params) {
  callback::add("on_zombie_ai_killed", &function_a601ed3e064ed992);
  self.forceannihilate = 1;
  val::set("zombie_base_toxic", "allow_dismember", 0);
}

function private function_a601ed3e064ed992(params) {
  if(val::get("disable_elemental_effect")) {
    self.forceannihilate = undefined;
    return;
  }

  var_46063ece3767f60b = self.origin;

  if(self.var_9cf9051d40e9cd4e) {
    if(self.owner) {
      var_b86fbe82414250d4 = self.var_d6894f01a36b4ff3;
    }
  }

  duration = 1;

  if(isDefined(self.var_23c20b259215c6fc)) {
    duration = self.var_23c20b259215c6fc;
  } else if(!isDefined(self.var_2f19a8c77bc6bb8d)) {
    duration = 4;
  }

  var_2a93af25b33d3147 = 1;

  if(isDefined(self.var_7a679e69584d580c)) {
    var_2a93af25b33d3147 = [[self.var_7a679e69584d580c]](var_46063ece3767f60b, 64, self.owner);
  }

  if(self._blackboard.var_431d45d5a00efc3d && self._blackboard.vortexmode == "blackhole") {
    var_2a93af25b33d3147 = 0;
  }

  if(var_2a93af25b33d3147) {
    thread namespace_c64d7b3dd0a8ccd6::function_406853fa76ebcedb(self.owner ?? self, var_46063ece3767f60b, (0, 0, 0), "from_zombie_base_toxic", duration, 64, 64, self.var_2f19a8c77bc6bb8d, undefined, undefined, var_b86fbe82414250d4);
  }

  players = function_d63fe6a4c08ba6f5(var_46063ece3767f60b, self.var_d6894f01a36b4ff3.explosionradius, 200);

  foreach(player in players) {
    if(!player_utility::playersareenemies(self, player)) {
      continue;
    }

    player namespace_9d8e359c3b1041e5::shellshocksharedfunc(self.var_d6894f01a36b4ff3.explosionshock, #"damage", 0.35);
    player dodamage(self.var_d6894f01a36b4ff3.explosiondamage * (self.var_fe048a2106d8ef00[#"hash_61dfeccf44ff46dc"] ?? 1), var_46063ece3767f60b, self, self, "MOD_EXPLOSIVE", undefined, "head");
  }

  enemies = self function_f017e352a29a57a1(var_46063ece3767f60b, self.var_d6894f01a36b4ff3.explosionradius);
  ai_damage = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(var_46063ece3767f60b));

  foreach(enemy in enemies) {
    if(isai(enemy) && !enemy zombie_utils::function_33a24849a0dfd13b() && !enemy.var_cb7d26c0b717bb94) {
      damage_multiplier = enemy.var_789cb6b6be71394b ?? 1;
      enemy dodamage(ai_damage * damage_multiplier, var_46063ece3767f60b, self, self, "MOD_EXPLOSIVE", undefined, "head", undefined, 1073741824);
    }
  }
}