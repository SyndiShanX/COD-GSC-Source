/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67c656ea5500d2ab.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_2bf5529af94c9a0;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using scripts\mp\gametypes\prop_util.gsc;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gameobjects;
#using scripts\mp\gamescore;
#using scripts\mp\gametypes\common;
#using scripts\mp\globallogic;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\playerlogic;
#using scripts\mp\potg_events;
#using scripts\mp\spawnlogic;

#namespace prop;

function main() {
  if(getDvar(@ "g_mapname") == "mp_background") {
    return;
  }

  namespace_e964d2e48ec59d1c::function_12dcd008b74a0e45();
  globallogic::init();
  globallogic::setupcallbacks();
  allowed[0] = game_utility::getgametype();
  gameobjects::main(allowed);
  level.initializematchrules = &game_utility_mp::setcommonrulesfrommatchrulesdata;
  [[level.initializematchrules]]();
  level thread game_utility_mp::reinitializematchrulesonmigration();
  common::updatecommongametypedvars();
  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"player_death", &onplayerkilled);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  utility::registersharedfunc(#"gametype", #"hash_2bfe88f2d50ff4f7", &function_878289be1d60dbb4);
  utility::registersharedfunc(#"gametype", #"hash_3f9e7bc9e02f07f7", &function_72c4e4db16ec4ef2);
  utility::registersharedfunc(#"gametype", #"hash_1cf4167243c9f468", &function_cf15333f745b6cf3);
  utility::registersharedfunc(#"gametype", #"hash_c2d2d66fa9cdd850", &function_27f9ac3cda6d90bd);
  utility::registersharedfunc(#"gametype", #"hash_db8eabfea7043529", &function_700d838b3b9d9028);
  utility::registersharedfunc(#"gametype", #"hash_f402b2e32efea4e", &function_622661667a61aaf1);
  utility::registersharedfunc(#"gametype", #"isprop", &function_1f3d2436a2463a6f);
  utility::registersharedfunc(#"gametype", #"hash_8c57259192ca7aac", &function_8d78ded8905568d9);
  utility::registersharedfunc(#"gametype", #"hash_1355093053aab9db", &function_22083e765aa81ca);
  level.teambased = 1;
  level.denyclasschoice = 1;
  level.allowlatecomers = 0;
  level.isprophunt = 1;
  level.var_6888ad4cb966ea89 = 0;
  level.onstartgametype = &onstartgametype;
  level.ontimelimit = &ontimelimit;
  level.getspawnpoint = &getspawnpoint;
  level.onplayerconnect = &onplayerconnect;
  level.modifyplayerdamage = &modifyplayerdamage;
  level.bypassclasschoicefunc = &class::alwaysgamemodeclass;
  level.modeonteamchangedeath = &modeonteamchangedeath;
  level.var_760bf54d2dd70c96 = &function_9b636ef0a653bda8;
  utility::registersharedfunc(#"gametype", #"hash_eac27f8466f4fff2", &function_33156af08e927a34);
  level.skipdefendersadvantage = 1;
  namespace_e964d2e48ec59d1c::function_98c109222275e806();
  initloadouts();
  callback::add(#"hash_57a74c8771bf7e7", &function_39614c5749ce5e0c);

  setdvarifuninitialized(@ "hash_59db1a275cca6db3", 0);
}

function private function_878289be1d60dbb4() {
  self allowspectateteam(game["attackers"], 1);
  thread function_77671bf5c56ad00b();
  isrespawn = istrue(self.var_cdd796b8829a3b3b);

  if(!isrespawn) {
    alivecount = teams::getteamdata(self.team, "teamCount");
    setomnvar(o "ui_axis_alive", alivecount);
    setomnvar(o "ui_axis_lives_remaining", alivecount);
  }
}

function private function_72c4e4db16ec4ef2() {
  self clearsoundsubmix("mp_cer_prophunt_ally");
}

function private function_cf15333f745b6cf3() {
  if(!level.var_834a4ea1a01ffe51) {
    self.prop function_5267efca3cdd0656(1);
  }
}

function private function_27f9ac3cda6d90bd() {
  if(!level.var_834a4ea1a01ffe51) {
    function_5267efca3cdd0656(1);
  }
}

function private function_700d838b3b9d9028() {
  return level.var_834a4ea1a01ffe51;
}

function private function_622661667a61aaf1() {
  return level.var_834a4ea1a01ffe51;
}

function onstartgametype() {
  setclientnamemode("auto_change");
  setomnvar(o "ui_allies_no_respawn", 0);
  setomnvar(o "ui_axis_no_respawn", 0);
  level.var_7b282ffc18c488c[game["defenders"]] = 0;
  level.var_7b282ffc18c488c[game["attackers"]] = 0;
  level.var_a4f3d2c6830fb589 = 1;

  if(!isDefined(game["switchedsides"])) {
    game["switchedsides"] = 0;
  }

  if(game["switchedsides"]) {
    oldattackers = game["attackers"];
    olddefenders = game["defenders"];
    game["attackers"] = olddefenders;
    game["defenders"] = oldattackers;
  }

  setomnvar(o "ui_prop_team", teams::getteamindex(game["defenders"]));

  foreach(entry in level.teamnamelist) {
    game_utility_mp::setobjectivetext(entry, &"objectives/prop");

    if(level.splitscreen) {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/prop");
    } else {
      game_utility_mp::setobjectivescoretext(entry, &"objectives/prop_score");
    }

    game_utility_mp::setobjectivehinttext(entry, &"hash_727e930e490e3c66");
  }

  namespace_e964d2e48ec59d1c::populateproplist();
  initspawns();
  thread function_602207dd4d739af2();

  thread function_d6eb479c4a64dfe5();
}

function function_602207dd4d739af2() {
  level endon(#"game_ended");
  level endon(#"round_end");
  flags::gameflagwait("prematch_done");
  gamelogic_mp::pausetimer();
  level.var_8673fa71f128bfca = int(level.var_9dee2a48dec42938.hidetime * 1000 + gettime());
  setomnvar(o "ui_bomb_timer_endtime", level.var_8673fa71f128bfca);
  level.var_834a4ea1a01ffe51 = 0;

  foreach(player in level.players) {
    player.var_6d89c2f8dc182811 = 0;
    player thread function_6e0b5483824874ac();
  }

  thread function_acee9f3b1192605d();
  counttime = int(level.var_9dee2a48dec42938.hidetime);

  if(game["roundsPlayed"] == 0) {
    var_99c8b6c1e54024c2 = 5;

    if(var_99c8b6c1e54024c2 > 0) {
      counttime -= var_99c8b6c1e54024c2;
      wait var_99c8b6c1e54024c2;
    }
  }

  var_9e0a434b4fd59003 = gettime() + counttime * 1000;
  waitframe();
  setomnvar(o "ui_prop_start_countdown_endtime", var_9e0a434b4fd59003);
  wait counttime;
  setomnvar(o "ui_prop_start_countdown_endtime", 0);
  level.var_834a4ea1a01ffe51 = 1;
  level notify(#"hideCompleted");
  function_571e64bb747aec49();
  thread namespace_e964d2e48ec59d1c::function_f61dfd9ba88dc237();
  thread namespace_e964d2e48ec59d1c::function_49b508ed4917d47a();
  thread function_d1b695629b9629c4();
  thread function_341d3890eec242ad();
  thread function_4577488520c7406c();
  gamelogic_mp::resumetimer();
}

function function_acee9f3b1192605d() {
  wait 0.25;
  setomnvar(o "ui_match_timer_hidden", 1);
  utility::waittill_any_timeout(int(level.var_9dee2a48dec42938.hidetime), "hideCompleted");
  setomnvar(o "ui_match_timer_hidden", 0);
}

function function_6e0b5483824874ac() {
  level endon(#"game_ended");
  level endon(#"round_end");
  self endon(#"death_or_disconnect");
  var_1f3d2436a2463a6f = function_1f3d2436a2463a6f();

  if(!isDefined(level.var_834a4ea1a01ffe51) || level.var_834a4ea1a01ffe51) {
    return;
  }

  if(!var_1f3d2436a2463a6f) {
    function_aa3923f0c8c09841(1);

    foreach(player in teams::getteamdata(game["defenders"], "players")) {
      if(isDefined(player.prop)) {
        player.prop hidefromplayer(self);
      }
    }
  } else if(isDefined(self.prop)) {
    self.prop function_5267efca3cdd0656(1);
  }

  if(level.var_8673fa71f128bfca > gettime()) {
    level utility::waittill_any_timeout((level.var_8673fa71f128bfca - gettime()) * 0.001, "hideCompleted");
  }

  if(!var_1f3d2436a2463a6f) {
    function_aa3923f0c8c09841(0);
    return;
  }

  if(isDefined(self.prop)) {
    self.prop function_5267efca3cdd0656(0);

    if(isDefined(self.propclones)) {
      foreach(clone in self.propclones) {
        if(isDefined(clone)) {
          clone function_5267efca3cdd0656(0);
        }
      }
    }
  }
}

function function_4577488520c7406c() {
  level endon(#"game_ended");
  level endon(#"round_end");

  if(level.var_9dee2a48dec42938.proproundendoutlineduration == 0) {
    return;
  }

  timeleft = gamelogic_mp::gettimeremaining();

  if(timeleft < level.var_9dee2a48dec42938.proproundendoutlineduration) {
    return;
  }

  waittime = timeleft / 1000 - level.var_9dee2a48dec42938.proproundendoutlineduration;
  wait waittime;

  foreach(player in level.players) {
    if(player function_1f3d2436a2463a6f() && isalive(player)) {
      player function_67f12c01e52cad93();
    }
  }
}

function function_67f12c01e52cad93() {
  level endon(#"game_ended");
  outlineid = outline::outlineenableforteam(self.prop, game["attackers"], "outline_nodepth_red", "level_script");
  self waittill(#"death_or_disconnect");
  outline::outlinedisable(outlineid, self);
}

function function_edf057d322fcc06a(player) {
  return player function_1f3d2436a2463a6f() && isalive(player);
}

function function_d1b695629b9629c4() {
  level endon(#"game_ended");
  level endon(#"round_end");

  while(true) {
    wait 1;

    foreach(player in level.players) {
      if(function_edf057d322fcc06a(player)) {
        if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
          if(isDefined(player.leaderboarddata["prop_obj_time"])) {
            player.leaderboarddata["prop_obj_time"] = player.leaderboarddata["prop_obj_time"] + 1;
          }

          if(isDefined(level.leaderboardfunc["prop_obj_time"])) {
            [[level.leaderboardfunc["prop_obj_time"]]](player, 1);
          }

          assert(isint(1) || isfloat(1), "<dev string:x24>");

          if(isDefined(player.pers["prop_obj_time"])) {
            player.pers["prop_obj_time"] = player.pers["prop_obj_time"] + 1;
          }
        }

        player stats::setextrascore0(player.pers["prop_obj_time"], "prop_obj_time");
      }
    }
  }
}

function function_5267efca3cdd0656(shouldhide) {
  foreach(player in level.players) {
    if(player.team == game["attackers"]) {
      if(shouldhide) {
        self hidefromplayer(player);
        continue;
      }

      self showtoplayer(player);
    }
  }
}

function function_aa3923f0c8c09841(lock) {
  if(lock) {
    val::set("prop_hide_phase", "allow_movement", 0);
    val::set("prop_hide_phase", "allow_jump", 0);
    val::set("prop_hide_phase", "sprint", 0);
    val::set("prop_hide_phase", "melee", 0);
    val::set("prop_hide_phase", "lean", 0);
    val::set("prop_hide_phase", "slide", 0);
    val::set("prop_hide_phase", "offhand_secondary_weapons", 0);
    val::set("prop_hide_phase", "usability", 0);
    return;
  }

  val::reset_all("prop_hide_phase");
}

function function_341d3890eec242ad() {
  level endon(#"game_ended");
  level endon(#"round_end");
  whistledelay = level.var_9dee2a48dec42938.whistledelay;
  var_17c94075d8e4c2f3 = int(whistledelay * 1000);
  players = level.players;
  mapcenter = level.mapcenter;
  var_b120dabd35820f2d = level.var_9dee2a48dec42938.var_b120dabd35820f2d;
  var_2fc6a3f83de2cc55 = level.var_9dee2a48dec42938.var_2fc6a3f83de2cc55;
  var_b4639097b2d8de8e = 0;

  while(true) {
    var_b4639097b2d8de8e = 0;
    var_d3fb086edb9e2fd8 = var_17c94075d8e4c2f3 + gettime();
    waitframe();
    setomnvar(o "ui_whistle_timer_endtime", var_d3fb086edb9e2fd8);
    wait whistledelay;
    setomnvar(o "ui_whistle_timer_endtime", 0);
    sortedplayers = sortbydistance(players, mapcenter);

    foreach(player in sortedplayers) {
      if(!isDefined(player)) {
        continue;
      }

      if(player function_1f3d2436a2463a6f() && isalive(player)) {
        namespace_26d230c726563961::function_28103d3430792dce(player.origin + (0, 0, 60), #"prop_whistle");
        var_b4639097b2d8de8e++;

        if(var_b4639097b2d8de8e >= var_b120dabd35820f2d) {
          var_b4639097b2d8de8e = 0;
          hostmigration::waitlongdurationwithhostmigrationpause(var_2fc6a3f83de2cc55);
        }
      }
    }
  }
}

function onplayerconnect(player) {
  player class::function_e84a99f0f4904c66();
  player.pers["gamemodeLoadout"] = level.var_5d303ea4e6200ae[#"prop"];
}

function onplayerdisconnect(params) {
  if(!function_1f3d2436a2463a6f()) {
    thread function_2095f5bb85920708();
    return;
  }

  thread namespace_e964d2e48ec59d1c::propcleanup();
}

function initspawns() {
  spawnlogic::function_6dbabb72223a4bca();
  spawnlogic::setactivespawnlogic(#"default");
  spawnkey = spawnlogic::function_d5c160a4110b573e();

  if(spawnlogic::function_5cf82e30c52a895d(spawnkey)) {
    spawnlogic::function_3cdbb94b81729d5f(spawnkey, 1);
  } else {
    spawnlogic::function_9bd2654564d3372d(#"start", "start_attackers", "mp_ctf_spawn_allies_start", game["attackers"], 0);
    spawnlogic::function_9bd2654564d3372d(#"start", "start_defenders", "mp_ctf_spawn_axis_start", game["defenders"], 0);
  }

  spawnlogic::finalizemap();
}

function getspawnpoint() {
  spawnpoint = spawnlogic::function_3f9d5fcfb93d4190(self, undefined, #"start", undefined, #"start");
  return spawnpoint;
}

function private function_92dd64e788a3774e(player) {
  player endon(#"death_or_disconnect");

  if(!utility::ent_flag("loading_over")) {
    while(true) {
      player waittill(#"luinotifyserver", msg, value);

      if(msg == "versus_done") {
        player utility::ent_flag_set("loading_over");
        break;
      }
    }
  }
}

function onspawnplayer(spawndata) {
  hud_message::function_ef4318a0090caa0f(#"kill");
  level.var_7b282ffc18c488c[self.team]++;

  if(function_1f3d2436a2463a6f()) {
    namespace_e964d2e48ec59d1c::function_3dd5ca52fb14c180();
    battlechatter_mp::disablebattlechatter(self);
  } else {
    self.pers["gamemodeLoadout"] = level.var_5d303ea4e6200ae[#"hunter"];
    class::giveloadout(self.team, "gamemode");
    thread function_323cee5b249570b6();
  }

  if(isDefined(level.var_834a4ea1a01ffe51) && !level.var_834a4ea1a01ffe51) {
    thread function_6e0b5483824874ac();
  }

  stats::setextrascore0(self.pers["prop_obj_time"] ?? 0, "prop_obj_time");
  stats::setextrascore1(self.pers["prop_survived"] ?? 0, "prop_survived");
  stats::setextrascore2(self.pers["prop_decoys_destroyed"] ?? 0, "prop_decoys_destroyed");
}

function initloadouts() {
  level.var_5d303ea4e6200ae = [];
  assert(isDefined(level.gametypebundle.var_14a374941dd4696c), "<dev string:x4a>");

  foreach(var_471f67719c37edf3 in level.gametypebundle.var_14a374941dd4696c) {
    level.var_2442c2061b3eac9a = [];
    classtablebundle = getscriptbundle(var_471f67719c37edf3.bundle);
    assert(isDefined(classtablebundle), "<dev string:xb3>");
    assert(isDefined(var_471f67719c37edf3.weapon_type), "<dev string:xef>");

    foreach(loadoutentry in classtablebundle.classlist) {
      var_79240becd50c909e = hashcat(%"classtableentry:", loadoutentry.entry);
      var_227506a321482ad6 = getscriptbundle(var_79240becd50c909e);
      assert(isDefined(var_227506a321482ad6), "<dev string:x108>" + loadoutentry.entry);
      level.var_2442c2061b3eac9a[level.var_2442c2061b3eac9a.size] = var_227506a321482ad6;
    }

    level.var_5d303ea4e6200ae[var_471f67719c37edf3.weapon_type] = function_3f277febf9d1f0ea(utility::array_random(level.var_2442c2061b3eac9a));
  }

  assert(isDefined(level.var_5d303ea4e6200ae[#"prop"]), "<dev string:x14e>");
  assert(isDefined(level.var_5d303ea4e6200ae[#"hunter"]), "<dev string:x18e>");
}

function function_3f277febf9d1f0ea(bundle) {
  loadout = [];
  loadout["loadoutArchetype"] = "archetype_assault";
  loadout["loadoutPrimary"] = bundle.primaryweapon.weapon;
  loadout["loadoutPrimaryAttachment"] = bundle.primaryweapon.attachment1;
  loadout["loadoutPrimaryAttachment2"] = bundle.primaryweapon.attachment2;
  loadout["loadoutPrimaryAttachment3"] = bundle.primaryweapon.attachment3;
  loadout["loadoutPrimaryAttachment4"] = bundle.primaryweapon.attachment4;
  loadout["loadoutPrimaryAttachment5"] = bundle.primaryweapon.attachment5;
  loadout["loadoutPrimaryCamo"] = bundle.primaryweapon.camo;
  loadout["loadoutPrimaryReticle"] = bundle.primaryweapon.reticle;
  loadout["loadoutSecondary"] = bundle.secondaryweapon.weapon;
  loadout["loadoutSecondaryAttachment"] = bundle.secondaryweapon.attachment1;
  loadout["loadoutSecondaryAttachment2"] = bundle.secondaryweapon.attachment2;
  loadout["loadoutSecondaryAttachment3"] = bundle.secondaryweapon.attachment3;
  loadout["loadoutSecondaryAttachment4"] = bundle.secondaryweapon.attachment4;
  loadout["loadoutSecondaryAttachment5"] = bundle.secondaryweapon.attachment5;
  loadout["loadoutSecondaryCamo"] = bundle.secondaryweapon.camo;
  loadout["loadoutSecondaryReticle"] = bundle.secondaryweapon.reticle;
  loadout["loadoutMeleeSlot"] = bundle.tertiaryweapon.weapon;
  loadout["loadoutEquipmentPrimary"] = bundle.equipment.primary;
  loadout["loadoutEquipmentSecondary"] = bundle.equipment.secondary;
  loadout["loadoutStreakType"] = "assault";
  loadout["loadoutKillstreak1"] = "none";
  loadout["loadoutKillstreak2"] = "none";
  loadout["loadoutKillstreak3"] = "none";
  loadout["loadoutSuper"] = bundle.super;
  loadout["loadoutPerks"] = [bundle.perks.perk1, bundle.perks.perk2, bundle.perks.perk3, bundle.perks.perkbonus];
  loadout["loadoutGesture"] = bundle.gesture;
  loadout["loadoutFieldUpgrade1"] = bundle.fieldupgrades.fieldupgrade1;
  loadout["loadoutFieldUpgrade2"] = bundle.fieldupgrades.fieldupgrade2;
  return loadout;
}

function function_1f3d2436a2463a6f() {
  return self.team == game["defenders"];
}

function function_8174e5007d8d2f9a() {
  return self.leaving_team == game["defenders"];
}

function function_8d78ded8905568d9() {
  return game["attackers"];
}

function function_22083e765aa81ca() {
  return game["defenders"];
}

function private function_7ce09faf41533d91(player, prop) {
  player endon(#"death_or_disconnect");
  prop endon(#"death_or_disconnect");
  level endon(#"game_ended");
  player clearentitysoundsubmix(prop, "mp_cer_prophunt_ally", -1);
  wait 0.2;
  player function_76780be6bf0498e0(prop, "mp_cer_prophunt_ally", -1, 1);
}

function function_77671bf5c56ad00b() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait 1;

  foreach(player in level.players) {
    thread function_7ce09faf41533d91(player, self);
  }
}

function function_12dfe7f1ec16c38() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");
  wait 1;

  foreach(player in level.players) {
    if(player function_1f3d2436a2463a6f()) {
      thread function_7ce09faf41533d91(self, player);
    }
  }
}

function function_33156af08e927a34(victim, attacker) {
  return attacker.team == game["defenders"] && level.var_9dee2a48dec42938.isabilityflashandstun;
}

function function_323cee5b249570b6() {
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!level.var_834a4ea1a01ffe51) {
    function_aa3923f0c8c09841(1);
  }

  self setmovespeedscale(1);
  self enableweaponpickup();
  self playershow();
  self setsolid(1);
  class::setthirdpersonview();
  self sethidenameplate(0);
  self function_b63e3c462f2e452b((0, 0, 0));
  self setpropentity();
  self function_21de5aadd2856aa7();
  thread function_2d0da7f8de64cbbf();
  thread function_12dfe7f1ec16c38();
  self.var_485899a46494a80f = undefined;
  flags::gameflagwait("prematch_done");
  primaries = inventory_utility::getcurrentprimaryweaponsminusalt();

  foreach(weapon in primaries) {
    function_a1bbe1a5ea74ce28(weapon);
  }
}

function function_a1bbe1a5ea74ce28(weapon) {
  maxammo = weaponmaxammo(weapon);

  if(self getweaponammostock(weapon) < maxammo) {
    self setweaponammostock(weapon, maxammo);
  }

  clipsize = weaponclipsize(weapon);

  if(self getweaponammoclip(weapon) < clipsize) {
    self setweaponammoclip(weapon, clipsize);
  }
}

function function_2d0da7f8de64cbbf() {
  self endon(#"death");
  level endon(#"game_ended");
  self notify(#"attackerregenammo");
  self endon(#"attackerregenammo");

  while(true) {
    self waittill(#"hash_ef47b53296157ce6");
    function_a1bbe1a5ea74ce28(self getcurrentprimaryweapon());
  }
}

function modifyplayerdamage(einflictor, victim, eattacker, idamage, smeansofdeath, objweapon, vpoint, vdir, shitloc, idflags, var_cdd29ad5d1362c2) {
  if(smeansofdeath == "MOD_FALLING") {
    return 0;
  }

  return idamage;
}

function onplayerkilled(deathdata) {
  attacker = deathdata.attacker;
  victim = self;
  namespace_e964d2e48ec59d1c::function_bb805d327039ae4a();

  if(deathdata.deathtype == "deathType_switchingTeams") {
    return;
  }

  if(victim function_1f3d2436a2463a6f()) {
    namespace_e964d2e48ec59d1c::function_873c1489cc31954(self.prop.origin, self.prop.info);
    corpse = victim.body;

    if(isDefined(corpse)) {
      corpse delete();
    }

    if(!level.var_834a4ea1a01ffe51) {
      self.pers["lives"]++;
      self.var_cdd796b8829a3b3b = 1;
      victim thread namespace_e964d2e48ec59d1c::propcleanup(1);
      return;
    }

    victim thread namespace_e964d2e48ec59d1c::propcleanup();

    if(!attacker function_1f3d2436a2463a6f()) {
      foreach(player in level.players) {
        if(!player function_1f3d2436a2463a6f()) {
          player function_99f9d33620e5f1d9();
          continue;
        }

        if(isalive(player) && player != victim) {
          player thread points::doscoreevent(#"prop_per_survive");

          if(function_edf057d322fcc06a(player)) {
            if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(player))) {
              if(isDefined(player.leaderboarddata["prop_survived"])) {
                player.leaderboarddata["prop_survived"] = player.leaderboarddata["prop_survived"] + 1;
              }

              if(isDefined(level.leaderboardfunc["prop_survived"])) {
                [[level.leaderboardfunc["prop_survived"]]](player, 1);
              }

              assert(isint(1) || isfloat(1), "<dev string:x24>");

              if(isDefined(player.pers["prop_survived"])) {
                player.pers["prop_survived"] = player.pers["prop_survived"] + 1;
              }
            }

            player stats::setextrascore1(player.pers["prop_survived"], "prop_survived");
          }
        }
      }

      if(!isDefined(attacker.var_6d89c2f8dc182811)) {
        attacker.var_6d89c2f8dc182811 = 0;
      }

      attacker.var_6d89c2f8dc182811++;

      if(attacker.var_6d89c2f8dc182811 == 3) {
        attacker thread points::doscoreevent(#"triple_prop_kill");
      }

      if(attacker.var_6d89c2f8dc182811 == level.var_7b282ffc18c488c[victim.team]) {
        attacker thread points::doscoreevent(#"killed_all_props");
      }
    }

    alivecount = teams::getteamdata(victim.team, "aliveCount");
    setomnvar(o "ui_axis_alive", alivecount);
    setomnvar(o "ui_axis_lives_remaining", alivecount);

    if(alivecount <= 0) {
      thread setwinner(game["attackers"], game["end_reason"]["enemies_eliminated"], game["end_reason"]["friendlies_eliminated"]);
    }

    return;
  }

  if(attacker function_1f3d2436a2463a6f()) {
    attacker potg_events::function_d4ccc5eed912752c();
  }

  victim thread function_2095f5bb85920708();
  self.pers["lives"]++;
}

function modeonteamchangedeath(player) {
  if(player function_8174e5007d8d2f9a()) {
    corpse = player.body;

    if(isDefined(corpse)) {
      corpse delete();
    }

    player thread namespace_e964d2e48ec59d1c::propcleanup();
  } else {
    player thread function_2095f5bb85920708();
  }

  alivecount = teams::getteamdata(game["defenders"], "teamCount");

  if(alivecount <= 0) {
    thread setwinner(game["attackers"], game["end_reason"]["enemies_eliminated"], game["end_reason"]["friendlies_eliminated"]);
  }
}

function function_9b636ef0a653bda8() {
  alivecount = teams::getteamdata(game["defenders"], "aliveCount");
  return alivecount <= 0;
}

function function_99f9d33620e5f1d9() {
  equipmentref = equipment_mp::getcurrentequipment("secondary");

  if(isDefined(equipmentref)) {
    equipment_mp::incrementequipmentammo(equipmentref, 1);
  }
}

function function_2095f5bb85920708() {
  self clearsoundsubmix("mp_cer_prophunt_enemy");
}

function ontimelimit() {
  if(level.gameended) {
    return;
  }

  thread setwinner(game["defenders"], game["end_reason"]["time_limit_reached"]);
}

function setwinner(winningteam, endreasontext, endreasontextloss) {
  foreach(player in level.players) {
    if(player function_1f3d2436a2463a6f()) {
      if(isalive(player) && winningteam == game["defenders"]) {
        player thread points::doscoreevent(#"prop_survival");
      }

      player thread namespace_e964d2e48ec59d1c::propcleanup();
      continue;
    }

    player thread function_2095f5bb85920708();
  }

  thread gamelogic_mp::endgame(winningteam, endreasontext, endreasontextloss);
}

function function_39614c5749ce5e0c(params) {
  if(!level.var_834a4ea1a01ffe51 || function_1f3d2436a2463a6f()) {
    playerlogic::playerhasmoved();
    return true;
  }

  return false;
}

function function_571e64bb747aec49() {
  foreach(player in teams::getteamdata(game["attackers"], "players")) {
    player.pers["distTrackingPassed"] = 0;
  }
}

function function_e5b7841099e3752d() {
  while(true) {
    debugaxis(self.origin, self.angles, 10, 1, 0, 1);
    waitframe();
  }
}

function function_d6eb479c4a64dfe5() {
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_46a6b424af6acbc2") != 0) {
      points = getdvarint(@ "hash_46a6b424af6acbc2");

      if(points == -1) {
        points = getdvarint(@ "hash_ecb52fd59e339f1a") - 1;
      }

      gamescore::giveteamscoreforobjective("<dev string:x1d0>", points, 0);
      break;
    } else if(getdvarint(@ "hash_86e14326e43c0115") != 0) {
      points = getdvarint(@ "hash_86e14326e43c0115");

      if(points == -1) {
        points = getdvarint(@ "hash_ecb52fd59e339f1a") - 1;
      }

      gamescore::giveteamscoreforobjective("<dev string:x1d7>", points, 0);
      break;
    }

    wait 1;
  }

  setdevdvar(@ "hash_46a6b424af6acbc2", 0);
  setdevdvar(@ "hash_86e14326e43c0115", 0);
  thread function_d6eb479c4a64dfe5();
}

# /