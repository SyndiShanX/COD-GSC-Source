/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dde81cd02b6fdcd.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\augments\brainrot_augments.gsc;
#using scripts\mp\augments\cryofreeze_augments.gsc;
#using scripts\mp\ammomods\deadwire.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using scripts\mp\ammomods\napalmburst.gsc;
#using scripts\mp\ammomods\shadowvortex.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\mp\ammomods\cryofreeze.gsc;
#using scripts\mp\ammomods\brainrot.gsc;
#using scripts\asm\asm_bb;
#using scripts\asm\shared\mp\utility;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\playerhealth;

#namespace namespace_18c81f8a7a20f8ba;

function private autoexec __init__system__() {
  system::register(#"hash_1a992f9d52f33f47", undefined, &function_f9a58bcc32a98b8f, undefined);
}

function function_f9a58bcc32a98b8f() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level._effect["mary_paris_blast"] = loadfxasset("vfx_t10_zm_mister_peeks_aether_bunny_surprise");
  callback::add("mary_paris_started", &function_bbcc1e15c1de2928);
  callback::add("mary_paris_attack_hit", &function_5775939bdd0aa412);
  callback::add("mary_paris_end", &function_fed1c2f40a289eb9);
}

function function_bbcc1e15c1de2928(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_paris_favor")) {
    thread function_ea27aba5dcce27b2(sparams.misterPeeks);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_dance_party")) {
    thread function_4988d00a8980793e(sparams.misterPeeks);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_peek_health")) {
    thread function_436ec78874cee4d0(sparams.misterPeeks);
  }
}

function function_fed1c2f40a289eb9(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_dance_party")) {
    thread function_4c556cb7f08cca60(sparams.misterPeeks);
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_peek_health")) {
    thread function_4590f92d5b934822(sparams.misterPeeks);
  }
}

function function_4590f92d5b934822(misterPeeks) {
  misterPeeks notify(#"hash_65be34bfe1d63693");
  str_team = self.team;
  wait 0.5;

  foreach(player in level.players) {
    var_f701773818298fb4 = 1;

    if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
      var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
    }

    if(player.team == str_team && var_f701773818298fb4) {
      player.var_2dee1a7166e0cdae = undefined;
      player.var_745eb623184b68a9 = undefined;
    }
  }
}

