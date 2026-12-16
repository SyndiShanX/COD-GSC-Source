/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ammomods\deadwire.gsc
********************************************/

#using script_169d47bdecd29782;
#using script_16ea1b94f0f381b3;
#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace deadwire;

function private autoexec __init__system__() {
  system::register("deadwire", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_50369e62cdb35942();
}

function function_50369e62cdb35942() {
  if(!level.var_63141d9a04f77f16) {
    return;
  }

  level endon(#"game_ended");
  var_4e6ea5ab558fa5f9 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"];

  if(!isDefined(var_4e6ea5ab558fa5f9)) {
    return;
  }

  level._effect["vfx_perk_dw_aoe_exp"] = loadfxasset(var_4e6ea5ab558fa5f9.var_268199b191a84b84);
  level._effect["vfx_perk_dw_aoe_exp_end"] = loadfxasset(var_4e6ea5ab558fa5f9.var_488573b8e59f8a7);
  utility::flag_wait("ammo_mods_ready");
  utility::flag_init("deadwire_ready");
  procpercent = var_4e6ea5ab558fa5f9.procpercent ?? 0.2;
  var_a3e31d9c9d0c8ca6 = var_4e6ea5ab558fa5f9.var_9225566c1a61c6ca ?? 0.04;
  cooldownentity = var_4e6ea5ab558fa5f9.cooldownentity ?? 0;
  cooldownattacker = var_4e6ea5ab558fa5f9.cooldownattacker ?? 15;
  cooldownglobal = var_4e6ea5ab558fa5f9.cooldownglobal ?? 15;
  var_92c00cb857963986 = var_4e6ea5ab558fa5f9.occursondeath ?? 1;
  var_2d38a15555828531 = var_4e6ea5ab558fa5f9.var_2d38a15555828531 ?? "";
  var_1c73b60ea00808df = var_4e6ea5ab558fa5f9.var_1c73b60ea00808df ?? "";
  element = var_4e6ea5ab558fa5f9.element ?? "electrical";
  level.var_9a52e467395c0c0e = throttle::throttle_initialize("deadwire", 2, level.framedurationseconds);

  if(!isDefined(level.var_da7153fd7e70bd03)) {
    level.var_da7153fd7e70bd03 = [];
  }

  if(!isDefined(level.var_11695d32c6990365)) {
    level.var_11695d32c6990365 = [];
  }

  ammo_mod::function_6375ba921e1ad6ed("deadwire", var_4e6ea5ab558fa5f9.id ?? 3, procpercent, var_a3e31d9c9d0c8ca6, cooldownentity, cooldownattacker, cooldownglobal, var_92c00cb857963986, &function_da9e946cbc502a41, var_2d38a15555828531, var_1c73b60ea00808df, &function_169a32f44c65057b, element, undefined);
  utility::flag_set("deadwire_ready");
  callback::add(#"on_ai_killed", &function_d0fa856e9bcd38c4);

  level thread function_5d4ec3d5d9e61662();
}

function function_1ea45e12d8e6ab2c(func) {
  if(!isDefined(level.var_da7153fd7e70bd03)) {
    level.var_da7153fd7e70bd03 = [];
  }

  level.var_da7153fd7e70bd03[level.var_da7153fd7e70bd03.size] = func;
}

function function_7e1c50a5af15d0aa(func) {
  if(!isDefined(level.var_11695d32c6990365)) {
    level.var_11695d32c6990365 = [];
  }

  level.var_11695d32c6990365[level.var_11695d32c6990365.size] = func;
}

function function_da9e946cbc502a41(var_496ddc075f150eb2) {
  death = var_496ddc075f150eb2.death;
  attacker = var_496ddc075f150eb2.attacker;
  mod = var_496ddc075f150eb2.mod;
  sweapon = var_496ddc075f150eb2.sweapon;
  vpoint = var_496ddc075f150eb2.vpoint;
  shitloc = var_496ddc075f150eb2.shitloc;
  modelindex = var_496ddc075f150eb2.modelindex;
  var_3459569f97557c2f = var_496ddc075f150eb2.var_3459569f97557c2f;

  if(!isDefined(attacker)) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  if(self.magic_bullet_shield || self.damageshield) {
    return;
  }

  if(level.var_da7153fd7e70bd03.size > 0) {
    foreach(var_511d306b51d343a2 in level.var_da7153fd7e70bd03) {
      [[var_511d306b51d343a2]](death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_3459569f97557c2f);
    }

    return;
  }

  function_96586ce690694a15(attacker, sweapon, death, mod, vpoint, shitloc, modelindex, var_3459569f97557c2f);
}

function function_96586ce690694a15(attacker, sweapon, death, mod, vpoint, shitloc, modelindex, var_3459569f97557c2f) {
  if(!isDefined(attacker)) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  if(self.magic_bullet_shield || self.damageshield) {
    return;
  }

  if(utility::ent_flag("deadwire_stunned")) {
    return;
  }

  var_d83f1eb97bb6e1f7 = 0;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();
  var_5f7b7d57ebbd7e6 = ai_tier == 3;
  var_17551b58c393ec01 = var_5f7b7d57ebbd7e6 && isPlayer(attacker) && attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_big_game");

  if(ai_tier) {
    if(ai_tier == 1 || ai_tier == 2 || var_17551b58c393ec01) {
      var_d83f1eb97bb6e1f7 = 1;
    }
  } else if(self.aisettings.var_b11b8458c44f3024) {
    var_d83f1eb97bb6e1f7 = 1;
  }

  if(!var_d83f1eb97bb6e1f7) {
    return;
  }

  params = spawnStruct();
  params.attacker = attacker;
  params.death = death;
  params.mod = mod;
  params.sweapon = sweapon;
  params.vpoint = vpoint;
  params.shitloc = shitloc;
  params.modelindex = modelindex;
  params.zombie = self;

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_lightning_strike")) {
    callback::callback("deadwire_stunned", params);
    return;
  }

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"hash_20438e41b7109065")) {
    callback::callback("deadwire_stunned", params);
    return;
  }

  var_388892e106f7ddc4 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].deadwirestunduration ?? 5;
  var_bc1a3cbcdfbb2a89 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_37712c9b57ad9050 ?? 3;
  var_668e89caa1119753 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_668e89caa1119753 ?? 32;

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_extension")) {
    var_388892e106f7ddc4 += var_388892e106f7ddc4 * (level.zombie_augments[#"deadwire_extension"].var_884fee97f4c95bc7 ?? 0.5);
  }

  if(self tagexists("j_spine4")) {
    var_87ca06be8b1489af = self gettagorigin("j_spine4");
  } else {
    var_87ca06be8b1489af = self getcentroid();
  }

  if(self.subclass == "zombie_parasite") {
    var_87ca06be8b1489af = (var_87ca06be8b1489af[0], var_87ca06be8b1489af[1], var_87ca06be8b1489af[2] - 32);
  }

  var_cc5530a53569e4a1 = spawn("script_model", var_87ca06be8b1489af);
  var_cc5530a53569e4a1 setModel("tag_origin");
  var_cc5530a53569e4a1 playSound("prj_ammomod_deadwire_orb_spawn");
  var_cc5530a53569e4a1.targetname = "deadwire_orb";
  var_cc5530a53569e4a1.var_3459569f97557c2f = var_3459569f97557c2f;
  params.var_a185a4690f0742be = var_cc5530a53569e4a1;
  self.var_a185a4690f0742be = var_cc5530a53569e4a1;
  var_cc5530a53569e4a1.owner = attacker;

  if(!self.magic_bullet_shield && !self.damageshield && ai_tier == 1 && distance2dsquared(self.origin, attacker.origin) <= var_668e89caa1119753 * var_668e89caa1119753) {
    self.forceannihilate = 1;
    self.var_e797f68de73ece4e = "_dwire";
    utility::delaycallendon(level.framedurationseconds, "death", &function_ed7b0974710ea82, attacker);
  } else {
    val::set("deadwire_stunned", "ignoreme", 1);
    utility::ent_flag_set("deadwire_stunned");

    if(ai_tier == 3) {
      function_e4d79664f6b75e1(attacker, var_bc1a3cbcdfbb2a89);
    } else {
      function_e4d79664f6b75e1(attacker, var_388892e106f7ddc4);
    }

    function_b63bfe497fdd29a5(params);
  }

  callback::callback("deadwire_stunned", params);
  var_cc5530a53569e4a1 callback::callback("deadwire_orb_created", params);
  var_de9cde3bb4420ac5 = 0;

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_ball_lightning")) {
    var_de9cde3bb4420ac5 = 1;
  }

  var_cc5530a53569e4a1 thread function_1f4050a62c3e2aab(attacker, self, var_17551b58c393ec01, var_de9cde3bb4420ac5);

  if(ai_tier == 1) {
    thread function_5399b0ee43f56148(attacker, sweapon);
  }

  if(!var_de9cde3bb4420ac5) {
    endpos = getgroundposition(var_cc5530a53569e4a1.origin, 1);
    var_cc5530a53569e4a1 moveTo(endpos, 1, 0.5);
  }
}

