/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67cc94c07ab18d3a.gsc
**********************************************/

#using script_2d9d24f7c63ac143;
#using script_b7a9ce0a2282b79;
#using scripts\common\scriptable;
#using scripts\common\telemetry_utils;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\gametypes\br_armory_kiosk;
#using scripts\mp\gametypes\br_pickups;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\lui_game_event_aggregator;

#namespace namespace_c2f173ed7c726348;

function init() {
  if(function_f931980fcbcda20b()) {
    scriptable::scriptable_addusedcallbackbypart("br_workbench", &function_9a75457be7963117);
    lui_game_event_aggregator::registeronluieventcallback(&function_6e6bf8de17926033);

    level thread br_armory_kiosk::function_93c45949deab67bb();
  }
}

function function_9a75457be7963117(instance, part, state, player = self, bautouse, usestring) {
  if(!namespace_b89e5a196c93a093::function_a073e760594105c6(player)) {
    return;
  }

  if(player.var_7d8f815745a82164) {
    if(isDefined(level.br_pickups) && isDefined(level.br_pickups.var_9d247aba85e39454)) {
      player hud_message::showerrormessage(level.br_pickups.var_9d247aba85e39454);
    }

    return;
  }

  if(player.iscarryingartifact) {
    return;
  }

  validstate = state == "visible";

  if(player.insertingarmorplate) {
    player notify(#"try_armor_cancel", "armory_kiosk_used");
  }

  if(!isDefined(state)) {
    thread function_7ffde035748a4e21(player, instance);
    return;
  }

  if(validstate) {
    if(isDefined(instance)) {
      if(br_public::isweaponupgrade(instance.type)) {
        newstate = "open";
        instance setscriptablepartstate("br_workbench", newstate);
      }

      instance thread br_armory_kiosk::kioskfixupproneplayers();
    }

    function_ed458d4a2e91963e(player);
    thread function_7ffde035748a4e21(player, instance);
    return;
  }

  if(state == "open") {
    function_ed458d4a2e91963e(player);
    thread function_7ffde035748a4e21(player, instance);
  }
}

function private function_7ffde035748a4e21(player, kiosk) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  player endon(#"death");

  if(isDefined(level.var_87a21a3e41dc2e5d)) {
    [[level.var_87a21a3e41dc2e5d]](kiosk, player);
  }

  player setclientomnvar("ui_buystation_purchase_response", 0);
  player setclientomnvar("ui_buystation_open", 8);
  player.var_b42a76bce637a933 = 1;

  if(isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"].var_e1567de387d39e8c = 1;
    player.pers["telemetry"].var_18df78447d1fcd1c = telemetry_utils::function_7f67db3f792cdc72(gettime());
  }

  player thread br_armory_kiosk::watchtoautoclosemenu(kiosk);
  player calloutmarkerping::function_d34345aa1f30ebba();
}

function function_e1b1ad019639afb4(player) {
  player setclientomnvar("ui_buystation_purchase_response", 0);
  player setclientomnvar("ui_buystation_open", 1);
  player.var_b42a76bce637a933 = undefined;
  player notify(#"hash_af164706b76a3248");
  function_41934faf05f784a8(player);

  if(isDefined(player.pers["telemetry"].var_e1567de387d39e8c)) {
    player.pers["telemetry"].var_e1567de387d39e8c = 0;
  }
}

function function_6e6bf8de17926033(channel, value) {
  player = self;

  if(!player.var_b42a76bce637a933) {
    return;
  }

  if(channel == "br_cancel_upgrade_purchase") {
    function_e1b1ad019639afb4(player);

    if(isDefined(player.pers["telemetry"])) {
      if(isDefined(player.pers["telemetry"].var_18df78447d1fcd1c)) {
        player.pers["telemetry"].var_a78b82c414703285 = telemetry_utils::function_7f67db3f792cdc72(gettime());
        player.pers["telemetry"].workbenchtimespent = player.pers["telemetry"].var_a78b82c414703285 - player.pers["telemetry"].var_18df78447d1fcd1c;
      }
    }

    return;
  }

  if(channel == "upgrade_weapon") {
    upgradeweapon(player, value);
  }
}

function function_f931980fcbcda20b() {
  if(!isDefined(level.var_788aaf625af419f)) {
    level.var_788aaf625af419f = getdvarint(@ "hash_3aff3e8d6e0b45da", 0);
  }

  return level.var_788aaf625af419f;
}

function function_db72b9c539c26616(player) {
  if(!isDefined(level.var_3146730d4d5e50d6)) {
    level.var_3146730d4d5e50d6 = getdvarint(@ "hash_a1d5dc7bd9d01032", 300);
  }

  var_c7a9c2d73e230d7d = namespace_947907a9df1b18c7::function_e8c80d2fa9b2512e(player);
  return int(max(0, level.var_3146730d4d5e50d6 - level.var_3146730d4d5e50d6 * var_c7a9c2d73e230d7d));
}

function private function_75e43f1d7d1c0696(value) {
  return value & 3;
}

function private function_12c3dc6db53b4659(value) {
  return (value & 60) >> 2;
}

function function_ec92e4bc68960cee(player, var_fbd13e01aac60ff0) {
  oldattachments = [];
  var_3bf6ce5b0607ff16 = [];
  maxprimaryattachments = weapon::getmaxprimaryattachments(player class::function_facf39de1a82731a());

  for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
    oldattachments[attachmentindex] = player getplayerdata(level.var_6f9b00680ed002d8, "insuredWeapons", "weaponSetups", var_fbd13e01aac60ff0, "attachmentSetup", attachmentindex, "attachment");
    var_3bf6ce5b0607ff16[attachmentindex] = player getplayerdata(level.var_6f9b00680ed002d8, "insuredWeapons", "weaponSetups", var_fbd13e01aac60ff0, "attachmentSetup", attachmentindex, "variantID");
  }

  for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
    upgradeattachment = player getplayerdata(level.loadoutsgroup, "upgradeWeapon", "attachmentSetup", attachmentindex, "attachment");
    upgradeattachmentid = player getplayerdata(level.loadoutsgroup, "upgradeWeapon", "attachmentSetup", attachmentindex, "variantID");
    player setplayerdata(level.var_6f9b00680ed002d8, "insuredWeapons", "weaponSetups", var_fbd13e01aac60ff0, "attachmentSetup", attachmentindex, "attachment", upgradeattachment);
    player setplayerdata(level.var_6f9b00680ed002d8, "insuredWeapons", "weaponSetups", var_fbd13e01aac60ff0, "attachmentSetup", attachmentindex, "variantID", upgradeattachmentid);
  }
}

