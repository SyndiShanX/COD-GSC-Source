/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\temp_v_melee_superpower.gsc
************************************************************/

#using scripts\mp\killstreaks\white_phosphorus.gsc;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\class;
#using scripts\mp\equipment\gas_grenade;
#using scripts\mp\gametypes\common;
#using scripts\mp\supers;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\weapons;

#namespace temp_v_melee_superpower;

function autoexec main() {
  function_752f0d0ab9b1a9c3();
}

function function_752f0d0ab9b1a9c3() {
  utility::flag_wait("temp_v_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_melee_jugg", undefined, undefined, &function_40df97bd4f30eb02, &function_a006212091889235, undefined, undefined, undefined);

  if(!isDefined(level.var_d52a93f172437f0e)) {
    return;
  }

  if(!isDefined(level.var_d52a93f172437f0e.powers)) {
    return;
  }

  level.var_d52a93f172437f0e.powers["melee"] = function_16ed0ae74360ebff();
}

function function_16ed0ae74360ebff() {
  config = spawnStruct();
  config.maxhealth = 1000;
  config.startinghealth = config.maxhealth;
  config.movespeedscalar = getdvarfloat(@ "hash_8e4a9b19254b5834", 0.5);
  config.maxvehicledamagedivisor = 3;
  config.classstruct = function_b912194eddbbf50c();
  config.allowscallback = &function_a7d0ff25bef55543;
  config.perks = ["specialty_huntmaster", "specialty_tac_resist", "specialty_hustle", "specialty_eod"];
  return config;
}

function function_25c0460b9832efe5() {
  assert(isDefined(level.var_d52a93f172437f0e.powers["<dev string:x24>"]));
  return level.var_d52a93f172437f0e.powers["melee"];
}

function function_a7d0ff25bef55543(isactivated) {
  if(isactivated) {
    blockedvalues = ["ads", "weapon_switch", "weapon_pickup", "weapon_switch_clip", "reload"];
    val::set_array("melee_superpower", blockedvalues, 0);
    return;
  }

  val::reset_all("melee_superpower");
}

