/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27813b9be83cdd08.gsc
**********************************************/

#using script_11083f13727030d8;
#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_16ea1b94f0f381b3;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_353e34c229ca1589;
#using script_3c8ea7f78632414c;
#using script_400030cfadc03f31;
#using scripts\mp\music_br.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\br\gametypes\br_c130airdrop.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_spawnrespawn.gsc;
#using script_d661692006989e6;
#using scripts\common\math;
#using scripts\common\omnvar_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\execution;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\parachute;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;
#using scripts\mp\spectating;

#namespace br_gametype_kingslayer;

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
}

function init() {
  level thread function_e0743baee4025e81();
  level thread brking_initfeatures();
  level thread brking_initpostmain();
  level thread brking_initdialog();
  level thread brking_initexternalfeatures();

  setdevdvarifuninitialized(@ "hash_2f45af91dfb7a5a0", 0);
}

function brking_initfeatures() {
  if(getdvarint(@ "hash_2f45af91dfb7a5a0", 0) == 1) {
    br_gametypes::enablefeature(#"allowlatejoiners");
  }

  setDvar(@ "scr_br_moving_circle_enabled", 1);
  setomnvar("ui_gulag_state", 1);
  setomnvar("ui_hide_redeploy_timer", 1);
  level.forcedisablelaststand = getdvarint(@ "hash_b7d1eb5f054111c3", 0) == 1;
  level.giveloadouteverytime = getdvarint(@ "hash_2efff4c3f474f5c7", 1);
  level.instantbleedoutsquadwipe = getdvarint(@ "hash_c6acab01f606ff92", 1);
  level.var_43a48d7594b1b278 = getdvarint(@ "hash_5b32c84486d02636", 1);
  level.var_12340d06a63599f5 = getdvarint(@ "hash_5cf68437a2b713ab", 0);
  level.ks_pointstowin = getdvarint(@ "hash_230fe4aabf6546a1", 50);
  level.ks_pointbonusforteam = getdvarint(@ "hash_a410d2791fbf58d0", 1) == 1;
  level.ks_pointkingsgetnobonus = getdvarint(@ "hash_d577f5f614aa6bfb", 1) == 1;
  level.ks_pointsperkingslain = getdvarint(@ "hash_3d4c65ce5366ec58", 5);
  setDvar(@ "hash_5072385f6119ff87", level.ks_pointstowin);
  level.hideleaderhashuntilpercent = getdvarint(@ "hash_c124a7a4afb14348", 0);
  level.dmzlootleaderupdateonpickup = getdvarint(@ "hash_9efdb377e7ae2dff", 0) == 1;
  level.showplacementsplashesandmusic = getdvarint(@ "hash_63908c5e06402524", 1);
  level.secondsbeforeplacementupdates = getdvarint(@ "hash_e616cb0e727859dd", 60);
  level.disablepercentageannouncements = getdvarint(@ "hash_69e6435403e5c322", 0);
  level.lootleadermarkcount = getdvarint(@ "scr_plunder_loot_leader_mark_count", 3);
  level.maxlootleadermarkcount = getdvarint(@ "scr_plunder_loot_leader_mark_count", 3);
  level.lootleadermarksize = getdvarint(@ "hash_1650346812659df2", 1000);
  level.lootleaderoneperteam = getdvarint(@ "hash_5fd1126ec81d6b0b", 1) == 1;
  level.lootleadermarksizedynamic = getdvarint(@ "hash_1b7554a04b02683c", 0);
  level.lootleadermarkstrongsize = getdvarint(@ "hash_210471fb05950431", 2000);
  level.lootleadermarkstrongvalue = getdvarint(@ "hash_f53e6f6fddbbbc11", 5000);
  level.lootleadermarkweaksize = getdvarint(@ "hash_fc8b22a888365974", 5000);
  level.lootleadermarkweakvalue = getdvarint(@ "hash_43d67f5054412e02", 1000);
  level.lootleadermarksontopteams = getdvarint(@ "scr_plunder_loot_leader_mark_top_teams", 3);
  level.var_57a481d5824a220b = getdvarint(@ "hash_2e8375198ed09e2a", 0);
  level.plundermusicfirst = getdvarfloat(@ "hash_24c7c305d1ead986", 0.3);
  level.plundermusicsecond = getdvarfloat(@ "hash_3f1f73f0aeec8fd4", 0.5);
  level.plundermusicthird = getdvarfloat(@ "hash_25360b6a507d1e21", 0.75);
  level.plundermusicfourth = getdvarfloat(@ "hash_11b704eda4d01a78", 0.9);
  level.var_9010a3d9d2f1c4ad = getdvarfloat(@ "hash_3dcc41767cb14120", 20);
  level.var_c65d360ae9b3f43a = [];
  level.useautorespawn = getdvarint(@ "hash_9ea6558e3fdc02d8", 1);
  level.autorespawnwaittime = getdvarint(@ "hash_4beac336193a373d", 1);
  level.tokenrespawnwaittime = getdvarint(@ "hash_728cba7a2adc64db", level.autorespawnwaittime);
  level.incrementalrespawnpunish = getdvarint(@ "hash_fc3a0f4f0cdd615e", 0);
  level.incrementalrespawnpunishmax = getdvarfloat(@ "hash_5eb645f42926f53b", 15);
  level.respawnheightoverride = getdvarint(@ "scr_plunder_respawnheightoverride", 5000);
  level.respawntimedisable = getdvarint(@ "hash_73dbc19ad4c85d57", 0);
  level.parachutedeploydelay = getdvarfloat(@ "hash_12027360b079c1db", 0.5);
  level.var_ece3c643b8f0fb95 = getdvarint(@ "hash_d851ff5831a4337f", 1) == 1;
  level.ks_spawnprotection = getdvarint(@ "hash_fcef232621a4e4f1", 1) == 1;
  level.var_5093544b5b0ea11e = getdvarfloat(@ "hash_bc575bed6a3b9354", 0.5);
  level.var_143000384a75721d = getdvarfloat(@ "hash_ef6ae3f9fa140ab3", 0.5);
  level.skipweapondropondeath = getdvarint(@ "hash_8d982a8e8331b9f7", 1);
  level.skipequipmentdropondeath = getdvarint(@ "hash_370fb0965baf2ad5", 1);
  level.ks_circlemovedist = getdvarint(@ "hash_10c20627fb5fc19d", 18000);
  level.ks_airdroppercircle = getdvarint(@ "hash_5acb189fd9ae5cbf", 1);
  level.ks_airdropcrateusetime = getdvarint(@ "hash_34d1aa60202db33b", 3);
  level.ks_airdropcratearmor = getdvarint(@ "hash_d613a3cfeb85158a", 3);
  level.ks_circlecount = getdvarint(@ "hash_a1a89c667f3c2e46", 20);
  level.ks_circleradius = getdvarfloat(@ "hash_51863e77181509fd", 10100);

  if(level.var_326746b41ba6efe1) {
    level.ks_circleradius = 12500;
  }

  level.ks_circleclosetime = getdvarfloat(@ "hash_9595601506872564", 50);
  level.ks_circledelaytime = getdvarfloat(@ "hash_81044a2054d6eb77", 50);
  level.ks_circleminimapradius = getdvarint(@ "hash_87926f11b0dceda4", 4750);
  level.ks_circlemoving = getdvarint(@ "hash_70fbf384d2ff2b5d", 1) == 1;
  level.var_3636bdf6f31bf1b2 = getdvarint(@ "hash_717b3f55f18c8d28", 1);
  level.var_c530f740e5b95fd8 = getdvarint(@ "hash_720b0b024ae6a9d6", 1);
  level.modespawnendofgame = &playerspawnendofgame;
  level.endmatchcameratransitions = getdvarint(@ "hash_ec4443371f0f6367", 1);
  level.topteamsever = [];
  level.lootleaders = [];
  level.called50percentprogress = 0;
  level.called75percentprogress = 0;
  level.called90percentprogress = 0;

  if(getdvarint(@ "hash_7379375b4c81548d", 0) == 1) {
    br_gametypes::disablefeature(#"kiosk");
  }

  br_gametypes::disablefeature(#"gulag");
  br_gametypes::disablefeature(#"dropbag");
  br_gametypes::disablefeature(#"onelife");
  br_gametypes::disablefeature(#"plundersites");
  br_gametypes::disablefeature(#"missions");
  br_gametypes::disablefeature(#"randomizecirclecenter");
  br_gametypes::disablefeature(#"planesnaptooob");
  br_gametypes::enablefeature(#"tabletreplace");
  br_gametypes::enablefeature(#"planeusecircleradius");
  br_gametypes::enablefeature(#"circleearlystart");

  if(getdvarint(@ "hash_1a792bd0a9a80c0b", 0) == 1) {
    br_gametypes::disablefeature(#"loot");
  }

  if(getdvarint(@ "hash_cde05f5f3924be50", 0) == 1) {
    br_gametypes::disablefeature(#"armor");
  }

  level.onstartgametype = &onstartgametype;
  level.modespawnclient = &modespawn;
  level.ononeleftevent = &ononeleftevent;
  utility::registersharedfunc(#"gametype", #"playershouldrespawn", &playershouldrespawn);
  utility::registersharedfunc(#"gametype", #"spawnhandled", &spawnhandled);
  utility::registersharedfunc(#"gametype", #"hash_a407cc94ad2c6279", &brking_onplayerconnect);
  utility::registersharedfunc(#"gametype", #"hash_e5952e921a56e06a", &function_ead10592c7e6d317);
  level.br_circle_init_func = &alternatebrcircle;
  level.ks_killleaders = [];
  level.shownonspectatingwinnersplash = 1;
}

function spawnhandled(player) {
  return player.br_infilstarted && flags::gameflag("prematch_done");
}

function playershouldrespawn(data) {
  return true;
}

function function_e0743baee4025e81() {
  killstreakdata = spawnStruct();
  killstreakdata.weights = [];
  level.kingkillstreakdata = killstreakdata;
  function_f4bdc29db633ab6c("toma_strike", getdvarint(@ "hash_f9549037967baa32", 50));
  function_f4bdc29db633ab6c("precision_airstrike", getdvarint(@ "hash_2c0ca56d5f18da83", 10));
  function_f4bdc29db633ab6c("directional_uav", getdvarint(@ "hash_77b6803e6319d004", 40));
}

function brking_initpostmain() {
  utility::registersharedfunc(#"gametype", #"createc130pathstruct", &brking_createc130pathstruct);
  utility::registersharedfunc(#"gametype", #"addtoc130infil", &brking_addtoc130infil);
  utility::registersharedfunc(#"gametype", #"playerwelcomesplashes", &brking_playerwelcomesplashes);
  utility::registersharedfunc(#"gametype", #"packclientmatchdata", &packclientmatchdata);
  waittillframeend();
  flags::gameflaginit("placement_updates_allowed", 0);
  level.ontimelimit = &brking_ontimelimit;
  level.onplayerkilled = &brking_onplayerkilled;
  level.modeplayerkilledspawn = &playerkilledspawn;
  level.modifyplayerdamage = &brking_modifyplayerdamage;
  level.assists_disabled = undefined;
  utility::registersharedfunc(#"br_c130airdrop", #"c130airdrop_oncrateuse", &brking_oncrateuse);
  brking_cleanupents();
  initteamdatafields();
  level.lootleadermarks = [];
  level.validautoassignquests = [];
  level.validautoassignquests[0] = "assassination";
  level.validautoassignquests[1] = "domination";
  level.validautoassignquests[2] = "scavenger";
  level thread eomawardplayerxp();
  level thread function_610471b316c32aa5();
  level thread brking_managecratedrops();
  level thread brking_managecircles();
  thread waitandstartscorepolling();
  level thread placementupdatewait();

  if(getdvarfloat(@ "scr_plunder_loot_leader_update_interval", 15) > 0) {
    level thread updatelootleadersonfixedinterval();
  }

  if(level.endmatchcameratransitions) {
    level thread initendcameralocations();
  }
}

function brking_initdialog() {
  level endon(#"game_ended");
  level waittill(#"hash_bb95e0eb0e85637");
  game["dialog"]["match_start"] = "gametype_tdm";
}

function brking_cleanupents() {
  game_utility::removematchingents_bykey("delete_on_load", "targetname");
  game_utility::removematchingents_bymodel("door_prison_cell_metal_mp", 1);
  game_utility::removematchingents_bymodel("door_wooden_panel_mp_01", 1);
  game_utility::removematchingents_bymodel("me_electrical_box_street_01", 1);
}

function brking_initexternalfeatures() {}

function initteamdatafields() {
  foreach(team in level.teamnamelist) {
    level.teamdata[team]["teamTotalScore"] = 0;
    level.teamdata[team]["tokensTeamTotal"] = 0;
  }
}

function function_f4bdc29db633ab6c(streakname, weight) {
  level.kingkillstreakdata.weights[streakname] = weight;
}

function function_989a118c727ff6fb(player) {
  var_3e0c8c6bf8c2fcbb = [];
  maxval = 0;

  foreach(key, weight in level.kingkillstreakdata.weights) {
    maxval += weight;
    var_3e0c8c6bf8c2fcbb[key] = maxval;
  }

  randint = randomint(maxval);
  ksref = undefined;

  foreach(key, maxval in var_3e0c8c6bf8c2fcbb) {
    if(randint < maxval) {
      ksref = key;
      break;
    }
  }

  return ksref;
}

function brking_playerwelcomesplashes(data) {
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  wait 1;
  hud_message::showsplash("br_gametype_kingslayer_prematch_welcome");

  if(!self.infil_landing_done) {
    self waittill(#"hash_fe6807262d8f0a22");
  }

  wait 1;
  hud_message::showsplash("br_gametype_kingslayer_welcome");
  br_public::brleaderdialogplayer("primary_objective", self, 0);
}

function brking_ontimelimit() {
  if(isDefined(level.numendgame)) {
    level thread br::startendgame(1);
  }

  level.numendgame = undefined;
}

function onstartgametype() {
  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/war");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/war_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"objectives/war_hint");
  }
}

function modespawn(revivespawn) {
  thread playerrespawn();
  return true;
}

function playerkilledspawn(deathdata, finaldeath) {
  if(!flags::gameflag("prematch_done")) {
    return false;
  }

  deathdata.victim thread playerrespawn();
  return true;
}

function function_4ce4c795036d0807() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b6ae78975f248906");
  self.ks_spawnprotection = 1;

  while(!self isonground()) {
    waitframe();
  }

  if(level.var_ece3c643b8f0fb95) {
    self.var_9eab553e66fe1de3 = 0;
  }

  self.ks_spawnprotection = 0;
  self notify(#"hash_b6ae78975f248906");
}

function function_db1dd047cacf5ea2() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b6ae78975f248906");
  self.ks_spawnprotection = 1;
  self waittill(#"weapon_fired");

  if(level.var_ece3c643b8f0fb95) {
    self.var_9eab553e66fe1de3 = 0;
  }

  self.ks_spawnprotection = 0;
  self notify(#"hash_b6ae78975f248906");
}

function function_415b58c9877a4952() {
  self endon(#"death_or_disconnect");
  self.var_dfdedd7baeaedf62 = 1;

  while(!self isonground()) {
    waitframe();
  }

  self.var_dfdedd7baeaedf62 = 0;
}

function brking_modifyplayerdamage(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2, lightarmordamage) {
  if(level.ks_spawnprotection) {
    if(victim.ks_spawnprotection == 1) {
      idamage *= level.var_5093544b5b0ea11e;
    }

    if(isDefined(eattacker) && eattacker.var_dfdedd7baeaedf62 == 1) {
      switch (smeansofdeath) {
        case #"hash_3c20f39c73a1422b":
        case #"hash_66cb246f3e55fbe2":
        case #"hash_a911a1880d996edb":
        case #"hash_c22b13f81bed11f0":
          idamage *= level.var_143000384a75721d;
          break;
      }
    }
  }

  idamage = br::brmodifyplayerdamage(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2);
  return idamage;
}

function playerrespawn() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(level.gameended) {
    return;
  }

  if(getdvarint(@ "hash_fe3afd6ead4aa523", 1) == 1) {
    self endon(#"brwaitandspawnclientcomplete");
  }

  teamcount = teams::getteamdata(self.team, "teamCount");

  if(!self.squadwiped || teamcount == 1) {
    var_17f3151ec6647b00 = 1;
    wait var_17f3151ec6647b00;
  }

  spawnwait = level.autorespawnwaittime;
  var_7ae41cb151b43258 = getdvarfloat(@ "hash_de0dfc4549393ba2", 5);

  if(spawnwait < var_7ae41cb151b43258) {
    spawnwait = var_7ae41cb151b43258;
  }

  if(level.respawntimedisable != 0) {
    spawnwait = 0;
  }

  var_887d7794502fe6a0 = getdvarfloat(@ "hash_cc53a64fa6e4897b", 3);
  utility::ent_flag_init("playerRespawn_intermission_spawned");
  self.intermissionspawnorigin = undefined;
  self.intermissionspawntime = undefined;

  if(self.squadwiped || teamcount == 1) {
    spawnpoint = brking_getspawnpoint();
    streamorigin = br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);
    thread fadetogearingup(0, teamcount > 1);
    wait var_887d7794502fe6a0;
  } else if(!br_public::function_379fb7b09f4ef13e()) {
    lower_message::setlowermessageomnvar("waiting_to_spawn", int(gettime() + spawnwait * 1000));
    var_3fb8687838954fae = spawnwait - var_7ae41cb151b43258;
    var_5061bd2ffc2167a1 = spawnwait - var_3fb8687838954fae;
    blackscreenwait = spawnwait - getdvarfloat(@ "hash_879a2fde5543837", 6);
    thread fadetogearingup(blackscreenwait);
    result = utility::waittill_notify_or_timeout_return("squad_wipe_death", var_3fb8687838954fae);

    if(result == "squad_wipe_death") {
      spawnpoint = brking_getspawnpoint();
      streamorigin = br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);
      thread fadetogearingup(0, 1);
      wait var_887d7794502fe6a0;
    } else {
      thread updateprestreamrespawn();
      result = utility::waittill_notify_or_timeout_return("squad_wipe_death", var_5061bd2ffc2167a1);

      if(result == "squad_wipe_death") {
        spawnpoint = brking_getspawnpoint();
        streamorigin = br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);
        thread fadetogearingup(0, 1);
        wait var_887d7794502fe6a0;
      }
    }
  }

  self notify(#"hash_90ac94f1376250d4");
  spawnpoint = brking_getspawnpoint();
  streamorigin = br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);

  if(self.squadwiped) {
    self.squadwiped = 0;

    if(teamcount > 1 && !br_public::function_379fb7b09f4ef13e()) {
      hud_message::showsplash("bm_your_squad_wiped");
    }
  }

  if(!brking_ispointinmovingcircle(spawnpoint.origin)) {
    newpos = brking_getrandompointinmovingcircle(0, 0.7);
    spawnpoint.origin = (newpos[0], newpos[1], spawnpoint.origin[2]);
  }

  utility::ent_flag_clear("playerRespawn_intermission_spawned");
  self.intermissionspawnorigin = undefined;
  self.intermissionspawntime = undefined;
  lower_message::setlowermessageomnvar("clear_lower_msg");
  playerlogic::spawnplayer(undefined, 0);
  execution::_clearexecution();
  br_pickups::initplayer();

  if(br_public::function_379fb7b09f4ef13e() && isDefined(level.player_respawn_struct)) {
    spawnpoint = utility::getStruct(level.player_respawn_struct, "targetname");
  }

  br_gulag::gulagwinnerrespawn(1, undefined, spawnpoint, 1, streamorigin, 1);
  br_utility::unmarkplayeraseliminated(self);
  level thread battlechatter_mp::trysaylocalsound(self, #"bc_status_player_respawn");
  omnvar_utility::setcachedclientomnvar("ui_br_transition_type", 0);

  if(level.ks_spawnprotection) {
    thread function_db1dd047cacf5ea2();
    thread function_4ce4c795036d0807();
    thread function_415b58c9877a4952();
  }

  self setclientomnvar("ui_flag_player_hud_icon", 0);

  foreach(player in level.lootleaders) {
    if(player == self) {
      br::function_f2d49b5c22624ea2();
      break;
    }
  }
}

function brking_getspawnpoint() {
  spawnorigin = undefined;
  spawnangles = undefined;
  height = undefined;
  offsetheight = 1;

  if(isDefined(self.setspawnpoint)) {
    spawnorigin = self.setspawnpoint.playerspawnpos;
    spawnangles = self.setspawnpoint.playerspawnangles;
  }

  minradiuspct = getdvarfloat(@ "hash_4777c755b1abd912", 0.8);
  maxradiuspct = getdvarfloat(@ "hash_86074cd22447d704", 0.9);
  var_3bbe4cbaaa0f5d43 = getdvarfloat(@ "hash_ebae131f0a852fdf", 100);

  if(!isDefined(spawnorigin) && var_3bbe4cbaaa0f5d43 >= 0) {
    var_837112ff5ff3188b = br_spawnrespawn::playergetbestrespawnteammate();

    if(isDefined(var_837112ff5ff3188b)) {
      centerofcircle = brking_getcenterofcircle();
      circleradius = br_circle::getsafecircleradius();
      toedge = vectorNormalize(var_837112ff5ff3188b.origin - centerofcircle) * circleradius * minradiuspct + centerofcircle;
      spawnorigin = br_circle::getrandompointincircle(toedge, var_3bbe4cbaaa0f5d43, minradiuspct, maxradiuspct);

      if(isDefined(spawnorigin)) {
        spawnorigin = br_public::droptogroundmultitrace(spawnorigin);
        spawnangles = br_spawnrespawn::function_46f3bef64ca7cfca(spawnorigin, var_837112ff5ff3188b.origin);
      }
    }
  }

  if(!isDefined(spawnorigin)) {
    if(isDefined(level.br_circle) && isDefined(level.br_circle.safecircleent)) {
      origin = brking_getcenterofcircle();
      radius = br_circle::getsafecircleradius();
      droptoground = getdvarint(@ "hash_951c7b13ffdd6905", 1);
      var_f5661efe10a6d8d5 = getdvarint(@ "hash_7017ad29dbedc8b1", 1);
      spawnorigin = br_circle::getrandompointincircle(origin, radius, minradiuspct, maxradiuspct);
      spawnangles = br_spawnrespawn::function_46f3bef64ca7cfca(spawnorigin, origin);
    } else if(isDefined(level.prematchspawnorigins)) {
      if(isDefined(level.teamdata[self.team]["chosenSpawnWipeOrigin"]) && isDefined(level.teamdata[self.team]["spawnWipeOriginUseStartTime"]) && isDefined(level.autorespawnwaittime) && level.teamdata[self.team]["spawnWipeOriginUseStartTime"] + level.autorespawnwaittime * 1000 > gettime()) {
        spawnorigin = level.teamdata[self.team]["chosenSpawnWipeOrigin"];
      } else {
        potentialspawnloc = [];

        foreach(struct in level.prematchspawnorigins) {
          if(distance2dsquared(struct.origin, self.origin) > var_3bbe4cbaaa0f5d43) {
            potentialspawnloc[potentialspawnloc.size] = struct;
          }
        }

        if(potentialspawnloc.size == 0) {
          potentialspawnloc = level.prematchspawnorigins;
        }

        potentialspawnloc = arrayrandomize(potentialspawnloc);
        spawnorigin = potentialspawnloc[0].origin;
        spawnorigin += math::random_vector_2d() * randomfloatrange(100, 500);
        level.teamdata[self.team]["chosenSpawnWipeOrigin"] = spawnorigin;
        level.teamdata[self.team]["spawnWipeOriginUseStartTime"] = gettime();
      }

      spawnangles = (0, 0, 0);

      if(spawnorigin[2] > 10000) {
        offsetheight = 0;
        height = br_infils_util::getinfilspawnoffset();
      }
    } else {
      spawnorigin = (0, 0, 0);
      spawnangles = (0, 0, 0);
    }
  }

  if(!isDefined(spawnangles)) {
    circleorigin = br_circle::getsafecircleorigin();
    var_1bc7de998fb61520 = vectortoyaw(circleorigin - spawnorigin);
    spawnangles = (0, var_1bc7de998fb61520, 0);
  }

  if(offsetheight) {
    if(!isDefined(height)) {
      height = parachute::getc130height();
    }

    if(isDefined(level.br_circle)) {
      circleindex = level.br_circle.circleindex;
      closedindex = br_gulag::getgulagclosedcircleindex();
      var_dd144592495bd4e6 = isDefined(circleindex) && circleindex >= closedindex;

      if(var_dd144592495bd4e6) {
        height *= getdvarfloat(@ "hash_a1c2d6b19bb6a568", 0.55);
      }
    }

    if(isDefined(level.respawnheightoverride)) {
      height = level.respawnheightoverride;
    }

    dropspawnoffset = (0, 0, height);
    spawnorigin = br::getoffsetspawnorigin(spawnorigin, dropspawnoffset);
  }

  spawnpoint = spawnStruct();
  spawnpoint.origin = spawnorigin;
  spawnpoint.angles = spawnangles;
  spawnpoint.height = height;
  return spawnpoint;
}

function fadetogearingup(waittime, squadwiped) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"spawned_player");
  self notify(#"hash_910faf4d1446a162");
  self endon(#"hash_910faf4d1446a162");

  if(waittime > 0) {
    wait waittime;
  }

  var_169e70dbd7f91ef7 = 1;
  thread fadeoutin();
  wait var_169e70dbd7f91ef7 - 0.25;
  br::function_db10c8f42ea08ad5();

  if(squadwiped) {
    omnvar_utility::setcachedclientomnvar("ui_br_transition_type", 6);
  } else {
    omnvar_utility::setcachedclientomnvar("ui_br_transition_type", 2);
  }

  wait 0.25;

  if(getdvarint(@ "hash_f006294ef8b720a4", 1) == 1) {
    br_public::playerclearstreamhintorigin();
    spawnpoint = brking_getspawnpoint();
    br_spectate::playerclearspectatekillchainsystem();
    br::spawnintermission(spawnpoint.origin, spawnpoint.angles);
    spectating::setdisabled();
    self.intermissionspawnorigin = spawnpoint.origin;
    self.intermissionspawntime = gettime();
    utility::ent_flag_set("playerRespawn_intermission_spawned");
  }
}

function fadeoutin() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  br_spawnrespawn::function_1d2f70d591e967bc();
  self waittill(#"spawned_player");
  br_spawnrespawn::function_24b79e9319c6f02f();
}

function updateprestreamrespawn() {
  self endon(#"disconnect");
  self endon(#"spawned_player");
  self endon(#"hash_90ac94f1376250d4");

  while(true) {
    if(utility::ent_flag("playerRespawn_intermission_spawned")) {
      spawnpoint = brking_getspawnpoint();
      currenttime = gettime();
      assert(isDefined(self.intermissionspawntime));
      assert(self.intermissionspawntime <= currenttime);

      if(currenttime - self.intermissionspawntime >= getdvarfloat(@ "hash_57fbcc1bae0f210a", 2) * 1000) {
        spawnpoint = brking_getspawnpoint();
        streamorigin = br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);
      }
    } else {
      spawnpoint = brking_getspawnpoint();
      streamorigin = br_spawnrespawn::playerprestreamrespawnorigin(spawnpoint);
    }

    wait 1;
  }
}

function brking_createc130pathstruct() {
  assert(isDefined(level.br_level) && isDefined(level.br_level.br_circlecenters) && isDefined(level.br_level.br_circleradii), "<dev string:x24>");

  if(level.ks_circlemoving) {
    level.br_level.br_circlecenters[0] = br_circle::getrandompointincircle(level.br_level.br_circlecenters[0], 30000);
    brking_movenextcirclecenter(0);
  }

  originoverride = (level.br_level.br_circlecenters[0][0], level.br_level.br_circlecenters[0][1], 0);
  radiusoverride = level.br_level.br_circleradii[0];
  c130pathstruct = br_c130::createtestc130path(originoverride, radiusoverride);
  return c130pathstruct;
}

function brking_addtoc130infil() {
  thread br_public::kickplayersatcircleedge();
}

function brking_managecratedrops() {
  level endon(#"game_ended");

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  utility::flag_wait("br_prematchEnded");
  wait 20;
  level thread startdeliveries();
}

function startdeliveries() {
  level endon(#"game_ended");

  if(level.mapname == "<dev string:x8e>") {
    setDvar(@ "hash_d313f3ed75dbff0f", 100);
  }

  hud_util::showsplashtoall("br_juggdrop_incoming");

  while(true) {
    for(i = 0; i < level.ks_airdroppercircle; i++) {
      loc = brking_getrandompointinmovingcircle(0, 0.6);
      dropcircle = spawnStruct();
      dropcircle.origin = loc;
      dropcircle.beacon = spawn("script_model", dropcircle.origin);
      dropcircle.beacon setModel("ks_airdrop_crate_br");
      level thread dropdeliveryatpos(dropcircle, "gametype_kingslayer");
    }

    wait level.ks_circleclosetime + level.ks_circledelaytime;
  }
}

function dropdeliveryatpos(dropcircle, source) {
  level endon(#"game_ended");

  if(!isDefined(dropcircle.dropradius)) {
    dropcircle.dropradius = level.ks_circleradius;
  }

  droppoint = br_circle::getrandompointinboundscircle(dropcircle.origin, dropcircle.dropradius);
  pathstruct = br_c130airdrop::c130airdrop_createpath(undefined, droppoint, 1);
  dist = distance(pathstruct.startpt, pathstruct.endpt);
  travelspeed = br_c130::getc130speed();
  time = dist / travelspeed;
  c130airdrop = br_c130airdrop::c130airdrop_spawn(pathstruct, dist, travelspeed, time);
  c130airdrop.dropfunc = &dropfunc;
  c130airdrop.source = source;
  c130airdrop br_c130airdrop::c130airdrop_startdelivery(1, "battle_royale_c130_loot", "kingslayer_world", dropcircle);
}

function dropfunc(var_83f61b028ba05342, var_4e6ac319ac3c8a28, var_50f673dd2f486dbb, dropcircle) {
  var_9c5ee645dd7543f6 = self.startpt;
  droppoint = self.centerpt;
  planespeed = self.speed;
  dropwaittime = distance2d(var_9c5ee645dd7543f6, droppoint) / planespeed;
  numcrates = 0;
  var_cf0b609df784666f = 0;
  level.numactivejuggdrops += var_83f61b028ba05342;

  while(numcrates < var_83f61b028ba05342) {
    wait dropwaittime;
    droplocation = br_c130airdrop::c130airdrop_findvaliddroplocation(self.origin, 1);
    crate = airdrop::dropbrc130airdropcrate(droplocation + (0, 0, level.c130airdrop_heightoverride - 100), droplocation, self.angles, var_4e6ac319ac3c8a28, var_50f673dd2f486dbb, dropcircle.nodropanim);
    numcrates++;
    crate.dropcircle = dropcircle;
    crate.source = self.source;
    level.c130successfulairdrops[level.c130successfulairdrops.size] = crate;
    triggerobject = airdrop::gettriggerobject(crate);
    triggerobject.usetimeoverride = getcrateusetime();
  }
}

function brking_oncrateuse(player) {
  spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(self.origin, self.angles);
  namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_killstreak_uav", undefined, spawnoptions);
  namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_killstreak_clusterstrike", undefined, spawnoptions);
  namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_killstreak_precision_airstrike", undefined, spawnoptions);

  if(!isDefined(player.lootcachesopened)) {
    player.lootcachesopened = 1;
  } else {
    player.lootcachesopened++;
  }

  if(game_utility::getgametype() == "plunder") {
    player br_public::updatebrscoreboardstat("lootCachesOpened", player.lootcachesopened);
  }

  player thread points::doscoreevent(#"hash_d9180ca5c5dc7b88");
}

function getcrateusetime() {
  return level.ks_airdropcrateusetime;
}

function alternatebrcircle() {
  level.br_level.br_circleclosetimes = [level.ks_circleclosetime, level.ks_circleclosetime];
  level.br_level.br_circledelaytimes = [level.ks_circledelaytime + 40, level.ks_circledelaytime];
  level.br_level.br_circleshowdelaydanger = [1, 0];
  level.br_level.br_circleshowdelaysafe = [0, 0];
  level.br_level.br_circleminimapradii = [level.ks_circleminimapradius, level.ks_circleminimapradius];
  level.br_level.br_circleradii = [level.ks_circleradius, level.ks_circleradius, level.ks_circleradius];

  if(level.ks_circlemoving) {
    circleradius = [];
    circleclosetime = [];
    delaytime = [];
    minimapradius = [];

    for(i = 0; i < level.ks_circlecount; i++) {
      circleradius[circleradius.size] = level.ks_circleradius;
      circleclosetime[circleclosetime.size] = level.ks_circleclosetime;
      delaytime[delaytime.size] = level.ks_circledelaytime;
      minimapradius[minimapradius.size] = level.ks_circleminimapradius;
    }

    br_circle::extendcirclelist(circleradius, circleclosetime, delaytime, minimapradius);
    return;
  }

  level.br_level.staticcircle = 1;
}

function waitandstartscorepolling() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  thread brking_rankupdate();
}

function brking_onplayerconnect(player) {
  player.personalscorecount = 0;
  player.kingslayerkills = 0;
  player.kingslayerdeaths = 0;
}

function brking_onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  br::onplayerkilled(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid);

  if(level.var_ece3c643b8f0fb95) {
    self.var_9eab553e66fe1de3 = 1;
  }

  br::function_ccd86d629929e144();

  if(br_public::function_379fb7b09f4ef13e()) {
    return;
  }

  if(isDefined(attacker) && isPlayer(self)) {
    brking_givepoints(attacker, self);
  }
}

function brking_givepoints(killer, killed) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  if(killer != killed && isDefined(killer.team)) {
    var_37aa1f7a6700f740 = killer.team;
    var_45e4a7ab0069b3b1 = 1;
    var_baeecef5f860efb4 = 1;

    if(level.ks_pointkingsgetnobonus) {
      foreach(player in level.lootleaders) {
        if(player.team == var_37aa1f7a6700f740) {
          var_baeecef5f860efb4 = 0;
          break;
        }
      }
    }

    if(level.var_12340d06a63599f5 == 0 && !flags::gameflag("placement_updates_allowed")) {
      var_baeecef5f860efb4 = 0;
    }

    if(var_baeecef5f860efb4 == 1) {
      foreach(player in level.lootleaders) {
        bonuspoints = level.ks_pointbonusforteam ? player.team == killed.team : player == killed;

        if(bonuspoints) {
          var_45e4a7ab0069b3b1 = level.ks_pointsperkingslain;
          killer.kingslayerkills++;
          killer packextrascore0();
          killed.kingslayerdeaths++;
          killed packextrascore0();
          haskillstreak = isDefined(killer.streakdata.streaks[1]);
          var_47eab0a7f85f911c = function_989a118c727ff6fb(killer);
          killer br_pickups::forcegivekillstreak(var_47eab0a7f85f911c, haskillstreak, 1);
          killer thread hud_message::showsplash("kingslayer_" + var_47eab0a7f85f911c);
          killer thread rank::scoreeventpopup(#"hvt_kill");
          killer thread rank::scoreeventpopup(hashcat(#"teamscore_notify_", var_45e4a7ab0069b3b1));
          break;
        }
      }
    }

    level.teamdata[var_37aa1f7a6700f740]["teamTotalScore"] = level.teamdata[var_37aa1f7a6700f740]["teamTotalScore"] + var_45e4a7ab0069b3b1;
    killer.personalscorecount += var_45e4a7ab0069b3b1;

    if(level.var_43a48d7594b1b278 > 0) {
      if(level.teamdata[var_37aa1f7a6700f740]["teamTotalScore"] >= level.var_43a48d7594b1b278) {
        level notify(#"hash_1c706c508b3db77d");
      }
    }
  }
}

function packextrascore0(data) {
  packedvalue = self.kingslayerkills;

  if(packedvalue > 255) {
    packedvalue = 255;
  }

  deathsvalue = self.kingslayerdeaths;

  if(deathsvalue > 255) {
    deathsvalue = 255;
  }

  packedvalue += deathsvalue << 8;
  stats::setextrascore0(packedvalue);
}

function packclientmatchdata() {
  packedvalue = self.kingslayerkills;

  if(packedvalue > 255) {
    packedvalue = 255;
  }

  deathsvalue = self.kingslayerdeaths;

  if(deathsvalue > 255) {
    deathsvalue = 255;
  }

  packedvalue += deathsvalue << 8;
  placements = gamescore::getteamscoreplacements();
  placement = placements[self.team];

  if(isDefined(placement)) {
    setclientmatchdata("players", self.clientmatchdataid, "placement", placement);
  }

  setclientmatchdata("players", self.clientmatchdataid, "extrascore4", packedvalue);
  lootcachesopened = self.lootcachesopened ?? 0;
  setclientmatchdata("players", self.clientmatchdataid, "extrascore5", lootcachesopened);
}

function eomawardplayerxp() {
  level waittill(#"give_match_bonus");
  waitframe();
  var_1c54589b7332d705 = getdvarfloat(@ "hash_624dff063fdc19e4", 1);
  var_9148a6210e2ab1f5 = getdvarfloat(@ "hash_5776e92fc7e990f4", 1);
  var_dc69e59dbefd12a4 = getdvarint(@ "hash_a0c1b8638163484e", 10000);
  var_99c563bc16322d5 = getdvarint(@ "hash_7845f9181d5707ba", 7500);
  var_bc8c0cd3f01662ef = getdvarint(@ "hash_163aca343e614b6e", 5000);

  foreach(team in level.teamnamelist) {
    teamplunder = 0;
    var_6852db71ff10f7af = 0;
    placement = game["teamPlacements"][team];
    placementscore = 0;

    if(var_6852db71ff10f7af) {
      placementscore = var_99c563bc16322d5;
    } else if(placement <= 10) {
      placementscore = var_bc8c0cd3f01662ef;
    } else {
      placementscore = 2500;
    }

    players = teams::getteamdata(team, "players");

    foreach(player in players) {
      if(!player game_utility_mp::rankingenabled() || !player hasplayerdata()) {
        continue;
      }

      if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
        if(isDefined(player.leaderboarddata["cash"])) {
          player.leaderboarddata["cash"] = player.leaderboarddata["cash"] + int(teamplunder / 10000);
        }

        if(isDefined(level.leaderboardfunc["cash"])) {
          [[level.leaderboardfunc["cash"]]](player, int(teamplunder / 10000));
        }

        assert(isint(int(teamplunder / 10000)) || isfloat(int(teamplunder / 10000)), "<dev string:x9e>");

        if(isDefined(player.pers["cash"])) {
          player.pers["cash"] = player.pers["cash"] + int(teamplunder / 10000);
        }
      }

      combatxp = player.pers["combatXP"];

      if(!isDefined(combatxp)) {
        combatxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 0, combatxp);
      missionxp = player.pers["missionXP"];

      if(!isDefined(missionxp)) {
        missionxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 1, missionxp);
      lootingxp = player.pers["lootingXP"];

      if(!isDefined(lootingxp)) {
        lootingxp = 0;
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 2, lootingxp);
      heldscore = 0;

      if(isDefined(player.plundercount)) {
        heldscore = int(player.plundercount * var_1c54589b7332d705);
      }

      var_fc27070e3ca331fd = 0;

      if(isDefined(player.plunderbanked)) {
        var_fc27070e3ca331fd = int(player.plunderbanked * var_9148a6210e2ab1f5);
      }

      score = heldscore + var_fc27070e3ca331fd;

      if(score > 0) {
        player rank::giverankxp(#"cash_conversion_bonus", score, undefined, 1, 1);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 3, 0);
      matchbonus = 0;

      if(isDefined(player.matchbonus)) {
        matchbonus = int(player.matchbonus);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 4, matchbonus);

      if(placementscore > 0) {
        player rank::giverankxp(#"placement_bonus", placementscore, undefined, 1, 1);
      }

      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 5, placementscore);
      initialxp = player getplayerdata(level.var_6f9b00680ed002d8, "aarValue", 6);
      finalxp = initialxp + player.pers["summary"]["xp"];
      player setplayerdata(level.var_6f9b00680ed002d8, "aarValue", 7, finalxp);
    }
  }
}

function brking_updateteamscore(kingslayerteamscore, team, var_b24ab0ef98745bd8) {
  oldscore = int(game["teamScores"][team]);
  delta = kingslayerteamscore - oldscore;

  if(delta != 0) {
    skipvo = br_public::function_379fb7b09f4ef13e() ? 1 : undefined;
    level thread gamescore::giveteamscoreforobjective(team, delta, 0, undefined, skipvo, var_b24ab0ef98745bd8);
  }

  return delta;
}

function function_88e982ca85379c68(neworigin) {
  objidpoolmanager::update_objective_position(self.objectiveiconid, neworigin);
}

function brking_rankupdate() {
  level endon(#"game_ended");
  var_27aac539cdead110 = 0;
  var_f45c2be7325ffe84 = [];
  var_37a08098fe75abf5 = level.hideleaderhashuntilpercent != 0;
  var_dcebe3fe0a1d7d3b = 0;

  while(true) {
    waittillframeend();
    var_f22c8f0f0772c6f8 = level.called50percentprogress && level.called75percentprogress && level.called90percentprogress;
    wincost = level.ks_pointstowin;
    var_27aac539cdead110 += level.framedurationseconds;

    if(level.usemilestonephases) {
      var_5c58b0b02fe77ca5 = flags::gameflag("placement_updates_allowed");
    } else {
      var_5c58b0b02fe77ca5 = var_27aac539cdead110 > level.secondsbeforeplacementupdates;
    }

    splashesallowed = level.showplacementsplashesandmusic && var_5c58b0b02fe77ca5;
    placements = gamescore::getteamscoreplacements();
    var_1ddc65377fbc06a1 = level.teamplunderscoremechanic;
    team90 = undefined;
    team75 = undefined;
    team50 = undefined;
    var_6989b73224d99e93 = [];
    playerscores = [];
    playerlookup = [];
    winningteam = "none";
    secondplaceteam = "none";
    highscore = -1;
    secondplacescore = 0;

    foreach(team in level.teamnamelist) {
      kingslayerteamscore = level.teamdata[team]["teamTotalScore"];
      delta = brking_updateteamscore(kingslayerteamscore, team, level.brgametype.firstteam);
      previousplacement = getpreviousplacement(team);
      placement = placements[team];

      if(kingslayerteamscore > highscore) {
        if(highscore > secondplacescore) {
          secondplacescore = highscore;
          secondplaceteam = winningteam;
        }

        highscore = kingslayerteamscore;
        winningteam = team;
      } else if(winningteam != "none") {
        if(kingslayerteamscore > secondplacescore) {
          secondplacescore = kingslayerteamscore;
          secondplaceteam = team;
        }
      }

      pockets = kingslayerteamscore;
      total = kingslayerteamscore;
      banked = 0;

      if(total >= wincost * 0.9) {
        team90 = team;
      } else if(total >= wincost * 0.75) {
        team75 = team;
      } else if(total >= wincost * 0.5) {
        team50 = team;
      }

      level thread music_br::function_62cd7abed575c794(total, wincost);
      players = teams::getfriendlyplayers(team, 0);
      updateplacements(placements, players);

      foreach(player in players) {
        playerscores[player.guid] = player.personalscorecount;
        playerlookup[player.guid] = player;
      }

      if(splashesallowed) {
        if(placement == 1) {
          var_6989b73224d99e93[var_6989b73224d99e93.size] = team;
        } else if(placement <= 5) {
          if(previousplacement > 5) {
            hud_util::showsplashtoteam(team, "bm_top_5");
          }
        } else if(placement <= 10) {
          if(previousplacement > 10) {
            hud_util::showsplashtoteam(team, "bm_top_10");
          }
        }
      }

      if(total >= wincost) {
        level thread givewincondition(team);
      }
    }

    foreach(player in level.players) {
      teamscore = level.teamdata[player.team]["teamTotalScore"];
      player setclientomnvar("ui_br_team_cash_banked", int(teamscore));
      player setclientomnvar("ui_br_team_cash_pockets", int(teamscore >= highscore ? secondplacescore : highscore));
    }

    teamsorted = [];
    playersorted = [];

    if(level.lootleadermarksontopteams == 1) {
      teamsorted = tablesort(game["teamPlacements"]);
    } else {
      if(level.lootleadermarksontopteams == 2) {
        teamsorted[0] = winningteam;
      }

      playersorted = tablesort(playerscores, 1);
    }

    level.brgametype.firstteam = winningteam;

    if(winningteam == "none") {
      var_f45c2be7325ffe84 = [];
      waitframe();
      continue;
    }

    if(!var_37a08098fe75abf5 && highscore >= wincost * level.hideleaderhashuntilpercent * 0.1) {
      setomnvar("ui_br_leader_hash_percentage_hit", 1);
      var_37a08098fe75abf5 = 1;
    }

    if(!splashesallowed || highscore == 0) {
      waitframe();
      continue;
    }

    if(level.lootleadermarksontopteams > 0) {
      if(level.dmzlootleaderupdateonpickup || level.plunderupdatelootleadermarks) {
        updatelootleadermarks(playerscores, playersorted, playerlookup, teamsorted);
        level.plunderupdatelootleadermarks = 0;
      }
    } else if(level.dmzlootleaderupdateonpickup || level.plunderupdatelootleadermarks) {
      updatelootleadermarks(playerscores, playersorted, playerlookup);
      level.plunderupdatelootleadermarks = 0;
    }

    foreach(team in var_6989b73224d99e93) {
      if(!arraycontains(var_f45c2be7325ffe84, team)) {
        if(level.topteamsever[team]) {
          if(!br_public::function_379fb7b09f4ef13e()) {
            hud_util::showsplashtoteam(team, "bm_top_team_regained");
          }

          continue;
        }

        if(!br_public::function_379fb7b09f4ef13e()) {
          hud_util::showsplashtoteam(team, "bm_top_team");
        }

        level.topteamsever[team] = 1;
      }
    }

    if(var_6989b73224d99e93.size > 0) {
      foreach(team in var_f45c2be7325ffe84) {
        if(!arraycontains(var_6989b73224d99e93, team)) {
          hud_util::showsplashtoteam(team, "bm_top_team_lost");
        }
      }
    }

    var_f45c2be7325ffe84 = var_6989b73224d99e93;
    level.topteam = winningteam;
    level.previousplacements = placements;

    if(!var_f22c8f0f0772c6f8) {
      if(!level.called90percentprogress && isDefined(team90)) {
        level.called90percentprogress = 1;

        if(!br_public::function_379fb7b09f4ef13e()) {
          if(!level.disablepercentageannouncements) {
            hud_util::showsplashtoallexceptteam(team90, "bm_first_to_90_them");
            hud_util::showsplashtoteam(team90, "bm_first_to_90_us");
            level thread br_public::brleaderdialog("final_circle", 0, undefined, undefined, 2);
          }
        }
      } else if(!level.called75percentprogress && isDefined(team75)) {
        level.called75percentprogress = 1;

        if(!br_public::function_379fb7b09f4ef13e()) {
          if(!level.disablepercentageannouncements) {
            hud_util::showsplashtoallexceptteam(team75, "bm_first_to_75_them");
            hud_util::showsplashtoteam(team75, "bm_first_to_75_us");
          }
        }
      } else if(!level.called50percentprogress && isDefined(team50)) {
        level.called50percentprogress = 1;

        if(!br_public::function_379fb7b09f4ef13e()) {
          if(!level.disablepercentageannouncements) {
            hud_util::showsplashtoallexceptteam(team50, "bm_first_to_50_them");
            hud_util::showsplashtoteam(team50, "bm_first_to_50_us");
          }
        }
      }
    }

    waitframe();
  }
}

function updateplacements(placements, players) {
  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    placement = placements[player.team];
    player omnvar_utility::setcachedclientomnvar("ui_br_team_placement", placement);
    player omnvar_utility::setcachedclientomnvar("ui_br_player_position", placement);
  }
}

function getpreviousplacement(team) {
  if(isDefined(level.previousplacements)) {
    return level.previousplacements[team];
  }

  return -1;
}

function hackclientomnvarclamp(omnvar, val) {
  valclamp = int(min(val, 131072));
  assert(val == valclamp, "<dev string:xc4>" + val);
  self setclientomnvar(omnvar, valclamp);
}

function hackomnvarclamp(omnvar, val) {
  valclamp = int(min(val, 131072));
  assert(val == valclamp, "<dev string:xc4>" + val);
  setomnvar(omnvar, valclamp);
}

function updatelootleadermarks(playerscores, playersorted, playerlookup, teamsorted) {
  level.lootleadersprev = level.lootleaders;
  level.lootleaders = [];

  if(level.lootleadermarksontopteams == 1) {
    for(i = 0; i < level.lootleadermarkcount; i++) {
      var_470c5e5ad91a5b14 = getlootteamleader(i, playerscores, teamsorted);

      if(isDefined(var_470c5e5ad91a5b14)) {
        level.lootleaders[level.lootleaders.size] = playerlookup[var_470c5e5ad91a5b14];
      }
    }
  } else if(level.lootleadermarksontopteams == 2) {
    var_470c5e5ad91a5b14 = getlootteamleader(0, playerscores, teamsorted);

    if(isDefined(var_470c5e5ad91a5b14)) {
      level.lootleaders[0] = playerlookup[var_470c5e5ad91a5b14];
    }

    foreach(playerkey in playersorted) {
      player = playerlookup[playerkey];
      tokens = playerscores[playerkey];

      if(tokens == 0) {
        break;
      }

      if(tokens == level.risktokenstokeep) {
        continue;
      }

      if(arraycontains(level.lootleaders, player)) {
        continue;
      }

      level.lootleaders[level.lootleaders.size] = player;

      if(level.lootleaders.size == level.lootleadermarkcount) {
        break;
      }
    }
  } else {
    foreach(player in playersorted) {
      tokens = playerscores[player];

      if(tokens == 0) {
        break;
      }

      level.lootleaders[level.lootleaders.size] = playerlookup[player];

      if(level.lootleaders.size == level.lootleadermarkcount) {
        break;
      }
    }
  }

  foreach(player in level.lootleadersprev) {
    if(isDefined(player) && !arraycontains(level.lootleaders, player)) {
      removeplayeraslootleader(player);
    }
  }

  level notify(#"hash_8ea89e3f5091ca52");

  if(level.lootleadermarks.size < level.lootleadermarkcount) {
    for(i = 0; i < level.lootleadermarkcount; i++) {
      instance = spawnStruct();
      instance.hidden = 0;
      instance br_contract_manager::createquestobjicon("ui_mp_br_mapmenu_icon_assassin_objective_enemy", "active");
      level.lootleadermarks[i] = instance;
    }
  }

  for(i = 0; i < level.lootleadermarkcount; i++) {
    instance = level.lootleadermarks[i];

    if(isDefined(level.lootleaders[i])) {
      instance.targetplayer = level.lootleaders[i];
      instance.targetplayer.lootleaderinstance = instance;
      location = instance.targetplayer.origin;
      newmark = arraycontains(level.lootleaders, instance.targetplayer) && !arraycontains(level.lootleadersprev, instance.targetplayer);

      if(instance.hidden == 0) {
        showtoplayers = teams::getenemyplayers(instance.targetplayer.team, 0);

        foreach(player in showtoplayers) {
          instance function_27729d45b3506b6e(player);
        }

        hidefromplayers = teams::getfriendlyplayers(instance.targetplayer.team, 0);

        foreach(player in hidefromplayers) {
          instance function_4db5cae43aefa7ea(player);
        }
      }

      if(newmark) {
        addplayeraslootleader(instance);
      }

      continue;
    }

    instance.targetplayer = undefined;
    objective_removeallfrommask(instance.objectiveiconid);
  }
}

function function_610471b316c32aa5() {
  level endon(#"game_ended");
  level waittill(#"hash_8ea89e3f5091ca52");

  while(true) {
    for(i = 0; i < level.lootleadermarkcount; i++) {
      instance = level.lootleadermarks[i];

      if(isDefined(instance.targetplayer)) {
        if(!player::isreallyalive(instance.targetplayer) && instance.hidden == 0) {
          instance.hidden = 1;
          objective_removeallfrommask(instance.objectiveiconid);
          level notify(#"objective_delete", instance.objectiveiconid);
        } else if(player::isreallyalive(instance.targetplayer) && instance.hidden == 1) {
          if(!level.var_ece3c643b8f0fb95 || instance.targetplayer.var_9eab553e66fe1de3 == 0) {
            instance.hidden = 0;
            showtoplayers = teams::getenemyplayers(instance.targetplayer.team, 0);

            foreach(player in showtoplayers) {
              instance function_27729d45b3506b6e(player);
            }
          }
        }

        instance function_88e982ca85379c68(instance.targetplayer.origin);
        continue;
      }

      if(instance.hidden == 0) {
        instance.hidden = 1;
        objective_removeallfrommask(instance.objectiveiconid);
      }
    }

    if(level.var_57a481d5824a220b > 0) {
      wait level.var_57a481d5824a220b;
      continue;
    }

    waitframe();
  }
}

function function_27729d45b3506b6e(player) {
  br_contract_manager::showquestobjicontoplayer(player);
}

function function_4db5cae43aefa7ea(player) {
  br_contract_manager::hidequestobjiconfromplayer(player);
}

function getlootteamleader(index, playerscores, teamsorted) {
  team = teamsorted[index];
  var_f5f4fea7878889ae = 0;
  plunder = 0;

  if(level.teamdata[team]["players"].size == 0) {
    return;
  }

  var_470c5e5ad91a5b14 = level.teamdata[team]["players"][0].guid;

  foreach(player in level.teamdata[team]["players"]) {
    var_f5f4fea7878889ae = playerscores[player.guid];

    if(var_f5f4fea7878889ae > plunder) {
      plunder = var_f5f4fea7878889ae;
      var_470c5e5ad91a5b14 = player.guid;
    }
  }

  return var_470c5e5ad91a5b14;
}

function addplayeraslootleader(instance) {
  player = instance.targetplayer;

  if(player::isreallyalive(player)) {
    player br::function_f2d49b5c22624ea2();

    if(!br_public::function_379fb7b09f4ef13e()) {
      player hud_message::showsplash("bm_player_marked");
    }
  }
}

function updatelootleadersonfixedinterval() {
  level notify(#"restartlootleaders");
  level endon(#"restartlootleaders");
  level endon(#"game_ended");
  interval = getdvarfloat(@ "scr_plunder_loot_leader_update_interval", 15);
  blinkinterval = getdvarfloat(@ "hash_b82244f91b963437", 5);
  initialvalue = getdvarint(@ "hash_114aa0db563f4c19", 800);
  finalvalue = getdvarint(@ "hash_4f47f4bd5cfef308", 200);
  solidinterval = interval - blinkinterval;
  flags::gameflagwait("placement_updates_allowed");

  while(true) {
    level.plunderupdatelootleadermarks = 1;
    utility::waittill_notify_or_timeout("bmo_overtime_start", solidinterval);
  }
}

function placementupdatewait() {
  flags::gameflagwait("prematch_done");

  if(isDefined(level.secondsbeforeplacementupdates)) {
    wait level.secondsbeforeplacementupdates;
  }

  if(level.var_43a48d7594b1b278 > 0) {
    level waittill(#"hash_1c706c508b3db77d");
  }

  flags::gameflagset("placement_updates_allowed");
}

function removeplayeraslootleader(player) {
  player br::function_ccd86d629929e144();

  if(isDefined(player.lootleaderinstance)) {
    foreach(entry in level.players) {
      player.lootleaderinstance function_4db5cae43aefa7ea(entry);
    }

    player.lootleaderinstance.targetplayer = undefined;
    player.lootleaderinstance = undefined;
  }

  level.lootleaders = arrayremove(level.lootleaders, player);
}

function givewincondition(winteam) {
  waitframe();
  updateplacements(gamescore::getteamscoreplacements(), level.players);

  if(level.triggeredwincondition) {
    return;
  }

  level.triggeredwincondition = 1;
  level thread gamelogic_mp::endgame(winteam, game["end_reason"]["objective_completed"]);
  winnerplayers = [];

  if(isDefined(winteam) && winteam != "tie") {
    winnerplayers = teams::getteamdata(winteam, "players");
  }
}

function ononeleftevent(team) {}

function playerspawnendofgame() {
  if(!self.controlsfrozen) {
    player::_freezecontrols(1, undefined, "spawnEndOfGame");
  }

  spawnpoint = spawnStruct();
  player = self getspectatingplayer();

  if(!isDefined(player)) {
    player = self;
  }

  spawnpoint.origin = player.origin;
  spawnpoint.angles = player.angles;

  if(!player isonground()) {
    tracecontents = trace::create_default_contents(1);
    spawnpoint.origin = br_public::droptogroundmultitrace(spawnpoint.origin, 0, -20000, tracecontents);
  }

  spawnpoint.origin += (0, 0, 100);

  if(!isDefined(level.endmatchcamerastriggered)) {
    level.endmatchcamerastriggered = 1;
    level thread triggerbloodmoneyendcameras();
  }

  return true;
}

function initendcameralocations() {
  var_557fdd6aa92d5469 = [];
  level.endcameraorigins = [];
  level.endcameraangles = [];

  if(level.mapname == "mp_br_mechanics") {
    level.endcameraorigins[0] = (8682, -1036, 427);
    level.endcameraangles[0] = (14, 163, 0);
    level.endcameraorigins[1] = (-1139, -3425, 1116);
    level.endcameraangles[1] = (33, 75, 0);
    level.endcameraorigins[2] = (-5567, -4786, 1116);
    level.endcameraangles[2] = (37, 192, 0);
    return;
  }

  level.endcameraorigins[0] = (-36548, -31983, 2400);
  level.endcameraangles[0] = (12, 72, 0);
  level.endcameraorigins[1] = (-17592, -36440, 1379);
  level.endcameraangles[1] = (17, 90, 0);
  level.endcameraorigins[2] = (-3520, -34298, 1217);
  level.endcameraangles[2] = (11, 110, 0);
  level.endcameraorigins[3] = (-9577, -25957, 360);
  level.endcameraangles[3] = (357, 82, 0);
  level.endcameraorigins[4] = (23022, -26926, 1359);
  level.endcameraangles[4] = (16, 101, 0);
  level.endcameraorigins[5] = (31261, -29753, 1359);
  level.endcameraangles[5] = (27, 52, 0);
  level.endcameraorigins[6] = (44843, -41261, 3220);
  level.endcameraangles[6] = (16, 52, 0);
  level.endcameraorigins[7] = (44229, -15403, 1331);
  level.endcameraangles[7] = (13, 72, 0);
  level.endcameraorigins[8] = (44491, 3484, 1638);
  level.endcameraangles[8] = (23, 11, 0);
  level.endcameraorigins[9] = (16047, -3206, 2613);
  level.endcameraangles[9] = (27, 309, 0);
  level.endcameraorigins[10] = (5668, -5905, 1614);
  level.endcameraangles[10] = (23, 304, 0);
  level.endcameraorigins[11] = (-13412, -20443, 1033);
  level.endcameraangles[11] = (11, 109, 0);
  level.endcameraorigins[12] = (-30369, -7811, 1680);
  level.endcameraangles[12] = (31, 339, 0);
  level.endcameraorigins[13] = (-26278, 4081, 142);
  level.endcameraangles[13] = (6, 110, 0);
  level.endcameraorigins[14] = (-16429, 6021, 847);
  level.endcameraangles[14] = (21, 57, 0);
  level.endcameraorigins[15] = (-7525, 11672, 1082);
  level.endcameraangles[15] = (14, 46, 0);
  level.endcameraorigins[16] = (8356, 15296, 2021);
  level.endcameraangles[16] = (12, 38, 0);
  level.endcameraorigins[17] = (26010, 29975, 2716);
  level.endcameraangles[17] = (13, 68, 0);
  level.endcameraorigins[18] = (12043, 30910, 3081);
  level.endcameraangles[18] = (21, 88, 0);
  level.endcameraorigins[19] = (7127, 52592, 2100);
  level.endcameraangles[19] = (28, 241, 0);
  level.endcameraorigins[20] = (-6693, 56481, 4026);
  level.endcameraangles[20] = (16, 246, 0);
  level.endcameraorigins[21] = (-21394, 37175, 757);
  level.endcameraangles[21] = (2, 124, 0);
  level.endcameraorigins[22] = (-26151, 25577, 271);
  level.endcameraangles[22] = (357, 10, 0);
}

function triggerbloodmoneyendcameras() {
  playerscalculated = 0;

  foreach(player in level.players) {
    player thread playmatchendcamera(player, getbestcameraindex(player));
    playerscalculated++;

    if(playerscalculated == 5) {
      waitframe();
      playerscalculated = 0;
    }
  }
}

function getbestcameraindex(player) {
  var_871bd590a6a75d91 = undefined;
  shortestdist = undefined;

  foreach(index, origin in level.endcameraorigins) {
    dist = distance2dsquared(player.origin, origin);

    if(dist <= 9000000) {
      return index;
    }

    if(!isDefined(shortestdist) || shortestdist > dist) {
      shortestdist = dist;
      var_871bd590a6a75d91 = index;
    }
  }

  return var_871bd590a6a75d91;
}

function playmatchendcamera(player, cameraindex) {
  originstart = level.endcameraorigins[cameraindex];
  anglesstart = level.endcameraangles[cameraindex];
  originend = originstart + anglestoright(anglesstart) * 1000;
  anglesend = anglesstart;
  cament = spawn("script_model", originstart);
  cament setModel("tag_origin");
  cament.angles = anglesstart;
  player cameralinkTo(cament, "tag_origin");
  cament moveTo(originend, 60);
  cament rotateTo(anglesend, 60);
}

function brking_managecircles() {
  level endon(#"game_ended");
  level thread brking_watchcircletimers();

  while(true) {
    level waittill(#"br_circle_set");
    brking_movenextcirclecenter();
  }
}

function brking_movenextcirclecenter(index = level.br_circle.circleindex + 1) {
  if(level.br_level.br_circlecenters.size <= index || !level.ks_circlemoving) {
    return;
  }

  var_7cf992adb04ee8a9 = level.br_level.br_circlecenters[index];
  nextcircledistance = level.ks_circlemovedist;
  newcenter = var_7cf992adb04ee8a9;
  randompoint = br_circle::getrandompointincircle(var_7cf992adb04ee8a9, nextcircledistance, 0.8, 1);
  circledirection = randompoint - var_7cf992adb04ee8a9;

  if(level.lootleaders.size > 0) {
    circledirection = level.var_3636bdf6f31bf1b2 ? var_7cf992adb04ee8a9 - level.lootleaders[0].origin : level.lootleaders[0].origin - var_7cf992adb04ee8a9;
  }

  circledirection = vectorNormalize(circledirection) * nextcircledistance;
  newcenter += circledirection;

  if(!function_28fb5745e6ac1991(newcenter + circledirection)) {
    circledirection = vectorNormalize(level.br_level.br_mapcenter - var_7cf992adb04ee8a9) * nextcircledistance;
    newcenter = var_7cf992adb04ee8a9 + circledirection;
  }

  level.br_level.br_circlecenters[index + 1] = newcenter;
}

function function_28fb5745e6ac1991(pt) {
  bounds = level.br_level.br_mapbounds;
  pad = level.var_c530f740e5b95fd8;
  inmapbounds = pt[0] < bounds[0][0] * pad && pt[0] > bounds[1][0] * pad && pt[1] < bounds[0][1] * pad && pt[1] > bounds[1][1] * pad;
  return inmapbounds;
}

function brking_watchcircletimers() {
  level endon(#"game_ended");
  level.circleclosestarttime = gettime();

  while(true) {
    level waittill(#"br_circle_started");
    level.circleclosestarttime = gettime();
  }
}

function brking_getcirclepercentmoved() {
  return (gettime() - level.circleclosestarttime) / 1000 / level.ks_circleclosetime;
}

function brking_getcenterofcircle() {
  circlepercent = brking_getcirclepercentmoved();

  if(level.br_circle.circleindex < 0) {
    return level.br_level.br_circlecenters[0];
  }

  if(circlepercent > 1) {
    return level.br_level.br_circlecenters[level.br_circle.circleindex];
  }

  curcircle = level.br_level.br_circlecenters[level.br_circle.circleindex + 1];
  prevcircle = level.br_level.br_circlecenters[level.br_circle.circleindex];
  return vectorlerp(prevcircle, curcircle, brking_getcirclepercentmoved());
}

function brking_ispointinmovingcircle(point) {
  center = brking_getcenterofcircle();
  disttopoint = distance2d(point, center);
  return disttopoint < level.ks_circleradius;
}

function brking_getrandompointinmovingcircle(percentmin, percentmax) {
  center = brking_getcenterofcircle();
  return br_circle::getrandompointincircle(center, level.ks_circleradius, percentmin, percentmax);
}

function private function_ead10592c7e6d317(team) {
  return true;
}