function function_ed7b0974710ea82(attacker) {
  if(!self.magic_bullet_shield && !self.damageshield) {
    self kill(self.origin, attacker);
  }
}

function function_97d4335963cfad58(death, attacker, mod, sweapon, vpoint, shitloc, modelindex, var_2712320395f4ae2 = 0) {
  if(!isDefined(attacker) || !isalive(self) || utility::ent_flag("deadwire_stunned")) {
    return;
  }

  var_d83f1eb97bb6e1f7 = 0;
  ai_tier = namespace_56c17948148b183f::function_feef09f91455fd5a();

  if(ai_tier) {
    if(ai_tier == 1 || ai_tier == 2) {
      var_d83f1eb97bb6e1f7 = 1;
    }
  } else if(self.aisettings.var_b11b8458c44f3024) {
    var_d83f1eb97bb6e1f7 = 1;
  }

  if(!var_d83f1eb97bb6e1f7) {
    return;
  }

  params = spawnStruct();
  params.attacker = attacker;
  params.death = death;
  params.mod = mod;
  params.sweapon = sweapon;
  params.vpoint = vpoint;
  params.shitloc = shitloc;
  params.modelindex = modelindex;
  params.zombie = self;
  params.var_2712320395f4ae2 = var_2712320395f4ae2;
  params.var_9f3ca9dcada2e0ef = 1;
  var_388892e106f7ddc4 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].deadwirestunduration ?? 5;
  var_bc1a3cbcdfbb2a89 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_37712c9b57ad9050 ?? 3;
  var_668e89caa1119753 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_668e89caa1119753 ?? 32;

  if(self tagexists("j_spine4")) {
    var_87ca06be8b1489af = self gettagorigin("j_spine4");
  } else {
    var_87ca06be8b1489af = self getcentroid();
  }

  if(self.subclass == "zombie_parasite") {
    var_87ca06be8b1489af = (var_87ca06be8b1489af[0], var_87ca06be8b1489af[1], var_87ca06be8b1489af[2] - 32);
  }

  var_cc5530a53569e4a1 = spawn("script_model", var_87ca06be8b1489af);
  var_cc5530a53569e4a1 setModel("tag_origin");
  var_cc5530a53569e4a1 playSound("prj_ammomod_deadwire_orb_spawn");
  var_2959e1fbf31b5a96 = 0;
  params.var_a185a4690f0742be = var_cc5530a53569e4a1;
  self.var_a185a4690f0742be = var_cc5530a53569e4a1;
  var_cc5530a53569e4a1.owner = attacker;

  if(!self.magic_bullet_shield && !self.damageshield && ai_tier == 1 && distance2dsquared(self.origin, attacker.origin) <= var_668e89caa1119753 * var_668e89caa1119753) {
    self.forceannihilate = 1;
    self.var_e797f68de73ece4e = "_dwire";
    utility::delaycallendon(level.framedurationseconds, "death", &function_ed7b0974710ea82, attacker);
  } else {
    val::set("deadwire_stunned", "ignoreme", 1);
    utility::ent_flag_set("deadwire_stunned");

    if(ai_tier == 3) {
      function_e4d79664f6b75e1(attacker, var_bc1a3cbcdfbb2a89);
    } else {
      function_e4d79664f6b75e1(attacker, var_388892e106f7ddc4);
    }

    function_b63bfe497fdd29a5(params);
  }

  callback::callback("deadwire_stunned", params);
  var_cc5530a53569e4a1 callback::callback("deadwire_orb_created", params);
  var_cc5530a53569e4a1 thread function_1f4050a62c3e2aab(attacker, self, var_2959e1fbf31b5a96, sweapon);

  if(ai_tier == 1) {
    thread function_5399b0ee43f56148(attacker, sweapon);
  }

  endpos = getgroundposition(var_cc5530a53569e4a1.origin, 1);
  var_cc5530a53569e4a1 moveTo(endpos, 1, 0.5);
}

