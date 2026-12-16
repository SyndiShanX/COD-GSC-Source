/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2ed53585be163da9.gsc
**********************************************/

#using script_10343fae3f38f32a;
#using script_16ea1b94f0f381b3;
#using script_3099e12a7555bf85;
#using script_6578cb0a011753f1;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\ob;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\laststand;
#using scripts\mp\menus;
#using scripts\mp\perks\perkpackage;
#using scripts\mp\serversettings;
#using scripts\mp\supers;
#using scripts\mp\team_assimilation;
#using scripts\mp\utility\game;
#using scripts\mp\utility\player;
#using scripts\mp\utility\squad_utility;
#using scripts\ob\activities\ob_activity_starter;
#using scripts\ob\systems\ob_activity_manager;

#namespace ob_pvp;

function private autoexec __init__system__() {
  system::register(#"ob_pvp", undefined, undefined, &function_2d60b4d1db2d5e1a);
}

function private function_2d60b4d1db2d5e1a() {
  if(!level.var_bb86f77304f193c4.pvpsettings.enabled) {
    return;
  }

  if(isofflinetoolrun(31)) {
    return 0;
  }

  function_96493966a2a345d9();
  function_adabb97922255fb2();
  time_limit = game_utility_mp::function_82e3606d184524fe();

  if(time_limit != 0) {
    var_f95c4f17410a01c = getdvarint(@ "hash_612ea7e770b918fa", 0);
    var_e646eaa443de1239 = getdvarint(@ "hash_72e180438178225f", 600);
    assert(time_limit >= var_f95c4f17410a01c + var_e646eaa443de1239, "<dev string:x24>" + time_limit + "<dev string:x3f>" + var_f95c4f17410a01c + var_e646eaa443de1239 + "<dev string:x83>");

    if(var_f95c4f17410a01c == 0) {
      thread enable();
    } else {
      thread function_65ae86ebcccc4d89();
    }
  }

  if(isDefined(level.var_bb131187d6741752)) {
    callback::add("player_region_difficulty_change", &function_831e4a7b222f6872);
  }

  utility::flag_set("ob_pvp_initialized");
}

function private function_96493966a2a345d9() {
  level.pvpsettings = {};
  level.pvpsettings.var_b74ab42741d34a50 = getdvarint(@ "hash_da34cf82bd36a5b7", level.var_bb86f77304f193c4.pvpsettings.var_b74ab42741d34a50 ?? 7);
  level.pvpsettings.var_f514c382ed48faea = level.var_bb86f77304f193c4.pvpsettings.var_f514c382ed48faea ?? 600;
  level.pvpsettings.var_2cdf753f5842f378 = level.var_bb86f77304f193c4.pvpsettings.var_2cdf753f5842f378 ?? 100;
  level.pvpsettings.var_da0d4096ee758f5d = level.var_bb86f77304f193c4.pvpsettings.var_da0d4096ee758f5d ?? 20;
  level.pvpsettings.transitionmovie = level.var_bb86f77304f193c4.pvpsettings.transitionmovie ?? "sat_ob_pve_to_pvp";
  utility::registersharedfunc(#"ob_pvp", #"is_enabled", &is_enabled);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_1ff26bdae51f3432", &function_c174e5c03bacea54);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_dc3834e091124170", &function_9de5517d0a1c24c2);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_4c1a8ea3adb8e9e8", &function_ef89acf1221a94e7);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_6aead603ac814ef0", &function_d85d0cab9e64e840);
  level._effect["vfx_skycrack_falling_embers"] = loadfxasset("vfx_sat_wc_cradle_skycrack_debris_falling_a");
  level callback::add(#"player_connect", &function_2211db4a758fb20b);
}

function function_a70f110bb0ab3c80() {
  if(utility::flag("ob_pvp_initialized")) {
    return;
  }

  function_96493966a2a345d9();
  level.laststand_always_disable_damage = 0;

  if(!level.var_bb86f77304f193c4.pvpsettings.var_898a321c5d608958) {
    var_15c2950d27e9346f = getdvarint(@ "hash_d9aac3c340a73886", 1);

    foreach(player in level.players) {
      player.var_b89b76da9a9ce444 = 1;
      player.var_5eaebe6e973bbb7b = var_15c2950d27e9346f;
    }
  }

  level.maxallowedteamkills = -1;
  utility::flag_set("ob_pvp_initialized");
}

function is_enabled() {
  return istrue(level.var_1a93a59365ead144);
}

function enable() {
  if(!getdvarint(@ "hash_881c1c3adf153a29", 0)) {
    function_6b27dec6cd75d7f9();
    utility::delaythread(1.1, &function_6e06fc7b9997aca9);
    setnojiptime(1);
    function_efdcb8db66d13e70();
    function_bbbf9c445793e981();
  } else {
    function_d85d0cab9e64e840();
  }

  namespace_56051870f8e3be98::setmood(level.moods[1]);
  function_f78593fcda7df108();

  foreach(player in level.players) {
    player.var_b89b76da9a9ce444 = undefined;
    player.var_5eaebe6e973bbb7b = undefined;
  }

  if(getdvarint(@ "hash_5202369884231e81", 0)) {
    function_e5757ecfc7517c3f();
    level notify(#"hash_6edeef7a54182f2");
    serversettings::setfriendlyfire(1);
  }

  if(getdvarint(@ "hash_6b32db03d8fe4ad4", 0)) {
    level.radarhideshots = 0;
    setomnvar("ui_compass_hide_weapon_pings_minimap", level.radarhideshots);
  }

  if(getdvarint(@ "hash_a0b193ef504d2233", 0)) {
    level.navbarhideshots = 0;
    setomnvar("ui_compass_hide_weapon_pings_navbar", level.navbarhideshots);
  }

  utility::callsharedfunc(#"hash_97265276bf6710bd", #"hash_4c2d49f7b099c110");
  level.var_1a93a59365ead144 = 1;
  setomnvar("ui_ob_pvp_active", 1);
  level callback::callback(#"hash_499d8fe1192e27d3");
  level notify(#"hash_499d8fe1192e27d3");
}

function disable() {
  setnojiptime(0);

  foreach(player in level.players) {
    function_a4d46c6c70cc6f43(player);
  }

  function_47313b19a81674e7();
  level.var_1a93a59365ead144 = 0;
  setomnvar("ui_ob_pvp_active", 0);
  level notify(#"hash_80b59bdfa5a10a9e");
  callback::callback(#"hash_80b59bdfa5a10a9e");
}

function function_3a18dbaeb00ed33(var_15cbaa82e4ed5a56) {
  foreach(player in var_15cbaa82e4ed5a56) {
    function_4e9784a0b774c62c(player);
  }

  if(getdvarint(@ "hash_5202369884231e81", 0)) {
    function_e5757ecfc7517c3f();
    level notify(#"hash_6edeef7a54182f2");
    serversettings::setfriendlyfire(1);
  }

  level.var_1a93a59365ead144 = 1;
  setomnvar("ui_ob_pvp_active", 1);
  level callback::callback(#"hash_499d8fe1192e27d3");
  level notify(#"hash_499d8fe1192e27d3");
}

function function_8c532b8885325275(enabled) {
  if(!isPlayer(self)) {
    return;
  }

  player = self;

  if(enabled) {
    function_228998b183571c22(player);
    return;
  }

  function_a4d46c6c70cc6f43(player);
}

function function_4e9784a0b774c62c(player) {
  player function_8c532b8885325275(1);
}

function function_48c6019782d49a8a(var_15cbaa82e4ed5a56) {
  foreach(player in var_15cbaa82e4ed5a56) {
    function_6762181e138f15c5(player);
  }

  serversettings::setfriendlyfire(0);
  level.var_d15d8e645776c167 = 0;
  level.var_1a93a59365ead144 = 0;
  setomnvar("ui_ob_pvp_active", 0);
  level notify(#"hash_80b59bdfa5a10a9e");
  callback::callback(#"hash_80b59bdfa5a10a9e");
}

function function_6762181e138f15c5(player) {
  player function_8c532b8885325275(0);
}

function private function_65ae86ebcccc4d89() {
  level endon(#"game_ended", #"hash_499d8fe1192e27d3");

  while(!flags::gameflagexists("prematch_done")) {
    waitframe();
  }

  flags::gameflagwait("prematch_done");

  if(getdvarint(@ "hash_1c5c83d473b41fbc", 1)) {
    utility::delaythread(getdvarint(@ "hash_dbcd459dfd199b42", 1170), &function_c174e5c03bacea54);
  }

  var_f95c4f17410a01c = getdvarint(@ "hash_612ea7e770b918fa", 0);
  level.var_88d4d403072c90b7 = gettime() + int(var_f95c4f17410a01c * 1000);
  var_262e6abce12537d0 = getdvarint(@ "hash_f47037f23dccd24c", 600);
  var_ac8f8aaea43aedfa = var_f95c4f17410a01c - 600;

  if(var_ac8f8aaea43aedfa > 0) {
    utility::delaythread(var_ac8f8aaea43aedfa, &function_bc94f2723a2174e5, 600);
  }

  var_b8bdca7374254b7e = var_f95c4f17410a01c - 300;

  if(var_b8bdca7374254b7e > 0) {
    utility::delaythread(var_b8bdca7374254b7e, &function_bc94f2723a2174e5, 300);
  }

  var_23e2da35eb46089a = var_f95c4f17410a01c - 120;

  if(var_23e2da35eb46089a > 0) {
    utility::delaythread(var_23e2da35eb46089a, &function_bc94f2723a2174e5, 120);
  }

  thread function_e5b190a14d65fc37();

  if(var_f95c4f17410a01c > 0) {
    wait var_f95c4f17410a01c;
  }

  thread function_bd6d5e1dfe08504e();
  enable();
}

function private function_e5b190a14d65fc37() {
  level endon(#"game_ended", #"hash_499d8fe1192e27d3");
  thread function_df6865acfb30798d();
  var_ba82e5145215d41b = getdvarint(@ "hash_612ea7e770b918fa", 0);

  if(var_ba82e5145215d41b <= 0) {
    return;
  }

  wait var_ba82e5145215d41b - 3;

  foreach(player in level.players) {
    player freezecontrols(1);
    var_4e696c1264ef4e4a = player getcamerathirdperson();

    if(var_4e696c1264ef4e4a) {
      player.pvpsettings = {};
      player.pvpsettings.var_5828aa3111d7fa78 = 1;
      player setcamerathirdperson(0);
    }

    player setdemeanorviewmodel("relaxed", "iw9_ges_demeanor_safe_van_gundown");
    player function_f179ed42bac94a55(%"cer_sp_rdt_hallucination_gas_heavy");
  }

  wait 1;

  foreach(player in level.players) {
    player thread screenshake(2);
    thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(player, 1, 2);
  }
}

function private function_4920a1b2ba588abb() {
  if(!isDefined(self)) {
    return;
  }

  if(isDefined(self.var_95743ffe445cc52b)) {
    pbgpostfxbundleend(self, self.var_95743ffe445cc52b, 2);
  }

  if(isDefined(self.var_3851d40224a996b4)) {
    self.var_3851d40224a996b4 destroy();
    self.var_3851d40224a996b4 = undefined;
  }
}

function private function_f179ed42bac94a55(var_d008bd0818afbc4f, var_633e0ff43e1caa71, var_133bdd8257b93802 = 1) {
  function_4920a1b2ba588abb();

  if(!getdvarint(@ "hash_28bb1afb575e099e", 0)) {
    pbgpostfxbundlestart(self, var_d008bd0818afbc4f, 0.01);
    self.var_95743ffe445cc52b = var_d008bd0818afbc4f;
  }

  if(isDefined(var_633e0ff43e1caa71)) {
    var_974632801714d3bd = newclienthudelem(self);
    self.var_3851d40224a996b4 = var_974632801714d3bd;
    var_974632801714d3bd.sort = 10;
    var_974632801714d3bd.x = 0;
    var_974632801714d3bd.y = 0;
    var_974632801714d3bd.alignx = "left";
    var_974632801714d3bd.aligny = "top";
    var_974632801714d3bd.foreground = 0;
    var_974632801714d3bd.lowresbackground = 1;
    var_974632801714d3bd.horzalign = "fullscreen";
    var_974632801714d3bd.vertalign = "fullscreen";
    var_974632801714d3bd.alpha = 0;
    var_974632801714d3bd.enablehudlighting = 1;
    var_974632801714d3bd setshader(var_633e0ff43e1caa71, 640, 480);
    var_974632801714d3bd fadeovertime(var_133bdd8257b93802);
    var_974632801714d3bd.alpha = 1;
    wait 2.5;
    var_974632801714d3bd fadeovertime(var_133bdd8257b93802);
    var_974632801714d3bd.alpha = 0;
    wait 0.4;
    function_4920a1b2ba588abb();
    return;
  }

  wait 2.5;
  function_4920a1b2ba588abb();
}

function private screenshake(time) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!isDefined(var_1488d5b0b0d8e0ea)) {
    var_1488d5b0b0d8e0ea = 0.3;
  }

  if(!isDefined(var_729454fe9e5036be)) {
    var_729454fe9e5036be = 1000;
  }

  if(!isDefined(var_42f4561b3067cd42)) {
    var_42f4561b3067cd42 = "damage_light";
  }

  start_time = gettime();

  while(true) {
    lasttime = utility::function_6f5d2e1f1ff70482(gettime() - start_time);
    self earthquakeforplayer(var_1488d5b0b0d8e0ea, 0.1, self.origin, var_729454fe9e5036be);
    self playRumbleOnEntity(var_42f4561b3067cd42);

    if(lasttime > time) {
      break;
    }

    wait 0.1;
  }
}

function private function_df6865acfb30798d() {
  level endon(#"game_ended", #"hash_499d8fe1192e27d3");
  var_ba82e5145215d41b = getdvarint(@ "hash_612ea7e770b918fa", 0);

  if(var_ba82e5145215d41b <= 0) {
    return;
  }

  var_23693ccbdb567f66 = var_ba82e5145215d41b - level.pvpsettings.var_da0d4096ee758f5d;

  if(var_23693ccbdb567f66 > 0) {
    wait var_23693ccbdb567f66;
  }

  foreach(player in level.players) {
    player ai::set_ignoreme(1);
  }
}

function private function_bc94f2723a2174e5(var_f8779e8f86ea8953) {
  splash = #"hash_5335f2b07103275b";
  var_24a4cbf2da959a27 = var_f8779e8f86ea8953 == 300;
  var_66a1a1bf882728b = var_f8779e8f86ea8953 == 120;

  if(var_24a4cbf2da959a27) {
    splash = #"hash_902646d57a0e1248";
  } else if(var_66a1a1bf882728b) {
    splash = #"hash_b910f51cb575b935";
  }

  hud_util::showsplashtoall(splash, int(var_f8779e8f86ea8953 / 60));
}

function private function_e5757ecfc7517c3f() {
  hud_util::showsplashtoall(#"hash_6832346078dd4a95");
}

function private function_6e0f9d7cc2a94ff(splashdelay = 0, splashreference = #"hash_499d8fe1192e27d3") {
  level endon(#"game_ended");

  if(splashdelay > 0) {
    wait splashdelay;
  }

  hud_message::showsplash(splashreference);
}

function private function_19e7bea9710ae633(splashdelay = 0, splashreference = #"hash_499d8fe1192e27d3") {
  level endon(#"game_ended");

  if(splashdelay > 0) {
    wait splashdelay;
  }

  hud_util::showsplashtoall(splashreference);
}

function private function_c174e5c03bacea54(params) {
  setnojiptime(1);
  function_efdcb8db66d13e70();
  function_bbbf9c445793e981();
  var_6787895101874fb4 = 0;

  foreach(team_name, var_3075f96a37ec0e36 in level.squaddata) {
    foreach(squad in var_3075f96a37ec0e36) {
      if(squad.players.size == 0) {
        continue;
      }

      foreach(player in squad.players) {
        if(!isDefined(player)) {
          continue;
        }

        if(!isDefined(player.var_8b283c2d4686a9fe)) {
          player.var_8b283c2d4686a9fe = team_name;
        }

        if(!isDefined(player.var_a344edf037fbd9e2)) {
          player.var_a344edf037fbd9e2 = player.sessionsquadid;
        }

        player squads::leavesquad(player.team, player.sessionsquadid);
        player squads::joinsquad(player.team, var_6787895101874fb4);
        var_6787895101874fb4 += 1;
      }
    }
  }

  if(!getdvarint(@ "hash_881c1c3adf153a29", 0)) {
    function_f78593fcda7df108();
  }
}

function private function_d85d0cab9e64e840(params) {
  setnojiptime(1);
  function_efdcb8db66d13e70();
  function_bbbf9c445793e981();
  function_f78593fcda7df108();
  var_b317f2ca536d6aab = getdvarint(@ "hash_d780485112e3e1da", 1);
  var_2add9261d3eb02e2 = [];

  foreach(var_3075f96a37ec0e36 in level.squaddata) {
    foreach(squad in var_3075f96a37ec0e36) {
      if(squad.players.size > 0) {
        var_a82b7b63ab894cdd = 0;

        foreach(player in squad.players) {
          if(isalive(player) && player.sessionstate == "playing") {
            if(var_b317f2ca536d6aab || !player::isinlaststand(player)) {
              var_a82b7b63ab894cdd = 1;
              break;
            }
          }
        }

        if(var_a82b7b63ab894cdd) {
          var_2add9261d3eb02e2[var_2add9261d3eb02e2.size] = squad;
        }
      }
    }
  }

  if(var_2add9261d3eb02e2.size > 0) {
    var_4e4ac9d80c9f96dd = getdvarint(@ "hash_ba68ae8d5ded109d", 0);

    if(var_4e4ac9d80c9f96dd) {
      function_791ced5be2d57471(var_2add9261d3eb02e2);
      return;
    }

    function_88b164634f632810(var_2add9261d3eb02e2);
  }
}

function private function_2211db4a758fb20b(params) {
  if(!level.var_bb86f77304f193c4.pvpsettings.var_898a321c5d608958) {
    self.var_b89b76da9a9ce444 = 1;
    self.var_5eaebe6e973bbb7b = 1;
  }
}

function private function_831e4a7b222f6872(params) {
  if(params.var_705eae6dbfaf5fad == params.new_difficulty) {
    return;
  }

  if(params.var_705eae6dbfaf5fad == "difficulty_darkaether") {
    function_a4d46c6c70cc6f43(params.player);
    return;
  }

  if(params.new_difficulty == "difficulty_darkaether") {
    function_228998b183571c22(params.player);
  }
}

function function_c71af5a27522fe85(squad) {
  if(squad) {
    foreach(member in squad) {
      if(!team_assimilation::isplayersassimdisabled(member)) {
        member.var_8b283c2d4686a9fe = member.team;
        member.var_a344edf037fbd9e2 = member.sessionsquadid;
        member.var_9ca0869f8bd9f9e5 = member.sessionuimemberindex;
        var_6e26487c29bdc776 = member supers_mp::getcurrentsuper(#"default");
        var_5e0955cfeaa760d7 = var_6e26487c29bdc776 ? var_6e26487c29bdc776.staticdata.ref : undefined;
        var_a83ab051beb3fccb = member supers_mp::getcurrentsuper(#"tactical");
        var_ba7902395b870a74 = var_a83ab051beb3fccb ? var_a83ab051beb3fccb.staticdata.ref : undefined;
        var_a229f55b7f2358f = level.teamnamelist[2 + member.sessionsquadid];
        member menus::addtoteam(var_a229f55b7f2358f, 0, 1, 1);
        member squads::joinsquad(var_a229f55b7f2358f, 0, member.var_9ca0869f8bd9f9e5);
        member function_309526e2239facf5(var_5e0955cfeaa760d7, var_ba7902395b870a74);
        team_assimilation::function_aa6d43748d8cc8f4(member, "ob_pvp");
        member thread function_16bb85a8fee56418();
      }
    }
  }
}

function function_16bb85a8fee56418() {
  level endon(#"game_ended");
  self endon(#"hash_77db6084fbfb2771");
  squad = squad_utility::getsquadmembers(undefined, 0);
  self waittill(#"disconnect");

  if(!self.var_b89b76da9a9ce444) {
    waitframe();
    function_6da7fb7c7035706b(squad);
  }
}

function function_6da7fb7c7035706b(squad) {
  if(squad) {
    foreach(member in squad) {
      if(member && !member.var_b89b76da9a9ce444) {
        return;
      }
    }

    foreach(member in squad) {
      if(member && member.team && member.team != "axis" && member.team != "allies") {
        var_6e26487c29bdc776 = member supers_mp::getcurrentsuper(#"default");
        var_5e0955cfeaa760d7 = var_6e26487c29bdc776 ? var_6e26487c29bdc776.staticdata.ref : undefined;
        var_a83ab051beb3fccb = member supers_mp::getcurrentsuper(#"tactical");
        var_ba7902395b870a74 = var_a83ab051beb3fccb ? var_a83ab051beb3fccb.staticdata.ref : undefined;
        team_assimilation::function_5e1bb01356d21d7(member, "ob_pvp");
        member menus::addtoteam(member.var_8b283c2d4686a9fe, 0, 1, 1);
        member squads::joinsquad(member.var_8b283c2d4686a9fe, member.var_a344edf037fbd9e2);
        member.var_8b283c2d4686a9fe = undefined;
        member.var_a344edf037fbd9e2 = undefined;
        member.var_9ca0869f8bd9f9e5 = undefined;
        member function_309526e2239facf5(var_5e0955cfeaa760d7, var_ba7902395b870a74);
        member notify(#"hash_77db6084fbfb2771");
      }
    }
  }
}

function private function_309526e2239facf5(var_5e0955cfeaa760d7, var_ba7902395b870a74) {
  if(var_5e0955cfeaa760d7) {
    supers_mp::givesuper(var_5e0955cfeaa760d7, 1);
  }

  if(var_ba7902395b870a74) {
    supers_mp::givesuper(var_ba7902395b870a74, 1, undefined, undefined, undefined, #"tactical");
  }
}

function function_228998b183571c22(player) {
  player.var_b89b76da9a9ce444 = undefined;
  player.var_5eaebe6e973bbb7b = undefined;
  squad = player squad_utility::getsquadmembers(undefined, 0);
  function_c71af5a27522fe85(squad);
}

function function_a4d46c6c70cc6f43(player) {
  player.var_b89b76da9a9ce444 = 1;
  player.var_5eaebe6e973bbb7b = 1;
  squad = player squad_utility::getsquadmembers(undefined, 0);
  function_6da7fb7c7035706b(squad);
}

function private function_adabb97922255fb2() {
  if(!isDefined(level.pvpsettings.var_ddf88543380a74fa)) {
    level.pvpsettings.var_ddf88543380a74fa = [];
  }

  var_1eb048ce41430987 = utility::getStructArray("content_struct", "variantname");

  foreach(var_acb6799292bf810d in var_1eb048ce41430987) {
    if(var_acb6799292bf810d.targetname == "pvp_spawn" && !arraycontains(level.pvpsettings.var_ddf88543380a74fa, var_acb6799292bf810d)) {
      level.pvpsettings.var_ddf88543380a74fa[level.pvpsettings.var_ddf88543380a74fa.size] = var_acb6799292bf810d;
    }
  }
}

function private function_5588f9d931fdcf4d() {
  if(level.pvpsettings.var_ddf88543380a74fa.size <= 0) {
    return;
  }

  spawnpoint = utility::array_random(level.pvpsettings.var_ddf88543380a74fa);
  level.pvpsettings.var_ddf88543380a74fa = arrayremove(level.pvpsettings.var_ddf88543380a74fa, spawnpoint);
  return spawnpoint;
}

function private function_791ced5be2d57471(var_9e10a2c5e401eb02) {
  function_e7bd0c308c2bfe1c();
  var_1ef510cd826b8266 = [];
  squadindex = 0;

  while(squadindex < var_9e10a2c5e401eb02.size) {
    squad = var_9e10a2c5e401eb02[squadindex];
    point = function_5588f9d931fdcf4d();

    if(!isDefined(point)) {
      assertmsg("<dev string:x8d>");
      point = {
        #origin: (0, 0, 500)
      };
    }

    playerindex = 0;

    while(playerindex < squad.players.size) {
      player = squad.players[playerindex];

      if(player::isinlaststand(player)) {
        player thread laststand::function_75e6bc3d39e1f2bb(player, "last_stand_redeploy");
      }

      point.origin += (randomfloatrange(level.pvpsettings.var_2cdf753f5842f378, level.pvpsettings.var_f514c382ed48faea), randomfloatrange(level.pvpsettings.var_2cdf753f5842f378, level.pvpsettings.var_f514c382ed48faea), 500);
      spawnpos = getclosestpointonnavmesh(point.origin);
      newspawnorigin = playerphysicstrace(spawnpos + (0, 0, 128), spawnpos - (0, 0, 128), player);

      if(isDefined(newspawnorigin)) {
        spawnpos = newspawnorigin;
      }

      player setvelocity((0, 0, 0));
      player setOrigin(spawnpos);
      player function_b59608aca94efe53();
      pbgpostfxbundlestart(#"all", %"sat_cradle_pvp_chroma_persist_base");
      player thread function_9e727c2d7feb6c7c();
      playerindex += 1;
    }

    squadindex += 1;
  }
}

function private function_583a963151c13628() {
  var_fe1cb2f3dc163828 = namespace_ed94c354d65a3f09::function_fbf793c284a15f01();
  function_4920a1b2ba588abb();
  assert(isDefined(var_fe1cb2f3dc163828), "<dev string:xc7>");
  self setplayerangles(vectortoangles(var_fe1cb2f3dc163828.origin - self.origin));

  if(self.pvpsettings.var_5828aa3111d7fa78) {
    self setcamerathirdperson(1);
  }
}

function private function_9f2d822d8320d727() {
  var_8ceb03bcd308e92e = 0;
  var_a0559c761d5a74bb = 10;
  var_6dd96f4faff41856 = 0;
  self setclientomnvar("ui_br_bink_overlay_state", var_a0559c761d5a74bb);
  utility::hidehudenable();
  self playcinematicforplayer(level.pvpsettings.transitionmovie);
  wait level.pvpsettings.var_b74ab42741d34a50 - 0.1;
  level thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(self, 1, 0.1);
  wait 0.1;
  self stopcinematicforplayer();
  utility::hidehuddisable();
  self setclientomnvar("ui_br_bink_overlay_state", 0);
}

function private function_9e727c2d7feb6c7c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  function_9f2d822d8320d727();
  function_583a963151c13628();
  thread namespace_9d8e359c3b1041e5::fadetoblackforplayersharedfunc(self, 0, 0.5);
  thread function_6e0f9d7cc2a94ff(0.5);
  thread function_514199b26ad7fb3e();
  wait 1;
  self setdemeanorviewmodel("normal");
  self freezecontrols(0);
  playfxontagforclients(utility::getfx("vfx_skycrack_falling_embers"), self, "tag_eye", self);
  utility::exploder("cradle_loc_fx_quad_03");
}

function private function_514199b26ad7fb3e() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  wait level.pvpsettings.var_da0d4096ee758f5d;
  ai::set_ignoreme(0);
}

function private function_88b164634f632810(var_2add9261d3eb02e2) {
  var_b317f2ca536d6aab = getdvarint(@ "hash_d780485112e3e1da", 1);
  function_e7bd0c308c2bfe1c();
  function_6b27dec6cd75d7f9();
  wait 1.1;
  var_f97e30ed6cb08db8 = 360 / float(var_2add9261d3eb02e2.size);
  var_2e83e002e5c2c0c0 = getdvarint(@ "hash_c499b0b00c8b9010", 6000);
  var_191281b586b6cad1 = getdvarint(@ "hash_eea884b77e47c461", 25000);
  var_ff0380b5bb57df77 = getdvarvector(@ "hash_441b2020338cb727", (-22000, -14700, 0));
  var_ff0380b5bb57df77 = (var_ff0380b5bb57df77[0], var_ff0380b5bb57df77[1], var_191281b586b6cad1);
  var_fc8902794d501267 = getdvarint(@ "hash_4563a7d72c598452", 200);

  debug::sphere(var_ff0380b5bb57df77, 10, (1, 0, 1), 60);
  debug::cylinder(var_ff0380b5bb57df77, var_ff0380b5bb57df77 + (0, 0, 1), var_2e83e002e5c2c0c0, (1, 0, 1), 60);

  squad_index = 0;

  while(squad_index < var_2add9261d3eb02e2.size) {
    squad = var_2add9261d3eb02e2[squad_index];
    var_9768e2b2d470938f = squad_index * var_f97e30ed6cb08db8;
    var_76fdaecfdba85e9e = var_ff0380b5bb57df77 + (var_2e83e002e5c2c0c0 * cos(var_9768e2b2d470938f), var_2e83e002e5c2c0c0 * sin(var_9768e2b2d470938f), 0);
    var_379c57ad8b8205c7 = 360 / float(squad.players.size);

    debug::sphere(var_76fdaecfdba85e9e, 10, (0, 1, 0), 60);
    debug::cylinder(var_76fdaecfdba85e9e, var_76fdaecfdba85e9e + (0, 0, 1), var_fc8902794d501267, (0, 1, 0), 60);

    var_6787895101874fb4 = 0;

    while(var_6787895101874fb4 < squad.players.size) {
      player = squad.players[var_6787895101874fb4];

      if(var_b317f2ca536d6aab && player::isinlaststand(player)) {
        player thread laststand::function_75e6bc3d39e1f2bb(player, "last_stand_redeploy");
      }

      var_5f36382ef6771806 = var_6787895101874fb4 * var_379c57ad8b8205c7;
      var_c41ed86428a74741 = var_76fdaecfdba85e9e + (var_fc8902794d501267 * cos(var_5f36382ef6771806), var_fc8902794d501267 * sin(var_5f36382ef6771806), 0);
      player setvelocity((0, 0, 0));
      player setOrigin(var_c41ed86428a74741);
      player setplayerangles(vectortoangles((0, 0, 0) - var_c41ed86428a74741));
      player function_b59608aca94efe53();

      debug::sphere(var_c41ed86428a74741, 5, (1, 1, 1), 60);

      var_6787895101874fb4 += 1;
    }

    squad_index += 1;
  }

  function_6e06fc7b9997aca9();
  thread function_19e7bea9710ae633(0.5);
}

function private function_6b27dec6cd75d7f9() {
  function_bd83052e023bf9bc();
  function_d21cd9ec01b2df47(1000, "WorldAndHud", (1, 1, 1));
}

function private function_6e06fc7b9997aca9() {
  function_aa3cd643ac2c86cc(1000, "WorldAndHud");
}

function private function_efdcb8db66d13e70() {
  if(!getdvarint(@ "hash_ecf78db81a378398", 1)) {
    return;
  }

  if(level.var_b02bc52f1fbe82f5 || !getdvarint(@ "hash_ecf78db81a378398", 1)) {
    return;
  }

  level.var_b02bc52f1fbe82f5 = 1;

  foreach(player in level.players) {
    var_8a83b4c7e46b8743 = [];
    var_52d4da429e976345 = activity_participation::function_e8eabd79cc49540e(player);

    foreach(instance_id, var_bd0682e5d643519a in var_52d4da429e976345) {
      activity_instance = level.activities.instances[instance_id];

      if(activity_instance.category == "Contract") {
        var_8a83b4c7e46b8743[var_8a83b4c7e46b8743.size] = activity_instance;
      }
    }

    foreach(activity_instance in var_8a83b4c7e46b8743) {
      thread activity_participation::function_61aa2b2879f2c0a2(activity_instance, player, 1);
    }
  }
}

function private function_bbbf9c445793e981() {
  if(level.var_ecc19c853fe0bc3f || !isDefined(level.var_e607236b193eb0c1.var_9433e6119f67c877)) {
    return;
  }

  level.var_ecc19c853fe0bc3f = 1;

  if(getdvarint(@ "hash_319ca30d7bd89027", 0)) {
    level.var_e607236b193eb0c1.var_ca2624de39435df5 = 0;

    foreach(starter in level.var_e607236b193eb0c1.var_9433e6119f67c877) {
      starter ob_activity_starter::function_1445b660d2de289d();
    }
  } else if(getdvarint(@ "hash_6b91e393a8b07125", 1)) {
    foreach(starter in level.var_e607236b193eb0c1.var_9433e6119f67c877) {
      starter ob_activity_starter::function_d82db78d30947db6();
    }
  }

  ob_activity_manager::function_103595523f2a56a(0);
}

function private function_f78593fcda7df108() {
  if(level.var_b1a4be9f4e75b1a1) {
    return;
  }

  level.var_b1a4be9f4e75b1a1 = 1;

  foreach(var_3075f96a37ec0e36 in level.squaddata) {
    foreach(squad in var_3075f96a37ec0e36) {
      if(squad.players.size == 0) {
        continue;
      }

      foreach(player in squad.players) {
        if(!isDefined(player)) {
          continue;
        }

        if(!player::isreallyalive(player)) {
          level thread[[level.var_ec8e0db9b18cc122]](player);
          continue;
        }

        function_228998b183571c22(player);
      }
    }
  }
}

function private function_47313b19a81674e7() {
  foreach(var_3075f96a37ec0e36 in level.squaddata) {
    foreach(squad in var_3075f96a37ec0e36) {
      if(squad.players.size == 0) {
        continue;
      }

      foreach(player in squad.players) {
        if(!isDefined(player)) {
          continue;
        }

        player menus::addtoteam(player.var_8b283c2d4686a9fe, 0, 1, 1);
        player squads::joinsquad(player.var_8b283c2d4686a9fe, player.var_a344edf037fbd9e2);
      }
    }
  }
}

function private function_bd6d5e1dfe08504e() {
  level endon(#"game_ended", #"hash_80b59bdfa5a10a9e");
  var_e646eaa443de1239 = getdvarint(@ "hash_72e180438178225f", 600);

  foreach(player in level.players) {
    if(isDefined(player)) {
      player utility::delaythread(var_e646eaa443de1239 - 5, &function_f179ed42bac94a55, %"cer_sp_rdt_hallucination_gas_heavy", "ui_player_pain_cradlefury_overlay");
    }
  }

  if(var_e646eaa443de1239 > 0) {
    wait var_e646eaa443de1239;
  }

  foreach(player in level.players) {
    if(isDefined(player) && !player.var_5cd415442d3a3551) {
      player thread ob::function_daeaf0f2a453b0fb();

      if(isalive(player) && player.sessionstate == "playing") {
        player kill();
      }
    }
  }

  if(!level.gameended) {
    wait 25;
    level notify(#"hash_22205a1008b99266");
    level thread gamelogic_mp::endgame("none", game["end_reason"]["time_limit_reached"], game["end_reason"]["time_limit_reached"]);
  }
}

function private function_9de5517d0a1c24c2(params) {
  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.var_8b283c2d4686a9fe)) {
      player menus::addtoteam(player.var_8b283c2d4686a9fe, 0, 1, 1);
      player squads::joinsquad(player.var_8b283c2d4686a9fe, player.var_a344edf037fbd9e2);
    }
  }
}

function private function_ef89acf1221a94e7(params) {
  if(is_enabled()) {
    disable();
    thread function_65ae86ebcccc4d89();
    return;
  }

  enable();
  thread function_bd6d5e1dfe08504e();
}

function private function_e7bd0c308c2bfe1c() {
  if(isDefined(level.vehicle.instances)) {
    foreach(var_b62aa59a8dd1456a in level.vehicle.instances) {
      foreach(vehicle in var_b62aa59a8dd1456a) {
        if(vehicle_occupancy::instance_is_registered(vehicle)) {
          vehicle_occupancy::eject_all_occupants(vehicle);
        }
      }
    }
  }
}

function private function_b59608aca94efe53() {
  if(self.var_a6e870d8e686a116) {
    perkpackage::perkpackage_giveimmediate(self.var_a6e870d8e686a116);
  }
}