function function_40df97bd4f30eb02() {
  assert(player::isreallyalive(self));
  self.var_9d06c5b5a931f6e = 1;
  gas_grenade::gas_updateplayereffects();
  var_8854c111a342e9ad = function_25c0460b9832efe5();
  var_48ad84fa35e3ae21 = spawnStruct();
  var_48ad84fa35e3ae21.config = var_8854c111a342e9ad;
  var_48ad84fa35e3ae21.prevhealth = self.health;
  var_48ad84fa35e3ae21.maxhealth = self.maxhealth;
  var_48ad84fa35e3ae21.prevspeedscale = self.playerstreakspeedscale ?? 0;
  var_48ad84fa35e3ae21.maskomnvar = "ui_gas_mask_juggernaut";
  self.maxhealth = var_8854c111a342e9ad.maxhealth;
  self.health = var_8854c111a342e9ad.startinghealth;
  weapons::function_7cc000a4d4bc9a60();
  weapons::savetogglescopestates();
  weapons::savealtstates();

  if(isDefined(level.clearbrinventory)) {
    self[[level.clearbrinventory]]();
  }

  self.lastdroppableweaponobj = undefined;

  if(isDefined(var_8854c111a342e9ad.classstruct)) {
    var_48ad84fa35e3ae21.prevclass = self.lastclass;
    var_48ad84fa35e3ae21.prevclassstruct = self.classstruct;
    class::loadout_updateclass(var_8854c111a342e9ad.classstruct, "superpower");
    class::preloadandqueueclassstruct(var_8854c111a342e9ad.classstruct, 1, 1);
    class::giveloadout(self.team, "superpower", 0, 1);
  }

  foreach(perk in var_8854c111a342e9ad.perks) {
    perk::giveperk(perk);
  }

  self[[var_8854c111a342e9ad.allowscallback]](1);
  white_phosphorus::enableloopingcoughaudiosupression();
  self.playerstreakspeedscale = var_8854c111a342e9ad.movespeedscalar;

  if(!common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
    common::function_ac4bf3256b2545e3("playerStreakSpeedScale", self.playerstreakspeedscale);
    common::function_a6a0ecdb12c8e351(2);
  }

  weapons::updatemovespeedscale();
  self.var_4660c0da6500ff79 = var_48ad84fa35e3ae21;
  function_288fada94065b666();
  killstreak_utility::function_bea4bda17e40ffb0(self);
  self notify(#"hash_16882e32beefd8f8", "melee");
  thread function_c4fd8d4d021a4eab();
  thread function_9897f67479247e52();
  thread function_8577e7dc8756ac0d();
  thread function_fb59c2b75825aa3b(self.var_4660c0da6500ff79);
  damage_effects::onexitdeathsdoor(1);
}

function function_b912194eddbbf50c() {
  classstruct = class::loadout_getclassstruct();
  classstruct.loadoutarchetype = "archetype_assault";
  classstruct.loadoutprimary = "iw9_me_superfists_mp";
  classstruct.loadoutsecondary = "none";
  classstruct.loadoutequipmentprimary = "equip_throwing_knife";
  return classstruct;
}

function function_c4fd8d4d021a4eab() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self waittill(#"death");
  function_a006212091889235();
}

function function_9897f67479247e52() {
  self endon(#"disconnect");
  self endon(#"hash_5e5810522b7507e5");
  level waittill(#"game_ended");
  self.maxhealth = self.var_4660c0da6500ff79.prevmaxhealth;
  self.health = self.var_4660c0da6500ff79.prevhealth;
  function_a006212091889235();
}

function function_8577e7dc8756ac0d() {
  level endon(#"game_ended");
  self endon(#"hash_5e5810522b7507e5");
  var_4660c0da6500ff79 = self.var_4660c0da6500ff79;
  self waittill(#"disconnect");

  if(isDefined(self)) {
    self.maxhealth = var_4660c0da6500ff79.prevmaxhealth;
    self.health = var_4660c0da6500ff79.prevhealth;
  }
}

function function_288fada94065b666() {
  self notify(#"hash_800924e652cea843");
  var_4660c0da6500ff79 = self.var_4660c0da6500ff79;

  if(!isDefined(self.var_56d4bd2096333b03) && !isDefined(self.var_ec6771e3aa5eb9cb)) {
    self.var_56d4bd2096333b03 = "mask_on";
    self.var_ec6771e3aa5eb9cb = 1;
  }

  self setclientomnvar("ui_assault_suit_on", 0);
  killstreak_utility::function_d546aaa588f088c3("juggernaut", self.var_56d4bd2096333b03);
  self setclientomnvar(var_4660c0da6500ff79.maskomnvar, self.var_ec6771e3aa5eb9cb);
}

function function_c5076d9e81480e51(var_4660c0da6500ff79, retainstate) {
  self notify(#"hash_5e4d085eb53ed027");

  if(!retainstate) {
    self.var_56d4bd2096333b03 = undefined;
    self.var_ec6771e3aa5eb9cb = undefined;
  }

  killstreak_utility::function_d546aaa588f088c3("juggernaut", "off");
  self setclientomnvar(var_4660c0da6500ff79.maskomnvar, 0);
}

function function_a006212091889235() {
  if(!isDefined(self)) {
    return;
  }

  assert(self.var_9d06c5b5a931f6e);
  assert(isDefined(self.var_4660c0da6500ff79));
  self notify(#"tempV_end");
  var_4660c0da6500ff79 = self.var_4660c0da6500ff79;
  var_8854c111a342e9ad = var_4660c0da6500ff79.config;
  self.musicplaying = undefined;
  self.var_c6ec5306170d4f28 = undefined;
  self.var_9a17b6833b49f11 = undefined;
  function_c5076d9e81480e51(self.var_4660c0da6500ff79);
  self[[var_8854c111a342e9ad.allowscallback]](1);
  killstreak_utility::function_c463ddccb4054cc2(self);

  if(player::isreallyalive(self)) {
    self.maxhealth = var_4660c0da6500ff79.prevmaxhealth;
    self.health = var_4660c0da6500ff79.prevhealth;
    white_phosphorus::disableloopingcoughaudiosupression();

    if(isDefined(var_8854c111a342e9ad.classstruct)) {
      class::respawnitems_assignrespawnitems(var_4660c0da6500ff79.respawnitems);
      class::giveloadout(self.team, var_4660c0da6500ff79.prevclass, 0, 1, 1);
    }

    foreach(perk, unused in var_8854c111a342e9ad.perks) {
      perk::removeperk(perk);
    }
  }

  self.playerstreakspeedscale = var_4660c0da6500ff79.prevspeedscale;

  if(!common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
    common::function_ac4bf3256b2545e3("playerStreakSpeedScale", self.playerstreakspeedscale);
    common::function_a6a0ecdb12c8e351(2);
  }

  weapons::updatemovespeedscale();
  self.var_4660c0da6500ff79 = undefined;
  self.var_9d06c5b5a931f6e = undefined;
}

function function_fb59c2b75825aa3b(var_4660c0da6500ff79) {
  self endon(#"juggernaut_end");
  self endon(#"hash_a35808f532d8b26c");
  level endon(#"game_ended");
  startinghealth = self.health;
  stage1damage = startinghealth - startinghealth * 0.1;
  stage2damage = startinghealth - startinghealth * 0.35;
  stage3damage = startinghealth - startinghealth * 0.6;
  stage4damage = startinghealth - startinghealth * 0.85;
  overlaystate = 1;
  var_ccc1d6bc36da0c72 = overlaystate;
  overlaystatelabel = "mask_on";

  while(true) {
    utility::waittill_any("damage", "jugg_health_regen");

    if(self.health <= stage4damage) {
      overlaystatelabel = "mask_damage_critical";
      overlaystate = 5;
    } else if(self.health <= stage3damage) {
      overlaystatelabel = "mask_damage_high";
      overlaystate = 4;
    } else if(self.health <= stage2damage) {
      overlaystatelabel = "mask_damage_med";
      overlaystate = 3;
    } else if(self.health <= stage1damage) {
      overlaystatelabel = "mask_damage_low";
      overlaystate = 2;
    } else {
      overlaystatelabel = "mask_on";
      overlaystate = 1;
    }

    if(var_ccc1d6bc36da0c72 != overlaystate) {
      killstreak_utility::function_d546aaa588f088c3("juggernaut", overlaystatelabel);
      self setclientomnvar(var_4660c0da6500ff79.maskomnvar, overlaystate);
      var_ccc1d6bc36da0c72 = overlaystate;
      self.var_56d4bd2096333b03 = overlaystatelabel;
      self.var_ec6771e3aa5eb9cb = overlaystate;
    }
  }
}