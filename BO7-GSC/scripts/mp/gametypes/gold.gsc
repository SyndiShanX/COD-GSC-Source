/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\gold.gsc
*****************************************/

#using script_11083f13727030d8;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\obj_moneypile;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\spawnlogic;
#using scripts\mp\weapons;

#namespace gold;

function main() {
  level.allowed = [];
  level.allowed[0] = game_utility::getgametype();
  level.allowed[1] = "moneypile";
  level.initializematchrules = &initializematchrules;
  level.var_ce73b67dce91932f = &function_ce73b67dce91932f;
  level.var_80fc5721e023ef12 = &function_80fc5721e023ef12;
  level.var_6c0fd614c6d78971 = &function_6c0fd614c6d78971;
  function_1abdd9f9d9c19875();
  thread function_9c86bfe89aa6579a();
}

function function_1abdd9f9d9c19875() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  gameobjects::main(level.allowed);
  [[level.initializematchrules]]();
  [[level.var_ce73b67dce91932f]]();
  [[level.var_80fc5721e023ef12]]();
  utility::flag_init("axis_team_steal_splash_appeared");
  utility::flag_init("allies_team_steal_splash_appeared");
  utility::flag_init("axis_team_winning_splash_appeared");
  utility::flag_init("allies_team_winning_splash_appeared");
  level.var_d26b0e3f803ec32f = &function_d26b0e3f803ec32f;
  [[level.var_6c0fd614c6d78971]]();
  callback::add(#"hash_244314ef9125e636", &function_8314535b81f548e);
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
}

function function_d26b0e3f803ec32f(team) {
  assert(isDefined(team));
  return level.enemyscoretoshowwinningsplash <= getteamscore(team);
}

function private function_9c86bfe89aa6579a() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  waittillframeend();
  audio_utility::snd_transient_load("mp_gametype_goldrush_t10");
}

function private function_6c0fd614c6d78971() {
  level._effect[level.var_e9d91ab6993713e2["pickup"]] = loadfxasset(level.var_e9d91ab6993713e2["pickup"]);
  level._effect[level.var_e9d91ab6993713e2["deposit"]] = loadfxasset(level.var_e9d91ab6993713e2["deposit"]);
  level._effect[level.var_e9d91ab6993713e2["full_constant"]] = loadfxasset(level.var_e9d91ab6993713e2["full_constant"]);
}

function private function_8314535b81f548e(deathdata) {
  victim = deathdata.victim;
  attacker = deathdata.attacker;

  if(!deathdata.iskillstreakweapon || weapon::function_1344ad15d2d7bd21(deathdata.objweapon)) {
    var_235d2b5a070622ce = 1;
  }

  if(!victim.oob || victim.currentmoney <= 0) {
    function_591e72618a660e90(victim, attacker);
    level thread function_405858a21f7da3c7(victim, attacker, var_235d2b5a070622ce);
  }
}

function function_ce73b67dce91932f() {
  level.teambase = 1;
  level.var_e2987972c7026904 = 0;
  level.var_df36669d60a1c27d = 0;
  level.var_b21bcfd0a5f56683 = &"hash_38e3e07d46e7b957";
  level.var_e4ed3b7ce2e6e108 = "ui_icon_waypoint_team_gold";
  level.var_4782e97bc813ce69 = "ui_icon_waypoint_team_gold";
  level.var_d3fe1cf63a25c118 = "ui_icon_waypoint_enemy_gold";
  level.var_674509b9ea020e25 = "ui_icon_waypoint_neutral_gold";
  level.iconlocked = "ui_icon_waypoint_neutral_gold";
  level.var_b26aa29dc5ad3fe9 = "ui_icon_minimap_gametype_gold_bar";
  level.var_7ca91561c2f5356b = 1;
  level.var_8fb3c8906953b58f = [10, 20];
  level.var_de7667cb06d02ed5 = "gold_secure";
  level.var_eb58d82511ece602 = "gold_collected";
  level.var_cbfb7a2188d1f893 = "objective_kills";
  level.var_4a31452dd5884868 = "team_moneypile";
  level.var_6e84928eee853b5 = "team_moneypile_custom_trigger";
  level.var_5aa15e433ab5fb72 = "neutral_moneypile";
  level.var_d21713b4df20128b = "neutral_moneypile_custom_trigger";
  level.var_9be4fc75b4c09f7c = "splash_global_gold_steal";
  level.var_fb58f9f41b70180f = "gold_secure_gold";
  level.var_7844fdba6ab571e = "gold_oob";
  level.var_e2c3bb3b92645165 = #"mode_gold_carrier_kill";
  level.var_5083bb8c7321f137 = #"hash_7ddf4c34c1b1fcf0";
  level.var_bcf24f09aa171077 = [];
  level.var_bcf24f09aa171077 = ["t10_loot_gold_bar_gr_01", "t10_loot_gold_bar_gr_02", "t10_loot_gold_bar_gr_03", "t10_loot_gold_bar_gr_04", "t10_loot_gold_bar_gr_05", "t10_loot_gold_bar_gr_06"];
  level.var_8d36f3f9b102113d = [];
  level.var_8d36f3f9b102113d["showFriendlyPileSplash"] = "gold_friendly_base";
  level.var_8d36f3f9b102113d["showEnemyPileSplash"] = "gold_enemy_base";
  level.var_8d36f3f9b102113d["enemyWinning"] = "gold_enemy_winning";
  level.var_8d36f3f9b102113d["newPile"] = "gold_new_pile";
  level.var_8d36f3f9b102113d["allSecured"] = "gold_all_secured";
  level.var_e6bf8af9664dad5 = "uin_goldrush_t10_new_goldpile_unlocking";
  level.var_5a33157553cea407 = "uin_goldrush_t10_enter_locked_goldpile_zone";
  level.var_1c4afdc2ab0461c1 = "amb_emt_goldrush_t10_cash_single_goldbar";
  level.var_da2bc8b4af672c85 = "amb_emt_goldrush_t10_cash_last_goldbar";
  level.var_26b3c0d764a9f840 = "amb_emt_goldrush_t10_collect_single_goldbar";
  level.var_93c3a8f9411b63f0 = "amb_emt_goldrush_t10_collect_last_goldbar";
  level.var_353e2c3d8e6a7847 = "amb_emt_goldrush_t10_collect_bag_goldbars";
  level.var_cee1359744ddbca8 = "amb_emt_goldrush_t10_dropping_goldbars";
  level.var_d6d4aeac736fb4cc = "amb_emt_goldrush_t10_dropping_some_goldbars";
  level.var_f611366fc57edb2c = "amb_emt_goldrush_t10_goldbar_bag_empty";
  level.var_51a2ccca9b7ac32a = "amb_emt_goldrush_t10_goldbar_bag_full";
  level.var_e9d91ab6993713e2["pickup"] = "vfx_misc_gold_pickup_vm";
  level.var_e9d91ab6993713e2["deposit"] = "vfx_misc_gold_deposit_vm";
  level.var_e9d91ab6993713e2["full_constant"] = "vfx_misc_gold_full_constant_vm";
  level.var_50f346589867491c = 5;
  level.var_c2e2d3a4caab63a6 = % "hash_144ef7e6ad7bc96d";
  level.var_7e9b2a787d0f71bd = &"t10_mp_ingame_only/gold_vault_enemy";
  level.var_c6a0a0f4f86321c2 = &function_c6a0a0f4f86321c2;
}

