/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_bunker_alt.gsc
*****************************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_bunker_loot_vaults.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_bunker_utility.gsc;
#using scripts\mp\br\gametypes\br_keypad_util.gsc;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace br_bunker_alt;

function isbunkeraltenabled() {
  return getdvarint(@ "scr_br_bunker_alt_enabled", 1) && getdvarint(@ "hash_d62a4ba7be0b4e33", 1);
}

function initnonbunkerdoors() {
  if(!isDefined(level.br_bunker_alt)) {
    level.br_bunker_alt = spawnStruct();
  }

  level.br_bunker_alt.nonbunkerdoors = [];
  level.br_bunker_alt.nonbunkerdoors["barn"] = getentitylessscriptablearray("br_bunker_alt_barn", #script_noteworthy);
  level.br_bunker_alt.nonbunkerdoors["outhouse"] = getentitylessscriptablearray("br_bunker_alt_outhouse", #script_noteworthy);
  level.br_bunker_alt.nonbunkerdoors["shed_01"] = getentitylessscriptablearray("br_bunker_alt_shed_01", #script_noteworthy);
  level.br_bunker_alt.nonbunkerdoors["shed_02"] = getentitylessscriptablearray("br_bunker_alt_shed_02", #script_noteworthy);
}

function init() {
  if(!isbunkeraltenabled()) {
    return;
  }

  level.br_bunker_alt = spawnStruct();
  initnonbunkerdoors();
  level.br_bunker_alt.bunkervaults = spawnStruct();
  level.br_bunker_alt.bunkervaults.doors = [];
  level.br_bunker_alt.bunkervaults.hints = [];
  var_c79a0d7906fada9f = getEntArray("bunker_door_" + 1, #targetname);
  var_3c2d6a3da3de33c7 = getentitylessscriptablearray("bunker_door_" + 1, #targetname);
  level.br_bunker_alt.bunkervaults.doors[1] = var_3c2d6a3da3de33c7[0] ?? var_c79a0d7906fada9f[0];
  var_c79a0e7906fadcd2 = getEntArray("bunker_door_" + 3, #targetname);
  var_3c2d6b3da3de35fa = getentitylessscriptablearray("bunker_door_" + 3, #targetname);
  level.br_bunker_alt.bunkervaults.doors[3] = var_3c2d6b3da3de35fa[0] ?? var_c79a0e7906fadcd2[0];
  var_c79a0f7906fadf05 = getEntArray("bunker_door_" + 10, #targetname);
  var_3c2d6c3da3de382d = getentitylessscriptablearray("bunker_door_" + 10, #targetname);
  level.br_bunker_alt.bunkervaults.doors[10] = var_3c2d6c3da3de382d[0] ?? var_c79a0f7906fadf05[0];
  var_c79a087906facfa0 = getEntArray("bunker_door_" + 0, #targetname);
  var_3c2d653da3de28c8 = getentitylessscriptablearray("bunker_door_" + 0, #targetname);
  level.br_bunker_alt.bunkervaults.doors[0] = var_3c2d653da3de28c8[0] ?? var_c79a087906facfa0[0];
  scriptable::scriptable_addusedcallbackbypart("maphint_keypad_bunker_alt", &keypadscriptableused_altbunker);
  level thread initpostmain();
}

function initnonbr() {
  initnonbunkerdoors();
  level thread locknonbunkerdoors();
}

function initbrmechanics() {
  initnonbunkerdoors();
  level initnonbunkerdoorkeypad();
  level scriptable::scriptable_addusedcallbackbypart("maphint_keypad_bunker_alt", &keypadscriptableused_altbunker);
  level thread locknonbunkerdoors();
}

function initpostmain() {
  waittillframeend();
  var_17f03e2dd8633a99 = getdvarint(@ "hash_dbf8b77ea6cffc8d", 1);
  var_4fd3767a07fccf29 = getdvarint(hashcat(@ "hash_2ac45dbf3d037071", 2, "_enabled"), 1) && var_17f03e2dd8633a99;
  var_4fd3737a07fcc890 = getdvarint(hashcat(@ "hash_2ac45dbf3d037071", 3, "_enabled"), 1) && var_17f03e2dd8633a99;
  var_4fd3747a07fccac3 = getdvarint(hashcat(@ "hash_2ac45dbf3d037071", 8, "_enabled"), 1) && var_17f03e2dd8633a99;
  var_4fd3797a07fcd5c2 = getdvarint(hashcat(@ "hash_2ac45dbf3d037071", 1, "_enabled"), 1) && var_17f03e2dd8633a99;
  ignorelightfx = 1;
  level thread br_bunker_utility::initbunkerdoor(level.br_bunker_alt.bunkervaults.doors[1], var_4fd3767a07fccf29, ignorelightfx);
  level thread br_bunker_utility::initbunkerdoor(level.br_bunker_alt.bunkervaults.doors[3], var_4fd3737a07fcc890, ignorelightfx);
  level thread br_bunker_utility::initbunkerdoor(level.br_bunker_alt.bunkervaults.doors[10], var_4fd3747a07fccac3, ignorelightfx);
  level thread br_bunker_utility::initbunkerdoor(level.br_bunker_alt.bunkervaults.doors[0], var_4fd3797a07fcd5c2, ignorelightfx);

  if(getdvarint(@ "scr_br_bunker_alt_keypad_enable", 1)) {
    forwardfacing = 1;
    altbunker = 1;
    level br_bunker_loot_vaults::initlootvaultkeypad(var_4fd3767a07fccf29, 1, forwardfacing, altbunker);
    level br_bunker_loot_vaults::initlootvaultkeypad(var_4fd3737a07fcc890, 3, forwardfacing, altbunker);
    level br_bunker_loot_vaults::initlootvaultkeypad(var_4fd3747a07fccac3, 10, forwardfacing, altbunker);
    level br_bunker_loot_vaults::initlootvaultkeypad(var_4fd3797a07fcd5c2, 0, 0, altbunker);
  }

  if(getdvarint(@ "scr_br_bunker_alt_keypad_enable", 1)) {
    level initnonbunkerdoorkeypad();
  }

  level thread locknonbunkerdoors();
}

function locknonbunkerdoors() {
  var_2cebe14d10c5cf53 = getdvarint(@ "hash_c9065088441a5ba4", 10);
  wait var_2cebe14d10c5cf53;

  foreach(var_7c1f6fbb352b3415 in level.br_bunker_alt.nonbunkerdoors) {
    foreach(nonbunkerdoor in var_7c1f6fbb352b3415) {
      nonbunkerdoor scriptabledoorfreeze(1);
    }
  }
}

function initnonbunkerdoorkeypad() {
  if(!getdvarint(@ "scr_br_bunker_alt_keypad_enable", 1)) {
    return;
  }

  foreach(var_778711f7eea7cc07, var_7c1f6fbb352b3415 in level.br_bunker_alt.nonbunkerdoors) {
    if(!isDefined(var_7c1f6fbb352b3415[0])) {
      continue;
    }

    firstdoor = var_7c1f6fbb352b3415[0];
    seconddoor = var_7c1f6fbb352b3415[1];
    forwardangles = anglesToForward(firstdoor.angles);
    leftangles = anglestoleft(firstdoor.angles);

    switch (var_778711f7eea7cc07) {
      case #"hash_51929d2eb8e4fbfc":
        forwardscale = 72;
        leftscale = -10;
        break;
      case #"hash_c38a833e41a93969":
        forwardscale = -28;
        leftscale = 10;
        break;
      case #"hash_ad3a177bd9ddb713":
        forwardscale = 62;
        leftscale = -10;
        break;
      case #"hash_ad3a187bd9ddb8a6":
        forwardscale = 62;
        leftscale = 10;
        break;
      default:
        forwardscale = 0;
        leftscale = 0;
        assertmsg("<dev string:x24>");
        break;
    }

    hintorigin = firstdoor.origin + (0, 0, 45) + forwardangles * forwardscale + leftangles * leftscale;
    var_e1857b2e3a4d8b97 = spawnscriptable("maphint_keypad_bunker_alt", hintorigin);
    var_e1857b2e3a4d8b97.door = firstdoor;

    if(isDefined(seconddoor)) {
      var_e1857b2e3a4d8b97.door2 = seconddoor;
    }
  }
}

function isaltbunkerscriptable(keypadscriptableinstance) {
  bunkerindex = getaltbunkerkeypadindexforscriptable(keypadscriptableinstance);

  if(bunkerindex >= 0) {
    return true;
  }

  return false;
}

function getaltbunkerkeypadindexforscriptable(keypadscriptableinstance) {
  if(!isbunkeraltenabled()) {
    return -1;
  }

  bunkername = getbunkernamefromkeypadscriptableinstance(keypadscriptableinstance);

  if(!isstring(bunkername)) {
    return -1;
  }

  bunkerindex = getaltbunkerindexforname(bunkername);
  return bunkerindex;
}

function getbunkernamefromkeypadscriptableinstance(keypadscriptableinstance) {
  if(isDefined(keypadscriptableinstance) && isDefined(keypadscriptableinstance.door)) {
    if(isDefined(keypadscriptableinstance.door.targetname)) {
      return keypadscriptableinstance.door.targetname;
    } else if(isDefined(keypadscriptableinstance.door.script_noteworthy)) {
      return keypadscriptableinstance.door.script_noteworthy;
    }
  }

  return 0;
}

function keypadscriptableused_altbunker(instance, part, state, player, bautouse, usestring) {
  if(!isbunkeraltenabled()) {
    return;
  }

  if(!instance.inuse) {
    player thread _keypadscriptableused_bunkeralt(instance, part, state, player, bautouse);
  }
}

function _keypadscriptableused_bunkeralt(instance, part, state, player, bautouse) {
  assert(part == "<dev string:x4c>");
  isaltbunker = isaltbunkerscriptable(instance);
  assert(isaltbunker, "<dev string:x66>");
  player notify(#"_keypadscriptableused_bunkeralt");
  player endon(#"_keypadscriptableused_bunkeralt");

  if(!flags::gameflag("prematch_done") && !getdvarint(@ "scr_br_bunker_alt_devtest", 0)) {
    return;
  }

  if(getdvarint(@ "hash_cb72ef230bf544ae", 1) && !self.br_infilstarted) {
    return;
  }

  bunkeraltindex = getaltbunkerkeypadindexforscriptable(instance);

  if(bunkeraltindex == -1) {
    return;
  }

  if(!isbrgamemode() && getdvarint(@ "scr_br_bunker_alt_devtest", 0)) {
    iprintlnbold("<dev string:xbb>");
    openaltbunker(instance);
    return;
  }

  if(instance.inuse) {
    player iprintlnbold("<dev string:x103>");

    return;
  }

  instance.inuse = 1;

  if(instance.isdooropened) {
    player iprintlnbold("<dev string:x123>");

    return;
  }

  player bunkeralt_playerinteractwithkeypadloop(bunkeraltindex, instance);

  if(isDefined(player)) {
    player br_keypad_util::playersetkeypadstateindex(0);
  }

  instance.inuse = undefined;
}

function bunkeralt_playerinteractwithkeypadloop(bunkeraltindex, instance) {
  level endon(#"game_ended");
  self endon(#"hash_c51a20a2d3b213f0");
  thread bunkeralt_damagedeathdisconnectwatch();
  thread bunkeralt_playeridlewatch();
  br_keypad_util::playersetkeypadstateindex(1);
  br_keypad_util::playersetkeypadcodelengthindex(8);

  while(isDefined(self) && br_keypad_util::getkeypadstatefromomnvar() != 0) {
    self waittill(#"luinotifyserver", message, value);

    if(isDefined(message)) {
      if(message == "submit_br_keypad") {
        if(getdvarint(@ "scr_br_bunker_alt_refresh_idle_timer_on_try", 0)) {
          thread bunkeralt_playeridlewatch();
        }

        if(verifybunkercode(bunkeraltindex, value) && getdvarint(hashcat(@ "hash_7b8e27e53a0ff743", bunkeraltindex), 1)) {
          br_keypad_util::playersetkeypadstateindex(2);
          self dlog_recordplayerevent("dlog_event_br_bunker_data", ["index", instance.var_fbe4d96290aeee96, "isaltbunker", 1, "success", 1]);
          teammatecount = teams::getsquadmates(self.team, self.sessionsquadid, 0).size;
          points::function_40522c040a4e7b1(self.team, #"hash_ef0a9df4bd29ef75");
          utility::callsharedfunc(#"br_bunkers", #"hash_7df9a859177613d0", instance.var_fbe4d96290aeee96);
          level thread waittoopenaltbunker(instance);
          break;
        } else {
          if(soundexists("br_keypad_deny")) {
            playsoundatpos(self.origin, "br_keypad_deny");
          }

          self dlog_recordplayerevent("dlog_event_br_bunker_data", ["index", instance.var_fbe4d96290aeee96, "isaltbunker", 1, "success", 0]);
          br_keypad_util::playersetkeypadstateindex(3);
          msg = utility::waittill_any_timeout(2, "luinotifyserver");

          if(isDefined(self)) {
            br_keypad_util::playersetkeypadstateindex(1);
          }
        }

        continue;
      }

      if(message == "exit_br_keypad") {
        break;
      }
    }
  }
}

function bunkeralt_damagedeathdisconnectwatch() {
  self endon(#"hash_c51a20a2d3b213f0");
  level endon(#"game_ended");
  utility::waittill_any("death", "disconnect", "damage");
  self notify(#"hash_c51a20a2d3b213f0");
}

function bunkeralt_playeridlewatch() {
  self endon(#"hash_c51a20a2d3b213f0");
  self notify(#"bunkeralt_playeridlewatch");
  self endon(#"bunkeralt_playeridlewatch");
  wait getdvarint(@ "hash_a7f55bd602c77336", 30);
  self notify(#"hash_c51a20a2d3b213f0");
}

function waittoopenaltbunker(var_6660b1bfa0ac05d6) {
  level endon(#"game_ended");
  var_6660b1bfa0ac05d6.isdooropened = 1;
  wait getdvarint(@ "hash_487f91ad6699c497", 2);
  level openaltbunker(var_6660b1bfa0ac05d6);
}

function openaltbunker(var_6660b1bfa0ac05d6) {
  if(isbunkeraltenabled()) {
    if(isDefined(var_6660b1bfa0ac05d6.door.targetname)) {
      level thread br_bunker_utility::openbunkerdoor(var_6660b1bfa0ac05d6.door, 0, "bunker_loot_shared", "door_open");
      var_6660b1bfa0ac05d6 setscriptablepartstate("maphint_keypad_bunker_alt", "off");
      return;
    }

    if(isDefined(var_6660b1bfa0ac05d6.door.script_noteworthy)) {
      var_6660b1bfa0ac05d6.door scriptabledooropen("away", var_6660b1bfa0ac05d6.origin);

      if(isDefined(var_6660b1bfa0ac05d6.door2)) {
        var_6660b1bfa0ac05d6.door2 scriptabledooropen("away", var_6660b1bfa0ac05d6.origin);
      }

      var_6660b1bfa0ac05d6 setscriptablepartstate("maphint_keypad_bunker_alt", "off");
      return;
    }

    assertmsg("<dev string:x147>");
  }
}