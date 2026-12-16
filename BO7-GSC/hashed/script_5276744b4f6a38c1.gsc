/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5276744b4f6a38c1.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using scripts\mp\br\gametypes\br_dev.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using script_44d041e3f6378fc4;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_killstreaks.gsc;
#using script_a195974d0e328b0;
#using script_d661692006989e6;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\events;
#using scripts\mp\flags;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item_redeploy_token;

#namespace br_gametype_br_buyback;

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
}

function init() {
  setdvarifuninitialized(@ "hash_ec3657bee62b649e", 400);
  level.br_alt_mode_inflation = spawnStruct();
  level.br_alt_mode_inflation.disabled = 0;
  level.br_alt_mode_inflation.cost = getdvarint(@ "hash_ec3657bee62b649e", 400);
  level.br_alt_mode_inflation.drop_percent = getdvarfloat(@ "scr_br_alt_mode_inflation_drop_percent", 0.4);
  level.br_alt_mode_inflation.drop_max = getdvarint(@ "scr_br_alt_mode_inflation_drop_max", -1);
  level.br_alt_mode_inflation.end_circle = getdvarint(@ "hash_eebc33bdcbc28415", 5);
  level.br_alt_mode_inflation.respawn_delay = getdvarfloat(@ "hash_82a04f5b65ed7d09", 10);
  utility::registersharedfunc(#"gametype", #"hash_c58d6a4317d0041e", &playerdropplunderondeath);
  utility::registersharedfunc(#"gametype", #"circletimer", &circletimer);
  utility::registersharedfunc(#"gametype", #"postplunder", &postplunder);
  utility::registersharedfunc(#"gametype", #"markplayeraseliminatedonkilled", &markplayeraseliminatedonkilled);
  utility::registersharedfunc(#"gametype", #"playergulagautowinwait", &playergulagautowinwait);
  utility::registersharedfunc(#"gametype", #"triggerrespawnoverlay", &triggerrespawnoverlay);

  if(!getdvarint(@ "hash_83fc1574c6a65efd", 0)) {
    br_gametypes::disablefeature(#"gulag");
  }

  br_gametypes::disablefeature(#"hash_856067c342f8f1a5");
  thread initcallbacks();
  initsound();
  level.var_557ca452c24fc971 = &function_c3fb035e70701242;
  level.brgametype.var_98f0526861c88ad2 = level.br_alt_mode_inflation.end_circle;

  thread inflation_devgui();
}

function onstartgametype() {
  if(getdvarint(@ "hash_2f7e5613ceba7ab3", 1)) {
    splash_table = hud_message::getsplashtablename();
    events::function_9b13e8fe0c7de907(#"inflation_plunder_lost", splash_table);
  }

  if(getdvarint(@ "hash_124cacedf61fac57", 1)) {
    thread function_d441184c27d1424d();
  }
}

function function_d441184c27d1424d() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_done");
  flags::gameflagwait("prematch_fade_done");

  while(level.br_circle.circleindex < 0) {
    waitframe();
  }

  totaltime = br_gulag::gettimetogulagclosed();
  totaltimems = int(totaltime * 1000);
  starttimems = gettime();
  var_95ad0500abb003ce = starttimems + totaltimems;
  thread function_499aac7ddca79ac5(var_95ad0500abb003ce);
  wait totaltime;
  setomnvar("ui_resurgence_respawn_end_time", 0);
}

function function_499aac7ddca79ac5(var_95ad0500abb003ce) {
  setomnvarforallclients("ui_br_resurgence_will_disable", 1);
  setomnvar("ui_resurgence_respawn_end_time", int(var_95ad0500abb003ce));
}

function initcallbacks() {
  callback::add(#"player_spawned", &onplayerspawned);
  connect_event_aggregator::registeronconnectcallback(&onplayerconnect);
  disconnect_event_aggregator::registerondisconnecteventcallback(&onplayerdisconnect);
}

function private initsound() {
  thread audio_utility::snd_transient_load("mp_gametype_buyback");
}

function onplayerconnect() {
  callback::add("currency_add", &postplunder);
  callback::add("currency_sub", &postplunder);
  callback::add("currency_set", &postplunder);
}

function onplayerdisconnect(player) {
  callback::remove("currency_add", &postplunder);
  callback::remove("currency_sub", &postplunder);
  callback::remove("currency_set", &postplunder);
}

function onplayerspawned(params) {
  updaterespawnstatus();
}

function playercanbuyrespawn() {
  return level.br_prematchstarted && !self.br_iseliminated && !level.br_alt_mode_inflation.disabled && self.plundercount >= level.br_alt_mode_inflation.cost;
}

function playerdropplunderondeath(dropstruct, attacker) {
  if(!isDefined(self)) {
    return;
  }

  var_7e8cd265f905b7a0 = self.plundercount;

  if(self.respawningfromtoken) {
    var_7e8cd265f905b7a0 -= level.br_alt_mode_inflation.cost;

    if(var_7e8cd265f905b7a0 < 0) {
      var_7e8cd265f905b7a0 = 0;
    }
  }

  if(!isDefined(var_7e8cd265f905b7a0) || var_7e8cd265f905b7a0 < 0) {
    var_7e8cd265f905b7a0 = 0;
  }

  var_f8cbc86c55703cf4 = int(var_7e8cd265f905b7a0 * level.br_alt_mode_inflation.drop_percent);
  var_7e8cd265f905b7a0 -= var_f8cbc86c55703cf4;

  if(var_7e8cd265f905b7a0 < 0) {
    var_7e8cd265f905b7a0 = 0;
  }

  br_plunder::playersetplundercount(var_7e8cd265f905b7a0, getsetplundercountdatanosplash());

  if(level.br_alt_mode_inflation.drop_max >= 0) {
    var_f8cbc86c55703cf4 = int(min(level.br_alt_mode_inflation.drop_max, var_f8cbc86c55703cf4));
  }

  if(level.minplunderdropondeath >= 0) {
    var_f8cbc86c55703cf4 = int(max(level.minplunderdropondeath, var_f8cbc86c55703cf4));
  }

  if(var_f8cbc86c55703cf4 > 0) {
    br_plunder::dropcondensedplunder(var_f8cbc86c55703cf4, dropstruct);
  }

  return 1;
}

function circletimer(circleindex) {
  if(!circleindex) {
    br_gulag::setupgulagtimer();
  }

  endcircle = level.br_alt_mode_inflation.end_circle;

  if(!level.br_alt_mode_inflation.disabled && circleindex >= endcircle) {
    level.br_alt_mode_inflation.disabled = 1;
    setomnvar("ui_gulag_timer", 0);

    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      player updaterespawnstatus(0);
      br_killstreaks::dangernotifyplayer(player, "cash_deploy_closed", 3);
    }
  }

  return false;
}

function postplunder(data) {
  skipsplash = 0;

  if(isDefined(data)) {
    skipsplash = data.skipsplash;
  }

  updaterespawnstatus(skipsplash);
}

function updaterespawnstatus(skipsplash) {
  if(playercanbuyrespawn()) {
    if(!br_public::hasrespawntoken()) {
      br_pickups::addrespawntoken(1);

      if(!skipsplash) {
        thread hud_message::showsplash("br_inflation_respawn_token_granted");
      }
    }

    return;
  }

  if(br_public::hasrespawntoken()) {
    namespace_2afd1329f38a0c5e::function_16ab0a48337237ef();

    if(!skipsplash) {
      thread hud_message::showsplash("br_inflation_respawn_token_lost");
    }
  }
}

function function_78c98827d248f06b(timer) {
  br_gametype_resurgence::function_12b97810099f2b4d();
  br_gametype_resurgence::function_6f6222b4837d3c31(timer);
  br_gametype_resurgence::function_dd217918caad1c89(undefined);

  while(timer > 0) {
    if(isalive(self)) {
      timer = 0;
    } else {
      br_gametype_resurgence::function_6f6222b4837d3c31(timer);
    }

    wait 1;
    timer--;
  }

  br_gametype_resurgence::function_e9f3e6b5a7d226b0();
  br_gametype_resurgence::function_6f6222b4837d3c31(0);
  br_gametype_resurgence::function_dd217918caad1c89(undefined);
  self setclientomnvar("ui_br_alt_mode_inflation_respawn_state", 0);
}

function showrespawntimer(timer) {
  waittillframeend();
  lower_message::setlowermessageomnvar("waiting_to_spawn", int(gettime() + timer * 1000));
  br_gulag::setplayeringulagjailextrainfo(1);
  hiderespawntimer(timer);
}

function hiderespawntimer(waittime) {
  self endon(#"disconnect");

  if(isDefined(waittime)) {
    wait waittime;
  }

  self notify(#"hash_fb2421483f71ec8c");
  br_gulag::setplayeringulagjailextrainfo(0);
  lower_message::setlowermessageomnvar("clear_lower_msg");
}

function getsetplundercountdatanosplash() {
  data = spawnStruct();
  data.skipsplash = 1;
  return data;
}

function markplayeraseliminatedonkilled() {
  return false;
}

function function_c3fb035e70701242(victim) {
  self notify(#"hash_a74609f4c9679173");
  self endon(#"hash_a74609f4c9679173");
  self endon(#"disconnect");

  if(level.br_alt_mode_inflation.respawn_delay) {
    respawndelay = level.br_alt_mode_inflation.respawn_delay;
    thread function_672a9eb1f3d7bea5(victim);
    showrespawntimer(respawndelay);
  }
}

function function_672a9eb1f3d7bea5(victim) {
  self endon(#"hash_a74609f4c9679173");
  self endon(#"disconnect");
  victim endon(#"spawned_player");
  self endon(#"hash_fb2421483f71ec8c");
  victim waittill(#"disconnect");
  thread hiderespawntimer();
}

function playergulagautowinwait(sponsor, tokenused) {
  if(!isDefined(sponsor)) {
    respawndelay = level.br_alt_mode_inflation.respawn_delay;

    if(respawndelay) {
      thread showrespawntimer(respawndelay);
      self.respawndelay = respawndelay;
      wait respawndelay;
      self.respawndelay = 0;
      return true;
    }
  }

  return false;
}

function triggerrespawnoverlay(overlaytype) {
  return true;
}

function inflation_devgui() {
  br_dev::registerhandlecommand(&handledevcommand_inflation);
  debughud = "<dev string:x24>";
  thread br_quest_util::adddebugcommanddelayed(debughud + "<dev string:x48>");
  thread br_quest_util::adddebugcommanddelayed(debughud + "<dev string:x82>");

  for(i = 0; i < 5; i++) {
    thread br_quest_util::adddebugcommanddelayed(debughud + "<dev string:xc2>" + i + "<dev string:xcf>" + i + "<dev string:xf0>");
    thread br_quest_util::adddebugcommanddelayed(debughud + "<dev string:xf3>" + i + "<dev string:x103>" + i + "<dev string:xf0>");
  }
}

function function_50734a1f6f7f0a0f(args) {
  target = undefined;

  if(args[0] == "<dev string:x127>") {
    looker = undefined;

    foreach(player in level.players) {
      if(player isplayerheadless()) {
        continue;
      }

      if(isbot(player)) {
        continue;
      }

      looker = player;
      break;
    }

    if(!isDefined(looker)) {
      return;
    }

    tracestart = looker getEye();
    traceend = tracestart + anglesToForward(looker getplayerangles()) * 100000;
    tracecontents = trace::create_character_contents();
    trace = trace::ray_trace(tracestart, traceend, looker, tracecontents);
    target = trace["<dev string:x12f>"];
    color = (1, 0, 0);

    if(isDefined(target)) {
      color = (0, 1, 0);
    }

    sphere(trace["<dev string:x136>"], 10, color, 0, 20);
  } else {
    entnum = int(args[0]);
    target = level.players[entnum];
  }

  return target;
}

function handledevcommand_inflation(command, args) {
  switch (command) {
    case #"hash_158e32183cf66266":
      target = function_50734a1f6f7f0a0f(args);

      if(isDefined(target)) {
        target kill();
      }

      break;
    case #"hash_4bb95b0621e981e8":
      target = function_50734a1f6f7f0a0f(args);

      if(isDefined(target)) {
        target br_plunder::playerplunderpickup(100);
      }

      break;
    default:
      break;
  }
}

# /