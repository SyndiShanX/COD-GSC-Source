/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a729e95979717f8.gsc
*********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\cash.gsc;
#using script_353e34c229ca1589;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5419a3cef3ae9d6;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\execution;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hud_message;
#using scripts\mp\lightarmor;
#using scripts\mp\locksandkeys;
#using scripts\mp\playerlogic;
#using scripts\mp\scoreboard;
#using scripts\mp\spawnlogic;

#namespace towerclimb;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  globallogic::init();
  globallogic::setupcallbacks();
  initializematchrules();
  level.onstartgametype = &onstartgametype;
  level.getspawnpoint = &getspawnpoint;
  level.modeonspawnplayer = &onspawnplayer;
  level.onplayerconnectstream = &onplayerconnectstream;
  level.ononeleftevent = &brononeleftevent;
  level.forcegivesuper = &item_super::function_ea946b46f6cd671f;
  level.modeplayerkilledspawn = &function_6302b48cc1f46cf4;
  level thread initai();
  function_6c121b2b3272aa1d();
  level.var_a629e0989043efd8 = 1;
  level.disableforfeit = 1;
  level.var_b05cefe0c59dde7f = 1;
  level.var_d5c2787fbd88bebd = getdvarint(@ "hash_31afd0e1d896114a", 1);
  level.var_83afcf8757e058d3 = getdvarint(@ "hash_eefb9c49e01093a6", 1);
  level.var_3debc912ebccc10b = &function_3debc912ebccc10b;
  level thread common::updatecommongametypedvars();

  callback::add(#"player_spawned", &function_b9cda8115c942f37);
  callback::add(#"player_death", &onplayerdeath);
  callback::add(#"player_connect", &function_845c779702b75e39);
  currency::function_6c07a4b577bcf190(#"plunder", undefined, &function_e4b9ea34f13d05ab);
  namespace_8847b452ba111ea8::init();
  setDvar(@ "bg_piggybackarmoronnvg", 1);
}

function onstartgametype() {
  level thread function_4bb9eef494129762();
}

function private function_6c121b2b3272aa1d() {
  level.bcs_mindist = 500;
  level.bcs_neardist = 1625;
  level.var_d9e54908db3a5ba3 = 2125;
  level.bcs_fardist = 3500;
  level.var_1944a83fd1835aa9 = 1625;
  level.var_b0ea930c0b776ea = 180;
  level.var_deceff995bc40063 = squared(level.bcs_mindist);
  level.var_822444fd128d6523 = squared(level.bcs_neardist);
  level.var_38a0031c43023615 = squared(level.var_d9e54908db3a5ba3);
  level.var_abf4710b2183b7ee = squared(level.bcs_fardist);
  level.var_2669df2a353bf04b = squared(level.var_1944a83fd1835aa9);
}

function private function_845c779702b75e39(params) {
  startingamount = 0;

  if(getdvarint(@ "hash_d5d3cbbdd6f5454b", 0) > 0) {
    startingamount = getdvarint(@ "hash_d5d3cbbdd6f5454b", 0);
  }

  currency::init_player_currency("plunder", startingamount);
}

function private function_e4b9ea34f13d05ab(plunder) {
  self.currency["plunder"] = plunder;
  cash::playersetplunderomnvar(plunder);
}

function initializematchrules() {
  game_utility_mp::setcommonrulesfrommatchrulesdata();
}

function function_7704813f7bab0e07() {
  level.nosuspensemusic = 1;

  if(getdvarint(@ "hash_9c43b60485fbd92e", 0) != 1) {
    level waittill(#"prematch_done");
  } else {
    wait 5;
  }

  audio_utility::snd_transient_load("mp_gamemode_dmz");
}

function brononeleftevent(team) {}

function function_ada3345aa0195345(var_6119db8c873bf524) {
  level endon(#"game_ended");
  currnode = var_6119db8c873bf524;

  if(isDefined(var_6119db8c873bf524.target)) {
    var_9c22959fe075abe9 = 0;
    var_265db828d5a9934e = 0;

    while(!var_9c22959fe075abe9) {
      nextnode = utility::getStruct(currnode.target, "targetname");

      if(!isDefined(nextnode) || nextnode.var_87426aaf47de68d9) {
        var_9c22959fe075abe9 = 1;
        continue;
      }

      currnode = nextnode;
      var_265db828d5a9934e++;

      if(!isDefined(currnode.target)) {
        var_9c22959fe075abe9 = 1;
      }

      if(var_265db828d5a9934e > 9) {
        assertmsg("<dev string:x24>");
        var_9c22959fe075abe9 = 1;
      }
    }
  }

  currnode.var_87426aaf47de68d9 = 1;
  return currnode;
}

function getspawnpoint() {
  return spawnlogic::function_3f9d5fcfb93d4190(self);
}

function onplayerconnectstream() {
  thread function_31940dfe425b6ea6();
  thread function_d61ec1288412e4df();
  return false;
}

function onspawnplayer(revivespawn) {
  utility::callsharedfunc(#"dmz", #"hash_cbf29b092d14a705");
  thread function_11f6d460e79e3a62();
}

function private function_11f6d460e79e3a62() {
  self endon(#"disconnect");
  self waittill(#"giveloadout");
  startingexecution = self.executionref;

  while(true) {
    self waittill(#"melee_swipe_start");
    var_ff27b6e0e0d50254 = function_ff27b6e0e0d50254();

    if(var_ff27b6e0e0d50254 != function_6b74914a613b288d()) {
      execution::_giveexecution(var_ff27b6e0e0d50254 ? "execution_039" : startingexecution);
    }
  }
}

function private function_ff27b6e0e0d50254() {
  return true;
}

function private function_6b74914a613b288d() {
  return self.executionref === "execution_039";
}

function onplayerdeath(params) {
  if(isPlayer(self)) {
    common_inventory::function_1706ab4cdf733fb3();
    thread utility::callsharedfunc(#"hash_97265276bf6710bd", #"hash_e93fcf06d557342f");
  }
}

function function_b9cda8115c942f37(params = {}) {
  if(!params.revivespawn) {
    function_6686b887cea29d1b(self);
  }
}

function function_6686b887cea29d1b(player) {
  if(!isDefined(player)) {
    return;
  }

  weapons = self getweaponslistprimaries();

  foreach(weapon in weapons) {
    self givemaxammo(weapon);
    self setweaponammoclip(weapon, weaponclipsize(weapon));
  }
}

function initai() {
  ai_mp_controller::init();
}

function function_28ab54c9f4f2f44f() {
  if(getdvarint(@ "hash_35086d04678deddb", 0) == 0) {
    level thread ai_fortress::fortress_init();
  }
}

function function_da34607773c175f4() {
  locksandkeys::init();
}

function private function_4bb9eef494129762() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  gamelogic_mp::function_a14deb691144654e();
}

function private fadetoblackforplayer(player, fadetoblack, fadetime) {
  game_utility::fadetoblackforplayerkeepui(player, fadetoblack, fadetime);
}

function private function_31940dfe425b6ea6() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level fadetoblackforplayer(self, 1, 0);
  function_8367a75eda2a48b2();
  level fadetoblackforplayer(self, 0, 0.5);
}

function private function_d61ec1288412e4df() {
  setomnvar("ui_in_infil", 3);
  cg_drawcrosshair = getdvarint(@ "cg_drawcrosshair");
  cg_drawcrosshairnames = getdvarint(@ "cg_drawcrosshairnames");
  var_b485f091b524b27d = getdvarint(@ "cg_drawfriendlynamesalways");
  setDvar(@ "cg_drawcrosshair", 0);
  setDvar(@ "cg_drawcrosshairnames", 1);
  setDvar(@ "cg_drawfriendlynamesalways", 1);
  flags::gameflagwait("prematch_done");
  var_19608eba22f659ee = player::alwaysshowminimap();

  foreach(player in level.players) {
    if(var_19608eba22f659ee) {
      player player::showminimap();
      continue;
    }

    player player::hideminimap();
  }

  setomnvar("ui_in_infil", -1);
  setDvar(@ "cg_drawcrosshair", cg_drawcrosshair);
  setDvar(@ "cg_drawcrosshairnames", cg_drawcrosshairnames);
  setDvar(@ "cg_drawfriendlynamesalways", var_b485f091b524b27d);
}

function private function_8367a75eda2a48b2() {
  self endon(#"hash_9a79955d46069b84");
  flags::gameflagwait("prematch_done");
}

function private function_86f4417dbaf458b8() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level fadetoblackforplayer(self, 1, 0.25);
  utility::waittill_any_timeout(4, "force_spectate_done", "br_team_fully_eliminated", "br_spectatorInitialized");
  level fadetoblackforplayer(self, 0, 1);
}

function onplayerexfilsuccess() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(self)) {
    thread function_86f4417dbaf458b8();

    if(level.var_30246516d8d25d0b[self.team]) {
      self setclientomnvar("ui_dmz_extract_successful", 2);
    } else {
      fullyextracted = 1;

      foreach(player in teams::getteamdata(self.team, "players")) {
        if(!player.extracted) {
          fullyextracted = 0;
          break;
        }
      }

      if(fullyextracted) {
        level.var_30246516d8d25d0b[self.team] = 1;
        self setclientomnvar("ui_dmz_extract_successful", 2);
      } else {
        self setclientomnvar("ui_dmz_extract_successful", 1);
      }
    }

    self.var_8ef52d653dbeb62e = 0;
    self.exfilpos = self.origin;
    self.spawnprotection = 1;
    lightarmor::setlightarmorvalue(self, 1000, undefined, 0);
    val::group_register("exfil_success", ["usability", "offhand_weapons", "killstreaks", "supers", "gesture", "weapon", "weapon_switch"]);
    val::group_set("exfil_success", 0);
    self allowmovement(0);
    self allowfire(0);
    self freezecontrols(1);
    self notify(#"successful_exfil");
    thread hud_message::showsplash("callout_exfil_success");

    if(namespace_8847b452ba111ea8::isenabled()) {
      namespace_8847b452ba111ea8::function_b1b5b47fe399f1e7(1);
      namespace_8847b452ba111ea8::function_8fd84f733b81e456();
    }
  }

  wait 0.25;

  if(isDefined(self)) {
    if(isDefined(self.exfilpos)) {
      self setOrigin(self.exfilpos);
    }

    self playerhide();
    self sethidenameplate(0);
    self disableoffhandprimaryweapons();
    self disableoffhandsecondaryweapons();
    self disableweapons();
    self disableweaponswitch();
    self setcamerathirdperson(1);
    self allowcrouch(0);
    self allowmelee(0);
    self allowjump(0);
    self allowprone(0);
    self.ignoreme = 1;
    self.plotarmor = 1;
    hud_message::showerrormessage(%"mp_br_ingame/extracted_success");
    level thread handleplayerexfildone(self);
  }
}

function updateclientmatchdata(player) {
  gamelogic_mp::processlobbydataforclient(player);
  scoreboard::processcommonplayerdataforplayer(player);
  var_2505a68ce1f149cd = getdvarint(@ "online_mp_clientmatchdata_enabled", 0);

  if(var_2505a68ce1f149cd) {
    player sendclientmatchdataforclient();
  }
}

function handleplayerexfildone(player) {
  spectatetimer = 5;
  player.var_8ef52d653dbeb62e = 1;
  wait spectatetimer;

  if(isDefined(player)) {
    if(player.insertingarmorplate) {
      player notify(#"try_armor_cancel", "game_end");
    }

    player damage_effects::onexitdeathsdoor(0);
    player.spawnprotection = 1;
    level.skipplaybodycountsound = 1;
    player playerlogic::removefromalivecount(1, "dmzExfil");
    teams::validatealivecount("extract", player.team, player, "handlePlayerExfilDone");
    spawnpoint = spawnStruct();
    spawnpoint.origin = player.exfilpos;
    spawnpoint.angles = player.angles;
    player playerlogic::spawnintermission(spawnpoint, undefined, 0);
    player setclientomnvar("ui_round_end_title", game["round_end"]["victory"]);
    player setclientomnvar("ui_round_end_reason", game["end_reason"]["objective_completed"]);
    player setclientdvar(@ "ui_opensummary", 1);
    wait 5;
    kick(player getentitynumber(), &"exe/playerkicked_extracted");
  }

  level thread function_f5c3fdf1885d56c6();
}

function function_f5c3fdf1885d56c6() {
  level notify(#"hash_bf70c8a2ce47af0f");
  level endon(#"hash_bf70c8a2ce47af0f");
  level endon(#"hash_4002dc144b5a3376");
  wait 25;

  foreach(entry in level.teamnamelist) {
    alivecount = teams::getteamdata(entry, "aliveCount");

    if(alivecount) {
      aliveplayers = teams::getteamdata(entry, "alivePlayers");

      foreach(player in aliveplayers) {
        if(isDefined(player) && !player.extracted) {
          return;
        }
      }
    }
  }

  wait 1;
  level notify(#"hash_8c0ff6c6bbde244f");
  gamelogic_mp::endgame_regularmp("none", game["end_reason"]["time_limit_reached"], game["end_reason"]["time_limit_reached"]);
}

function packclientmatchdata() {
  missionvalue = 0;

  if(isDefined(self.brmissionscompleted)) {
    missionvalue += self.brmissionscompleted;
  }

  if(missionvalue > 15) {
    missionvalue = 15;
  }

  setclientmatchdata("players", self.clientmatchdataid, "extrascore4", missionvalue);
}

function function_3debc912ebccc10b(kiosk, poi) {
  if(poi == "social_area" && !level.gamemodebundle.var_16d9c869072e9138) {
    return false;
  }

  return true;
}

function function_6302b48cc1f46cf4(deathdata, finaldeath) {
  return true;
}