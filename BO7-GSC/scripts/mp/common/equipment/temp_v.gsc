/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\temp_v.gsc
**************************************************/

#using scripts\mp\talking_gun.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using scripts\mp\common\equipment\temp_v_melee_superpower.gsc;
#using script_4f9ce8d249a99f4a;
#using script_75ec3104e260fc21;
#using script_9b5f893c39bde3a;
#using script_df8c162c8d4de02;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\supers;

#namespace temp_v;

function autoexec main() {
  init();
}

function init() {
  utility::flag_wait("supers_initialized");
  level.var_d52a93f172437f0e = spawnStruct();
  level.var_d52a93f172437f0e.powers = [];
  level.var_d52a93f172437f0e.perks = ["specialty_super_strength", "specialty_durability", "specialty_super_speed"];
  level.var_6f55f6808914970d = 0;
  namespace_db4775e8ecf1675f::function_752f0d0ab9b1a9c3();
  level._effect["superPower_teleportOut"] = loadfxasset("vfx_iw9_gameplay_theboys_teleport_out");
  game["dialog"]["supe_spotted"] = "game_ovld_spes";
  game["dialog"]["supe_lost"] = "game_ovld_spec";
  game["dialog"]["supe_killed"] = "game_ovld_sprk";
  audio_utility::snd_transient_load("mp_gamemode_temp_v");
  utility::flag_set("temp_v_initialized");
}

function function_ff1dfbcf5534407f() {
  thread hud_message::showsplash("super_temp_v" + "_pickup", undefined, self, undefined, undefined, undefined, 1);
}

function tempv_used() {
  thread function_1e26a9b95b8458a6();
  talking_gun::talkinggun_event(self, #"self_apply");
  return true;
}

function function_1e26a9b95b8458a6() {
  while(isDefined(self getheldoffhand()) && self getheldoffhand().basename == "tempv_mp") {
    waitframe();
  }

  if(isbrgamemode()) {
    self setclientomnvar("ui_super_warning", 1);
  }

  if(isDefined(level.var_6f55f6808914970d)) {
    level.var_6f55f6808914970d--;

    if(level.var_6f55f6808914970d < 0) {
      level.var_6f55f6808914970d = 0;
    }
  }

  self setscriptablepartstate("superpowers_aura", "on", 0);
  self setscriptablepartstate("superpowers_veins", "on", 0);
  self.var_4d00f2f3e96b6b1f = 1;
  thread function_eea5515229ac2389();
  thread function_806a4686b8251802();
  function_693c667ca3a39a81(self);
  thread function_7225b4958acb015d();
  thread function_26ce816a73591e6c();
  thread function_e6fcac382ffb54d6();
}

function tempv_end() {
  return true;
}

function function_3ace02579c729e18(mapname) {
  powerlist = ["super_teleport_deploy", "super_electric_discharge", "super_high_jump", "super_laser_charge"];

  if(level.mapname == "mp_bio_lab" || level.mapname == "mp_biobunker") {
    powerlist = ["super_electric_discharge", "super_laser_charge"];
  }

  return powerlist;
}

function function_7225b4958acb015d() {
  powerlist = function_3ace02579c729e18(level.mapname);
  randint = randomint(powerlist.size);
  powerref = powerlist[randint];
  forcepower = getDvar(@ "hash_18cc28f3820edbd6", "");

  if(forcepower != "") {
    if(forcepower == "teleport") {
      powerref = "super_teleport_deploy";
    } else if(forcepower == "electric") {
      powerref = "super_electric_discharge";
    } else if(forcepower == "jump") {
      powerref = "super_high_jump";
    } else if(forcepower == "laser") {
      powerref = "super_laser_charge";
    }
  }

  equipname = "equip_";
  postfix = getsubstr(powerref, 6);

  if(isbrgamemode()) {
    supers_mp::function_1f9b6b3c1d1f1404(0);
    equipname += postfix;
    br_pickups::_givebrsuper(equipname, powerref, 1);
  } else {
    perkpackage::perkpackage_giveoverridefieldupgrades(powerref);
    supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, 0);
  }

  superid = level.superglobals.staticsuperdata[powerref].id;
  self setclientomnvar("ui_field_upgrade_use", superid);
  supers_mp::showsuperremindersplash();
}

function function_2df383dc27a62e8e() {
  supers_mp::givesuper("super_melee_jugg", 0, 1);
}

function function_ec9445bc9b257a61() {
  perkpackage::perkpackage_giveoverridefieldupgrades("super_teleport_deploy");
}

