/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\cranked.gsc
**************************************/

#using script_19aec99df234f03a;
#using script_353e34c229ca1589;
#using script_37a945f9ae16cee7;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5ad24b30e5045cbe;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\flags;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\rank;
#using scripts\mp\weapons;

#namespace cranked;

function autoexec init() {
  if(getdvarint(@ "hash_3dc01547e642287c", 0)) {
    return;
  }

  level.crankedbombtimer = getmatchrulesdata("commonOption", "crankedBombTimer");

  if(!isDefined(level.crankedbombtimer) || level.crankedbombtimer == 0) {
    return;
  }

  assert(!level.gametypebundle.var_cf50e7dd871bfe66, "<dev string:x24>");
  callback::add(#"hash_b08f691cf30f9def", &function_a057996ced2da9dc);
  callback::add(#"hash_69215f7cb166ba95", &function_cb9c31a1d7904cb1);
  callback::add(#"hash_71281d183072c5e8", &function_79e186b7fe2f2cbb);

  if(!isDefined(level.gametypebundle.var_30bf23b4752cc4d4)) {
    level.gametypebundle.var_30bf23b4752cc4d4 = 0;
  }

  callback::add(#"player_spawned", &onplayerspawned);
  callback::add(#"hash_af5376dd4fc03b8f", &function_5fa79ac7f14502f9);
  callback::add(#"hash_dcaaf3c8d874eeab", &function_9252e295d60087d9);
  callback::add(#"hash_b58aae7268714e80", &function_194b1e588a436f52);
  callback::add(#"hash_22ee4439898d01bd", &function_578be58f794f2ab3);
  callback::add(#"hash_90e8659b0b441f02", &function_17a3b62014d552d3);
  callback::add(#"hash_f1f1c4c5d121b7df", &function_faaf4cf5bfee74a6);
  callback::add(#"player_death", &onkilled);

  if(level.gametypebundle.var_9ec34a51b01735a5) {
    if(!isDefined(level.gametypebundle.var_dd5874ef33b5421a)) {
      level.gametypebundle.var_dd5874ef33b5421a = 1;
    }
  } else {
    level.gametypebundle.var_dd5874ef33b5421a = 1;
  }

  if(level.gametypebundle.var_1a770d7bb00956e0) {
    callback::add(#"hash_d4bbb4278ed1fcab", &oncrankedhit);

    if(!isDefined(level.gametypebundle.var_1771bb45f0bd76e8)) {
      level.gametypebundle.var_1771bb45f0bd76e8 = 1;
    }
  }

  if(!isDefined(level.gametypebundle.var_d00f74bcb0dadcfe)) {
    level.gametypebundle.var_d00f74bcb0dadcfe = 1;
  }

  if(!isDefined(level.gametypebundle.var_558c1c715a4d662e)) {
    level.gametypebundle.var_558c1c715a4d662e = 10;
  }

  if(!isDefined(level.gametypebundle.var_bba4da52eaf1ff50)) {
    level.gametypebundle.var_bba4da52eaf1ff50 = 0.5;
  }

  if(!isDefined(level.gametypebundle.var_45cb4433e870ec92)) {
    level.gametypebundle.var_45cb4433e870ec92 = 0.25;
  }

  if(!isDefined(level.gametypebundle.var_44f713a56ca0cb5e)) {
    level.gametypebundle.var_44f713a56ca0cb5e = 1;
  }

  if(!isDefined(level.gametypebundle.var_f411bb185a8c306b)) {
    level.gametypebundle.var_f411bb185a8c306b = 1;
  }

  level.var_2d8ab98961edff5f = &function_f411bb185a8c306b;
  level.var_1fccdf402d0756ac = &function_27ca86a815e4eac2;
  level.var_199ea879c219d932 = &function_be59f8be978b1927;
  level.var_5e3de022ab7dace1 = &function_9a5488bc8764d44a;
  level.var_1d4d11b58cd611a0 = &function_3c0aca944fee8270;
  level.var_feb5ffcd580afd63 = &function_e13ec1fd6063c957;

  if(!isDefined(level.gametypebundle.var_4321fee7b00fc2b2)) {
    level.gametypebundle.var_4321fee7b00fc2b2 = 1;
  }

  if(!isDefined(level.gametypebundle.var_e93d86394e0fe891)) {
    level.gametypebundle.var_e93d86394e0fe891 = "bomb_site_mp";
  }

  if(!isDefined(level.gametypebundle.var_aa2a8acf4f3ed0a2)) {
    level.gametypebundle.var_aa2a8acf4f3ed0a2 = 256;
  }

  if(!isDefined(level.gametypebundle.var_ecb9fa2e45aa84e1)) {
    level.gametypebundle.var_ecb9fa2e45aa84e1 = 100;
  }

  if(!isDefined(level.gametypebundle.var_636fa5eb40a7e697)) {
    level.gametypebundle.var_636fa5eb40a7e697 = 200;
  }

  level._effect["cranked_explode"] = loadfxasset(level.gametypebundle.var_37b7aac298508655 ?? "vfx_iw9_dmz_bombsite_explo");
  level._effect["cranked_explode_large"] = loadfxasset(level.gametypebundle.var_9bc784c24c62e85c ?? "vfx_iw9_dmz_bombsite_explo");

  if(!isDefined(level.gametypebundle.var_e9a7bf23cb792848)) {
    level.gametypebundle.var_e9a7bf23cb792848 = #"hash_eedbcf1ca60c33fd";
  }

  if(!isDefined(level.gametypebundle.var_489a98e70917989f)) {
    level.gametypebundle.var_489a98e70917989f = #"hash_74d2441607e170c1";
  }

  if(!isDefined(level.gametypebundle.var_3aba4bf28fb62ab0)) {
    level.gametypebundle.var_3aba4bf28fb62ab0 = #"hash_8cb228ac8940d2a0";
  }

  if(!isDefined(level.gametypebundle.var_9b6530663e633c4d)) {
    level.gametypebundle.var_9b6530663e633c4d = #"hash_843f33818debe2c6";
  }

  if(!isDefined(level.gametypebundle.var_8642bddb29508922)) {
    level.gametypebundle.var_8642bddb29508922 = #"hash_d61f0ffe6b1d6d80";
  }

  if(!isDefined(level.gametypebundle.var_a17dfa285cbf713b)) {
    level.gametypebundle.var_a17dfa285cbf713b = #"hash_cfc761fb5bffa621";
  }

  if(!isDefined(level.gametypebundle.var_9963446f87ac7a8c)) {
    level.gametypebundle.var_9963446f87ac7a8c = #"hash_d705f30699bf2927";
  }

  if(!isDefined(level.gametypebundle.var_42fdfe797cc9876b)) {
    level.gametypebundle.var_42fdfe797cc9876b = #"hash_81e87b292d17fbbe";
  }

  if(!isDefined(level.gametypebundle.var_42007dd78b37a4c2)) {
    level.gametypebundle.var_42007dd78b37a4c2 = #"hash_c0b7a4cf6745e820";
  }
}

function onplayerspawned(params) {
  player = params.player;
  player setclientomnvar("ui_cranked_meter_is_shown", 1);

  if(getdvarint(@ "hash_6189590078585c7b", level.gametypebundle.var_30bf23b4752cc4d4)) {
    flags::gameflagwait("prematch_done");
    player makeplayercranked("begin_cranked");
    player thread rank::scoreeventpopup(#"begin_cranked");
    player setcrankedplayerbombtimer(#"full");
    player setclientomnvar("ui_cranked_player_killed", 0);
  }
}

function makeplayercranked(event, var_a71ea9de4b8b82ee = 0) {
  if(!isDefined(self.cranked_end_time)) {
    self.cranked_end_time = gettime();
  }

  dialog::leaderdialogonplayer(event);
  setcrankedplayerbombtimer(#"full");
  self.cranked = 1;
  self.supportcranked = 1;
  self.var_1f80328e1de218de = 0;

  if(level.gametypebundle.awardtiers.size > 0 && !var_a71ea9de4b8b82ee) {
    namespace_69e3a436b5d8370e::function_65899efd82f98479(level.gametypebundle.awardtiers[self.var_1f80328e1de218de]);
    self.var_1f80328e1de218de++;
    function_ca98091105bf7c78();
    return;
  }

  if(var_a71ea9de4b8b82ee) {
    return;
  }

  perk::giveperk("specialty_fastreload");
  perk::giveperk("specialty_quickdraw");
  perk::giveperk("specialty_fastoffhand");
  perk::giveperk("specialty_fastsprintrecovery");
  perk::giveperk("specialty_marathon");
  perk::giveperk("specialty_quickswap");
  perk::giveperk("specialty_stalker");
  perk::giveperk("specialty_sprintfire");
  self.movespeedscaler = 1.2;
  common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
  weapons::updatemovespeedscale();
}

function private function_ca98091105bf7c78() {
  if(level.gametypebundle.var_ba35dcfee2ccd5c && level.gametypebundle.awardtiers && self.var_1f80328e1de218de < level.gametypebundle.awardtiers.size) {
    namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_ba35dcfee2ccd5c);
  }

  if(level.gametypebundle.var_5e1205749cda756 && self.var_1f80328e1de218de == level.gametypebundle.awardtiers.size - 1) {
    dialog::leaderdialogonplayer(level.gametypebundle.var_5e1205749cda756);
  }
}

function oncranked(victim, attacker, lifeid, var_a71ea9de4b8b82ee = 0) {
  if(isDefined(victim)) {
    victim thread cleanupcrankedplayertimer();
    victim.var_1f80328e1de218de = 0;
  }

  if(player::isreallyalive(attacker)) {
    attacker function_df2bbcdc1c079446(var_a71ea9de4b8b82ee);
  }

  if(isDefined(victim) && isDefined(victim.attackers) && !isDefined(level.assists_disabled) && level.gametypebundle.var_d00f74bcb0dadcfe) {
    foreach(player in victim.attackers) {
      if(!isDefined(damage::_validateattacker(player))) {
        continue;
      }

      if(player == attacker) {
        continue;
      }

      if(victim == player) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      if(level.gamemodebundle.var_2fc669d4ccb1f63e) {
        player function_df2bbcdc1c079446();
        continue;
      }

      if(!player.cranked) {
        continue;
      }

      player thread oncrankedassist("assist_cranked");
      player thread rank::scoreeventpopup(#"assist_cranked");
      player thread rank::scoreeventpopup(#"time_added");

      if(!game_utility::function_d3f8957534dc62af()) {
        player namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_9b6530663e633c4d);
      }
    }
  }
}

function function_df2bbcdc1c079446(var_a71ea9de4b8b82ee = 0) {
  if(self.cranked) {
    thread rank::scoreeventpopup(#"time_added");
    thread oncrankedkill(#"kill_cranked", var_a71ea9de4b8b82ee);

    if(!game_utility::function_d3f8957534dc62af()) {
      namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_3aba4bf28fb62ab0);
    }

    return;
  }

  makeplayercranked("begin_cranked", var_a71ea9de4b8b82ee);
  thread rank::scoreeventpopup(#"begin_cranked");

  if(!game_utility::function_d3f8957534dc62af()) {
    namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_8642bddb29508922);
  }
}

function cleanupcrankedplayertimer() {
  self setclientomnvar("ui_cranked_timer_is_shown", 0);
  self setclientomnvar(o "ui_cranked_bomb_timer_end_milliseconds", 0);
  self setclientomnvar(o "ui_cranked_bomb_timer", 0);
  self setclientomnvar(o "ui_cranked_timer_time", 0);
  function_9b08ed4abb4742a7();
  namespace_69e3a436b5d8370e::function_66186e21ab56457c();
  self.cranked = undefined;
  self.cranked_end_time = undefined;
  self.supportcranked = undefined;
  self.var_809ce60fdffd0fab = 0;
  self.var_f05cfcce888230bd = 0;
  self.skipuavupdate = undefined;
  self.var_1f80328e1de218de = undefined;
  thread waitthenstopcrankedbombtimer();
}

function waitthenstopcrankedbombtimer() {
  waitframe();
  self notify(#"hash_a3af958e5be0c03c");
}

function private function_9b08ed4abb4742a7() {
  if(!isDefined(self.var_1f80328e1de218de)) {
    return;
  }

  if(!level.gametypebundle.awardtiers.size) {
    perk::removeperk("specialty_fastreload");
    perk::removeperk("specialty_quickdraw");
    perk::removeperk("specialty_fastoffhand");
    perk::removeperk("specialty_fastsprintrecovery");
    perk::removeperk("specialty_marathon");
    perk::removeperk("specialty_quickswap");
    perk::removeperk("specialty_stalker");
    perk::removeperk("specialty_sprintfire");
    self.movespeedscaler = 1;
    common::function_a0f5c85d465c5f0a("moveSpeedScaler", self.movespeedscaler - 1);
    weapons::updatemovespeedscale();
    return;
  }

  while(self.var_1f80328e1de218de >= 0) {
    if(level.gametypebundle.awardtiers[self.var_1f80328e1de218de]) {
      namespace_69e3a436b5d8370e::function_70ef60e541542fcb(level.gametypebundle.awardtiers[self.var_1f80328e1de218de], 1);
    }

    self.var_1f80328e1de218de--;
  }
}

function function_d026d9c4e1c4902e() {
  if(!self.cranked) {
    makeplayercranked("begin_cranked");
    thread rank::scoreeventpopup(#"begin_cranked");

    if(!game_utility::function_d3f8957534dc62af()) {
      namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_8642bddb29508922);
    }
  } else {
    thread rank::scoreeventpopup(#"time_added");

    if(!game_utility::function_d3f8957534dc62af()) {
      namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_3aba4bf28fb62ab0);
    }
  }

  if(isDefined(level.gametypebundle.awardtiers)) {
    while(self.var_1f80328e1de218de < level.gametypebundle.awardtiers.size) {
      namespace_69e3a436b5d8370e::function_65899efd82f98479(level.gametypebundle.awardtiers[self.var_1f80328e1de218de]);
      self.var_1f80328e1de218de++;
    }

    function_ca98091105bf7c78();
  }

  setcrankedplayerbombtimer(#"full");
}

function oncrankedkill(event, var_a71ea9de4b8b82ee = 0) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!var_a71ea9de4b8b82ee && level.gametypebundle.awardtiers && self.var_1f80328e1de218de < level.gametypebundle.awardtiers.size) {
    namespace_69e3a436b5d8370e::function_65899efd82f98479(level.gametypebundle.awardtiers[self.var_1f80328e1de218de]);
    self.var_1f80328e1de218de++;
    function_ca98091105bf7c78();
  }

  while(!isDefined(self.pers)) {
    waitframe();
  }

  setcrankedplayerbombtimer(#"kill");
}

function oncrankedassist(event) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  setcrankedplayerbombtimer(#"assist");
}

function oncrankedhit(data) {
  if(data.attacker == data.victim) {
    return;
  }

  data.attacker setcrankedplayerbombtimer(#"hit");
}

function onkilled(params) {
  params.victim cleanupcrankedplayertimer();
  params.victim setclientomnvar("ui_cranked_player_killed", 1);

  if(isPlayer(params.attacker) && params.victim player_utility::isenemy(params.attacker)) {
    var_a71ea9de4b8b82ee = params.iskillstreakweapon && !weapon::function_1344ad15d2d7bd21(params.objweapon);
    params.attacker oncranked(params.victim, params.attacker, params.lifeid, var_a71ea9de4b8b82ee);
  }

  if(level.gametypebundle.var_99db82bbfef223a0) {
    params.victim namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_99db82bbfef223a0);
  }
}

function function_bec0ab46f7db679(initialtime) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_4adc9704fc30244e");
  self endon(#"hash_a3af958e5be0c03c");
  self setclientomnvar("ui_cranked_timer_is_shown", 1);
  self setclientomnvar("ui_cranked_timer_out_of_time", 0);
  self setclientomnvar(o "ui_cranked_timer_time", initialtime);
  self setclientomnvar("ui_cranked_timer_time_max", int(level.gametypebundle.crankedtimelimit ?? 30) * 1000);
  var_1a7325298d80bae7 = gettime();

  while(initialtime > 0) {
    if(self.var_809ce60fdffd0fab) {
      self waittill(#"hash_7b839c1a46501313");
      var_1a7325298d80bae7 = gettime();
    }

    var_1a7325298d80bae7 += 100;
    wait(var_1a7325298d80bae7 - gettime()) * 0.001;

    if(!player::isreallyalive(self)) {
      break;
    }

    var_c2a50e4c717fccda = int(max(initialtime - 100, 0));
    self setclientomnvar(o "ui_cranked_timer_time", var_c2a50e4c717fccda);
    initialtime -= 100;
  }

  self setclientomnvar("ui_cranked_timer_out_of_time", 1);
}

function setcrankedplayerbombtimer(type) {
  if(!player::isreallyalive(self)) {
    return;
  }

  waittime = level.crankedbombtimer;
  var_10f9d7e9651d3e9b = (self.cranked_end_time - gettime()) * 0.001;

  if(type == #"full") {
    waittime = level.crankedbombtimer;
  } else if(type == #"hit") {
    waittime = int(min(var_10f9d7e9651d3e9b + level.gametypebundle.var_1771bb45f0bd76e8, level.crankedbombtimer));
  } else if(type == #"assist") {
    if(level.gametypebundle.var_9ec34a51b01735a5) {
      waittime = int(min(var_10f9d7e9651d3e9b + level.crankedbombtimer * level.gametypebundle.var_bba4da52eaf1ff50 * level.gametypebundle.var_dd5874ef33b5421a, level.crankedbombtimer));
    } else {
      waittime = int(min(var_10f9d7e9651d3e9b + level.crankedbombtimer * level.gametypebundle.var_bba4da52eaf1ff50, level.crankedbombtimer));
    }
  } else if(type == #"friendly_tag") {
    waittime = int(min(var_10f9d7e9651d3e9b + level.crankedbombtimer * level.gametypebundle.var_45cb4433e870ec92, level.crankedbombtimer));
  } else if(level.gametypebundle.var_9ec34a51b01735a5) {
    if(self.cranked && self.cranked_end_time) {
      waittime = int(min(var_10f9d7e9651d3e9b + level.crankedbombtimer * level.gametypebundle.var_dd5874ef33b5421a, level.crankedbombtimer));
    } else {
      waittime = int(waittime * level.gametypebundle.var_dd5874ef33b5421a);
    }
  } else if(level.gametypebundle.var_8c1555a38733ae78 && type == #"kill") {
    waittime = int(min(var_10f9d7e9651d3e9b + level.gametypebundle.var_8c1555a38733ae78, level.crankedbombtimer));
  } else {
    waittime = level.crankedbombtimer;
  }

  endtime = waittime * 1000 + gettime();
  self setclientomnvar(o "ui_cranked_bomb_timer_end_milliseconds", endtime);
  self.cranked_end_time = endtime;
  self notify(#"hash_4adc9704fc30244e");
  thread watchcrankedplayerhostmigration();
  thread watchcrankedbombtimer(waittime);
  thread watchcrankedendgame();
  thread function_bec0ab46f7db679(waittime * 1000);

  if(isDefined(level.gametypebundle.var_1cdd2bbc4d1d974c) && self.var_f05cfcce888230bd) {
    if(!isDefined(self.skipuavupdate)) {
      thread namespace_69e3a436b5d8370e::function_e794e8af7dca7970();
    }

    thread namespace_69e3a436b5d8370e::function_d7ebd1a661a4248f(level.gametypebundle.var_1cdd2bbc4d1d974c);
  }
}

function function_5fa79ac7f14502f9(params) {
  player = params.var_a39190ea1b187bd9;

  if(!isDefined(params.zone.contestedtime)) {
    player.var_809ce60fdffd0fab = 1;
  }

  if(player.cranked) {
    player setcrankedplayerbombtimer(#"assist");
  } else {
    player makeplayercranked("begin_cranked");
    player thread rank::scoreeventpopup(#"begin_cranked");
    player setcrankedplayerbombtimer(#"full");
  }

  player thread function_ee01e7e7f4c36838();
}

function function_9252e295d60087d9(params) {
  if(isDefined(params.var_dc957d5b5ea6ee83)) {
    params.var_dc957d5b5ea6ee83.var_809ce60fdffd0fab = 0;
    params.var_dc957d5b5ea6ee83 notify(#"hash_7b839c1a46501313");
  }
}

function function_ee01e7e7f4c36838() {
  self notify(#"hash_699107deed0ebfb6");
  self endon(#"hash_699107deed0ebfb6");
  self endon(#"hash_a35808f532d8b26c");
  level waittill(#"zone_moved");

  if(self.var_809ce60fdffd0fab) {
    self.var_809ce60fdffd0fab = 0;
    self notify(#"hash_7b839c1a46501313");
  }
}

function function_194b1e588a436f52(data) {
  zone = data.zone;

  foreach(team in level.teamnamelist) {
    if(zone.touchlist[team].size) {
      touchlist = zone.touchlist[team];
      players_touching = getarraykeys(touchlist);

      for(index = 0; index < players_touching.size; index++) {
        player = touchlist[players_touching[index]].player;

        if(isPlayer(player)) {
          player.var_809ce60fdffd0fab = 0;
          player notify(#"hash_7b839c1a46501313");
        }
      }
    }
  }
}

function function_578be58f794f2ab3(data) {
  zone = data.zone;

  foreach(team in level.teamnamelist) {
    if(zone.touchlist[team].size) {
      touchlist = zone.touchlist[team];
      players_touching = getarraykeys(touchlist);

      for(index = 0; index < players_touching.size; index++) {
        player = touchlist[players_touching[index]].player;

        if(isPlayer(player)) {
          function_5fa79ac7f14502f9({
            #var_a39190ea1b187bd9: player
          });
        }
      }
    }
  }
}

function function_3c0aca944fee8270() {
  if(self.cranked) {
    setcrankedplayerbombtimer(#"kill");
    return;
  }

  oncranked(undefined, self);
}

function function_e13ec1fd6063c957() {
  setcrankedplayerbombtimer(#"kill");
}

function function_9a5488bc8764d44a(pickupplayer, dogtag) {
  attackers = dogtag.attackers ?? [dogtag.attacker];
  var_b0a491c43bd90a49 = arraycontains(attackers, pickupplayer);

  if(!pickupplayer.cranked || level.gametypebundle.var_902ffecd6fe1a5b1 && !var_b0a491c43bd90a49) {
    pickupplayer oncranked(undefined, pickupplayer);
  } else {
    pickupplayer setcrankedplayerbombtimer(#"kill");
  }

  foreach(attacker in attackers) {
    if(pickupplayer != attacker && attacker.cranked) {
      attacker setcrankedplayerbombtimer(#"kill");
    }
  }
}

function function_be59f8be978b1927() {
  if(!self.cranked || level.gametypebundle.var_902ffecd6fe1a5b1) {
    oncranked(undefined, self);
    return;
  }

  setcrankedplayerbombtimer(#"friendly_tag");
}

function function_27ca86a815e4eac2(score, victim) {
  if(score != 0) {
    score += level.gametypebundle.var_f411bb185a8c306b;
    thread rank::scoreeventpopup(hashcat(#"teamscore_notify_", score));
  }

  oncranked(victim, self);
  return score;
}

function function_a057996ced2da9dc(data) {
  data.victim cleanupcrankedplayertimer();
  data.victim setclientomnvar("ui_cranked_player_killed", 1);
}

function function_cb9c31a1d7904cb1(data) {
  data.victim cleanupcrankedplayertimer();
  data.victim setclientomnvar("ui_cranked_player_killed", 1);
}

function function_79e186b7fe2f2cbb(data) {
  data.attacker oncranked(data.victim, data.attacker);
}

function function_f411bb185a8c306b(score, victim, var_11e7af11ea100dd0, lifeid) {
  if(!level.gametypebundle.var_44f713a56ca0cb5e) {
    return score;
  }

  if(game_utility_mp::matchmakinggame() && isDefined(self.cranked)) {
    if(!var_11e7af11ea100dd0 && score != 0) {
      if(self.var_208c55191cf6f7ab) {
        score *= 2;
      } else {
        score += level.gametypebundle.var_f411bb185a8c306b;
      }

      thread rank::scoreeventpopup(hashcat(#"teamscore_notify_", score));
    }
  }

  return score;
}

function function_17a3b62014d552d3(params) {
  player = params.player;
  player setclientomnvar("ui_cranked_bomb_planted", 0);
  player.var_809ce60fdffd0fab = 1;

  if(!player.cranked) {
    player makeplayercranked("begin_cranked");
    player thread rank::scoreeventpopup(#"begin_cranked");

    if(!game_utility::function_d3f8957534dc62af()) {
      player namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_8642bddb29508922);
    }
  }

  player setcrankedplayerbombtimer(#"full");
}

function function_faaf4cf5bfee74a6(params) {
  player = params.player;
  success = params.success;
  player.var_809ce60fdffd0fab = 0;
  player notify(#"hash_7b839c1a46501313");

  if(success) {
    player setclientomnvar("ui_cranked_bomb_planted", 1);
    player thread function_d026d9c4e1c4902e();
  }
}

function watchcrankedplayerhostmigration() {
  self notify(#"hash_9ff5b491e86d7f08");
  self endon(#"hash_9ff5b491e86d7f08");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a3af958e5be0c03c");
  level waittill(#"host_migration_begin");
  timepassed = hostmigration::waittillhostmigrationdone();

  if(timepassed > 0) {
    self setclientomnvar(o "ui_cranked_bomb_timer_end_milliseconds", self.cranked_end_time + timepassed);
    return;
  }

  self setclientomnvar(o "ui_cranked_bomb_timer_end_milliseconds", self.cranked_end_time);
}

function watchcrankedendgame() {
  self notify(#"hash_dabbb54022a4b6b8");
  self endon(#"hash_dabbb54022a4b6b8");
  self endon(#"death_or_disconnect");
  self endon(#"hash_a3af958e5be0c03c");

  while(true) {
    if(game_utility_mp::function_43d0b7eee27d70d(self) == "postgame" || level.gameended) {
      self setclientomnvar(o "ui_cranked_bomb_timer_end_milliseconds", 0);
      self setclientomnvar(o "ui_cranked_bomb_timer", 0);
      self setclientomnvar(o "ui_cranked_timer_time", 0);
      break;
    }

    wait 0.1;
  }
}

function watchcrankedbombtimer(waittime) {
  self notify(#"hash_3b820b2a39af4142");
  self endon(#"hash_3b820b2a39af4142");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_a3af958e5be0c03c");
  thread crankedprogressuiupdater(waittime);
  countdown_time = level.gametypebundle.var_558c1c715a4d662e;
  var_88bd4304f6a5ead2 = waittime - countdown_time - 1;

  if(var_88bd4304f6a5ead2 > 0) {
    if(self.var_809ce60fdffd0fab) {
      self waittill(#"hash_7b839c1a46501313");
    }

    hostmigration::waitlongdurationwithgameendtimeupdate(var_88bd4304f6a5ead2);
    hostmigration::waitlongdurationwithgameendtimeupdate(1);
    namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_42007dd78b37a4c2);
  }

  while(countdown_time > 0) {
    if(countdown_time == 1) {
      namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_42fdfe797cc9876b);
    } else if(countdown_time <= function_b25817cae82671d3(level.gametypebundle.var_558c1c715a4d662e / 2)) {
      namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_9963446f87ac7a8c);
    } else if(countdown_time < level.gametypebundle.var_558c1c715a4d662e) {
      namespace_26d230c726563961::playlocalsoundfx(level.gametypebundle.var_a17dfa285cbf713b);
    }

    hostmigration::waitlongdurationwithgameendtimeupdate(1);

    if(!self.var_809ce60fdffd0fab) {
      countdown_time--;
    }
  }

  if(level.gametypebundle.var_9ef2f50f1140a377) {
    thread utility::delaythread(0.25, &function_d50893991068c8bc);
    return;
  }

  function_d50893991068c8bc();
}

function function_d50893991068c8bc() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_a3af958e5be0c03c");

  if(player::isreallyalive(self) && level.gametypebundle.var_4321fee7b00fc2b2) {
    explorg = self.origin + (0, 0, 32);
    var_3c6b2aec7934304 = self.var_69961061b3c77c74 ? level.gametypebundle.var_489a98e70917989f : level.gametypebundle.var_e9a7bf23cb792848;
    explosionfx = self.var_69961061b3c77c74 ? "cranked_explode_large" : "cranked_explode";
    namespace_26d230c726563961::function_28103d3430792dce(explorg, var_3c6b2aec7934304);
    playFX(level._effect[explosionfx], explorg);
    radius = self.var_69961061b3c77c74 ? level.gametypebundle.var_80b52e2c71aa4070 : level.gametypebundle.var_aa2a8acf4f3ed0a2;
    mindamage = self.var_69961061b3c77c74 ? level.gametypebundle.var_dc74ea9e00559dd3 : level.gametypebundle.var_ecb9fa2e45aa84e1;
    maxdamage = self.var_69961061b3c77c74 ? level.gametypebundle.var_7ee365d26fdde155 : level.gametypebundle.var_636fa5eb40a7e697;
    damage::_suicide();
    self radiusdamage(explorg, radius, maxdamage, mindamage, self, "MOD_EXPLOSIVE", level.gametypebundle.var_e93d86394e0fe891);

    if(player::isreallyalive()) {
      self dodamage(self.maxhealth, explorg, self, undefined, "MOD_EXPLOSIVE", level.gametypebundle.var_e93d86394e0fe891);
    }
  }
}

function crankedprogressuiupdater(waittime) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_e419b0489eb02f53");
  self endon(#"hash_e419b0489eb02f53");
  level endon(#"game_ended");
  currenttimelimitdelay = 0;

  if(waittime != level.crankedbombtimer) {
    currenttimelimitdelay = level.crankedbombtimer - waittime;
  }

  while(isalive(self)) {
    currenttimelimitdelay += level.framedurationseconds;
    progress = clamp(1 - currenttimelimitdelay / level.crankedbombtimer, 0, 1);
    self setclientomnvar(o "ui_cranked_bomb_timer", progress);
    waitframe();
  }
}

function function_f3b7334ff88e938a() {
  level endon(#"game_ended");

  while(!isalive(self)) {
    waitframe();
  }

  if(self.cranked) {
    setcrankedplayerbombtimer(#"kill");
    return;
  }

  oncranked(undefined, self);
}

function setcrankeddvarfordev() {
  if(!isDefined(level.crankedbombtimer)) {
    level.crankedbombtimer = 30;
  }

  setdevdvarifuninitialized(@ "hash_681596f27a5e0f7a", level.crankedbombtimer);
}

# /