function function_1cb7184bc422d538(weaponobj, attachment) {
  if(!isDefined(attachment)) {
    return;
  }

  rootname = weapon::getweaponrootname(weaponobj);
  weaponasset = weapon::weaponassetnamemap(rootname);

  if(isthermalattachment(weaponasset, attachment)) {
    return "thermal_attachment";
  }
}

function function_fb661bb159046f9c(player, newweapon) {
  foreach(weap in player.primaryweapons) {
    if(issameweapon(weap, newweapon)) {
      return true;
    }
  }

  if(namespace_b89e5a196c93a093::function_787d2ebb0cc2e86f(player)) {
    var_4ca7d90975eacf7f = namespace_b89e5a196c93a093::function_3b4976a12ea5037b(player);

    if(issameweapon(var_4ca7d90975eacf7f, newweapon)) {
      return true;
    }
  }

  return false;
}

function upgradeweapon(player, value) {
  if(isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"].var_7c1ae2ca5233c19a = 1;
  }

  newattachmentindex = function_12c3dc6db53b4659(value);
  attachmentcost = 0;
  newattachment = undefined;

  if(newattachmentindex != 15 && newattachmentindex <= 4) {
    attachmentcost = function_db72b9c539c26616(player);
    newattachment = player getplayerdata(level.loadoutsgroup, "upgradeWeapon", "attachmentSetup", newattachmentindex, "attachment");
    function_932466384b9e20e6(player, newattachment, attachmentcost);
  }

  assert(player.plundercount >= attachmentcost);
  assert(newattachmentindex == 15 || newattachmentindex <= 4);

  if(player.plundercount < attachmentcost || newattachmentindex != 15 && newattachmentindex > 4) {
    return;
  }

  if(attachmentcost > 0) {
    player br_plunder::playerplunderkioskpurchase(attachmentcost);
  }

  weaponindex = function_75e43f1d7d1c0696(value);
  upgradeweapon = namespace_b89e5a196c93a093::function_4a9e65f11966819f(player, level.loadoutsgroup, "upgradeWeapon");

  if(function_fb661bb159046f9c(player, upgradeweapon)) {
    return;
  }

  var_747d95d8c40a796 = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(player, weaponindex);
  oldweaponinstance = namespace_947907a9df1b18c7::function_843e185e3cd37eb1(player, weaponindex);
  pastteam = player item_weapon::function_af299135a62729b8(undefined, weaponindex);
  itemtype = function_1cb7184bc422d538(upgradeweapon, newattachment);
  var_3a3fb91e35ecdb7 = upgradeweapon issilenced();
  var_b26b6655da6d9b96 = 0;

  if(isDefined(player.pers["telemetry"])) {
    if(isDefined(upgradeweapon)) {
      primaryvariantid = getweaponvariantindex(upgradeweapon);
      weaponrootname = weapon::getweaponrootname(upgradeweapon);

      if(isDefined(weaponrootname)) {
        player.pers["telemetry"].var_ff7e14a4beb77097 = weaponrootname;

        if(isDefined(primaryvariantid)) {
          player.pers["telemetry"].var_ff7e14a4beb77097 = player.pers["telemetry"].var_ff7e14a4beb77097 + "|" + primaryvariantid;
        }
      }
    }
  }

  if(weaponindex == 2) {
    namespace_b89e5a196c93a093::function_4494ac60be615891(player, upgradeweapon, 1, var_747d95d8c40a796);
  } else {
    var_51bce6fcf5d22557 = br_pickups::function_5ef22d170cdde55e(player, weaponindex);
    inventory_utility::_takeweapon(var_51bce6fcf5d22557);
    namespace_947907a9df1b18c7::function_1e5fd659146e4d80(player, weaponindex);
    br_pickups::equipweapon(upgradeweapon, weaponclipsize(upgradeweapon), weaponindex, undefined, undefined, undefined, var_747d95d8c40a796, undefined, undefined, undefined, weaponclipsize(upgradeweapon));
    var_b26b6655da6d9b96 = var_51bce6fcf5d22557 issilenced();

    if(newattachmentindex == 15) {
      function_bfb7481f4d86b53b(player, var_51bce6fcf5d22557, upgradeweapon);
    }
  }

  newweaponinstance = namespace_947907a9df1b18c7::function_843e185e3cd37eb1(player, weaponindex);
  namespace_947907a9df1b18c7::function_cbd51514c40a0b0f(player, weaponindex, oldweaponinstance, newweaponinstance);
  player item_weapon::function_59db11f47705f704(undefined, pastteam, weaponindex);
  var_fbd13e01aac60ff0 = namespace_947907a9df1b18c7::function_55fad71e8e81e9f0(player, weaponindex);

  if(isDefined(player.pers["telemetry"])) {
    player.pers["telemetry"].weaponslotindex = weaponindex;
  }

  if(isDefined(var_fbd13e01aac60ff0)) {
    function_ec92e4bc68960cee(player, int(var_fbd13e01aac60ff0) - 1);

    if(isDefined(player.pers["telemetry"])) {
      player.pers["telemetry"].var_71ebc0289ad8d33f = 1;
    }
  }

  if(attachmentcost > 0) {
    if(var_3a3fb91e35ecdb7 && !var_b26b6655da6d9b96) {
      itemtype = "silencer_attached";
    }

    lootid = weapon::getattachmentlootid(weapon::getweaponrootname(upgradeweapon), newattachment);
    challenges::function_c102157423d9e481("attachment", itemtype, lootid, 1, attachmentcost);
    return;
  }

  challenges::function_771f5a9bd9cb2f06(itemtype, undefined, undefined, 1, 0);
}

