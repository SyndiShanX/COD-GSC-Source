/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f2e58bbe8a0dbb3.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\utility;
#using scripts\mp\ent_manager;
#using scripts\mp\utility\player_utility;
#using scripts\mp\weapons;

#namespace namespace_e3c051efe258f10b;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"war_machine_upgrade", &init);
  weapons::registerusedcallback("sat_ks_warmachine", &function_7eb86a1ba9984a06);
}

function init() {
  utility::registersharedfunc(#"war_machine_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"war_machine_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"war_machine_upgrade"];

  foreach(rarity, var_337abaf6a67108d0 in var_7c34069d474e21b9) {
    if(!isstruct(var_337abaf6a67108d0) || !var_337abaf6a67108d0.var_47a752ac7203a359) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_47a752ac7203a359);
    var_2b1f270043cc62d2 = "war_machine_upgrade_fx_" + rarity;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"war_machine_upgrade"][rarity];

  if(var_337abaf6a67108d0.var_c342b52b1536500e) {
    self.var_356ac90b487f4b1e = {
      #fx_id: "war_machine_upgrade_fx_" + rarity, #state: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_490232d242b636f1, "Scriptable state must be defined for Fire Pool in War Machine Upgrade Skill"), #part: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_7de39c3ab96bf09, "Scriptable part must be defined for Fire Pool in War Machine Upgrade Skill"), #scriptable_name: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_ee46d65b7c807b67, "Scriptable name must be defined for Fire Pool in War Machine Upgrade Skill"), #weapon: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_d1e919b8d20a3f63, "Weapon must be defined for Fire Pool in War Machine Upgrade Skill"), #var_88e5812bbeba2168: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_594a09df674dec2, "Soldier damage must be defined for Fire Pool in War Machine Upgrade Skill"), #zombie_damage: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_7314d1d2dd9e05cc, "Zombie damage must be defined for Fire Pool in War Machine Upgrade Skill"), #var_34b8af4181402d04: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4c7b931e26f4ec76, "Tick duration must be defined for Fire Pool in War Machine Upgrade Skill"), #trigger_height: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_f5e6c1afe75922a, "Trigger height must be defined for Fire Pool in War Machine Upgrade Skill"), #var_1cb90bbb71f695ef: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4bea8eeab1dabe55, "Trigger duration must be defined for Fire Pool in War Machine Upgrade Skill"), #trigger_radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_33e407df3c09439b, "Trigger radius must be defined for Fire Pool in War Machine Upgrade Skill")
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_df1e3bbddb2e096");

  foreach(trigger in self.var_356ac90b487f4b1e.var_660b575dc31e5fd4) {
    function_e3e0d4008446f25(trigger);
  }

  self.var_356ac90b487f4b1e = undefined;
}

function private function_7eb86a1ba9984a06(grenade) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_df1e3bbddb2e096");

  if(!self.var_356ac90b487f4b1e) {
    return;
  }

  grenade waittill(#"explode", impact_position);
  duration = self.var_356ac90b487f4b1e.var_1cb90bbb71f695ef;
  radius = self.var_356ac90b487f4b1e.trigger_radius;
  height = self.var_356ac90b487f4b1e.trigger_height;
  trigger = function_9748b471e20e14d0(impact_position, duration, radius, height);

  if(!isDefined(self.var_356ac90b487f4b1e.var_660b575dc31e5fd4)) {
    self.var_356ac90b487f4b1e.var_660b575dc31e5fd4 = [];
  }

  self.var_356ac90b487f4b1e.var_660b575dc31e5fd4[self.var_356ac90b487f4b1e.var_660b575dc31e5fd4.size] = trigger;
  childthread function_17b073bd4a0fd1f2(trigger);
  wait duration;
  self.var_356ac90b487f4b1e.var_660b575dc31e5fd4 = arrayremove(self.var_356ac90b487f4b1e.var_660b575dc31e5fd4, trigger);
  function_e3e0d4008446f25(trigger);
}

function private function_9748b471e20e14d0(impact_position, duration, radius, height) {
  if(!impact_position) {
    return;
  }

  trigger_origin = function_b0c4bc1f31d2e63a(impact_position);
  trigger = spawn("trigger_radius", trigger_origin, 0, radius, height);
  trigger ent_manager::registerspawn(1, &function_e3e0d4008446f25);
  trigger.owner = self;
  trigger.impact_position = impact_position;
  trigger.var_674fbcacadd5ad13 = getaiarrayinradius(trigger_origin, radius);

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    utility::callsharedfunc(#"game", #"makeenterexittrigger", trigger, &function_a26e7e3a3696a517, &function_c6ad0c69c33adb13);
  }

  function_ac804fb5b6e7f79(trigger);

  function_23c99d2927e47aae(trigger, duration, radius, height);

  return trigger;
}

function private function_e3e0d4008446f25(trigger) {
  trigger.var_674fbcacadd5ad13 = [];
  function_a1dfaa1519a73293(trigger);

  if(trigger) {
    trigger delete();
  }
}

function private function_b0c4bc1f31d2e63a(impact_position) {
  trigger_origin = utility::drop_to_ground(impact_position);

  if(utility::ispointinwater(trigger_origin)) {
    var_d337d8bcdaf1b971 = getwaterheightatlocation(trigger_origin);
    trigger_origin = (trigger_origin[0], trigger_origin[1], var_d337d8bcdaf1b971);
  }

  return trigger_origin;
}

function private function_a26e7e3a3696a517(enemy, trigger) {
  if(!arraycontains(trigger.var_674fbcacadd5ad13, enemy)) {
    trigger.var_674fbcacadd5ad13[trigger.var_674fbcacadd5ad13.size] = enemy;
  }
}

function private function_c6ad0c69c33adb13(enemy, trigger) {
  if(arraycontains(trigger.var_674fbcacadd5ad13, enemy)) {
    trigger.var_674fbcacadd5ad13 = arrayremove(trigger.var_674fbcacadd5ad13, enemy);
  }
}

function private function_ac804fb5b6e7f79(trigger) {
  trigger.var_40b90d7c38b8d2a2 = utility::spawn_tag_origin(trigger.impact_position);
  trigger.effect_id = utility::getfx(self.var_356ac90b487f4b1e.fx_id);
  trigger.var_40b90d7c38b8d2a2 show();
  playFXOnTag(trigger.effect_id, trigger.var_40b90d7c38b8d2a2, "tag_origin");
  trigger.scriptable = spawnscriptable(self.var_356ac90b487f4b1e.scriptable_name, trigger.origin, (0, 0, 0));
  trigger.scriptable setscriptablepartstate(self.var_356ac90b487f4b1e.part, self.var_356ac90b487f4b1e.state, 0);
}

function private function_a1dfaa1519a73293(trigger) {
  if(trigger.var_40b90d7c38b8d2a2) {
    killfxontag(trigger.effect_id, trigger.var_40b90d7c38b8d2a2, "tag_origin");
    trigger.var_40b90d7c38b8d2a2 delete();
    trigger.var_40b90d7c38b8d2a2 = undefined;
    trigger.effect_id = undefined;
  }

  if(trigger.scriptable) {
    trigger.scriptable freescriptable();
    trigger.scriptable = undefined;
  }
}

function private function_17b073bd4a0fd1f2(trigger) {
  while(trigger) {
    waitframe();

    foreach(enemy in trigger.var_674fbcacadd5ad13) {
      if(!function_4e5e4ad857cce86f(enemy)) {
        continue;
      }

      function_6d275d5c576d3cec(enemy, trigger);
    }
  }
}

function private function_4e5e4ad857cce86f(enemy) {
  if(!isalive(enemy) || player_utility::isfriendly(enemy.team ?? enemy.agentteam, self)) {
    return false;
  }

  current_time = gettime();

  if(enemy.var_553ae45c1a5786fb && current_time - enemy.var_553ae45c1a5786fb < self.var_356ac90b487f4b1e.var_34b8af4181402d04 * 1000) {
    return false;
  }

  enemy.var_553ae45c1a5786fb = current_time;
  return true;
}

function private function_6d275d5c576d3cec(enemy, trigger) {
  if(enemy.type == "zombie") {
    enemy dodamage(self.var_356ac90b487f4b1e.zombie_damage, enemy.origin, self, self, "MOD_FIRE", self.var_356ac90b487f4b1e.weapon, "torso_upper");
    return;
  }

  if(enemy.type == "human") {
    function_615b80e36345a810(enemy, trigger, self.var_356ac90b487f4b1e.var_88e5812bbeba2168);
  }
}

function private function_615b80e36345a810(enemy, trigger, damage) {
  enemy.burningdirection = undefined;
  right = anglestoright(enemy.angles);
  var_41b92667211d327f = vectorNormalize(trigger.origin - enemy.origin);

  if(vectordot(right, var_41b92667211d327f) > 0) {
    enemy.burningdirection = "right";
  } else {
    enemy.burningdirection = "left";
  }

  duration = self.var_356ac90b487f4b1e.var_34b8af4181402d04;
  enemy effect_burn::burn(duration, damage, duration, self, undefined, undefined, self, "fire", undefined, undefined, undefined, 0);
}

function private function_23c99d2927e47aae(trigger, duration, radius, height) {
  draw_version = getdvarint(@ "hash_c9bcce956aee39ee", 0);

  if(draw_version) {
    cylinder(trigger.origin, trigger.origin + (0, 0, height), radius, (1, 0, 0), 0, int(duration / level.framedurationseconds));
  }
}

# /