function function_80fc5721e023ef12() {
  level.onstartgametype = &onstartgametype;
  level.onplayerconnect = &onplayerconnect;
  level.getspawnpoint = &getspawnpoint;
  level.onnormaldeath = &onnormaldeath;
  level.modeonspawnplayer = &onspawnplayer;
  level.modeonsuicidedeath = &onsuicidedeath;
  level.weapondropfunction = &dropweaponfordeath;
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
  level.maxplayermoney = getmatchrulesdata("goldData", "maxPlayerMoney");
  level.neutralcapturetime = getmatchrulesdata("goldData", "neutralCaptureTime");
  level.enemycapturetime = getmatchrulesdata("goldData", "enemyCaptureTime");
  level.neutralpilecount = getmatchrulesdata("goldData", "neutralPileCount");
  level.neutralpilechangetimer = getmatchrulesdata("goldData", "neutralPileChangeTimer");
  level.teampiledroptime = getmatchrulesdata("goldData", "teamPileDropTime");
  level.neutralpiletimelimit = getmatchrulesdata("goldData", "neutralPileTimeLimit");
  level.goldbarsheavyweightminvalue = getmatchrulesdata("goldData", "goldBarsHeavyWeightMinValue");
  level.timerbeforesamesplashappears = getmatchrulesdata("goldData", "timerBeforeSameSplashAppears");
  level.enemyscoretoshowwinningsplash = getmatchrulesdata("goldData", "enemyScoreToShowWinningSplash");
  level.var_471f1a545f8521b5 = getdvarint(@ "hash_a873e2e4b528c415", 0);
  level.var_cfdcb4e20e25882f = getdvarint(@ "hash_aa61e0e36556e09a", 0);
  level.var_b55918660991d543 = getdvarint(@ "hash_5d5fb66059794f02", 0);
}

function onstartgametype() {
  function_fe0cd175b30cbcc9();

  level thread function_fd236218a5dcd5d1();
  level thread function_a6b22ac54ca0dbb9();
  level thread function_47e27b20fe66139b();
  level thread function_65eaf2b77ccdf48e();

  thread function_8f785e8d0f3d0229();
}

function function_fe0cd175b30cbcc9() {
  setomnvar("ui_objective_timer_stopped", 1);
  setomnvar("ui_hardpoint_timer", 0);
  setclientnamemode("auto_change");

  foreach(teamname in level.teamnamelist) {
    game_utility_mp::setobjectivehinttext(teamname, level.var_b21bcfd0a5f56683);
  }

  initspawns();
  function_61b2a7a219cd9b8a();
  setupwaypointicons();
  thread function_b290171afa301303();
  thread function_f387980759071ba5();
  thread function_28f0583207f13454();
}

