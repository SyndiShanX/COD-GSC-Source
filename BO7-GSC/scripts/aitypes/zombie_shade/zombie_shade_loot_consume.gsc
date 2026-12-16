/**********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_shade\zombie_shade_loot_consume.gsc
**********************************************************************/

#using script_26f1657878523f4c;
#using script_3b78d23dad7ec5be;
#using script_686729055b66c6e4;
#using script_7eda1e5971471294;
#using script_7edf952f8921aa6b;
#using script_adbe798997b1991;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vortex;
#using scripts\common\weapon;

#namespace namespace_5b17cb78d88b124c;

function function_24302e29474904c1() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_killed", &function_235d5af87d482e9f);
  callback::get_template(self.animsetname) callback::add("on_turned", &function_9aa35441ce7c4080);
  callback::get_template(self.animsetname) callback::add("on_loot_consumed", &function_9c81001a758da650);
  level.var_2b9fc8aec2cf8250 = throttle::throttle_initialize("zombie_shade_escape_location_search");

  function_855dc8e62b0e8956();
}

function function_e8ae7dea0daf9bfd() {
  var_8a2ecc3f09ca59dd = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  assert(isDefined(var_8a2ecc3f09ca59dd));
  self.loot_consume = {};
  self.loot_consume.var_a0ae16ad53ad49e5 = [];
  self.loot_consume.var_84e9820581ef030c = 0;
  thread function_46ca7734faad1ea1();
  self.loot_consume.var_67f9e5a5f6aed92 = var_8a2ecc3f09ca59dd.var_6c7aa2c4ad6c039f;
  self.loot_consume.var_5e6aa2a6ac3be739 = var_8a2ecc3f09ca59dd.var_595b817d30a40eb0;
  self.loot_consume.var_30dd32054e1e83ff = var_8a2ecc3f09ca59dd.var_43dca5187c675079;
  self.loot_consume.escape_max_dist = var_8a2ecc3f09ca59dd.var_ddd485ada3e7cc96;
  self.loot_consume.escape_min_dist = var_8a2ecc3f09ca59dd.var_89307d12b223b1b0;
  self.loot_consume.var_3e7ef7e5f8c13963 = var_8a2ecc3f09ca59dd.var_bc861ac75005b13a;
  self.loot_consume.var_a301e88487b5ae27 = var_8a2ecc3f09ca59dd.var_8149624f9b0371df;
  self.loot_consume.var_6d76384db6d7dd6d = var_8a2ecc3f09ca59dd.var_84adcd85f04b82c8;
  self function_786bb6aa1b76c7ee("loot_consume_no_enemy_range", var_8a2ecc3f09ca59dd.var_8f7e419458108cd8);
  self function_786bb6aa1b76c7ee("escape_play_normal_despawn_percentage", getdvarfloat(@ "hash_d5cb7020fd1b069b", 100 - var_8a2ecc3f09ca59dd.var_18adb97e435b4b41) / 100);
  utility::ent_flag_set("loot_consume_init_data_completed");

  if(!level.var_5764917dcaa613ac.var_fae0a5578de75be6) {
    thread function_53eb747fa0c2f11e();
    thread function_ac088600a648f5ad();
  }

  thread function_b7030e165389ba05();
}