function function_3d073d5ca1a1d52() {
  perkpackage::perkpackage_giveoverridefieldupgrades("super_electric_discharge");
}

function function_33b9d689a110effd() {
  perkpackage::perkpackage_giveoverridefieldupgrades("super_high_jump");
}

function function_b6bc6293e5bcfc9a() {
  perkpackage::perkpackage_giveoverridefieldupgrades("super_laser_charge");
}

function function_6fde086c9d1330d9(shouldfinish, dontclear, waitons, iskillstreak) {
  if(isDefined(waitons)) {
    if(isarray(waitons)) {
      utility::waittill_any_in_array(waitons);
    } else {
      self waittill(waitons);
    }
  }

  if(!iskillstreak) {
    if(shouldfinish) {
      supers_mp::superusefinished();
    }

    var_4fae722bf08ade0a = 0;
    superinfo = self.super;

    if(!isDefined(superinfo) || !supers_mp::function_91e817fdbacaef36(superinfo.staticdata.ref)) {
      var_4fae722bf08ade0a = 1;
    }

    if(!dontclear && !var_4fae722bf08ade0a) {
      supers_mp::clearsuper();

      if(utility::issharedfuncdefined(#"br", #"superslotcleanup")) {
        self[[utility::getsharedfunc(#"br", #"superslotcleanup")]]();
      }
    }

    if(isbrgamemode()) {
      self setclientomnvar("ui_super_warning", 0);
    }
  }

  self setscriptablepartstate("superpowers", "off", 0);
  self setscriptablepartstate("superpowers_aura", "off", 0);
  self setscriptablepartstate("heroDiveVfx", "off", 0);
  self.var_4d00f2f3e96b6b1f = 0;

  if(getdvarint(@ "hash_93804fe50a4ddeab", 0) && !iskillstreak) {
    utility::delaythread(0.25, &function_267deb6777eaae09);
  }

  self notify(#"temp_v_finished");
}

function function_267deb6777eaae09() {
  if(isbrgamemode()) {
    br_pickups::_givebrsuper("equip_temp_v", "super_temp_v", 1);
    return;
  }

  perkpackage::perkpackage_giveimmediate("super_temp_v");
}

function function_b7343920dad0c81e(equipmentref) {
  if(!isDefined(equipmentref)) {
    return 0;
  }

  switch (equipmentref) {
    case #"hash_5b20a7c66514f7c":
    case #"hash_20be479cff1234e3":
    case #"hash_6cb9c4c2ee706f5d":
    case #"hash_fc0d3d954c29e3ec":
      return 1;
    default:
      return 0;
  }
}

function function_be5cc04b5e1bf105(instance) {
  if(!level.tempv_enabled) {
    return;
  }

  var_913d243662739028 = undefined;
  dropchance = getdvarint(@ "hash_f15bc465eb216c3e", 5);

  switch (instance.type) {
    case #"hash_19ba8d41970911ad":
      dropchance = getdvarint(@ "hash_202437d366ab08bf", 50);
      break;
    default:
      if(issubstr(instance.type, "br_loot_cache")) {
        dropchance = getdvarint(@ "hash_2f77de10bafc6229", 25);
      }

      if(getdvarint(@ "hash_1c4ecb2e31a1b8e8", 0)) {
        dropchance = 0;
      }

      break;
  }

  forcedrop = getdvarint(@ "hash_69e3493c0e7dc860", 0);
  var_913d243662739028 = undefined;
  var_eeae197a9d1d6773 = getdvarint(@ "hash_a0594edd74c2cd34", 100);

  if(level.var_6f55f6808914970d < var_eeae197a9d1d6773) {
    droproll = randomintrange(1, 100);

    if(forcedrop || dropchance > 0 && droproll <= dropchance) {
      level.var_6f55f6808914970d++;
      var_913d243662739028 = "brloot_super_temp_v";
    }
  }

  return var_913d243662739028;
}

function private function_eea5515229ac2389() {
  self endon(#"disconnect");
  self visionsetnakedforplayer("battlerage-low-health", 0.5);
  utility::waittill_any_timeout(0.2, "death");
  self visionsetnakedforplayer("", 0.5);
}

function private function_806a4686b8251802() {
  self endon(#"disconnect");
  utility::waittill_any_timeout(1, "death");
  self setscriptablepartstate("superpowers_veins", "off", 0);
}

function private function_693c667ca3a39a81(player) {
  if(!isbrgamemode()) {
    return;
  }

  if(!getdvarint(@ "hash_ab08e8567915abb8", 1)) {
    return;
  }

  bountysettings = spawnStruct();
  bountysettings.var_e73a01c81013d4fe = "NONE";
  bountysettings.var_bc30c84910a7bec5 = "QUEST_CIRCLE";
  bountysettings.inworld = 0;
  bountysettings.var_897dae3075ed501f = "TempV_Br";
  bountysettings.var_4c1d4313364e4ff9 = "hud_icon_power_temp_v";
  bountysettings.circleradius = getdvarint(@ "hash_e232615a13615b53", 1000);
  bountysettings.circleupdatetime = getdvarint(@ "hash_c3c506f46b023d34", 5);
  bountysettings.var_af4505e4e9f04c8c = &function_c722ee2b299ce541;
  bountysettings.var_336e74ebcca5f960 = &function_77b9e7f4c9ad44c3;
  bountysettings.var_9374f11a08ddd4db = &function_6275b000dce0746b;
  bountysettings.bountytimeout = 0;
  bountysettings.priority = 1;
  namespace_46a68a2fbc49b599::function_53f805be5f836a5(player, bountysettings);
}

function function_c722ee2b299ce541(bountysettings, playerentering) {
  if(!isDefined(playerentering.var_6dab2c72b07711a5)) {
    playerentering.var_6dab2c72b07711a5 = 0;
  }

  playerentering.var_6dab2c72b07711a5++;

  if(!function_c90db7672de85369(playerentering, bountysettings)) {
    return;
  }

  playerentering.var_affb6d9b36d1dc69 = gettime();
  br_public::brleaderdialogplayer("supe_spotted", playerentering, 1, 0, undefined, undefined, "dx_br_bds4_");
}

function function_77b9e7f4c9ad44c3(bountysettings, playerexiting) {
  playerexiting.var_6dab2c72b07711a5--;

  if(playerexiting.var_6dab2c72b07711a5 <= 0) {
    playerexiting.var_6dab2c72b07711a5 = 0;
  }

  if(!function_c90db7672de85369(playerexiting, bountysettings, 1)) {
    return;
  }

  playerexiting.var_affb6d9b36d1dc69 = gettime();

  if(isDefined(bountysettings.player) && !bountysettings.player player::isreallyalive()) {
    br_public::brleaderdialogplayer("supe_killed", playerexiting, 1, 0, undefined, undefined, "dx_br_bds4_");
    return;
  }

  br_public::brleaderdialogplayer("supe_lost", playerexiting, 1, 0, undefined, undefined, "dx_br_bds4_");
}

function function_c90db7672de85369(var_4d117a6fe0f54f2c, bountysettings, var_deaac1950a9b8306) {
  if(!getdvarint(@ "hash_3f710c257c1c6fb2", 1)) {
    return false;
  }

  if(!isDefined(var_4d117a6fe0f54f2c)) {
    return false;
  }

  if(isDefined(var_4d117a6fe0f54f2c) && var_4d117a6fe0f54f2c.team == bountysettings.player.team) {
    return false;
  }

  if(isDefined(var_4d117a6fe0f54f2c.var_affb6d9b36d1dc69)) {
    timediff = (gettime() - var_4d117a6fe0f54f2c.var_affb6d9b36d1dc69) / 1000;

    if(timediff <= getdvarint(@ "hash_1b11c351d93c1126", 5)) {
      return false;
    }
  }

  if(var_deaac1950a9b8306) {
    if(var_4d117a6fe0f54f2c.var_6dab2c72b07711a5 > 0) {
      return false;
    }
  } else if(var_4d117a6fe0f54f2c.var_6dab2c72b07711a5 > 1) {
    return false;
  }

  return true;
}

function function_6275b000dce0746b(bountysettings) {
  level endon(#"game_ended");
  bountysettings endon(#"bounty_end");
  bountysettings.player utility::waittill_any("death_or_disconnect", "enter_live_ragdoll", "successful_exfil", "map_to_map_warp", "temp_v_finished");
  namespace_46a68a2fbc49b599::function_ff03af53628b9e5c(bountysettings, 1, 2);
}

function function_26ce816a73591e6c() {
  self endon(#"temp_v_finished");
  self endon(#"disconnect");
  level endon(#"game_ended");
  utility::waittill_any("death", "unset_super");
  thread function_6fde086c9d1330d9(0, 1);
}

function function_e6fcac382ffb54d6() {
  self endon(#"temp_v_finished");
  self endon(#"disconnect");
  level waittill(#"game_ended");
  thread function_6fde086c9d1330d9(0, 1);
}