function function_f387980759071ba5() {
  gametype = game_utility::getgametype();

  if(gametype == "gold") {
    var_acaf1e8948ce6a08 = getscriptablearray("scriptable_t10_military_stash_crate_enemy_gr", #classname);
    var_64bf4aae8676716d = getscriptablearray("scriptable_t10_military_stash_crate_ally_gr", #classname);

    if(!var_acaf1e8948ce6a08 || !var_64bf4aae8676716d) {
      return;
    }

    var_acaf1e8948ce6a08[0].ownerteam = "axis";
    var_64bf4aae8676716d[0].ownerteam = "allies";
    var_acaf1e8948ce6a08[0] setscriptablepartstate("base", "teamselect");
    var_64bf4aae8676716d[0] setscriptablepartstate("base", "teamselect");
  }
}

function onplayerconnect(player) {
  function_2b96676da43759c2(player);
  player thread function_5d22ac46bde75cab(0);
}

function function_2b96676da43759c2(player) {
  player.playerid = player getentitynumber();
  player.isscoring = 0;
  player thread monitorjointeam();
  player.currentmoney = 0;
  player.var_6fdc4c69e3b7fc19 = 0;
  player.maxmoney = level.maxplayermoney;
  player.var_49d17525d38fdbaa = 0;
  player.var_b8c5a17122756db0 = 0;
  player.var_7d81be269d9de7f3 = 0;
  player stats::setextrascore0(player.pers[level.var_de7667cb06d02ed5] ?? 0, level.var_de7667cb06d02ed5);
  player stats::setextrascore1(player.pers[level.var_eb58d82511ece602] ?? 0, level.var_eb58d82511ece602);
  player stats::setextrascore2(player.pers[level.var_cbfb7a2188d1f893] ?? 0, level.var_cbfb7a2188d1f893);
  player setclientomnvar("ui_max_gold", player.maxmoney);
  player setclientomnvar("ui_hud_carried_item_index", level.var_7ca91561c2f5356b);
}

function onspawnplayer(revivespawn) {
  function_eb6d305a934b7671(revivespawn);
}

function function_9a8c58fb5d82d867(var_8d05f30e445f6cea) {
  self endon(#"gold_deposited");
  utility::waittill_any("death_or_disconnect");

  if(self && var_8d05f30e445f6cea) {
    stopfxontagforclients(utility::getfx(level.var_e9d91ab6993713e2["full_constant"]), var_8d05f30e445f6cea, "tag_origin", self);
    var_8d05f30e445f6cea delete();
  }
}

function function_eb6d305a934b7671(revivespawn) {
  playerteamflag = self.team == "axis" ? "axis_team_steal_splash_appeared" : "allies_team_steal_splash_appeared";

  if(!utility::flag(playerteamflag)) {
    hud_message::function_ef4318a0090caa0f(#"hash_80e21ea029970929");
  }

  if(self.var_7d81be269d9de7f3) {
    hud_message::function_78fedf6f526825f4(level.var_7844fdba6ab571e, level.gametypebundle.var_e662dd7f27d462eb);
    self.var_7d81be269d9de7f3 = 0;
  }

  self setclientomnvar("ui_hide_individual_progress", 1);
  self setclientomnvar("ui_gold", 0);
  self setclientomnvar("ui_hud_carried_item_count", 0);
  self setclientomnvar("ui_gold_gained", 0);
  self setclientomnvar("ui_gold_pop_inventory", 0);
  self.var_5d683e52c5add533 = 1;
  self.var_49d17525d38fdbaa = 0;
  self.var_94e40a5960ec5c1e = 0;
  self.var_6fdc4c69e3b7fc19 = 0;
  self.var_dcec75b2bbaa39ab++;
}

function onsuicidedeath(victim) {
  function_f70f4e5477ecdd7f(victim);
}

function function_f70f4e5477ecdd7f(victim) {
  self setclientomnvar("ui_gold", 0);
  self setclientomnvar("ui_hud_carried_item_count", 0);

  if(victim.oob && victim.currentmoney > 0) {
    victim function_fdb70b73ed6f2bdd();
    return;
  }

  level thread function_405858a21f7da3c7(victim);
}

function onnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  function_6c4abc3cd05a0d7c(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);
}

function function_6c4abc3cd05a0d7c(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon) {
  common::oncommonnormaldeath(victim, attacker, lifeid, meansofdeath, objweapon, iskillstreakweapon);

  if(victim.oob && victim.currentmoney > 0) {
    victim function_fdb70b73ed6f2bdd();
    return;
  }

  foreach(moneypile in level.var_cbb41794da6171c2) {
    var_63657308249ee192 = distancesquared(moneypile.origin, attacker.origin) < 105625;

    if(var_63657308249ee192) {
      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
        if(isDefined(attacker.leaderboarddata[level.var_cbfb7a2188d1f893])) {
          attacker.leaderboarddata[level.var_cbfb7a2188d1f893] += 1;
        }

        if(isDefined(level.leaderboardfunc[level.var_cbfb7a2188d1f893])) {
          [[level.leaderboardfunc[level.var_cbfb7a2188d1f893]]](attacker, 1);
        }

        assert(isint(1) || isfloat(1), "<dev string:x24>");

        if(isDefined(attacker.pers[level.var_cbfb7a2188d1f893])) {
          attacker.pers[level.var_cbfb7a2188d1f893] += 1;
        }
      }

      attacker stats::setextrascore2(attacker.pers[level.var_cbfb7a2188d1f893]);
      break;
    }
  }
}

function function_fdb70b73ed6f2bdd() {
  if(self.var_6fdc4c69e3b7fc19 > 0) {
    enemypile = undefined;

    foreach(moneypile in level.var_9df6acf7b55732d0) {
      if(moneypile.ownerteam != self.team && moneypile.ownerteam != "neutral") {
        enemypile = moneypile;
        break;
      }
    }

    enemypile.currentmoney += self.var_6fdc4c69e3b7fc19;
    obj_moneypile::function_3a0a8ebf10d60239(enemypile);
    self.var_7d81be269d9de7f3 = 1;
  }

  function_b7678d37022afe8a(0);
}

function dropweaponfordeath(attacker, smeansofdeath, weaponoverride, damage) {
  function_43e09cc220540096(attacker, smeansofdeath, weaponoverride, damage);
}

function function_43e09cc220540096(attacker, smeansofdeath, weaponoverride, damage) {
  foreach(moneypile in level.var_9df6acf7b55732d0) {
    if(int(distance(self.origin, moneypile.origin)) <= 200) {
      return;
    }
  }

  weapons::dropweaponfordeath(attacker, smeansofdeath, weaponoverride, damage);
}

function function_61b2a7a219cd9b8a() {
  level.goldbars = [];

  for(i = 0; i < 20; i++) {
    visuals = spawn("script_model", (0, 0, 0));
    visuals setModel(level.var_bcf24f09aa171077[0]);
    visuals scriptmodelplayanim("mp_dogtag_spin");
    visuals setscriptablepartstate("visibility", "hide", 0);
    visuals setasgametypeobjective();
    trigger = spawn("trigger_radius", (0, 0, 0), 0, 32, 32);
    trigger.targetname = "trigger_gold";
    trigger hide();
    var_16244057310fb203 = spawnStruct();
    var_16244057310fb203.type = "useObject";
    var_16244057310fb203.curorigin = trigger.origin;
    var_16244057310fb203.entnum = trigger getentitynumber();
    var_16244057310fb203.var_8918a79fc8688ae5 = 0;
    var_16244057310fb203.visuals = visuals;
    var_16244057310fb203.offset3d = (0, 0, -16);
    var_16244057310fb203.trigger = trigger;
    var_16244057310fb203.trigger enablelinkTo();
    var_16244057310fb203.triggertype = "proximity";
    var_16244057310fb203 gameobjects::allowuse("none");
    level.goldbars[level.goldbars.size] = var_16244057310fb203;
  }
}

function function_efc5c00ab58b1afd() {
  var_d33829f0b3594d67 = level.goldbars[0];

  foreach(goldbar in level.goldbars) {
    if(goldbar.interactteam == "none") {
      var_d33829f0b3594d67 = goldbar;
      break;
    }

    if(goldbar.var_8918a79fc8688ae5 < 3) {
      var_d33829f0b3594d67 = goldbar;
    }
  }

  var_d33829f0b3594d67 notify(#"reset");
  var_d33829f0b3594d67 gameobjects::releaseid();
  var_d33829f0b3594d67 gameobjects::initializetagpathvariables();
  return var_d33829f0b3594d67;
}

function function_d088253e9bda96f4(victim) {
  droplocation = victim.origin;
  var_434324ff3fef17f8 = victim.team;
  zoffset = 15;
  droplocation += (0, 0, zoffset);
  var_16244057310fb203 = function_efc5c00ab58b1afd();
  var_16244057310fb203.curorigin = droplocation;
  var_16244057310fb203.trigger.origin = droplocation;
  var_16244057310fb203.visuals.origin = droplocation;
  var_16244057310fb203.team = victim.team;
  var_16244057310fb203.visuals.team = var_16244057310fb203.team;
  var_16244057310fb203.interactteam = "any";
  var_16244057310fb203.trigger show();
  var_16244057310fb203.trigger linkTo(var_16244057310fb203.visuals, "tag_origin");
  var_16244057310fb203 thread function_75705dbf837d0c61(var_434324ff3fef17f8, droplocation);
  return var_16244057310fb203;
}

function function_75705dbf837d0c61(var_434324ff3fef17f8, droplocation) {
  self endon(#"deleted");
  self endon(#"reset");
  gameobjects::allowuse("any");
  self.visuals thread showtoteam(self, team_utility::getotherteam(var_434324ff3fef17f8));
  self.visuals setasgametypeobjective();
  self.curorigin = droplocation;
  gameobjects::requestid(1, 0);
  objective_icon(self.objidnum, level.var_b26aa29dc5ad3fe9);
  objective_setbackground(self.objidnum, 1);
  objective_setownerteam(self.objidnum, undefined);
  objective_sethot(self.objidnum, 1);
  objective_position(self.objidnum, self.visuals.origin - self.offset3d);
  objective_setpings(self.objidnum, 1);
  objective_settint(self.objidnum, 255, 194, 21);
  function_461834c350793158(self.objidnum, 1);
}

function function_2a1dad6963d3b306() {
  if(self.var_8918a79fc8688ae5 > 0) {
    if(self.var_8918a79fc8688ae5 > 5) {
      var_2aaa8107650d4805 = level.var_bcf24f09aa171077[5];
    } else {
      var_2aaa8107650d4805 = level.var_bcf24f09aa171077[self.var_8918a79fc8688ae5 - 1];
    }

    self.visuals setModel(var_2aaa8107650d4805);
  }
}

function showtoteam(gameobject, team) {
  gameobject endon(#"death");
  gameobject endon(#"reset");
  self setscriptablepartstate("visibility", "show", 0);
}

function function_9a5ae310d39a8bba(goldbar) {
  level endon(#"game_ended");
  goldbar endon(#"deleted");
  goldbar endon(#"reset");

  while(true) {
    goldbar.trigger waittill(#"trigger", player);

    if(!player::isreallyalive(player)) {
      continue;
    }

    if(player utility::isusingremote() || isDefined(player.spawningafterremotedeath)) {
      continue;
    }

    if(player.classname == "script_vehicle") {
      continue;
    }

    if(player ismeatshieldvictim()) {
      continue;
    }

    if(player.currentmoney >= player.maxmoney) {
      player obj_moneypile::function_97d2c6d0ca138ca3();
      continue;
    }

    player thread obj_moneypile::function_81127ee65f08eed4(level.var_51a2ccca9b7ac32a);

    if(isagent(player) && isDefined(player.owner)) {
      player = player.owner;
    }

    if(!level.var_e2987972c7026904 || !level.var_df36669d60a1c27d) {
      thread obj_moneypile::function_2bd721c8d21f7fcf(player.team);
    }

    playfxontagforclients(utility::getfx(level.var_e9d91ab6993713e2["pickup"]), player, "tag_eye", player);

    if(player.currentmoney + goldbar.var_8918a79fc8688ae5 > player.maxmoney) {
      deltamoney = player.maxmoney - player.currentmoney;
      goldbar.var_8918a79fc8688ae5 -= deltamoney;
      goldbar function_2a1dad6963d3b306();

      for(i = 0; i < deltamoney; i++) {
        player thread points::doscoreevent(level.var_5083bb8c7321f137);
      }

      player.var_3fb344b82b51529c += deltamoney;
      player setclientomnvar("ui_gold_gained", deltamoney);
      player function_b7678d37022afe8a(player.maxmoney);
      player thread function_eb8d040af8bd03c9(deltamoney);
      continue;
    }

    for(i = 0; i < goldbar.var_8918a79fc8688ae5; i++) {
      player thread points::doscoreevent(level.var_5083bb8c7321f137);
    }

    goldbar.visuals setscriptablepartstate("visibility", "hide", 0);
    goldbar.trigger hide();
    goldbar gameobjects::releaseid();
    goldbar.curorigin = (0, 0, 1000);
    goldbar.trigger.origin = (0, 0, 1000);
    goldbar.visuals.origin = (0, 0, 1000);
    goldbar gameobjects::allowuse("none");
    player setclientomnvar("ui_gold_gained", goldbar.var_8918a79fc8688ae5);
    player function_b7678d37022afe8a(player.currentmoney + goldbar.var_8918a79fc8688ae5);
    player thread function_eb8d040af8bd03c9(goldbar.var_8918a79fc8688ae5);
    player.var_3fb344b82b51529c += goldbar.var_8918a79fc8688ae5;
    goldbar.var_8918a79fc8688ae5 = 0;
    goldbar notify(#"deleted");
    break;
  }
}

function function_eb8d040af8bd03c9(var_1d3d2a4f8cee7930) {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.currentmoney == self.maxmoney) {
    self playlocalsound(level.var_93c3a8f9411b63f0, undefined, 1);
    return;
  }

  var_87c30f66411fb8ff = var_1d3d2a4f8cee7930 > level.var_50f346589867491c ? level.var_353e2c3d8e6a7847 : level.var_26b3c0d764a9f840;
  self playlocalsound(var_87c30f66411fb8ff, undefined, 1);
}

function function_813a6d4ac34cdd35() {
  self notify(#"hash_86a6207c5c7bf6ae");
  self endon(#"hash_86a6207c5c7bf6ae");
  level endon(#"game_ended");
  self endon(#"death");
  self setclientomnvar("ui_gold_pop_inventory", 1);
  wait 0.5;
  self setclientomnvar("ui_gold", self.currentmoney);
  self setclientomnvar("ui_hud_carried_item_count", self.currentmoney);
  self setclientomnvar("ui_objectiveSteppedProgressBar", self.currentmoney / self.maxmoney);
  wait 2;
  self setclientomnvar("ui_gold_gained", 0);
  self setclientomnvar("ui_gold_pop_inventory", 0);
}

function function_b9414aec5e5fbf38() {
  self notify(#"hash_884311612ef0a197");
  self endon(#"hash_884311612ef0a197");
  level endon(#"game_ended");
  self endon(#"death");
  wait 1;
  self setclientomnvar("ui_gold_gained", 0);
}

function function_591e72618a660e90(victim, attacker, dropnumber) {
  if(isDefined(attacker)) {
    var_c7b2c9e420e81815 = undefined;
    var_a1b3be43b42a4ee = undefined;
    player = isDefined(dropnumber) ? victim : attacker;

    foreach(moneypile in level.var_9df6acf7b55732d0) {
      if(moneypile.ownerteam == player.team) {
        var_c7b2c9e420e81815 = moneypile;
        continue;
      }

      if(moneypile.ownerteam != "neutral") {
        var_a1b3be43b42a4ee = moneypile;
      }
    }

    var_f7f9fa3bd0578a8c = distancesquared(var_c7b2c9e420e81815.origin, player.origin);
    var_30d0ad1eb1b66375 = distancesquared(var_a1b3be43b42a4ee.origin, player.origin);

    if(player == attacker && var_f7f9fa3bd0578a8c < 105625) {
      attacker events::function_20a5f572df6afd43();

      if(!attacker.var_b8c5a17122756db0) {
        attacker.var_b8c5a17122756db0 = 1;
      }

      return;
    }

    if(var_30d0ad1eb1b66375 < 105625) {
      attacker events::function_58da673c1c3fc9f2();
    }
  }
}

function function_405858a21f7da3c7(victim, attacker, var_235d2b5a070622ce) {
  function_f7df38bd7d11412d(victim, attacker, var_235d2b5a070622ce);
}

function function_f7df38bd7d11412d(victim, attacker, var_235d2b5a070622ce) {
  if(isagent(victim)) {
    return;
  }

  if(victim.currentmoney > 0) {
    if(level.var_cfdcb4e20e25882f) {
      var_ea1e43eb21df8b07 = int(victim.currentmoney / 2);
      dropnumber = var_ea1e43eb21df8b07 == 0 ? 1 : var_ea1e43eb21df8b07;
    } else {
      dropnumber = victim.currentmoney;
    }

    var_16244057310fb203 = function_d088253e9bda96f4(victim);
    var_16244057310fb203.team = victim.team;
    var_16244057310fb203.victim = victim;
    var_16244057310fb203.attacker = attacker;
    var_16244057310fb203.var_8918a79fc8688ae5 = dropnumber;
    var_16244057310fb203 function_2a1dad6963d3b306();

    if(dropnumber == victim.maxmoney) {
      victim.var_b4c330f467f1fc3c++;
    }

    var_87c30f66411fb8ff = dropnumber > level.var_50f346589867491c ? level.var_cee1359744ddbca8 : level.var_d6d4aeac736fb4cc;
    victim playlocalsound(var_87c30f66411fb8ff, undefined, 1);
    level thread function_9a5ae310d39a8bba(var_16244057310fb203);
    victim function_b7678d37022afe8a(0);
    function_591e72618a660e90(victim, attacker, dropnumber);

    if(var_235d2b5a070622ce && isDefined(attacker) && dropnumber == victim.maxmoney) {
      attacker thread points::doscoreevent(level.var_e2c3bb3b92645165);
    }
  }
}

function function_b7678d37022afe8a(moneycount) {
  if(moneycount < 0) {
    moneycount = 0;
  } else if(moneycount >= self.maxmoney) {
    moneycount = self.maxmoney;

    if(!level.var_e2987972c7026904 || !level.var_df36669d60a1c27d) {
      thread obj_moneypile::function_2bd721c8d21f7fcf(self.team);
    }
  }

  var_ed7a38f00e4194c5 = moneycount - self.currentmoney;
  self.currentmoney = moneycount;
  obj_moneypile::function_97d2c6d0ca138ca3();
  self thread[[level.var_c6a0a0f4f86321c2]]();

  if(var_ed7a38f00e4194c5 > 0) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata[level.var_eb58d82511ece602])) {
        self.leaderboarddata[level.var_eb58d82511ece602] += var_ed7a38f00e4194c5;
      }

      if(isDefined(level.leaderboardfunc[level.var_eb58d82511ece602])) {
        [[level.leaderboardfunc[level.var_eb58d82511ece602]]](self, var_ed7a38f00e4194c5);
      }

      assert(isint(var_ed7a38f00e4194c5) || isfloat(var_ed7a38f00e4194c5), "<dev string:x24>");

      if(isDefined(self.pers[level.var_eb58d82511ece602])) {
        self.pers[level.var_eb58d82511ece602] += var_ed7a38f00e4194c5;
      }
    }

    stats::setextrascore1(self.pers[level.var_eb58d82511ece602]);
  }

  playerteamflag = self.team == "axis" ? "axis_team_steal_splash_appeared" : "allies_team_steal_splash_appeared";

  if(self.currentmoney > 0 && !utility::flag(playerteamflag)) {
    hud_message::function_ef4318a0090caa0f(#"hash_2192d1fee2e64e85");
  }
}

function function_c6a0a0f4f86321c2() {
  if(self getclientomnvar("ui_gold_show_inventory") == 0 && player::isreallyalive(self)) {
    thread function_813a6d4ac34cdd35();
    return;
  }

  self setclientomnvar("ui_gold", self.currentmoney);
  self setclientomnvar("ui_hud_carried_item_count", self.currentmoney);
  self setclientomnvar("ui_objectiveSteppedProgressBar", self.currentmoney / self.maxmoney);
  thread function_b9414aec5e5fbf38();
}

function monitorjointeam() {
  self endon(#"disconnect");

  while(true) {
    utility::waittill_any("joined_team", "joined_spectators");
    function_b7678d37022afe8a(0);
  }
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_c87bd865d7b44cd0(spawnkey);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_attackers", "mp_ctf_spawn_allies_start", "allies", 1);
    spawnlogic::function_9bd2654564d3372d(#"start", #"start_defenders", "mp_ctf_spawn_axis_start", "axis", 1);
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary_attackers", "mp_ctf_spawn_allies", "allies");
    spawnlogic::function_9bd2654564d3372d(#"primary", #"primary_defenders", "mp_ctf_spawn_axis", "axis");
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function setupwaypointicons() {
  gamelogic_mp::setwaypointiconinfo("waypoint_defend_moneypile", 0, "friendly", &"t10_mp_ingame_only/gold_vault_friendly_defend", level.var_4782e97bc813ce69, 1);
  gamelogic_mp::setwaypointiconinfo("waypoint_deposit_moneypile", 0, "friendly", &"t10_mp_ingame_only/gold_vault_friendly_secure", level.var_e4ed3b7ce2e6e108, 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_steal_moneypile", 0, "enemy", level.var_7e9b2a787d0f71bd, level.var_d3fe1cf63a25c118, 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_moneypile", 0, "neutral", &"t10_mp_ingame_only/gold_moneypile", level.var_674509b9ea020e25, 0);
  gamelogic_mp::setwaypointiconinfo("waypoint_locked", 0, "neutral", &"t10_mp_ingame_only/gold_next_moneypile", level.iconlocked, 0);
}

function function_b290171afa301303() {
  assert(isDefined(level.var_4a31452dd5884868) && isDefined(level.var_6e84928eee853b5) && isDefined(level.var_5aa15e433ab5fb72) && isDefined(level.var_d21713b4df20128b));

  if(!flags::gameflag("prematch_done")) {
    level utility::waittill_any("prematch_done", "start_mode_setup");
  }

  var_a0b8f5daf89cc5b0 = getEntArray(level.var_4a31452dd5884868, #targetname);
  var_205f3b05c4fc7a9f = getEntArray(level.var_6e84928eee853b5, #targetname);
  var_cfdd8ace80770605 = getEntArray(level.var_5aa15e433ab5fb72, #targetname);
  var_fd4d1f9ab7651d21 = getEntArray(level.var_d21713b4df20128b, #targetname);
  level.var_9df6acf7b55732d0 = [];
  level.var_5ec855597cca078c = [];
  level.var_cbb41794da6171c2 = [];

  if(level.prematchperiodend > 0) {
    level waittill(#"matchStartTimer_done");
  }

  function_94d85ea5ee9b6557(var_a0b8f5daf89cc5b0, var_205f3b05c4fc7a9f);
  function_94d85ea5ee9b6557(var_cfdd8ace80770605, var_fd4d1f9ab7651d21);

  foreach(moneypile in level.var_9df6acf7b55732d0) {
    if(moneypile.ownerteam == "allies" || moneypile.ownerteam == "axis") {
      moneypile obj_moneypile::function_d7401754b8bf278b();
    }
  }

  level.var_26f0ef458768b0d0 = 1;
}

function function_94d85ea5ee9b6557(var_a564e29c3553cd2, var_d1b9c1192605ce05) {
  if(isDefined(var_a564e29c3553cd2) && var_a564e29c3553cd2.size > 0) {
    var_4b1b796231a42f0e = [];

    foreach(var_a353d2c73f7fa7da in var_a564e29c3553cd2) {
      if(var_a353d2c73f7fa7da.classname == "script_brushmodel") {
        continue;
      }

      if(isDefined(var_d1b9c1192605ce05) && var_d1b9c1192605ce05.size > 0) {
        foreach(var_c22a352225cee694 in var_d1b9c1192605ce05) {
          if(var_a353d2c73f7fa7da.classname == "script_model") {
            break;
          }

          if(var_c22a352225cee694.script_objective == var_a353d2c73f7fa7da.script_objective) {
            var_a353d2c73f7fa7da = var_c22a352225cee694;
            break;
          }

          if(var_c22a352225cee694.script_label != "_c" && var_c22a352225cee694.script_label == var_a353d2c73f7fa7da.script_label) {
            var_a353d2c73f7fa7da = var_c22a352225cee694;
            break;
          }
        }
      }

      if(isDefined(var_a353d2c73f7fa7da.script_objective)) {
        if(var_a353d2c73f7fa7da.classname == "trigger_multiple") {
          var_4b1b796231a42f0e[int(var_a353d2c73f7fa7da.script_objective)][0] = var_a353d2c73f7fa7da;
        } else {
          var_4b1b796231a42f0e[int(var_a353d2c73f7fa7da.script_objective)][1] = var_a353d2c73f7fa7da;
        }

        continue;
      }

      var_4ba212c85e8ec1a7 = obj_moneypile::function_c6acf469c42134f1(var_a353d2c73f7fa7da, undefined, 0, 1, level.var_9df6acf7b55732d0.size);
      level.var_9df6acf7b55732d0[level.var_9df6acf7b55732d0.size] = var_4ba212c85e8ec1a7;
      level.var_cbb41794da6171c2[level.var_cbb41794da6171c2.size] = var_4ba212c85e8ec1a7;
    }

    if(var_4b1b796231a42f0e.size > 0) {
      foreach(var_cef33441394f6f68 in var_4b1b796231a42f0e) {
        var_4ba212c85e8ec1a7 = obj_moneypile::function_c6acf469c42134f1(var_cef33441394f6f68[0], var_cef33441394f6f68[1], 0, 1, level.var_9df6acf7b55732d0.size);
        level.var_9df6acf7b55732d0[level.var_9df6acf7b55732d0.size] = var_4ba212c85e8ec1a7;
        scriptobjective = int(var_4ba212c85e8ec1a7.trigger.script_objective);
        level.var_5ec855597cca078c[scriptobjective] = var_4ba212c85e8ec1a7;
      }
    }

    thread obj_moneypile::function_b9799e0aeba2423c();
    thread obj_moneypile::function_48ccd9c6c96ca446();
  }
}

function function_28f0583207f13454() {
  level endon(#"game_ended");

  if(!flags::gameflag("prematch_done")) {
    level utility::waittill_any("prematch_done", "start_mode_setup");
  }

  wait 180;

  foreach(player in level.players) {
    if(isDefined(player) && !player.var_b8c5a17122756db0) {
      player hud_message::function_78fedf6f526825f4(level.var_fb58f9f41b70180f, level.gametypebundle.var_e662dd7f27d462eb);
    }
  }
}

function function_5d22ac46bde75cab(var_5ae3285d5e604f26) {
  self.var_3fb344b82b51529c = 0;
  self.var_582e3330047cf318 = 0;
  self.var_c749cb9c654c1a02 = 0;
  self.var_c5eb96da8fa0113a = 0;
  self.var_d53358f32730112f = 0;
  self.var_e15e90131e5f30ff = 0;
  self.var_df88770fd218285c = 0;
  self.var_dcec75b2bbaa39ab = 0;
  self.var_b4c330f467f1fc3c = 0;
  self.var_e8297da7fa7d293d = 0;

  if(var_5ae3285d5e604f26) {
    self.var_a9168a63db9c1820 = 0;
    self.var_a9168d63db9c1eb9 = 0;
    self.var_a9168c63db9c1c86 = 0;
  }
}

function function_8f785e8d0f3d0229() {
  level utility::waittill_any("start_game_ended", "game_ended");

  foreach(player in level.players) {
    player dlog_recordplayerevent("dlog_event_mp_player_gold_matchend", ["gold_collected", player.var_3fb344b82b51529c ?? 0, "gold_deposited", player.var_582e3330047cf318 ?? 0, "gold_stolen", player.var_c749cb9c654c1a02 ?? 0, "gold_stolen_success", player.var_c5eb96da8fa0113a ?? 0, "stash_visit_neutral", player.var_d53358f32730112f ?? 0, "stash_visit_friendly", player.var_e15e90131e5f30ff ?? 0, "stash_visit_enemy", player.var_df88770fd218285c ?? 0, "player_lives", player.var_dcec75b2bbaa39ab ?? 0, "gold_capacity_reached", player.var_b4c330f467f1fc3c ?? 0, "gold_full_deposit", player.var_e8297da7fa7d293d ?? 0, "map_name", level.mapname]);
  }
}

function function_fd236218a5dcd5d1() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_13fe0721811cc7a8") != 0) {
      foreach(player in level.players) {
        player function_b7678d37022afe8a(player.currentmoney + getdvarint(@ "hash_13fe0721811cc7a8"));
      }

      break;
    } else if(getdvarint(@ "hash_73f955c6aa3d9aa1") != 0) {
      foreach(player in level.players) {
        player function_b7678d37022afe8a(player.currentmoney - getdvarint(@ "hash_73f955c6aa3d9aa1"));
      }

      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_13fe0721811cc7a8", 0);
  setdevdvar(@ "hash_73f955c6aa3d9aa1", 0);
  thread function_fd236218a5dcd5d1();
}

function function_a6b22ac54ca0dbb9() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_813b6ff8e7c51327") != 0) {
      alliesmoneypile = undefined;

      foreach(moneypile in level.var_9df6acf7b55732d0) {
        if(moneypile.ownerteam == "<dev string:x4a>") {
          alliesmoneypile = moneypile;
          break;
        }
      }

      alliesmoneypile.currentmoney += getdvarint(@ "hash_813b6ff8e7c51327");
      obj_moneypile::function_3a0a8ebf10d60239(alliesmoneypile);
      break;
    } else if(getdvarint(@ "hash_d2ba073fd06dcab6") != 0) {
      axismoneypile = undefined;

      foreach(moneypile in level.var_9df6acf7b55732d0) {
        if(moneypile.ownerteam == "<dev string:x51>") {
          axismoneypile = moneypile;
          break;
        }
      }

      axismoneypile.currentmoney += getdvarint(@ "hash_d2ba073fd06dcab6");
      obj_moneypile::function_3a0a8ebf10d60239(axismoneypile);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_813b6ff8e7c51327", 0);
  setdevdvar(@ "hash_d2ba073fd06dcab6", 0);
  thread function_a6b22ac54ca0dbb9();
}

function function_47e27b20fe66139b() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_d8f1d5ed779d2888") != 0) {
      alliesmoneypile = undefined;

      foreach(moneypile in level.var_9df6acf7b55732d0) {
        if(moneypile.ownerteam == "<dev string:x4a>") {
          alliesmoneypile = moneypile;
          break;
        }
      }

      alliesmoneypile.currentmoney -= getdvarint(@ "hash_d8f1d5ed779d2888");

      if(alliesmoneypile.currentmoney < 0) {
        alliesmoneypile.currentmoney = 0;
      }

      obj_moneypile::function_3a0a8ebf10d60239(alliesmoneypile);
      break;
    } else if(getdvarint(@ "hash_a4036943bad820e1") != 0) {
      axismoneypile = undefined;

      foreach(moneypile in level.var_9df6acf7b55732d0) {
        if(moneypile.ownerteam == "<dev string:x51>") {
          axismoneypile = moneypile;
          break;
        }
      }

      if(axismoneypile.currentmoney < 0) {
        axismoneypile.currentmoney = 0;
      }

      axismoneypile.currentmoney -= getdvarint(@ "hash_a4036943bad820e1");
      obj_moneypile::function_3a0a8ebf10d60239(axismoneypile);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_d8f1d5ed779d2888", 0);
  setdevdvar(@ "hash_a4036943bad820e1", 0);
  thread function_47e27b20fe66139b();
}

function function_65eaf2b77ccdf48e() {
  self endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_913f73c3853ca1d7") == 1) {
      currentpile = level.var_5ec855597cca078c[level.var_26f0ef458768b0d0];
      currentpile notify(#"hash_7dbbf7a6c8a9a51d");
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_913f73c3853ca1d7", 0);
  thread function_65eaf2b77ccdf48e();
}

# /