function function_2c1c775b372991b0(var_fae0a5578de75be6, category, rarity, subtype, scriptable) {
  if(!isDefined(level.var_5764917dcaa613ac)) {
    level.var_5764917dcaa613ac = {};
  }

  if(var_fae0a5578de75be6) {
    level.var_5764917dcaa613ac.var_fae0a5578de75be6 = 1;
    var_d3bf5c32e7a64eb1 = getaispeciesarray(undefined, "zombie");

    foreach(zombie in var_d3bf5c32e7a64eb1) {
      if(isalive(zombie) || zombie.subclass == "zombie_shade") {
        zombie notify(#"hash_adf928d9c1f2ebce");
      }
    }
  }

  level.var_5764917dcaa613ac.category = category;
  level.var_5764917dcaa613ac.rarity = rarity;
  level.var_5764917dcaa613ac.subtype = subtype;
  level.var_5764917dcaa613ac.scriptable = scriptable;
}

function function_b818e48f9610532c() {
  if(level.var_5764917dcaa613ac.var_fae0a5578de75be6) {
    var_d3bf5c32e7a64eb1 = getaispeciesarray(undefined, "zombie");

    foreach(zombie in var_d3bf5c32e7a64eb1) {
      if(isalive(zombie) || zombie.subclass == "zombie_shade") {
        zombie thread function_53eb747fa0c2f11e();
        zombie thread function_ac088600a648f5ad();
      }
    }
  }

  if(isDefined(level.var_5764917dcaa613ac)) {
    level.var_5764917dcaa613ac = undefined;
  }
}

function function_358b866c88d3f426(loot, var_1e7d2d3c34458a95) {
  assert(self.subclass == "<dev string:x24>", "<dev string:x31>");

  if(loot.var_7a65426f252841e7 || function_2ac060959800f785(loot)) {
    return false;
  }

  var_f9cd13c48a97cc0a = function_c59ed25bf6a98518(loot);

  if(!isDefined(var_f9cd13c48a97cc0a)) {
    return false;
  }

  if(level.var_5764917dcaa613ac.var_fae0a5578de75be6 || self.loot_consume.var_5764917dcaa613ac.var_fae0a5578de75be6) {
    thread function_53eb747fa0c2f11e();
    thread function_ac088600a648f5ad();
  }

  self.loot_consume.var_94df0fe139aea5ad = loot;

  if(isDefined(loot.var_6828becb300b1c44)) {
    var_57fdcc855c1a3725 = {
      #type: loot.var_6828becb300b1c44.baseweapon, #rarity: var_1e7d2d3c34458a95 ?? loot.var_6828becb300b1c44.rarity ?? 0
    };

    if(isDefined(loot.weaponobj) && weapon::iswonderweapon(loot.weaponobj)) {
      var_57fdcc855c1a3725.subtype = "ww";
    }

    function_c4d8da13da22efe8(var_57fdcc855c1a3725);
  } else if(isDefined(loot.type) && issubstr(loot.type, "zmloot") && (issubstr(loot.type, "killstreak") || issubstr(loot.type, "perk") || issubstr(loot.type, "armor_vest") || issubstr(loot.type, "aether_crystal") || issubstr(loot.type, "aether_tool") || issubstr(loot.type, "ammomod"))) {
    var_ff795eb997a723eb = level.var_3e82f98749e6c569[loot.type];

    if(!isDefined(var_ff795eb997a723eb)) {
      var_ff795eb997a723eb = {
        #rarity: loot function_b9bdf5251bfb2802(loot.type)
      };
      function_c4d8da13da22efe8(var_ff795eb997a723eb);
      level.var_3e82f98749e6c569[loot.type] = var_ff795eb997a723eb;
    }

    var_57fdcc855c1a3725 = {
      #var_2c02b0437b7bde24: var_ff795eb997a723eb.var_2c02b0437b7bde24, #var_871fa550cd6d4ba7: var_ff795eb997a723eb.var_871fa550cd6d4ba7, #rarity: var_1e7d2d3c34458a95 ?? var_ff795eb997a723eb.rarity
    };
  } else {
    var_ff795eb997a723eb = level.var_3e82f98749e6c569[loot.type];

    if(!isDefined(var_ff795eb997a723eb)) {
      var_ab8b76eb86f35705 = level utility::callsharedfunc(#"game", #"hash_4aa5275ed9e408f4", loot.type);

      if(isDefined(var_ab8b76eb86f35705)) {
        var_ff795eb997a723eb = {
          #subtype: var_ab8b76eb86f35705.subtype, #rarity: var_1e7d2d3c34458a95 ?? var_ab8b76eb86f35705.rarity ?? 0
        };
        function_c4d8da13da22efe8(var_ff795eb997a723eb);
        var_57fdcc855c1a3725 = {
          #var_2c02b0437b7bde24: var_ff795eb997a723eb.var_2c02b0437b7bde24, #var_871fa550cd6d4ba7: var_ff795eb997a723eb.var_871fa550cd6d4ba7, #subtype: var_ff795eb997a723eb.subtype, #rarity: var_ff795eb997a723eb.rarity
        };
      }
    }
  }

  if(!isDefined(var_57fdcc855c1a3725)) {
    var_57fdcc855c1a3725 = {
      #subtype: "ww", #rarity: -1
    };
    function_c4d8da13da22efe8(var_57fdcc855c1a3725);
  }

  var_57fdcc855c1a3725.loot = loot;
  var_57fdcc855c1a3725.score = max(var_57fdcc855c1a3725.var_871fa550cd6d4ba7, 0.01) / max(var_57fdcc855c1a3725.var_2c02b0437b7bde24, 1);

  var_1056b101d8460b51 = isDefined(loot.owningplayer) ? "<dev string:x9d>" + loot.owningplayer getentitynumber() : "<dev string:xa0>";
  var_57fdcc855c1a3725.name = "<dev string:xa1>" + var_57fdcc855c1a3725.loot.index + (loot.var_7a65426f252841e7 ? "<dev string:xa5>" + var_1056b101d8460b51 + "<dev string:xae>" : "<dev string:xa0>") + "<dev string:xb0>" + (isDefined(loot.var_6828becb300b1c44) ? loot.var_6828becb300b1c44.baseweapon : loot.type);

  var_57fdcc855c1a3725.var_f9cd13c48a97cc0a = var_f9cd13c48a97cc0a;
  self.loot_consume.var_a0ae16ad53ad49e5 = [var_57fdcc855c1a3725];
  self function_786bb6aa1b76c7ee("has_loot_nearby", 1);
  self function_786bb6aa1b76c7ee("force_consume_loot", 1);
  return true;
}

function function_20b7d83929d84799(var_fae0a5578de75be6, category, rarity, subtype, scriptable) {
  if(!isDefined(self.loot_consume.var_5764917dcaa613ac)) {
    self.loot_consume.var_5764917dcaa613ac = {};
  }

  if(var_fae0a5578de75be6) {
    self.loot_consume.var_5764917dcaa613ac.var_fae0a5578de75be6 = 1;
    self notify(#"hash_adf928d9c1f2ebce");
  }

  self.loot_consume.var_5764917dcaa613ac.category = category;
  self.loot_consume.var_5764917dcaa613ac.rarity = rarity;
  self.loot_consume.var_5764917dcaa613ac.subtype = subtype;
  self.loot_consume.var_5764917dcaa613ac.scriptable = scriptable;
}

function function_7b93a5cdf96e7c8d() {
  if(self.loot_consume.var_5764917dcaa613ac.var_fae0a5578de75be6) {
    thread function_53eb747fa0c2f11e();
    thread function_ac088600a648f5ad();
  }

  if(isDefined(self.loot_consume.var_5764917dcaa613ac)) {
    self.loot_consume.var_5764917dcaa613ac = undefined;
  }
}

function function_de895e683bac6f5e(var_84e9820581ef030c) {
  thread function_1c90e4b1fdbad9e1("loot_consume_max_fullness", var_84e9820581ef030c);
}

function function_78a1195600802b3e(distance) {
  assert(distance >= self.loot_consume.escape_min_dist);
  thread function_1c90e4b1fdbad9e1("escape_max_dist", distance);
}

function function_e0048c23359f51bc(distance) {
  assert(distance <= self.loot_consume.escape_max_dist);
  thread function_1c90e4b1fdbad9e1("escape_min_dist", distance);
}

function function_d692deb96562af1d(percentage) {
  thread function_1c90e4b1fdbad9e1("play_special_despawn_percentage", percentage);
}

function function_4dfb06dcc4d8d032() {
  var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;

  if(isDefined(var_154b4687e6fe3308) && var_154b4687e6fe3308.var_ee6ebfea66bb219e == self) {
    var_154b4687e6fe3308.var_ee6ebfea66bb219e = undefined;
  }

  function_b28479ffb94894e4(0);

  if(isDefined(self.loot_consume.var_13c956c6e1021248)) {
    self.loot_consume.var_13c956c6e1021248 = undefined;
  }

  self notify(#"loot_target_cleared");
}

function function_b28479ffb94894e4(var_56b7251bafa5b3c6) {
  self._blackboard.var_9c38e049b407d5eb = var_56b7251bafa5b3c6;

  if(var_56b7251bafa5b3c6) {
    val::set("loot_consume_target", "disallow_zombie_spreader", 1);
    self function_b1fcfc3cc2092665(1);
    return;
  }

  val::reset("loot_consume_target", "disallow_zombie_spreader");
  self function_b1fcfc3cc2092665(0);
}

function function_6fcd6de63ff02786(var_a893d970dfe07798, var_c73bd95a555a454b, var_a58e45dc2a8c3687) {
  if(!isDefined(self.loot_consume.var_5764917dcaa613ac)) {
    self.loot_consume.var_5764917dcaa613ac = {};
  }

  if(!isDefined(self.loot_consume.var_5764917dcaa613ac.exclusion_zones)) {
    self.loot_consume.var_5764917dcaa613ac.exclusion_zones = [];
  }

  var_e6177610da53a853 = spawnStruct();
  var_e6177610da53a853.var_d2f480b6c6539bfd = var_a893d970dfe07798;
  var_e6177610da53a853.var_da91fa3650cbb789 = var_c73bd95a555a454b;
  var_e6177610da53a853.var_6bce6f2be625ed85 = var_a58e45dc2a8c3687;
  self.loot_consume.var_5764917dcaa613ac.exclusion_zones[self.loot_consume.var_5764917dcaa613ac.exclusion_zones.size] = var_e6177610da53a853;
}

function function_1da40d3c211112b9(loot) {
  if(isDefined(self.loot_consume.var_5764917dcaa613ac.exclusion_zones)) {
    foreach(var_cbfe928c725efaec in self.loot_consume.var_5764917dcaa613ac.exclusion_zones) {
      if(distance2dsquared(var_cbfe928c725efaec.var_da91fa3650cbb789, loot.origin) <= squared(var_cbfe928c725efaec.var_6bce6f2be625ed85)) {
        return true;
      }
    }
  }

  return false;
}

function function_9c9941b36dcb13e0(var_a893d970dfe07798) {
  assert(isDefined(self.loot_consume.var_5764917dcaa613ac.exclusion_zones));

  foreach(var_c251179274e544f5 in self.loot_consume.var_5764917dcaa613ac.exclusion_zones) {
    if(var_c251179274e544f5.var_d2f480b6c6539bfd == var_a893d970dfe07798) {
      self.loot_consume.var_5764917dcaa613ac.exclusion_zones = arrayremove(self.loot_consume.var_5764917dcaa613ac.exclusion_zones, var_c251179274e544f5);
      return;
    }
  }
}

function function_34e65b2d2c9dea18() {
  if(isDefined(self.loot_consume.var_5764917dcaa613ac.exclusion_zones)) {
    self.loot_consume.var_5764917dcaa613ac.exclusion_zones = undefined;
  }
}

function function_1365927dc6b61e82() {
  level.var_9f30d0b5ac49cedf = 1;
}

function private function_1c90e4b1fdbad9e1(key, value) {
  self endon(#"death");
  utility::ent_flag_wait("loot_consume_init_data_completed");

  switch (key) {
    case #"hash_c3bf97424267f1b6":
      self.loot_consume.var_3e7ef7e5f8c13963 = int(value);
      break;
    case #"hash_6188a1e5390fa754":
      self.loot_consume.escape_max_dist = value;
      break;
    case #"hash_43dadd5bcbc8810a":
      self.loot_consume.escape_min_dist = value;
      break;
    case #"hash_978efb76f9c5e303":
      self function_786bb6aa1b76c7ee("escape_play_normal_despawn_percentage", (100 - value) / 100);
      break;
  }
}

function private function_46ca7734faad1ea1() {
  self endon(#"death");

  while(!isDefined(self.loot_consume.anchor)) {
    var_6b53816b26b5fab4 = utility::spawn_model("tag_origin");
    waitframe();
    self.loot_consume.anchor = var_6b53816b26b5fab4;
  }
}

function private function_c4d8da13da22efe8(var_1bd27139e1809ac0) {
  if(!isDefined(self.loot_consume.var_6d76384db6d7dd6d)) {
    return;
  }

  var_ddd7d346bd5edae3 = undefined;
  var_acb7d4adac4a51e6 = 0;

  foreach(var_7fb010872f9d41ac in self.loot_consume.var_6d76384db6d7dd6d) {
    var_1c27de011b1b87f7 = 0;

    if(isDefined(var_7fb010872f9d41ac.lootrarity) && var_7fb010872f9d41ac.lootrarity != var_1bd27139e1809ac0.rarity || isDefined(var_7fb010872f9d41ac.var_5fb9765c041089ca) && var_7fb010872f9d41ac.var_5fb9765c041089ca != var_1bd27139e1809ac0.subtype) {
      continue;
    }

    if(var_7fb010872f9d41ac.lootrarity == var_1bd27139e1809ac0.rarity) {
      var_1c27de011b1b87f7 |= 1;
    }

    if(var_7fb010872f9d41ac.var_5fb9765c041089ca == var_1bd27139e1809ac0.subtype) {
      var_1c27de011b1b87f7 |= 2;
    }

    if(!isDefined(var_ddd7d346bd5edae3) || var_1c27de011b1b87f7 > var_acb7d4adac4a51e6) {
      var_ddd7d346bd5edae3 = var_7fb010872f9d41ac;
      var_acb7d4adac4a51e6 = var_1c27de011b1b87f7;
    }
  }

  if(isDefined(var_ddd7d346bd5edae3)) {
    var_1bd27139e1809ac0.var_871fa550cd6d4ba7 = var_ddd7d346bd5edae3.consumefullness;
    var_1bd27139e1809ac0.var_2c02b0437b7bde24 = var_ddd7d346bd5edae3.consumetime ?? 0;
    return;
  }

  logstring("Loot consume tried to consume: " + var_1bd27139e1809ac0.type + " and failed to do so.");
}

function private function_235d5af87d482e9f(params) {
  function_4dfb06dcc4d8d032();

  if(isDefined(self.loot_consume.anchor)) {
    self.loot_consume.anchor utility::delaycallendon(1, "death", &delete);
  }

  if(!self.var_a13bed1ac47e1b2c) {
    function_70c0f08710222ed();
  }
}

function private function_9aa35441ce7c4080(params) {
  function_4dfb06dcc4d8d032();
  self notify(#"hash_b4431cab512ad1e1");
  self.loot_consume.var_8a3636a21636e0b1 = undefined;

  self.loot_consume.var_2545d670b2d6a3e6 = undefined;
  self.loot_consume.var_aab10e7191123fe5 = undefined;

  self function_f2df0257c63f229("escape_after_consumption");
  function_20b7d83929d84799(1);
}

function private function_9c81001a758da650(params) {
  if(self._blackboard.var_ea5eb773cb969ee1) {
    return;
  }

  if(self.loot_consume.var_84e9820581ef030c >= 1 && self.loot_consume.var_84e9820581ef030c <= 19) {
    if(val::get("allow_change_zombie_eye_glow")) {
      utility::function_32b24db3127bff40("base", "fullness_stage_one");
    }

    utility::function_32b24db3127bff40("loot_consume_stage", "stage_one");
  } else if(self.loot_consume.var_84e9820581ef030c >= 20 && self.loot_consume.var_84e9820581ef030c <= 39) {
    if(val::get("allow_change_zombie_eye_glow")) {
      utility::function_32b24db3127bff40("base", "fullness_stage_two");
    }

    utility::function_32b24db3127bff40("loot_consume_stage", "stage_two");
  } else if(self.loot_consume.var_84e9820581ef030c >= 40) {
    if(val::get("allow_change_zombie_eye_glow")) {
      utility::function_32b24db3127bff40("base", "fullness_stage_three");
    }

    utility::function_32b24db3127bff40("loot_consume_stage", "stage_three");
  }

  if(self.loot_consume.var_84e9820581ef030c >= self.loot_consume.var_3e7ef7e5f8c13963 && !utility::ent_flag_exist("loot_consume_max_fullness_reached")) {
    utility::ent_flag_set("loot_consume_max_fullness_reached");
  }

  if(isDefined(self.loot_consume.var_94df0fe139aea5ad) && utility::ent_flag("force_loot_consume_on_favorite_loot_start")) {
    utility::ent_flag_clear("force_loot_consume_on_favorite_loot_start", 1);
    utility::ent_flag_set("force_loot_consume_on_favorite_loot_complete");
    self.loot_consume.var_94df0fe139aea5ad = undefined;

    if(level.var_5764917dcaa613ac.var_fae0a5578de75be6 || self.loot_consume.var_5764917dcaa613ac.var_fae0a5578de75be6) {
      self notify(#"hash_adf928d9c1f2ebce");
    }
  }

  if(self.loot_consume.var_84e9820581ef030c > 0 && !self.loot_consume.var_8a3636a21636e0b1 && !level.var_9f30d0b5ac49cedf) {
    self.loot_consume.var_8a3636a21636e0b1 = 1;
    thread function_6c84e72e9f1134();
  }
}

function private function_6c84e72e9f1134() {
  self endon(#"death");
  self endon(#"hash_b4431cab512ad1e1");

  self.loot_consume.var_2545d670b2d6a3e6 = gettime();

  if(self.loot_consume.var_30dd32054e1e83ff > 0) {
    if(!utility::ent_flag_exist("loot_consume_max_fullness_reached")) {
      var_cab618be4c8db326 = utility::waittill_any_timeout(self.loot_consume.var_30dd32054e1e83ff, "loot_consume_max_fullness_reached");
    }

    if(var_cab618be4c8db326 == "timeout" && utility::ent_flag("going_to_or_loot_consuming_currently")) {
      var_7fde7f67a087bda0 = 15;
      utility::ent_flag_waitopen_or_timeout("going_to_or_loot_consuming_currently", var_7fde7f67a087bda0);
    }
  }

  var_aab10e7191123fe5 = function_4f1e22375b257c12();

  if(isDefined(var_aab10e7191123fe5)) {
    self.loot_consume.var_aab10e7191123fe5 = var_aab10e7191123fe5;

    self function_786bb6aa1b76c7ee("escape_after_consumption", 1);

    while(true) {
      self setbtgoalpos(0, var_aab10e7191123fe5);

      if(distancesquared(self.origin, var_aab10e7191123fe5) <= 4096) {
        break;
      }

      wait 0.2;
    }

    thread function_bc466cf6b6a6101f();
  }
}

function private function_bc466cf6b6a6101f() {
  self endon(#"death");
  zombie_utils::function_46ea1b3f9d0c30e9();
  self.var_9a93aafdc3867e2b = asm::function_27be172b46a89235();

  if(!callback::exists("on_zombie_ai_damaged", &function_22ee4065bb94c490)) {
    callback::add("on_zombie_ai_damaged", &function_22ee4065bb94c490);
    val::set("loot_consume_escaping", "disallow_knockdown", 1);
  }

  thread function_b8857bf3f7b22b77();
  thread function_99de151c59c8d8fc();
  thread function_c6259025bb7f9e1b();
  thread function_1fa418fe9e34ab73();
}

function private function_22ee4065bb94c490(params) {
  if(!isDefined(self.var_451d1e2f8d74587f)) {
    self.var_451d1e2f8d74587f = spawnStruct();
  }

  self.var_451d1e2f8d74587f.attacker = params.eattacker;
  self.var_451d1e2f8d74587f.inflictor = params.einflictor;
  self.var_451d1e2f8d74587f.meansofdeath = params.smeansofdeath;
  self.var_451d1e2f8d74587f.objweapon = params.objweapon;

  if(!self.var_644aab63d61b8a84) {
    self.var_644aab63d61b8a84 = 1;
    thread function_e84eff9e0cc8f1c3();
  }
}

function private function_e84eff9e0cc8f1c3() {
  self endon(#"death");
  self.var_9a93aafdc3867e2b = asm::function_27be172b46a89235();

  while(true) {
    if(self.var_9a93aafdc3867e2b != asm::function_27be172b46a89235() && !val::get("damageshield")) {
      self kill(self.origin, self.var_451d1e2f8d74587f.attacker, self.var_451d1e2f8d74587f.inflictor, self.var_451d1e2f8d74587f.meansofdeath, self.var_451d1e2f8d74587f.objweapon);
    }

    waitframe();
  }
}

function private function_b8857bf3f7b22b77() {
  self endon(#"death");
  self endon(#"hash_3c02553158e385bb");
  self waittill(#"hash_85036860d63586a9");
  utility::function_32b24db3127bff40("base", "base_off");
  utility::function_32b24db3127bff40("loot_consume_stage", "off");
  utility::function_32b24db3127bff40("eyes", "off");
  utility::function_32b24db3127bff40("fog", "off");
  thread function_c07965d9fcab150f();
  var_ebf2aa633b366069 = 40;

  if(asm::asm_getcurrentstatename(self.asmname) == "despawn") {
    var_4337f12e6a292e07 = rotatepointaroundvector(anglestoup(self.angles), anglesToForward(self.angles) * var_ebf2aa633b366069, 18);
    var_f46e20b04ee6d50c = self getcentroid();
    var_270f1deef15e8c18 = var_f46e20b04ee6d50c + var_4337f12e6a292e07;
  } else if(asm::asm_getcurrentstatename(self.asmname) == "special_despawn") {
    var_4337f12e6a292e07 = rotatepointaroundvector(anglestoup(self.angles), anglesToForward(self.angles) * var_ebf2aa633b366069, -8);
    var_f46e20b04ee6d50c = self getcentroid();
    var_270f1deef15e8c18 = var_f46e20b04ee6d50c + var_4337f12e6a292e07;
  }

  params = spawnStruct();
  var_68439d8c844908ed = utility::drop_to_ground(var_270f1deef15e8c18, 80, -1000, undefined, undefined, self, 1);

  if(isDefined(var_68439d8c844908ed)) {
    params.var_9256287a72daa85b = var_68439d8c844908ed[0];
    callback::callback("escape_portal_spawned", params);
    var_5e68816568b9748c = self.origin - var_68439d8c844908ed[0];
    var_fb33adcf22faeb49 = vectorcross(var_5e68816568b9748c, var_68439d8c844908ed[1]);
    var_1eaa07530011f6dc = axistoangles(var_5e68816568b9748c, var_fb33adcf22faeb49, var_68439d8c844908ed[1]);
    var_1bb9e8d8e3bf94fa = spawnscriptable("scriptable_zombie_shade_escape_portal", var_68439d8c844908ed[0], var_1eaa07530011f6dc);

    if(isDefined(var_1bb9e8d8e3bf94fa)) {
      var_1bb9e8d8e3bf94fa thread function_d7c118ba50f5f329();
    }

    return;
  }

  params.var_9256287a72daa85b = var_270f1deef15e8c18;
  callback::callback("escape_portal_spawned", params);
}

function private function_d7c118ba50f5f329() {
  var_3e0cacf0dcb2e24e = 5;
  self setscriptablepartstate("portal", "portal");
  wait var_3e0cacf0dcb2e24e;
  self setscriptablepartstate("portal", "off");
  self freescriptable();
}

function private function_c07965d9fcab150f() {
  self endon(#"death");
  self endon(#"hash_3c02553158e385bb");
  self waittill(#"hash_192e6b511d3bd43b");
  val::set_array("loot_consume_escaping", ["show_healthbar", "disallow_stun"], 0);
  statename = self asmgetcurrentstate(self.asmname);

  if(statename == "despawn") {
    utility::function_32b24db3127bff40("loot_consume_escape_dissolve", "normal_despawn_dissolve");
  } else {
    utility::function_32b24db3127bff40("loot_consume_escape_dissolve", "special_despawn_dissolve");
    utility::function_32b24db3127bff40("loot_consume_escape_special", "off");
  }

  self.var_a13bed1ac47e1b2c = 1;
}

function private function_99de151c59c8d8fc() {
  self endon(#"death");
  self endon(#"hash_3c02553158e385bb");
  self waittill(#"hash_e3ac44bb2ca643e2");
  utility::function_32b24db3127bff40("loot_consume_escape_special", "cymbals");
}

function private function_c6259025bb7f9e1b() {
  self endon(#"death");
  self endon(#"hash_192e6b511d3bd43b");

  while(true) {
    if(zombie_stun::is_stunned()) {
      self notify(#"hash_3c02553158e385bb");

      while(true) {
        if(!zombie_stun::is_stunned()) {
          self._blackboard.var_903cd88c07cfc16b = 0;
          thread function_bc466cf6b6a6101f();
          return;
        }

        waitframe();
      }

      break;
    }

    waitframe();
  }
}

function private function_1fa418fe9e34ab73() {
  self endon(#"death");
  self endon(#"hash_3c02553158e385bb");
  self waittill(#"despawn_complete");

  if(val::get("damageshield")) {
    val::set("loot_consume_despawn", "damageshield_allow_delete", 1);
  }

  asm::asm_fireevent(self.asmname, "despawn_complete");
}

function private function_70c0f08710222ed() {
  var_a301e88487b5ae27 = self.loot_consume.var_a301e88487b5ae27;

  if(var_a301e88487b5ae27.size > 0) {
    var_569d77b7b3eaf146 = 80;
    var_c907ff9af97d0daf = 1;
    var_5dff249792fe9564 = 0.1;
    var_2b30de004cb0239e = undefined;
    var_b02043b48bed3a3f = getaiarrayinradius(self.origin, self.loot_consume.var_67f9e5a5f6aed92, self.team);

    foreach(nearbyai in var_b02043b48bed3a3f) {
      var_bd44167bd5c1fcc4 = nearbyai.loot_consume.var_84e9820581ef030c < nearbyai.loot_consume.var_3e7ef7e5f8c13963;

      if(var_bd44167bd5c1fcc4) {
        var_2424a18151d3c35 = "shade_dropped_rewards_exclusion_zone_" + self getentitynumber();
        nearbyai function_6fcd6de63ff02786(var_2424a18151d3c35, self.origin, var_569d77b7b3eaf146);
        nearbyai thread function_2dd60ff8d16a777f(var_2424a18151d3c35);
      }
    }

    for(i = var_a301e88487b5ae27.size - 1; i >= 0; i--) {
      if(var_a301e88487b5ae27[i].fullnessthreshold >= var_2b30de004cb0239e) {
        assert("<dev string:xb3>" + (self.var_d6894f01a36b4ff3.var_394d3c5e6fa40c50 ?? "<dev string:xa0>"));
        break;
      }

      if(self.loot_consume.var_84e9820581ef030c >= var_a301e88487b5ae27[i].fullnessthreshold) {
        if(var_a301e88487b5ae27[i].itemdropcount > 0 && isDefined(var_a301e88487b5ae27[i].itemdroplist)) {
          spawn_options = level utility::callsharedfunc(#"game", #"initspawnoptions_spawnfromposition", self.origin, self.angles);
          spawn_options.var_50e31f8c119ef961 = 1;
          level utility::callsharedfunc(#"game", #"hash_a7fdfd9b3e54da61", var_5dff249792fe9564, var_a301e88487b5ae27[i].itemdropcount, var_a301e88487b5ae27[i].itemdroplist, spawn_options);
          var_cb0f5ba4eca08886 = var_a301e88487b5ae27[i].itemdropcount * var_5dff249792fe9564 + var_c907ff9af97d0daf;
          level thread function_bd77b332286bf19d();
          level thread function_f124664d395ad0b1(var_cb0f5ba4eca08886);
        }

        return;
      }

      var_2b30de004cb0239e = var_a301e88487b5ae27[i].fullnessthreshold;
    }
  }
}

function private function_2dd60ff8d16a777f(var_2424a18151d3c35) {
  self endon(#"death");
  level utility::waittill_any("shade_loot_consume_delayed_drop_rewards_complete", "shade_loot_consume_delayed_drop_rewards_timeout");
  function_9c9941b36dcb13e0(var_2424a18151d3c35);
}

function private function_bd77b332286bf19d() {
  level endon(#"shade_loot_consume_delayed_drop_rewards_timeout");
  level waittill(#"hash_19c9a695e7ebc5cc", var_7b7356588f3234fa);

  foreach(spawneditem in var_7b7356588f3234fa) {
    spawneditem.var_2de515a319394610 = 1;
  }

  level notify(#"shade_loot_consume_delayed_drop_rewards_complete");
}

function private function_f124664d395ad0b1(var_cb0f5ba4eca08886) {
  level endon(#"shade_loot_consume_delayed_drop_rewards_complete");
  wait var_cb0f5ba4eca08886;
  level notify(#"shade_loot_consume_delayed_drop_rewards_timeout");
}

function private function_4f1e22375b257c12() {
  while(true) {
    var_514d293fc821c6c3 = ai::function_7bcb54b16c07d1ec(8, self.origin, 0, self.loot_consume.escape_max_dist, self.loot_consume.escape_min_dist);

    if(var_514d293fc821c6c3.size > 0) {
      var_aad49e55bd69142 = [];

      if(isDefined(self.enemy)) {
        var_9cfbb7d5bdd989ac = self.enemy;
      }

      var_ab18efceb89e3f58 = isDefined(var_9cfbb7d5bdd989ac) ? var_9cfbb7d5bdd989ac.origin : self.origin;

      foreach(location in var_514d293fc821c6c3) {
        var_aad49e55bd69142[var_aad49e55bd69142.size] = location - var_ab18efceb89e3f58;
      }

      var_aad49e55bd69142 = arraysort(var_aad49e55bd69142, undefined, undefined, isDefined(var_9cfbb7d5bdd989ac));

      for(i = 0; i < var_aad49e55bd69142.size; i++) {
        throttle::throttle_wait_in_queue(level.var_2b9fc8aec2cf8250, self);
        var_aab10e7191123fe5 = var_ab18efceb89e3f58 + var_aad49e55bd69142[i];
        reachable_point = self getclosestreachablepointonnavmesh(var_aab10e7191123fe5, 0);

        if(isDefined(reachable_point) && distancesquared(reachable_point, var_aab10e7191123fe5) <= 256) {
          reachable_point = utility::drop_to_ground(reachable_point, 80, -1000, undefined, undefined);
          var_693d7a1b7f64ced3 = 80;
          trace = physics_getclosestpointtocharacter(reachable_point, self, 0, self.angles, var_693d7a1b7f64ced3, trace::create_default_contents(1), self, "physicsquery_all");
          var_940f5290250cc042 = 1;

          foreach(trace_result in trace) {
            if(trace_result["distance"] > 0) {
              var_940f5290250cc042 = 0;
              break;
            }
          }

          if(var_940f5290250cc042) {
            return reachable_point;
          }
        }
      }

      continue;
    }

    waitframe();
  }
}

function private function_a3dc88f4dc60e1f8() {
  self notify("e869b723db1c20c5");
  self endon("e869b723db1c20c5");
  self endon(#"death");
  self endon(#"loot_target_cleared");
  self.loot_consume.var_13c956c6e1021248.loot waittill(#"death");
  thread function_4dfb06dcc4d8d032();
}

function private function_432d4a73bf9e15f5() {
  self endon(#"death");
  self endon(#"loot_target_cleared");
  self endon(#"consume_loot_end");
  self endon(#"hash_b53801316c4fc40b");
  var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;

  while(isDefined(var_154b4687e6fe3308)) {
    if(isDefined(var_154b4687e6fe3308.linkedparent)) {
      function_a4cd379454f69dee();
      waitframe();
      continue;
    }

    wait 0.5;
  }
}

function private function_205c12d88f5303a3(var_13c956c6e1021248) {
  assert(!isDefined(self.loot_consume.var_13c956c6e1021248));
  var_13c956c6e1021248.loot.var_ee6ebfea66bb219e = self;
  self.loot_consume.var_13c956c6e1021248 = var_13c956c6e1021248;
  self._blackboard.var_caf0150a850955bd = var_13c956c6e1021248.loot.origin;
  function_b28479ffb94894e4(1);
  thread function_a3dc88f4dc60e1f8();
}

function private function_a4cd379454f69dee() {
  var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;

  if(isDefined(var_154b4687e6fe3308) && var_154b4687e6fe3308.var_ee6ebfea66bb219e == self) {
    var_f9cd13c48a97cc0a = function_c59ed25bf6a98518(var_154b4687e6fe3308);

    if(isDefined(var_f9cd13c48a97cc0a)) {
      self.loot_consume.var_13c956c6e1021248.var_f9cd13c48a97cc0a = var_f9cd13c48a97cc0a;
      self._blackboard.var_caf0150a850955bd = var_154b4687e6fe3308.origin;
      return;
    }
  }

  function_4dfb06dcc4d8d032();
}

function private function_c59ed25bf6a98518(loot) {
  if(!loot || !loot.origin) {
    return;
  }

  reachable_point = function_9ad7279ee518d022(loot.origin, self);

  if(!reachable_point) {
    return;
  }

  nearbyvehicles = getentitiesinradiusfrompartitiongrid(self.origin, self.loot_consume.var_67f9e5a5f6aed92, createentitytypemask(["etype_vehicle"]), undefined);

  if(nearbyvehicles.size > 0) {
    var_3623011ce61832ba = 0.95;
    var_2454d7823a11e912 = 1.5;

    foreach(var_800e76f6cece8ceb in nearbyvehicles) {
      if(var_800e76f6cece8ceb && var_800e76f6cece8ceb.origin && var_800e76f6cece8ceb.angles) {
        var_6c6164b85d880bbb = var_800e76f6cece8ceb getboundshalfsize();
        var_3e9a4c4de7d2cc40 = var_6c6164b85d880bbb[0] * var_3623011ce61832ba;
        var_3e9a4d4de7d2ce73 = var_6c6164b85d880bbb[1] * var_2454d7823a11e912;
        var_3e9a4e4de7d2d0a6 = var_6c6164b85d880bbb[2] * var_2454d7823a11e912;
        var_7f05799d472f4845 = (var_3e9a4c4de7d2cc40, var_3e9a4d4de7d2ce73, var_3e9a4e4de7d2d0a6);
        var_819f9e1c4127d91e = function_98ac53340703457d(self.origin, reachable_point, var_800e76f6cece8ceb.origin, var_800e76f6cece8ceb.angles, var_800e76f6cece8ceb getboundsmidpoint(), var_7f05799d472f4845);

        if(var_819f9e1c4127d91e) {
          return;
        }
      }
    }
  }

  if(distance2dsquared(loot.origin, reachable_point) <= 256 && abs(loot.origin[2] - reachable_point[2]) <= 30) {
    return reachable_point;
  }
}

function private function_2ac060959800f785(var_64d941a5d5259302) {
  if(isDefined(self.loot_consume) && isDefined(self.loot_consume.var_5e6aa2a6ac3be739)) {
    var_f1641f1c1c6a998c = getlootscriptablearrayinradius(undefined, undefined, var_64d941a5d5259302.origin, self.loot_consume.var_5e6aa2a6ac3be739);

    foreach(loot in var_f1641f1c1c6a998c) {
      if(loot != var_64d941a5d5259302 && loot.var_ee6ebfea66bb219e) {
        return true;
      }
    }

    var_aa99aa4e004e6a0a = getentitylessscriptablearray(undefined, undefined, var_64d941a5d5259302.origin, self.loot_consume.var_5e6aa2a6ac3be739);

    foreach(var_ee04b530faeaf1c2 in var_aa99aa4e004e6a0a) {
      if(var_ee04b530faeaf1c2 != var_64d941a5d5259302 && var_ee04b530faeaf1c2.var_ee6ebfea66bb219e) {
        return true;
      }
    }
  }

  return false;
}

function private function_ac088600a648f5ad() {
  self endon(#"death");
  self endon(#"hash_adf928d9c1f2ebce");

  while(self.loot_consume.var_84e9820581ef030c < self.loot_consume.var_3e7ef7e5f8c13963) {
    if(self getaiblackboarddynamic("escape_after_consumption")) {
      break;
    }

    self waittill(#"consume_loot_start");
    function_a4cd379454f69dee();

    if(isDefined(self.loot_consume.var_13c956c6e1021248)) {
      function_b28479ffb94894e4(1);
    } else if(isDefined(self.loot_consume.var_94df0fe139aea5ad)) {
      function_205c12d88f5303a3(self.loot_consume.var_a0ae16ad53ad49e5[0]);
      utility::ent_flag_set("force_loot_consume_on_favorite_loot_start");
    } else if(self.loot_consume.var_a0ae16ad53ad49e5.size > 0) {
      var_b16dffeb0fd923c7 = undefined;
      var_bfd488d68d6ff0f9 = 0;

      foreach(var_57fdcc855c1a3725 in self.loot_consume.var_a0ae16ad53ad49e5) {
        if(!isDefined(var_57fdcc855c1a3725.loot)) {
          continue;
        }

        if(!isDefined(var_57fdcc855c1a3725.loot.var_ee6ebfea66bb219e) && var_57fdcc855c1a3725.score > var_bfd488d68d6ff0f9) {
          var_b16dffeb0fd923c7 = var_57fdcc855c1a3725;
          var_bfd488d68d6ff0f9 = var_57fdcc855c1a3725.score;
        }
      }

      if(isDefined(var_b16dffeb0fd923c7)) {
        function_205c12d88f5303a3(var_b16dffeb0fd923c7);
      }
    }

    self._blackboard.var_d9ef8cb5302fd1b1 = 0;

    if(isDefined(self.loot_consume.var_13c956c6e1021248)) {
      thread function_432d4a73bf9e15f5();
    }

    if(!isDefined(self.var_943ad14007148d84) || self.var_943ad14007148d84 == 0) {
      if(!utility::ent_flag_exist("going_to_or_loot_consuming_currently")) {
        utility::ent_flag_set("going_to_or_loot_consuming_currently");
      }

      self.var_943ad14007148d84 = 1;
    } else {
      self.var_943ad14007148d84++;
    }

    self waittill(#"consume_loot_end");
    utility::delaythreadendon(3, ["death", "loot_target_cleared", "consume_loot_start"], &function_4dfb06dcc4d8d032);
  }

  if(isDefined(self.loot_consume.anchor)) {
    self.loot_consume.anchor utility::delaycallendon(1, "death", &delete);
  }
}

function private function_53eb747fa0c2f11e() {
  self endon(#"death");
  self endon(#"hash_adf928d9c1f2ebce");
  wait 1;

  if(!isDefined(level.loot_consume_scan_for_loot_throttle)) {
    level.loot_consume_scan_for_loot_throttle = throttle::throttle_initialize("loot_consume_scan_for_loot_throttle", 1, 0.5);
  }

  while(self.loot_consume.var_84e9820581ef030c < self.loot_consume.var_3e7ef7e5f8c13963) {
    if(self getaiblackboarddynamic("escape_after_consumption") || self._blackboard.var_ea5eb773cb969ee1 || vortex::is_pulled() || namespace_27d28dc1345f6289::function_515d0ff3aa6cc5d2()) {
      break;
    }

    if(namespace_20f61628c2a5aebc::function_80e29e81af8dfa24() || zombie_knockdown::function_19d6107cb6bdff5c() || namespace_5ab1d264026f6371::function_aa1319badace3306() || zombie_stun::is_stunned() || self._blackboard.var_ee63c958d4e84c96) {
      utility::waittill_any_in_array(["vehicle_attack_end", "knockdown_end", "cannonball_end", "consume_loot_end", "zombie_stun_end"]);
      continue;
    }

    if(isDefined(self.loot_consume.var_94df0fe139aea5ad)) {
      utility::ent_flag_wait("force_loot_consume_on_favorite_loot_complete");
      utility::ent_flag_clear("force_loot_consume_on_favorite_loot_complete", 1);
      continue;
    }

    var_f1641f1c1c6a998c = getlootscriptablearrayinradius(undefined, undefined, self.origin, self.loot_consume.var_67f9e5a5f6aed92);
    var_aa99aa4e004e6a0a = getentitylessscriptablearray(undefined, undefined, self.origin, self.loot_consume.var_67f9e5a5f6aed92);
    var_2d6c7713a01b907c = 1 / squared(self.loot_consume.var_67f9e5a5f6aed92);
    var_d50d5cbd27eed81e = var_2d6c7713a01b907c * 100;

    if(getdvarint(@ "hash_1ecba8c2522dfcd2")) {
      var_d4618b70ea2e3eee = int(0.5 / level.framedurationseconds);
      sphere(self.origin, self.loot_consume.var_67f9e5a5f6aed92, (1, 1, 0), 1, var_d4618b70ea2e3eee);
      var_1d6118b10851f39 = 0;
    }

    var_a0ae16ad53ad49e5 = [];

    foreach(var_ee04b530faeaf1c2 in var_aa99aa4e004e6a0a) {
      if(!isDefined(var_ee04b530faeaf1c2.type)) {
        continue;
      }

      if(function_2ac060959800f785(var_ee04b530faeaf1c2)) {
        continue;
      }

      if(isDefined(var_ee04b530faeaf1c2.var_6828becb300b1c44)) {
        var_57fdcc855c1a3725 = {
          #type: var_ee04b530faeaf1c2.var_6828becb300b1c44.baseweapon, #rarity: var_ee04b530faeaf1c2.var_6828becb300b1c44.rarity ?? 0
        };

        if(isDefined(var_ee04b530faeaf1c2.weaponobj) && weapon::iswonderweapon(var_ee04b530faeaf1c2.weaponobj)) {
          var_57fdcc855c1a3725.subtype = "ww";
        }
      } else if(isDefined(var_ee04b530faeaf1c2.type) && issubstr(var_ee04b530faeaf1c2.type, "zmloot") && (issubstr(var_ee04b530faeaf1c2.type, "killstreak") || issubstr(var_ee04b530faeaf1c2.type, "perk") || issubstr(var_ee04b530faeaf1c2.type, "armor_vest") || issubstr(var_ee04b530faeaf1c2.type, "aether_crystal") || issubstr(var_ee04b530faeaf1c2.type, "aether_tool") || issubstr(var_ee04b530faeaf1c2.type, "ammomod"))) {
        var_ff795eb997a723eb = level.var_3e82f98749e6c569[var_ee04b530faeaf1c2.type];

        if(!isDefined(var_ff795eb997a723eb)) {
          var_ff795eb997a723eb = {
            #rarity: var_ee04b530faeaf1c2 function_b9bdf5251bfb2802(var_ee04b530faeaf1c2.type)
          };
          function_c4d8da13da22efe8(var_ff795eb997a723eb);
          level.var_3e82f98749e6c569[var_ee04b530faeaf1c2.type] = var_ff795eb997a723eb;
        }

        var_57fdcc855c1a3725 = {
          #var_2c02b0437b7bde24: var_ff795eb997a723eb.var_2c02b0437b7bde24, #var_871fa550cd6d4ba7: var_ff795eb997a723eb.var_871fa550cd6d4ba7, #rarity: var_ff795eb997a723eb.rarity
        };
      } else {
        continue;
      }

      var_57fdcc855c1a3725.loot = var_ee04b530faeaf1c2;

      if(function_788fc77655302164(var_57fdcc855c1a3725)) {
        continue;
      }

      var_57fdcc855c1a3725.score = 0;
      function_c4d8da13da22efe8(var_57fdcc855c1a3725);

      if(!var_ee04b530faeaf1c2.var_7a65426f252841e7 && var_57fdcc855c1a3725.var_871fa550cd6d4ba7 >= 0) {
        var_f9cd13c48a97cc0a = function_c59ed25bf6a98518(var_ee04b530faeaf1c2);

        if(isDefined(var_f9cd13c48a97cc0a)) {
          var_57fdcc855c1a3725.var_f9cd13c48a97cc0a = var_f9cd13c48a97cc0a;
          var_1ed24fd8cff5c73b = max(var_57fdcc855c1a3725.var_871fa550cd6d4ba7, 0.01) / max(var_57fdcc855c1a3725.var_2c02b0437b7bde24, 1);
          var_5a954f203991cd88 = distancesquared(var_f9cd13c48a97cc0a, self.origin);

          if(var_5a954f203991cd88 == 0) {
            continue;
          }

          var_41071804c3159c53 = mapfloat(var_2d6c7713a01b907c, var_d50d5cbd27eed81e, 0.01, 1, 1 / var_5a954f203991cd88);
          var_57fdcc855c1a3725.score = var_1ed24fd8cff5c73b * var_41071804c3159c53;
          var_a0ae16ad53ad49e5[var_a0ae16ad53ad49e5.size] = var_57fdcc855c1a3725;
        }
      }

      function_24d5926ef624f5fa(var_57fdcc855c1a3725, var_1d6118b10851f39, var_d4618b70ea2e3eee);
    }

    foreach(loot in var_f1641f1c1c6a998c) {
      if(!isDefined(loot.type)) {
        continue;
      }

      if(function_2ac060959800f785(loot)) {
        continue;
      }

      if(isDefined(loot.var_6828becb300b1c44)) {
        var_57fdcc855c1a3725 = {
          #type: loot.var_6828becb300b1c44.baseweapon, #rarity: loot.var_6828becb300b1c44.rarity ?? 0
        };

        if(isDefined(loot.weaponobj) && weapon::iswonderweapon(loot.weaponobj)) {
          var_57fdcc855c1a3725.subtype = "ww";
        }

        function_c4d8da13da22efe8(var_57fdcc855c1a3725);
      } else {
        var_ff795eb997a723eb = level.var_3e82f98749e6c569[loot.type];

        if(!isDefined(var_ff795eb997a723eb)) {
          var_ab8b76eb86f35705 = level utility::callsharedfunc(#"game", #"hash_4aa5275ed9e408f4", loot.type);

          if(!isDefined(var_ab8b76eb86f35705)) {
            continue;
          }

          var_ff795eb997a723eb = {
            #subtype: var_ab8b76eb86f35705.subtype, #rarity: var_ab8b76eb86f35705.rarity ?? 0
          };
          function_c4d8da13da22efe8(var_ff795eb997a723eb);
          level.var_3e82f98749e6c569[loot.type] = var_ff795eb997a723eb;
        }

        var_57fdcc855c1a3725 = {
          #var_2c02b0437b7bde24: var_ff795eb997a723eb.var_2c02b0437b7bde24, #var_871fa550cd6d4ba7: var_ff795eb997a723eb.var_871fa550cd6d4ba7, #subtype: var_ff795eb997a723eb.subtype, #rarity: var_ff795eb997a723eb.rarity
        };
      }

      var_57fdcc855c1a3725.loot = loot;

      if(function_788fc77655302164(var_57fdcc855c1a3725)) {
        continue;
      }

      var_57fdcc855c1a3725.score = 0;

      var_1056b101d8460b51 = isDefined(loot.owningplayer) ? "<dev string:x9d>" + loot.owningplayer getentitynumber() : "<dev string:xa0>";
      var_57fdcc855c1a3725.name = "<dev string:xa1>" + var_57fdcc855c1a3725.loot.index + (loot.var_7a65426f252841e7 ? "<dev string:xa5>" + var_1056b101d8460b51 + "<dev string:xae>" : "<dev string:xa0>") + "<dev string:xb0>" + (isDefined(loot.var_6828becb300b1c44) ? loot.var_6828becb300b1c44.baseweapon : loot.type);

      if(!loot.var_7a65426f252841e7 && var_57fdcc855c1a3725.var_871fa550cd6d4ba7 >= 0) {
        var_f9cd13c48a97cc0a = function_c59ed25bf6a98518(loot);

        if(isDefined(var_f9cd13c48a97cc0a)) {
          var_57fdcc855c1a3725.var_f9cd13c48a97cc0a = var_f9cd13c48a97cc0a;
          var_1ed24fd8cff5c73b = max(var_57fdcc855c1a3725.var_871fa550cd6d4ba7, 0.01) / max(var_57fdcc855c1a3725.var_2c02b0437b7bde24, 1);
          var_5a954f203991cd88 = distancesquared(var_f9cd13c48a97cc0a, self.origin);

          if(var_5a954f203991cd88 == 0) {
            continue;
          }

          var_41071804c3159c53 = mapfloat(var_2d6c7713a01b907c, var_d50d5cbd27eed81e, 0.01, 1, 1 / var_5a954f203991cd88);
          var_57fdcc855c1a3725.score = var_1ed24fd8cff5c73b * var_41071804c3159c53;
          var_a0ae16ad53ad49e5[var_a0ae16ad53ad49e5.size] = var_57fdcc855c1a3725;
        }
      }

      function_24d5926ef624f5fa(var_57fdcc855c1a3725, var_1d6118b10851f39, var_d4618b70ea2e3eee);
    }

    self.loot_consume.var_a0ae16ad53ad49e5 = var_a0ae16ad53ad49e5;
    self function_786bb6aa1b76c7ee("has_loot_nearby", var_a0ae16ad53ad49e5.size > 0);
    throttle::throttle_wait_in_queue(level.loot_consume_scan_for_loot_throttle, self);
  }

  self.loot_consume.var_a0ae16ad53ad49e5 = [];
  self function_786bb6aa1b76c7ee("has_loot_nearby", 0);
}

function private function_788fc77655302164(var_57fdcc855c1a3725) {
  if(var_57fdcc855c1a3725.loot.var_2de515a319394610) {
    return true;
  }

  if(var_57fdcc855c1a3725.loot.var_86918c8abfcc1332) {
    return true;
  }

  if(function_1da40d3c211112b9(var_57fdcc855c1a3725.loot)) {
    return true;
  }

  if(isDefined(level.var_5764917dcaa613ac.category) || isDefined(self.loot_consume.var_5764917dcaa613ac.category)) {
    var_dddac8b3dba8766b = [];
    var_dddac8b3dba8766b = arraycombineunique(level.var_5764917dcaa613ac.category, self.loot_consume.var_5764917dcaa613ac.category);

    foreach(var_144ca764d4880c2a in var_dddac8b3dba8766b) {
      if(var_144ca764d4880c2a == "weapon" && isDefined(var_57fdcc855c1a3725.loot.var_6828becb300b1c44)) {
        return true;
      }

      if(isDefined(var_57fdcc855c1a3725.loot.type) && issubstr(var_57fdcc855c1a3725.loot.type, "zmloot")) {
        switch (var_144ca764d4880c2a) {
          case #"hash_1cac65e1b8bf24a7":
            if(issubstr(var_57fdcc855c1a3725.loot.type, "killstreak")) {
              return true;
            }
          case #"hash_ab671284a3fc4e3d":
            if(issubstr(var_57fdcc855c1a3725.loot.type, "perk")) {
              return true;
            }
          case #"hash_fb23dc93e1203c67":
            if(issubstr(var_57fdcc855c1a3725.loot.type, "armor_vest")) {
              return true;
            }
          case #"hash_adc62d5f9e33418d":
            if(issubstr(var_57fdcc855c1a3725.loot.type, "aether_crystal")) {
              return true;
            }
          case #"hash_3488d0fc5a0e9293":
            if(issubstr(var_57fdcc855c1a3725.loot.type, "aether_tool")) {
              return true;
            }
          case #"hash_657e2b6e3f6d663d":
            if(issubstr(var_57fdcc855c1a3725.loot.type, "ammomod")) {
              return true;
            }

            break;
        }
      }
    }
  }

  if(isDefined(level.var_5764917dcaa613ac.rarity) || isDefined(self.loot_consume.var_5764917dcaa613ac.rarity)) {
    var_233282535f71bc56 = [];
    var_233282535f71bc56 = arraycombineunique(level.var_5764917dcaa613ac.rarity, self.loot_consume.var_5764917dcaa613ac.rarity);

    foreach(var_b89ccbab3db72615 in var_233282535f71bc56) {
      if(var_b89ccbab3db72615 == var_57fdcc855c1a3725.rarity) {
        return true;
      }
    }
  }

  if((isDefined(level.var_5764917dcaa613ac.subtype) || isDefined(self.loot_consume.var_5764917dcaa613ac.subtype)) && isDefined(var_57fdcc855c1a3725.subtype)) {
    var_181ae8321c0b6155 = [];
    var_181ae8321c0b6155 = arraycombineunique(level.var_5764917dcaa613ac.subtype, self.loot_consume.var_5764917dcaa613ac.subtype);

    foreach(var_cc2264ddfd9c1918 in var_181ae8321c0b6155) {
      if(var_cc2264ddfd9c1918 == var_57fdcc855c1a3725.subtype) {
        return true;
      }
    }
  }

  if(isDefined(level.var_5764917dcaa613ac.scriptable) || isDefined(self.loot_consume.var_5764917dcaa613ac.scriptable)) {
    var_8e270b894c9600d2 = [];
    var_8e270b894c9600d2 = arraycombineunique(level.var_5764917dcaa613ac.scriptable, self.loot_consume.var_5764917dcaa613ac.scriptable);

    foreach(var_bb287c38ed3455e9 in var_8e270b894c9600d2) {
      if(var_bb287c38ed3455e9 == var_57fdcc855c1a3725.loot) {
        return true;
      }
    }
  }

  return false;
}

function private function_b9bdf5251bfb2802(killstreaktype) {
  if(self getscriptablehaspart(killstreaktype)) {
    if(self getscriptableparthasstate(killstreaktype, "dropped_pfxtrail_uncommon")) {
      return 1;
    } else if(self getscriptableparthasstate(killstreaktype, "dropped_pfxtrail_rare")) {
      return 2;
    } else if(self getscriptableparthasstate(killstreaktype, "dropped_pfxtrail_epic")) {
      return 3;
    } else if(self getscriptableparthasstate(killstreaktype, "dropped_pfxtrail_legendary")) {
      return 4;
    }
  }

  return 0;
}

function private function_24d5926ef624f5fa(var_57fdcc855c1a3725, var_1d6118b10851f39, var_d4618b70ea2e3eee) {
  if(getdvarint(@ "hash_1ecba8c2522dfcd2")) {
    if(var_57fdcc855c1a3725.score == 0) {
      debug_color = (1, 0, 0);
    } else if(var_57fdcc855c1a3725.subtype == "<dev string:x11f>") {
      debug_color = (1, 1, 0);
    } else {
      switch (var_57fdcc855c1a3725.rarity) {
        case 0:
          debug_color = (1, 1, 1);
          break;
        case 1:
          debug_color = (0, 0.75, 0);
          break;
        case 2:
          debug_color = (0.5, 0.5, 1);
          break;
        case 3:
          debug_color = (0.5, 0, 1);
          break;
        case 4:
          debug_color = (1, 0.5, 0);
          break;
        default:
          debug_color = (1, 1, 1);
          break;
      }
    }

    var_32b1c4c86e7eb315 = (0, 0, 4);
    print3d(self.origin - var_1d6118b10851f39 * var_32b1c4c86e7eb315, var_57fdcc855c1a3725.name + "<dev string:x122>" + var_57fdcc855c1a3725.score + "<dev string:xae>", debug_color, 1, 0.3, var_d4618b70ea2e3eee);
    var_1d6118b10851f39++;
  }
}

function private function_b7030e165389ba05() {
  self endon(#"death");
  var_f77c723c477ef6df = (0, 0, 8);
  var_4eaeb3953133bce3 = (0, 0, 16);
  var_f07d60c28974a526 = (0, 0, 16);
  var_6add1cefbdca4739 = (0, 0, 10);

  while(true) {
    if(getdvarint(@ "hash_1ecba8c2522dfcd2")) {
      if(isDefined(self.loot_consume.var_13c956c6e1021248)) {
        print3d(self.origin + var_f77c723c477ef6df, "<dev string:x12b>" + self.loot_consume.var_13c956c6e1021248.name, (1, 1, 0), 1, 0.5, 1);
        debug::debug_draw_arrow(self.origin + var_4eaeb3953133bce3, self.loot_consume.var_13c956c6e1021248.loot.origin, (1, 1, 0), 1, 1, 1);
      }

      centroid = self getcentroid();
      var_d3a727bf91382055 = self.loot_consume.var_84e9820581ef030c / self.loot_consume.var_3e7ef7e5f8c13963;
      var_fbd87a2adc3cc60c = vectorlerp((0, 1, 0), (1, 0, 0), clamp(var_d3a727bf91382055, 0, 1));
      print3d(centroid + var_f07d60c28974a526, "<dev string:x12d>" + self.loot_consume.var_84e9820581ef030c + "<dev string:x137>" + self.loot_consume.var_3e7ef7e5f8c13963 + (var_d3a727bf91382055 >= 1 ? "<dev string:x139>" : "<dev string:xa0>"), var_fbd87a2adc3cc60c, 1, 0.5, 1);

      if(isDefined(self.loot_consume.var_2545d670b2d6a3e6)) {
        var_7691096792a580dd = max(self.loot_consume.var_30dd32054e1e83ff - utility::function_6f5d2e1f1ff70482(gettime() - self.loot_consume.var_2545d670b2d6a3e6), 0);
        var_8e6bffde8b84d702 = self.loot_consume.var_30dd32054e1e83ff > 0 ? var_7691096792a580dd / self.loot_consume.var_30dd32054e1e83ff : 0;
        var_4c86d87be5c116e9 = vectorlerp((1, 0, 0), (0, 1, 0), clamp(var_8e6bffde8b84d702, 0, 1));
        print3d(centroid + var_6add1cefbdca4739, "<dev string:x141>" + var_7691096792a580dd + "<dev string:x154>", var_4c86d87be5c116e9, 1, 0.5, 1);

        if(isDefined(self.loot_consume.var_aab10e7191123fe5)) {
          debug::debug_draw_arrow(self.origin, self.loot_consume.var_aab10e7191123fe5, (1, 0, 0), 1, 1, 1);
        }
      }
    }

    waitframe();
  }
}

function function_855dc8e62b0e8956() {
  devgui::function_9082edeb5db93280("<dev string:x156>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17a>", "<dev string:x18c>", &function_21cad289582712c8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ac>", "<dev string:x1ba>", &function_dd62fc63671519ab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1d3>", "<dev string:x1e0>", &function_73a864b5ed664865);
  devgui::function_cd4e263c1f3018ae("<dev string:x1f3>", "<dev string:x204>", &function_165c63868bfb8938);
  devgui::function_cd4e263c1f3018ae("<dev string:x21b>", "<dev string:x22c>", &function_165c63868bfb8938);
  devgui::function_77df7fe7dd273e10();
}

function private function_21cad289582712c8() {
  var_760a59309864abb5 = getdvarint(@ "hash_1ecba8c2522dfcd2");
  setdevdvar(@ "hash_1ecba8c2522dfcd2", !var_760a59309864abb5);
}

function private function_dd62fc63671519ab() {
  var_4b8f16d4eb1b690f = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x24>");

  if(isDefined(var_4b8f16d4eb1b690f)) {
    var_b205d68256455a2c = var_4b8f16d4eb1b690f getaiblackboarddynamic("<dev string:x243>");
    var_4b8f16d4eb1b690f function_786bb6aa1b76c7ee("<dev string:x243>", !var_b205d68256455a2c);
  }
}

function private function_73a864b5ed664865() {
  var_4b8f16d4eb1b690f = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x24>");

  if(isDefined(var_4b8f16d4eb1b690f) && !var_4b8f16d4eb1b690f.loot_consume.var_8a3636a21636e0b1) {
    var_4b8f16d4eb1b690f.loot_consume.var_8a3636a21636e0b1 = 1;
    var_4b8f16d4eb1b690f.loot_consume.var_30dd32054e1e83ff = 0;
    var_4b8f16d4eb1b690f thread function_6c84e72e9f1134();
  }
}

function private function_165c63868bfb8938(params) {
  var_84e9820581ef030c = int(params[0]);
  var_4b8f16d4eb1b690f = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x24>");

  if(isDefined(var_4b8f16d4eb1b690f)) {
    var_4b8f16d4eb1b690f.loot_consume.var_84e9820581ef030c += var_84e9820581ef030c;
    var_4b8f16d4eb1b690f callback::callback("<dev string:x256>", {
      #loot: undefined
    });
  }
}

# /