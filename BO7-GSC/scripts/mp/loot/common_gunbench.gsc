/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_gunbench.gsc
***********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_inventory.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\loot\common_kiosk.gsc;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace common_gunbench;

function private autoexec __init__system__() {
  system::register(#"common_gunbench", #"common_item", &init_gunbench, undefined);
}

function init_gunbench() {
  if(!function_2ab0b4dca8482b09()) {
    return;
  }

  scriptable::scriptable_addusedcallbackbypart("br_workbench", &use_gunbench);
  thread function_71044e7f34def746();
}

function function_2ab0b4dca8482b09() {
  if(!common_kiosk::function_5274212108b240d3()) {
    return false;
  }

  if(!level.gametypebundle.var_80d6dda82f37d2a4) {
    return false;
  }

  if(!getdvarint(@ "hash_3aff3e8d6e0b45da", 1)) {
    return false;
  }

  return true;
}

function private function_71044e7f34def746() {
  level endon(#"game_ended");

  while(!utility::issharedfuncdefined(#"game", #"registeronluieventcallback")) {
    wait 1;
  }

  namespace_9d8e359c3b1041e5::registeronluieventcallbacksharedfunc(&function_6e6bf8de17926033);
}

function use_gunbench(instance, part, state, player, bautouse, usestring) {
  if(!common_item::function_f107d23d5275a951(instance.type, "gunbench")) {
    return;
  }

  if(!isDefined(player)) {
    player = self;
  }

  if(!player item_weapon::function_de6f68adce59a780()) {
    return;
  }

  if(player.var_7d8f815745a82164) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      player[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"mp/deny_use_carry");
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
      newstate = "open";
      instance setscriptablepartstate("br_workbench", newstate);
      instance thread common_kiosk::kioskfixupproneplayers();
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

  player thread common_kiosk::_watchtoautoclosemenu(kiosk);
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

function upgradeweapon(player, value) {
  newattachmentindex = function_12c3dc6db53b4659(value);
  attachmentcost = 0;
  newattachment = undefined;
  assert(newattachmentindex == 15 || newattachmentindex < weapon::function_45ab75ece154ca8f());

  if(newattachmentindex != 15 && newattachmentindex < weapon::function_45ab75ece154ca8f()) {
    newattachment = player getplayerdata(level.loadoutsgroup, "upgradeWeapon", "attachmentSetup", newattachmentindex, "attachment");
    attachmentcost = function_db72b9c539c26616(player);
  }

  upgradeweapon = player common_inventory::function_25c18fb30f61d5dd(level.loadoutsgroup, "upgradeWeapon");
  assert(isDefined(upgradeweapon));

  if(function_fb661bb159046f9c(player, upgradeweapon)) {
    return;
  }

  var_e55499fe73434369 = currency::function_624fc9fb23bd8e0b();

  if(!player currency::attempt_purchase(var_e55499fe73434369, attachmentcost, undefined, undefined, #"gunbench")) {
    return;
  }

  weaponindex = function_75e43f1d7d1c0696(value);
  var_51bce6fcf5d22557 = undefined;

  if(weaponindex == 2) {
    if(namespace_8847b452ba111ea8::isenabled()) {} else {
      common_inventory::function_1923cd40e1b4efc8(upgradeweapon);
    }
  } else {
    slotname = item_weapon::function_72e6bdd2cc8a6199(weaponindex);
    var_51bce6fcf5d22557 = player item_weapon::function_e7484276ad85f220(slotname);
    ammoinclip = player getweaponammoclip(var_51bce6fcf5d22557);
    var_d5c556bc8f734ddf = player getweaponammostock(var_51bce6fcf5d22557);
    inventory_utility::_takeweapon(var_51bce6fcf5d22557);
    player namespace_8847b452ba111ea8::function_1e5fd659146e4d80(weaponindex);
    player item_weapon::function_35910aac16378fec(upgradeweapon, ammoinclip, var_d5c556bc8f734ddf);
  }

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

    player.pers["telemetry"].var_7c1ae2ca5233c19a = 1;
    player.pers["telemetry"].weaponslotindex = weaponindex;

    if(isDefined(newattachment)) {
      function_932466384b9e20e6(player, newattachment, attachmentcost);
    }
  }

  itemtype = function_1cb7184bc422d538(upgradeweapon, newattachment);
  var_3a3fb91e35ecdb7 = upgradeweapon issilenced();
  var_b26b6655da6d9b96 = 0;

  if(isDefined(var_51bce6fcf5d22557)) {
    var_b26b6655da6d9b96 = var_51bce6fcf5d22557 issilenced();

    if(newattachmentindex == 15) {
      function_bfb7481f4d86b53b(player, var_51bce6fcf5d22557, upgradeweapon);
    }
  }

  if(game_utility::getgametype() == "dmz") {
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
}

function function_db72b9c539c26616(player) {
  baseprice = currency::function_765b897e3a774cd5();

  if(!namespace_8847b452ba111ea8::isenabled()) {
    return baseprice;
  }

  var_c7a9c2d73e230d7d = player namespace_8847b452ba111ea8::function_e8c80d2fa9b2512e();
  return int(max(0, baseprice - baseprice * var_c7a9c2d73e230d7d));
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
  maxprimaryattachments = weapon::function_45ab75ece154ca8f();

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

  if(player common_inventory::function_d33e11a8dda3cb20()) {
    var_4ca7d90975eacf7f = player common_inventory::function_7bf60ff8870e96b4();

    if(issameweapon(var_4ca7d90975eacf7f, newweapon)) {
      return true;
    }
  }

  return false;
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