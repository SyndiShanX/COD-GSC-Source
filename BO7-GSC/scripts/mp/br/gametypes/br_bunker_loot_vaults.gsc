/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_bunker_loot_vaults.gsc
*************************************************************/

#using script_22bf2244ec619ed7;
#using scripts\mp\br\gametypes\br_bunker_alt.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\br\gametypes\br_bunker_utility.gsc;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace br_bunker_loot_vaults;

function init() {
  level.lootbunkersactive = getdvarint(@ "hash_48fd1e2273274091", 1) && getdvarint(@ "hash_d62a4ba7be0b4e33", 1);
  level.maxaccesscardspawns_red = getdvarint(@ "hash_bba96189687d4ae7", 5);
  level.accesscardsspawned_red = 0;
  scriptable::scriptable_addusedcallbackbypart("maphint_keypad_bunker_loot_vault", &keypadscriptableused);
  var_cd0b0131a144b9cd = [undefined, 0, 1, 3, 4, 5, 6, 9, 10, 11];
  var_cd0b0131a144b9cd[19] = 2;
  var_cd0b0131a144b9cd[20] = 7;
  var_cd0b0131a144b9cd[21] = 8;
  var_5dce51dd2b3cb00 = [1, 2, 3, 7, 8, 10];
  level.var_aab6ca8e50b31e47 = [2, 7, 8];
  var_cb9522469a8aaf87 = [];
  level.bunker_loot_vaults = spawnStruct();
  level.bunker_loot_vaults.doors = [];
  level.bunker_loot_vaults.hints = [];

  foreach(questid, var_fbe4d96290aeee96 in var_cd0b0131a144b9cd) {
    var_fbe4d96290aeee96 = var_cd0b0131a144b9cd[questid];
    var_5ca997607409a6c8 = hashcat(@ "hash_2ac45dbf3d037071", var_fbe4d96290aeee96, "_enabled");

    if(getdvarint(var_5ca997607409a6c8, 1)) {
      var_cb9522469a8aaf87[var_cb9522469a8aaf87.size] = var_fbe4d96290aeee96;
    }
  }

  for(i = 0; i <= 10; i++) {
    var_132b6c221fdfb884 = "bunker_door_" + i;
    var_ba0098459e26fdcd = "bunker_staged_reward_vault_" + i;
    var_db6e8324dc0605a2 = getaltbunkerindexforname(var_132b6c221fdfb884);

    if(var_db6e8324dc0605a2 >= 0) {
      continue;
    }

    doors = getEntArray(var_132b6c221fdfb884, #targetname);
    var_877c153e02c34a97 = getentitylessscriptablearray(var_132b6c221fdfb884, #targetname);
    level.bunker_loot_vaults.doors[i] = var_877c153e02c34a97[0] ?? doors[0];

    if(!isDefined(level.bunker_loot_vaults.doors[i])) {
      continue;
    }

    var_9da443fcdd2d2fab = arraycontains(var_cb9522469a8aaf87, i) && level.lootbunkersactive;

    if(var_9da443fcdd2d2fab) {
      level thread br_bunker_utility::function_570a0e83663d22a4(var_ba0098459e26fdcd);
    }

    level thread br_bunker_utility::initbunkerdoor(level.bunker_loot_vaults.doors[i], var_9da443fcdd2d2fab);
    thread initlootvaultkeypad(var_9da443fcdd2d2fab, i, arraycontains(var_5dce51dd2b3cb00, i));
  }
}

function initlootvaultkeypad(var_9da443fcdd2d2fab, bunkerindex, var_48a553c335f3ec89, isaltbunker) {
  if(getdvarint(@ "hash_79e6e6571d8c012", 1) == 0) {
    return;
  }

  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  if(isaltbunker) {
    door = level.br_bunker_alt.bunkervaults.doors[bunkerindex];
  } else {
    door = level.bunker_loot_vaults.doors[bunkerindex];
  }

  forward = anglesToForward(door.angles);
  left = anglestoleft(door.angles);
  hintorigin = undefined;
  var_3814c6fb1b904e48 = arraycontains(level.var_aab6ca8e50b31e47, bunkerindex) ? "wz_consumable_access_card_bunker_blue" : "wz_consumable_access_card_bunker_red";

  if(var_48a553c335f3ec89) {
    hintorigin = door.origin + (0, 0, 45) + forward * 50 + left * 97;
  } else {
    hintorigin = door.origin + (0, 0, 45) + forward * 37 + left * 80;
  }

  if(isaltbunker) {
    level.br_bunker_alt.bunkervaults.hints[bunkerindex] = spawnscriptable("maphint_keypad_bunker_alt", hintorigin);
    level.br_bunker_alt.bunkervaults.hints[bunkerindex].isopenable = var_9da443fcdd2d2fab;
    level.br_bunker_alt.bunkervaults.hints[bunkerindex].door = door;
    level.br_bunker_alt.bunkervaults.hints[bunkerindex].var_fbe4d96290aeee96 = bunkerindex;
    var_246752647dbe3335 = level.br_bunker_alt.bunkervaults.hints[bunkerindex];
  } else {
    level.bunker_loot_vaults.hints[bunkerindex] = spawnscriptable("maphint_keypad_bunker_loot_vault", hintorigin);
    level.bunker_loot_vaults.hints[bunkerindex].isopenable = var_9da443fcdd2d2fab;
    level.bunker_loot_vaults.hints[bunkerindex].door = door;
    level.bunker_loot_vaults.hints[bunkerindex].var_fbe4d96290aeee96 = bunkerindex;
    level.bunker_loot_vaults.hints[bunkerindex].consumable = var_3814c6fb1b904e48;
    var_246752647dbe3335 = level.bunker_loot_vaults.hints[bunkerindex];
  }

  if(!var_9da443fcdd2d2fab) {
    level thread function_f34318d4f8e8bf52(var_246752647dbe3335, isaltbunker);
  }
}

function keypadscriptableused(instance, part, state, player, bautouse, usestring) {
  level thread _keypadscriptableused(instance, part, state, player, bautouse);
}

function _keypadscriptableused(instance, part, state, player, bautouse) {
  assert(part == "<dev string:x24>");
  isaltbunker = br_bunker_alt::isaltbunkerscriptable(instance);
  assert(!isaltbunker);

  if(instance.backwallkeypad) {
    if(soundexists("br_keypad_deny")) {
      playsoundatpos(player.origin, "br_keypad_deny");
    }

    instance setscriptablepartstate("maphint_keypad_bunker_loot_vault", "off");
    wait 3;
    instance setscriptablepartstate("maphint_keypad_bunker_loot_vault", "on");
    return;
  }

  if(getdvarint(@ "hash_8c6e1c43e3d41dd3", 0) == 1 || instance.isopenable && player namespace_97c12caa4d416ca0::function_98c2ae3c964a1fbb(instance.consumable)) {
    level thread br_bunker_utility::openbunkerdoor(instance.door, 1, "bunker_loot_shared", "door_open");
    instance setscriptablepartstate("maphint_keypad_bunker_loot_vault", "off");
    player namespace_97c12caa4d416ca0::function_96204007f35d9ae5(instance.consumable);
    points::function_40522c040a4e7b1(player.team, #"hash_ef0a9df4bd29ef75");
    player utility::callsharedfunc(#"br_bunkers", #"hash_7df9a859177613d0", instance.var_fbe4d96290aeee96);
    player dlog_recordplayerevent("dlog_event_br_bunker_data", ["index", instance.var_fbe4d96290aeee96, "isaltbunker", isaltbunker, "success", 1]);
    return;
  }

  if(soundexists("br_keypad_deny")) {
    playsoundatpos(player.origin, "br_keypad_deny");
  }

  var_f1f4b01f48f45576 = % "hash_2635390a30032733";

  switch (instance.consumable) {
    case #"hash_df902f78f4035f75":
      var_f1f4b01f48f45576 = % "hash_128628d5bb7f2c14";
      break;
    case #"hash_d3e6e201f51aea24":
      var_f1f4b01f48f45576 = % "hash_75ef656ace1b9f9b";
      break;
  }

  player[[level.showerrormessagefunc]](var_f1f4b01f48f45576);
  player dlog_recordplayerevent("dlog_event_br_bunker_data", ["index", instance.var_fbe4d96290aeee96, "isaltbunker", isaltbunker, "success", 0]);
  instance setscriptablepartstate("maphint_keypad_bunker_loot_vault", "off");
  wait 3;
  instance setscriptablepartstate("maphint_keypad_bunker_loot_vault", "on");
}

function function_f34318d4f8e8bf52(instance, isaltbunker) {
  var_82e91080310d28b0 = isaltbunker ? "maphint_keypad_bunker_alt" : "maphint_keypad_bunker_loot_vault";
  waitframe();
  instance setscriptablepartstate(var_82e91080310d28b0, "inaccessible");
}