function function_169a32f44c65057b() {
  if(level.ammo_mods["deadwire"].var_619b827d8f50a2bf[self.basearchetype]) {
    return false;
  }

  if(isDefined(self.var_47321d9a5a45ec17)) {
    var_773c2908802ff5ed = [[self.var_47321d9a5a45ec17]]();

    if(!var_773c2908802ff5ed) {
      return false;
    }
  }

  foreach(var_511d306b51d343a2 in level.var_11695d32c6990365) {
    if(![[var_511d306b51d343a2]]()) {
      return false;
    }
  }

  return true;
}

function function_c2ef4cf2cb057718() {
  self endon(#"death");
  wait 1;
  utility::function_32b24db3127bff40("shocked_lightning_chain", "shocked_off");
}

function function_5399b0ee43f56148(attacker, sweapon) {
  level endon(#"game_ended");
  self endon(#"death");
  waitframe();

  while(isalive(self) && !self.magic_bullet_shield && !self.damageshield) {
    players = getplayersinradius(self.origin, 70);

    if(players.size > 0) {
      if(isalive(self) && !self.magic_bullet_shield && !self.damageshield) {
        self.forceannihilate = 1;
        self.var_e797f68de73ece4e = "_dwire";
        self kill(self.origin, attacker, attacker, "MOD_ELEMENTAL_ELEC", sweapon);
      }
    }

    waitframe();
  }
}

function function_1f4050a62c3e2aab(attacker, var_db1b1a89bb1620f3, var_7c0a726162d77853 = 0, var_de9cde3bb4420ac5 = 0, sweapon) {
  level endon(#"game_ended");
  self endon(#"death");
  var_64a335b17df08758 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].ammomodduration ?? 5;

  if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_extension")) {
    var_64a335b17df08758 += var_64a335b17df08758 * (level.zombie_augments[#"deadwire_extension"].var_884fee97f4c95bc7 ?? 0.5);
  }

  var_999598dcc2589801 = gettime() + utility::function_4b74c15943231980(var_64a335b17df08758);
  self show();
  self playLoopSound("prj_ammomod_deadwire_orb_lp");
  loopingfx = playFXOnTag(utility::getfx("vfx_perk_dw_aoe_exp"), self, "tag_origin");
  self.loopingfx = loopingfx;
  var_65614d559662e52e = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_d208127147eabcce ?? 128;
  var_d67a8371ebe34343 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_51d66b79243599fd ?? 0.01;
  var_64c3057772e890e3 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_1f56a5bf31d3ae89 ?? 0.005;
  var_45b783e266e7e358 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_a9ad3c62dfcc8a47 ?? 0.05;
  var_ea1307f000be7508 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_9372fcf1a8535a8 ?? 0.2;
  var_dbc8e7e019acc253 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_6190324ede7a1773 ?? 0.025;
  var_f8d19b368467ce93 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_cfc87ef2a76a1db3 ?? 0.025;
  var_d880902897571053 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].var_e1252cdb4cdd7d34 ?? 0;
  var_cf39a49278154e4e = level.zombie_augments[#"deadwire_big_game"].var_d94c46a7d846f17a ?? 0.3;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  var_749ae3de5300181e = 1;

  while(gettime() < var_999598dcc2589801) {
    var_e5f8ff6069bd05f1 = getaiarrayinradius(self.origin, var_65614d559662e52e);

    foreach(zombie in var_e5f8ff6069bd05f1) {
      if(!isalive(zombie) || zombie.var_eb92c31552620100 || zombie val::get("ammomod_immune")) {
        continue;
      }

      if(attacker && utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
        if(!level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](attacker, zombie)) {
          continue;
        }
      }

      var_1b93e63d065af3a3 = zombie namespace_56c17948148b183f::function_feef09f91455fd5a();
      var_be54cac8928065d0 = 0;

      if(var_7c0a726162d77853) {
        var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_cf39a49278154e4e);
      } else if(var_1b93e63d065af3a3 == 2) {
        if(zombie utility::ent_flag("deadwire_stunned")) {
          var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_dbc8e7e019acc253);
        } else {
          var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_d67a8371ebe34343);
        }
      } else if(var_1b93e63d065af3a3 == 3) {
        if(zombie utility::ent_flag("deadwire_stunned")) {
          var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_f8d19b368467ce93);
        } else {
          var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_64c3057772e890e3);
        }
      } else if(isDefined(zombie.subclass) && issubstr(zombie.subclass, "warlord")) {
        var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_64c3057772e890e3);
      } else if(zombie.type == "zombie") {
        if(zombie utility::ent_flag("deadwire_stunned")) {
          var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_ea1307f000be7508);
        } else {
          var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * var_45b783e266e7e358);
        }
      } else {
        var_be54cac8928065d0 = var_d880902897571053;
        var_749ae3de5300181e = 0;
      }

      if(var_de9cde3bb4420ac5) {
        var_2e2922756166e8bb = 100 * (level.zombie_augments[#"deadwire_ball_lightning"].var_4c408ad6f3653323 ?? 0.5);

        if(!zombie val::get("disallow_stun") && utility::percent_chance(var_2e2922756166e8bb) && !zombie utility::ent_flag("deadwire_stunned")) {
          var_388892e106f7ddc4 = level.var_b7d9d7926154819d.var_10a4d370d1a7eda1["deadwire"].deadwirestunduration ?? 5;
          zombie function_e4d79664f6b75e1(attacker, var_388892e106f7ddc4);
        }

        var_be54cac8928065d0 = int(var_1a1c333cb875e7e1 * (level.zombie_augments[#"deadwire_ball_lightning"].var_325610669f4be44 ?? 0.2));
      }

      if(attacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"deadwire_damage_boost")) {
        var_be54cac8928065d0 += int(var_1a1c333cb875e7e1 * (level.zombie_augments[#"deadwire_damage_boost"].var_e3d0eb79fd6fe167 ?? 0.1));
      }

      if(isDefined(zombie.var_e137d49f289f0726)) {
        var_be54cac8928065d0 = int(var_be54cac8928065d0 * zombie.var_e137d49f289f0726);
      }

      if(zombie.type == "zombie") {
        zombie val::set("deadwire", "pain", 0);
      }

      idflags = 536936448 | (var_749ae3de5300181e ? 1073741824 : 0);

      if(!zombie.magic_bullet_shield && !zombie.damageshield) {
        zombie function_7d2ed88e3e2bee8d(var_be54cac8928065d0);
        zombie dodamage(var_be54cac8928065d0, zombie.origin, attacker, attacker, "MOD_ELEMENTAL_ELEC", sweapon, "none", undefined, idflags);
      }

      zombie utility::function_32b24db3127bff40("shocked_lightning_chain", "shocked_on");
      zombie thread function_c2ef4cf2cb057718();
      zombie val::reset("deadwire", "pain");
      throttle::throttle_wait_in_queue(level.var_9a52e467395c0c0e, self);
    }

    wait 1;
    time = gettime();
  }

  if(isDefined(self.loopingfx)) {
    stopFXOnTag(self.loopingfx, self, "tag_origin");
  }

  self stoploopsound("prj_ammomod_deadwire_orb_lp");
  self playSound("prj_ammomod_deadwire_orb_despawn");
  playFXOnTag(utility::getfx("vfx_perk_dw_aoe_exp_end"), self, "tag_origin");
  params = spawnStruct();
  params.attacker = attacker;
  var_db1b1a89bb1620f3 callback::callback("deadwire_end", params);

  if(isalive(var_db1b1a89bb1620f3) && var_db1b1a89bb1620f3 utility::ent_flag("deadwire_stunned")) {
    var_db1b1a89bb1620f3 utility::ent_flag_clear("deadwire_stunned");
    var_db1b1a89bb1620f3 val::reset("deadwire_stunned", "ignoreme");
    var_5cbca6401cbce689 = var_db1b1a89bb1620f3 namespace_56c17948148b183f::function_feef09f91455fd5a();

    if(!var_db1b1a89bb1620f3.magic_bullet_shield && !var_db1b1a89bb1620f3.damageshield && var_5cbca6401cbce689 == 1) {
      var_db1b1a89bb1620f3.var_e797f68de73ece4e = "_dwire";
      var_db1b1a89bb1620f3 kill(var_db1b1a89bb1620f3.origin, attacker, attacker, "MOD_ELEMENTAL_ELEC", sweapon);
      var_db1b1a89bb1620f3 utility::ent_flag_set("deadwire_stun_kill");
    }
  }

  var_db1b1a89bb1620f3 function_6c9041f038ca75a5(params);
  callback::callback("deadwire_orb_end", params);
  wait 1;
  self delete();
}

function private function_e4d79664f6b75e1(attacker, stun_duration) {
  namespace_f4f7019540228268::stun("deadwire", stun_duration, attacker, undefined, undefined, "electrical", 1);
}

function function_b63bfe497fdd29a5(params) {
  if(self.type == "zombie") {
    callback::callback("shocked", params);
    return;
  }

  utility::function_7c10ea82c1e305b8(#"shockstickvfx", #"vfx_start");
  self.ishaywire = 1;
}

function function_6c9041f038ca75a5(params) {
  if(self.type == "zombie") {
    callback::callback("shocked_end", params);
    return;
  }

  utility::function_7c10ea82c1e305b8(#"shockstickvfx", #"off");
  self.ishaywire = undefined;
}

function function_7d2ed88e3e2bee8d(damage) {
  var_508b8e476f4ac9a9 = self.health - damage < 1;

  if(!var_508b8e476f4ac9a9) {
    return;
  }

  self.var_e797f68de73ece4e = "_dwire";
}

function function_d0fa856e9bcd38c4(params) {
  if(isagent(self) && isPlayer(params.eattacker) && (utility::ent_flag("deadwire_stun_kill") || utility::ent_flag("deadwire_stunned"))) {
    if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
      params.eattacker utility::callsharedfunc(#"medal", #"track_rapid_kill", "deadwire");
    }
  }
}

function function_1211873e3d490cf() {
  foreach(player in level.players) {
    currentweapon = player getcurrentweapon();
    player ammo_mod::add_ammo_mod_to_weapon(currentweapon, "<dev string:x24>");
    player iprintlnbold("<dev string:x2d>");
  }
}

function function_5d4ec3d5d9e61662() {
  devgui::function_9082edeb5db93280("<dev string:x44>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55>", "<dev string:x64>", &function_1211873e3d490cf, 0);
  devgui::function_77df7fe7dd273e10();
}

# /