function function_bfb7481f4d86b53b(player, var_51bce6fcf5d22557, upgradeweapon) {
  removedattachment = undefined;

  foreach(attachment in var_51bce6fcf5d22557.attachments) {
    if(!arraycontains(upgradeweapon.attachments, attachment)) {
      removedattachment = attachment;
    }
  }

  if(isDefined(removedattachment)) {
    if(isDefined(player.pers["telemetry"]) && isDefined(removedattachment)) {
      if(isDefined(player.pers["telemetry"].workbenchattachmentsremoved)) {
        player.pers["telemetry"].workbenchattachmentsremoved = player.pers["telemetry"].workbenchattachmentsremoved + "," + removedattachment;
        return;
      }

      player.pers["telemetry"].workbenchattachmentsremoved = removedattachment;
    }
  }
}

function function_ed458d4a2e91963e(player) {
  if(isDefined(player.pers["telemetry"].workbenchopencount)) {
    player.pers["telemetry"].workbenchopencount = player.pers["telemetry"].workbenchopencount + 1;
    return;
  }

  player.pers["telemetry"].workbenchopencount = 1;
}

function function_932466384b9e20e6(player, attachment, attachmentcost) {
  if(isDefined(player.pers["telemetry"])) {
    if(isDefined(player.pers["telemetry"].workbenchcashspent) && isDefined(attachmentcost)) {
      player.pers["telemetry"].workbenchcashspent = player.pers["telemetry"].workbenchcashspent + attachmentcost;
    } else {
      player.pers["telemetry"].workbenchcashspent = attachmentcost;
    }

    if(isDefined(player.pers["telemetry"].var_78d18ea309ab2b10) && isDefined(attachment)) {
      player.pers["telemetry"].var_78d18ea309ab2b10 = player.pers["telemetry"].var_78d18ea309ab2b10 + "," + attachment;
      return;
    }

    player.pers["telemetry"].var_78d18ea309ab2b10 = attachment;
  }
}