function function_436ec78874cee4d0(misterPeeks) {
  misterPeeks endon(#"death", #"hash_65be34bfe1d63693");
  str_team = self.team;
  radiussq = level.zombie_augments[#"mary_paris_peek_health"].var_4d684193c08afe13 ?? 250;
  radiussq *= radiussq;
  var_b0ea3f5ac7b106f8 = level.zombie_augments[#"mary_paris_peek_health"].var_8073e69f6a5f3aa7 ?? 0.01;

  while(isDefined(misterPeeks)) {
    foreach(player in level.players) {
      if(player.team != str_team) {
        continue;
      }

      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      if(distance2d(player.origin, misterPeeks.origin) <= radiussq) {
        if(!player.var_745eb623184b68a9) {
          player.var_745eb623184b68a9 = 1;
          player.var_2dee1a7166e0cdae = var_b0ea3f5ac7b106f8;
          playerhealth::forcehealthregen(player, 1);
        }

        continue;
      }

      if(player.var_745eb623184b68a9) {
        player.var_745eb623184b68a9 = undefined;
        player.var_2dee1a7166e0cdae = undefined;
      }
    }

    waitframe();
  }
}

function function_4988d00a8980793e(misterPeeks) {
  misterPeeks endon(#"hash_198abe1caaf58bb1");

  if(!isDefined(misterPeeks)) {
    return;
  }

  start_origin = misterPeeks.origin;
  start_radius = level.zombie_augments[#"mary_paris_dance_party"].var_edc884cdcf439b95 ?? 500;
  self.var_a8a61e674b65c069 = [];

  while(isDefined(misterPeeks)) {
    var_da240dd623954f38 = getaiarrayinradius(start_origin, start_radius);

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_da240dd623954f38 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_da240dd623954f38, self);
    }

    foreach(zombie in var_da240dd623954f38) {
      if(isalive(zombie) && zombie utility::function_4c656524ecb504d6("dance") && zombie.aicategory == "normal" && !zombie zombie_utils::function_bf1464d09f4e4b40()) {
        var_3eeee0a78e41d2ca = 0;
        var_caa67496e8434636 = zombie findoverridearchetype("animscript");

        if(isDefined(var_caa67496e8434636) && var_caa67496e8434636 != zombie getbasearchetype()) {
          var_3eeee0a78e41d2ca = 1;
        }

        if(zombie.disallow_knockdown || zombie.var_9759b16e41ec27bf || zombie namespace_b76ff2659823e89d::is_crawling() || zombie zombie_traverse::is_traversing()) {
          var_3eeee0a78e41d2ca = 1;
        }

        if(zombie.var_c41913aeafebae8d) {
          var_3eeee0a78e41d2ca = 1;
        }

        if(zombie.var_75df36ef28a0d2cc) {
          var_3eeee0a78e41d2ca = 1;
        }

        if(zombie namespace_5ab1d264026f6371::function_aa1319badace3306()) {
          var_3eeee0a78e41d2ca = 1;
        }

        if(!var_3eeee0a78e41d2ca) {
          zombie.var_c41913aeafebae8d = 1;
          zombie thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("dance", "dance_end", undefined, undefined, "dance_animating");
          zombie thread function_518da8be0ed6c20e();

          if(isPlayer(self)) {
            self.var_a8a61e674b65c069[self.var_a8a61e674b65c069.size] = zombie;
          }
        }
      }
    }

    wait 0.5;
  }
}

function function_518da8be0ed6c20e() {
  self endon(#"death");
  self waittill(#"dance_end");

  if(self) {
    self.var_c41913aeafebae8d = undefined;
  }
}

function function_4c556cb7f08cca60(misterPeeks) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(misterPeeks)) {
    return;
  }

  misterPeeks notify(#"hash_198abe1caaf58bb1");

  if(!isDefined(level.mary_paris_dance_party_throttle)) {
    level.mary_paris_dance_party_throttle = throttle::throttle_initialize("mary_paris_dance_party_throttle", 1, level.framedurationseconds);
  }

  var_266493faa440f098 = level.var_926e98bf69477553["super_mary_paris"].offhandweapon;

  if(isDefined(level.weaponmetadata[%"mary_paris"])) {
    if(!isDefined(level.weaponmetadata[%"mary_paris"].weaponobj)) {
      var_266493faa440f098 = makeweapon(level.weaponmetadata[%"mary_paris"].weapon);
      level.weaponmetadata[%"mary_paris"].weaponobj = var_266493faa440f098;
    } else {
      var_266493faa440f098 = level.weaponmetadata[%"mary_paris"].weaponobj;
    }
  }

  var_e90fdc184d2cc70d = misterPeeks.origin;
  damage_radius = level.zombie_augments[#"mary_paris_dance_party"].var_3f629d106ae69b5e ?? 500;
  var_8d2325a3c1b80415 = level.zombie_augments[#"mary_paris_dance_party"].var_ce52633d5d80aeb9 ?? 2.5;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(misterPeeks.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  damage = int(zombie_base_health * var_8d2325a3c1b80415);

  if(isDefined(level._effect["mary_paris_blast"])) {
    playFX(level._effect["mary_paris_blast"], var_e90fdc184d2cc70d);
  }

  var_da240dd623954f38 = getaiarrayinradius(var_e90fdc184d2cc70d, damage_radius);

  if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
    var_da240dd623954f38 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_da240dd623954f38, self);
  }

  var_a134472124fa2713 = spawnStruct();
  var_c99825ecdb04639c = var_da240dd623954f38.size;

  foreach(zombie in var_da240dd623954f38) {
    zombie dodamage(damage, var_e90fdc184d2cc70d, self, self, "MOD_ELEMENTAL_DARK", var_266493faa440f098, "none", undefined, 1073807360);
    throttle::throttle_wait_in_queue(level.mary_paris_dance_party_throttle, var_a134472124fa2713);
  }

  wait 0.25;

  foreach(var_f9ae0f1c401bed43 in self.var_a8a61e674b65c069) {
    if(isalive(var_f9ae0f1c401bed43)) {
      var_f9ae0f1c401bed43 asm_bb::bb_clearanimScripted();
      var_f9ae0f1c401bed43 notify(#"dance_end");
    }
  }

  wait_time = var_c99825ecdb04639c * level.framedurationseconds;
  wait wait_time;

  if(self) {
    callback::callback("field_upgrade_ended", {
      #ref: "super_mary_paris"});
  }
}

function function_ea27aba5dcce27b2(misterPeeks) {
  if(utility::flag("powerup_fire_sale_active")) {
    return;
  }

  if(level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5) {
    return;
  }

  var_b780e51eacfd004e = 9999;
  var_cdc19d9e45bbe388 = undefined;

  foreach(var_349a0723ed9ac19c in level.var_1bbb5557537e2c0c) {
    if(distancesquared(misterPeeks.origin, var_349a0723ed9ac19c.origin) <= 62500) {
      var_cdc19d9e45bbe388 = var_349a0723ed9ac19c;
      break;
    }
  }

  if(!isDefined(var_cdc19d9e45bbe388)) {
    return;
  }

  var_9af1667b5edcf3c1 = 0;

  if(!var_cdc19d9e45bbe388.var_f14b2b4820b635e7 && !var_cdc19d9e45bbe388.var_9870f882980ab31b) {
    var_cdc19d9e45bbe388 utility::callsharedfunc(#"zombie", #"hash_d66633c1e4eea8f1");
    var_9af1667b5edcf3c1 = 1;
  }

  if(var_9af1667b5edcf3c1) {
    while(isDefined(var_cdc19d9e45bbe388.mdl_magicbox.interact) && !var_cdc19d9e45bbe388.mdl_magicbox.interact function_45c212dce7227aa7()) {
      waitframe();
    }
  }

  if(var_cdc19d9e45bbe388.mdl_magicbox.interact) {
    if(!var_cdc19d9e45bbe388.mdl_magicbox.interact.var_6365ea93403efebd) {
      var_cdc19d9e45bbe388.mdl_magicbox.interact utility::callsharedfunc(#"zombie", #"hash_9fe34a33a01b0171", self, 1, 1);
    }

    if(utility::callsharedfunc(#"bgb", #"is_enabled", "wonderbar")) {
      self notify(#"hash_b0358cd4c78b6b45");
    }

    var_cdc19d9e45bbe388 thread function_b8794748bd7c7d6d();
  }
}

function function_b8794748bd7c7d6d() {
  level endon(#"game_ended");
  self endon(#"death");

  while(!self.mdl_magicbox.interact.var_6365ea93403efebd) {
    waitframe();
  }

  if(self.mdl_magicbox.interact) {
    while(self.mdl_magicbox.interact.var_6365ea93403efebd) {
      waitframe();
    }

    if(self && !self.var_f14b2b4820b635e7) {
      utility::callsharedfunc(#"zombie", #"hash_ba00127cec14a5b2");
    }
  }
}

function function_5775939bdd0aa412(sparams) {
  self endon(#"death_or_disconnect");

  if(!isDefined(sparams.zombie)) {
    return;
  }

  if(!isPlayer(self)) {
    return;
  }

  if(sparams.zombie.aicategory == "elite" || sparams.zombie.aicategory == "hvt" || sparams.zombie.aicategory == "boss") {
    return;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_arcane_fury")) {
    var_266493faa440f098 = level.var_926e98bf69477553["super_mary_paris"].offhandweapon;

    if(isDefined(level.weaponmetadata[%"mary_paris"])) {
      if(!isDefined(level.weaponmetadata[%"mary_paris"].weaponobj)) {
        var_266493faa440f098 = makeweapon(level.weaponmetadata[%"mary_paris"].weapon);
        level.weaponmetadata[%"mary_paris"].weaponobj = var_266493faa440f098;
      } else {
        var_266493faa440f098 = level.weaponmetadata[%"mary_paris"].weaponobj;
      }
    }

    cooldown = level.zombie_augments[#"mary_paris_arcane_fury"].var_fa84ddb5669828d5;
    cooldown *= 1000;
    procchance = level.zombie_augments[#"mary_paris_arcane_fury"].var_a2612c71420e96b8 ?? 1;
    procchance *= 100;

    if(!isDefined(self.var_5c871a39cc029d96)) {
      self.var_5c871a39cc029d96 = 0;
    }

    timenow = gettime();

    if(isDefined(sparams.zombie) && utility::percent_chance(procchance) && timenow - self.var_5c871a39cc029d96 >= cooldown) {
      center = sparams.zombie getcentroid();
      randomnumber = randomintrange(0, 7);

      if(!isDefined(self.var_46080659f132a436)) {
        self.var_46080659f132a436 = randomnumber;
      }

      switch (self.var_46080659f132a436) {
        case 0:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie brainrot::function_2fa96fd205e9d8f7(self);
          sparams.zombie namespace_6ee0225e858eb258::function_12aad532b17940ac(1);
          break;
        case 1:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie cryofreeze::function_78dcfeb8fef113fb(0, self, undefined, var_266493faa440f098, center);
          sparams.zombie namespace_f3bb0977006117b1::cryofreeze_ice_cloud(self);
          break;
        case 2:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie deadwire::function_97d4335963cfad58(0, self, undefined, var_266493faa440f098, center, "none", undefined, 1);
          break;
        case 3:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie napalmburst::function_2d2890b8aaa96ed4(0, self, undefined, var_266493faa440f098, center, "none", undefined, 1, 1);
          break;
        case 4:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie shadowvortex::function_7ebadea72ea922fb(0, self, undefined, var_266493faa440f098, center, "none", undefined, 0, 0, 1, 0);
          break;
        case 5:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie utility::callsharedfunc(#"shatterblast", #"hash_4086acd0fbc92388", 0, self, undefined, var_266493faa440f098, center, "none", undefined, 1, 1);
          break;
        case 6:
          self.var_46080659f132a436 = (self.var_46080659f132a436 + 1) % 7;
          sparams.zombie utility::callsharedfunc(#"lightray", #"hash_c333c3a1e7aa8b2d", 0, self, undefined, var_266493faa440f098, center, "none", undefined, 1, 1);
          break;
      }

      if(isDefined(self)) {
        self.var_5c871a39cc029d96 = gettime();
      }
    }
  }
}