function function_41934faf05f784a8(player) {
  workbenchopencount = 0;

  if(isDefined(player.pers["telemetry"].workbenchopencount)) {
    workbenchopencount = player.pers["telemetry"].workbenchopencount;
  }

  cashspent = 0;

  if(isDefined(player.pers["telemetry"].workbenchcashspent)) {
    cashspent = int(player.pers["telemetry"].workbenchcashspent);
  }

  var_59c22e870aa17bfa = 0;

  if(isDefined(player.pers["telemetry"].var_7c1ae2ca5233c19a)) {
    var_59c22e870aa17bfa = player.pers["telemetry"].var_7c1ae2ca5233c19a;
  }

  var_91f506de78f8791f = 0;

  if(isDefined(player.pers["telemetry"].var_71ebc0289ad8d33f)) {
    var_91f506de78f8791f = player.pers["telemetry"].var_71ebc0289ad8d33f;
  }

  weaponindex = 0;

  if(isDefined(player.pers["telemetry"].weaponslotindex)) {
    weaponindex = player.pers["telemetry"].weaponslotindex;
  }

  weaponref = "";

  if(isDefined(player.pers["telemetry"].var_ff7e14a4beb77097)) {
    weaponref = player.pers["telemetry"].var_ff7e14a4beb77097;
  }

  attachmentspurchased = "";

  if(isDefined(player.pers["telemetry"].var_78d18ea309ab2b10)) {
    attachmentspurchased = player.pers["telemetry"].var_78d18ea309ab2b10;
  }

  attachmentsremoved = "";

  if(isDefined(player.pers["telemetry"].workbenchattachmentsremoved)) {
    attachmentsremoved = player.pers["telemetry"].workbenchattachmentsremoved;
  }

  forcedclosed = 0;

  if(player.pers["telemetry"].var_765f9934ae1cca3e) {
    forcedclosed = 1;
  }

  timespent = 0;

  if(isDefined(player.pers["telemetry"].workbenchtimespent)) {
    timespent = player.pers["telemetry"].workbenchtimespent;
  }

  xpos = 0;

  if(isDefined(player.origin[0])) {
    xpos = player.origin[0];
  }

  ypos = 0;

  if(isDefined(player.origin[1])) {
    ypos = player.origin[1];
  }

  zpos = 0;

  if(isDefined(player.origin[2])) {
    zpos = player.origin[2];
  }

  pitch = 0;

  if(isDefined(player.angles[0])) {
    pitch = player.angles[0];
  }

  yaw = 0;

  if(isDefined(player.angles[1])) {
    yaw = player.angles[1];
  }

  roll = 0;

  if(isDefined(player.angles[2])) {
    roll = player.angles[2];
  }

  player dlog_recordplayerevent("dlog_event_dmz_workbench", ["player_position_x", xpos, "player_position_y", ypos, "player_position_z", zpos, "player_rotation_pitch", pitch, "player_rotation_yaw", yaw, "player_rotation_roll", roll, "workbench_open_count", workbenchopencount, "workbench_was_weapon_edited", var_59c22e870aa17bfa, "workbench_weapon_edited_ref", weaponref, "workbench_weapon_slot_edited", weaponindex, "workbench_was_weapon_insured", var_91f506de78f8791f, "workbench_attachments_removed", attachmentsremoved, "workbench_attachments_added", attachmentspurchased, "workbench_cash_spent", cashspent, "workbench_time_spent", timespent, "workbench_session_ended_by_combat", forcedclosed]);

  if(isDefined(player.pers["telemetry"].workbenchcashspent)) {
    player.pers["telemetry"].workbenchcashspent = 0;
  }

  if(isDefined(player.pers["telemetry"].var_78d18ea309ab2b10)) {
    player.pers["telemetry"].var_78d18ea309ab2b10 = "";
  }

  attachmentsremoved = "";

  if(isDefined(player.pers["telemetry"].workbenchattachmentsremoved)) {
    player.pers["telemetry"].workbenchattachmentsremoved = "";
  }
}