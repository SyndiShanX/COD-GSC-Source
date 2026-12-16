/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69ea0c12304c130.gsc
*********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_dmz_inventory.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_dmz.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_63a08d721a3267bc;
#using scripts\common\ae_utility;
#using scripts\common\gasmask;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\hud_util;
#using scripts\mp\operator;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_947907a9df1b18c7;

function init() {
  utility::registersharedfunc(#"instanceinventory", #"hash_8e25c13f14895b24", &getupgradecount);
  utility::registersharedfunc(#"instanceinventory", #"hash_4d5a3eae568d5bf5", &function_a06f3442460db38d);
  utility::registersharedfunc(#"instanceinventory", #"hash_9214d77bcb790468", &getnumstartupgradeplates);
  utility::registersharedfunc(#"instanceinventory", #"isenabled", &function_926a8f8643d34690);
  utility::registersharedfunc(#"instanceinventory", #"inventoryisvalid", &inventoryisvalid);
  utility::registersharedfunc(#"instanceinventory", #"hash_4cd131c09ba7529a", &function_81d251869e7458a5);
  utility::registersharedfunc(#"instanceinventory", #"hash_10edfd81317fb1b4", &function_b20335f6717f79ab);
}

function initteamdatafields() {
  foreach(team in level.teamnamelist) {
    level.teamdata[team]["extractedStashItems"] = [];
  }
}

function function_cf3a7f7cf63fd736(player, lootid) {
  extractedstashitems = teams::getteamdata(player.team, "extractedStashItems");
  extractedstashitems[lootid] = 1;
  teams::setteamdata(player.team, "extractedStashItems", extractedstashitems);
}

function function_926a8f8643d34690() {
  if(!isDefined(level.var_95c23bd90319c634)) {
    level.var_95c23bd90319c634 = getdvarint(@ "hash_a31e837c3d3a9c9", 0);
  }

  return level.var_95c23bd90319c634;
}

function function_e19d6e094a0f9a89() {
  if(!isDefined(level.var_10aa664933a3ead0)) {
    level.var_10aa664933a3ead0 = getdvarint(@ "hash_3a0b46b826670c2b", 0);
  }

  return level.var_10aa664933a3ead0;
}

function function_75674668346b4a49() {
  if(!isDefined(level.var_6c42738614c97ab5)) {
    level.var_6c42738614c97ab5 = getdvarint(@ "hash_effdf75f46ecb806", 1);
  }

  return level.var_6c42738614c97ab5;
}

function inventoryisValid(player) {
  return player function_bcc29d70f0e86b37();
}

function function_b20335f6717f79ab(player, struct, class, var_4d5575c6f9ec8a5b) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  classindex = class::getclassindex(class);
  self.class_num = classindex;
  struct.loadoutarchetype = class::cac_getcharacterarchetype();
  primaryweaponstruct = getloadoutweaponstruct(self, 0);
  struct.loadoutprimary = primaryweaponstruct.weaponref;
  maxprimaryattachments = weapon::getmaxprimaryattachments(class::function_facf39de1a82731a());

  for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
    struct.loadoutprimaryattachments[attachmentindex] = primaryweaponstruct.attachmentrefs[attachmentindex];
    struct.loadoutprimaryattachmentids[attachmentindex] = primaryweaponstruct.attachmentids[attachmentindex];
    tuningvalues = primaryweaponstruct.var_b3ca7b468de89ea3[attachmentindex];

    if(isDefined(tuningvalues)) {
      struct.var_57a15af46a205668[struct.loadoutprimaryattachments[attachmentindex]] = tuningvalues;
    }
  }

  struct.loadoutprimarycamo = primaryweaponstruct.weaponcamo;
  struct.loadoutprimaryreticle = primaryweaponstruct.weaponreticle;
  struct.loadoutprimarylootitemid = primaryweaponstruct.lootitemid;
  struct.loadoutprimaryvariantid = primaryweaponstruct.weaponvariant;
  struct.loadoutprimarycosmeticattachment = primaryweaponstruct.weaponcosmetic;

  for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
    struct.loadoutprimarystickers[var_f8f0e2ce91694637] = primaryweaponstruct.weaponstickers[var_f8f0e2ce91694637];
  }

  secondaryweaponstruct = getloadoutweaponstruct(self, 1);
  struct.loadoutsecondary = secondaryweaponstruct.weaponref;
  maxsecondaryattachments = weapon::getmaxsecondaryattachments(class::function_facf39de1a82731a());

  for(attachmentindex = 0; attachmentindex < maxsecondaryattachments; attachmentindex++) {
    struct.loadoutsecondaryattachments[attachmentindex] = secondaryweaponstruct.attachmentrefs[attachmentindex];
    struct.loadoutsecondaryattachmentids[attachmentindex] = secondaryweaponstruct.attachmentids[attachmentindex];
    tuningvalues = undefined;

    if(isDefined(tuningvalues)) {
      struct.var_f2b8977772330320[struct.loadoutsecondaryattachments[attachmentindex]] = tuningvalues;
    }
  }

  struct.loadoutsecondarycamo = secondaryweaponstruct.weaponcamo;
  struct.loadoutsecondaryreticle = secondaryweaponstruct.weaponreticle;
  struct.loadoutsecondarylootitemid = secondaryweaponstruct.lootitemid;
  struct.loadoutsecondaryvariantid = secondaryweaponstruct.weaponvariant;
  struct.loadoutsecondarycosmeticattachment = secondaryweaponstruct.weaponcosmetic;

  for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
    struct.loadoutsecondarystickers[var_f8f0e2ce91694637] = secondaryweaponstruct.weaponstickers[var_f8f0e2ce91694637];
  }

  function_81d251869e7458a5(self, struct);
}

function function_81d251869e7458a5(player, struct) {
  if(!function_926a8f8643d34690() || !inventoryisValid(player)) {
    return;
  }

  lootid = player function_41f811caf4053d98(1, 2).lootid;
  loottype = loot::function_52cf8374c44a4ff5(lootid);

  if(loottype == "weapon") {
    loottype = "equipment";
  }

  if(loottype == "equipment") {
    struct.loadoutequipmentprimary = loot::function_f54ecb89dfab8e8c(lootid);
    struct.var_a1191d5606e653f0 = function_4d465a88a4c974d3(lootid);

    if(struct.var_a1191d5606e653f0 > 0) {
      struct.loadoutequipmentprimary = equipment_mp::function_e7be0aab8fa729de(struct.loadoutequipmentprimary);
    }
  }

  lootid = player function_41f811caf4053d98(1, 3).lootid;
  loottype = loot::function_52cf8374c44a4ff5(lootid);

  if(loottype == "weapon") {
    loottype = "equipment";
  }

  if(loottype == "equipment") {
    struct.loadoutequipmentsecondary = loot::function_f54ecb89dfab8e8c(lootid);
    struct.var_9481e959139fe88 = function_4d465a88a4c974d3(lootid);

    if(struct.var_9481e959139fe88 > 0) {
      struct.loadoutequipmentsecondary = equipment_mp::function_e7be0aab8fa729de(struct.loadoutequipmentsecondary);
    }
  }

  lootid = player function_41f811caf4053d98(1, 4).lootid;
  loottype = loot::function_52cf8374c44a4ff5(lootid);

  if(loottype == "super") {
    struct.loadoutfieldupgrade1 = loot::function_f54ecb89dfab8e8c(lootid);
  }

  operatorskin = function_8685c66344a4bff0(player);
  struct.loadoutstreaksfilled = 1;
  lootid = player function_41f811caf4053d98(65535, 0).lootid;
  loottype = loot::function_52cf8374c44a4ff5(lootid);

  if(loottype == "killstreak") {
    struct.loadoutkillstreak1 = loot::function_f54ecb89dfab8e8c(lootid);
    return;
  }

  if(isDefined(operatorskin)) {
    defaultkillstreak = operator::function_233474e80ffd30(operatorskin);

    if(isDefined(defaultkillstreak)) {
      assert(loot::function_52cf8374c44a4ff5(defaultkillstreak) == "<dev string:x24>");
      struct.loadoutkillstreak1 = loot::function_f54ecb89dfab8e8c(defaultkillstreak);
      function_26cf1ad6f45e326d(player, defaultkillstreak);
    }
  }
}

function function_4da778f38e8b3044(player, location, sublocation) {
  struct = spawnStruct();
  instance = player function_41f811caf4053d98(location, sublocation);

  if(level.var_d7a6922678396d33 && (!isDefined(instance) || instance.lootid == 0)) {
    struct.lootitemid = 0;
    struct.weaponref = level.defaultfist;
    struct.weaponvariant = 0;
  } else {
    loottype = loot::function_52cf8374c44a4ff5(instance.lootid);

    if(loottype == "weapon") {
      struct.lootitemid = instance.lootid;
    } else {
      struct.lootitemid = 0;
    }

    struct.weaponref = loot::function_f54ecb89dfab8e8c(struct.lootitemid);
    struct.weaponvariant = function_4d465a88a4c974d3(struct.lootitemid);
  }

  struct.attachmentrefs = [];
  struct.attachmentids = [];
  struct.var_b3ca7b468de89ea3 = [];
  struct.weaponcamo = "none";
  struct.weaponreticle = "none";
  struct.weaponcosmetic = "none";
  struct.weaponstickers = [];

  if(struct.lootitemid == 0) {
    return struct;
  }

  rootname = weapon::getweaponrootname(struct.weaponref);
  weaponassetname = weapon::weaponassetnamemap(rootname);
  childids = instance.var_a834790f492b07f8;

  for(attachmentoffset = 0; attachmentoffset <= 4; attachmentoffset++) {
    attachref = "none";
    attachlootid = 0;
    attachmentindex = 0 + attachmentoffset;
    struct.attachmentids[attachmentoffset] = 0;

    if(isDefined(childids[attachmentindex])) {
      attachlootid = childids[attachmentindex];
      loottype = loot::function_52cf8374c44a4ff5(attachlootid);

      if(isDefined(attachlootid) && attachlootid != 0 && loottype == "attachment") {
        attachref = loot::function_5fea6a6dee392b8(attachlootid, weaponassetname);
        struct.attachmentids[attachmentoffset] = weapons::function_5a8beea9d65ebe8f(weaponassetname, attachref, childids[attachmentindex]);
      }
    }

    struct.attachmentrefs[attachmentoffset] = attachref;
  }

  if(isDefined(instance.var_c11bbd62e8f23645)) {
    for(i = 2; i <= 6; i++) {
      value = function_9513862f69ec0498(i, instance, 1);

      if(isDefined(value) && int(value) != 0) {
        value = int(value);
        valuex = value & 255;
        valuey = value >> 8;
        struct.var_b3ca7b468de89ea3[i - 2] = [function_4bd7309db3ebaf5c(valuex), function_4bd7309db3ebaf5c(valuey)];
      }
    }
  }

  loottype = loot::function_52cf8374c44a4ff5(childids[5]);

  if(isDefined(childids[5]) && loottype == "camo") {
    weaponcamo = loot::function_f54ecb89dfab8e8c(childids[5]);
    bundledata = getscriptbundlefieldvalues(weaponcamo, [#"ref"]);
    struct.weaponcamo = bundledata.ref;
  }

  loottype = loot::function_52cf8374c44a4ff5(childids[6]);

  if(isDefined(childids) && isDefined(childids[6] && isDefined(loottype) && loottype == "reticle")) {
    struct.weaponreticle = loot::function_f54ecb89dfab8e8c(childids[6]);
  }

  loottype = loot::function_52cf8374c44a4ff5(childids[7]);

  if(isDefined(childids[7]) && isDefined(loottype) && (loottype == "gun_screen" || loottype == "weapon_charm")) {
    struct.weaponcosmetic = loot::function_f54ecb89dfab8e8c(childids[7]);
  }

  for(var_26a224ae46d29cbe = 0; var_26a224ae46d29cbe <= 4; var_26a224ae46d29cbe++) {
    stickerref = "sticker_none";
    var_f8f0e2ce91694637 = var_26a224ae46d29cbe + 8;
    loottype = loot::function_52cf8374c44a4ff5(childids[var_f8f0e2ce91694637]);

    if(isDefined(childids[var_f8f0e2ce91694637]) && loottype == "sticker") {
      lootid = childids[var_f8f0e2ce91694637];

      if(isDefined(lootid) && lootid != 0) {
        stickerref = loot::function_f54ecb89dfab8e8c(lootid);
      }
    }

    struct.weaponstickers[var_26a224ae46d29cbe] = stickerref;
  }

  return struct;
}

function getloadoutweaponstruct(player, weaponslot) {
  sublocation = function_bbf8e7e9f82d2b2(weaponslot);
  return function_4da778f38e8b3044(player, 1, sublocation);
}

function private function_b86acd5b5496f84d(player, location, sublocation) {
  instance = player function_41f811caf4053d98(location, sublocation);

  if(instance.instanceid != "0") {
    player function_1fe0234f56138fe1(instance.instanceid);
  }
}

function function_bbf8e7e9f82d2b2(weaponslot) {
  return weaponslot == 0 ? 0 : 1;
}

function function_843e185e3cd37eb1(player, slot) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(slot == 2) {
    return player function_41f811caf4053d98(2, 0);
  }

  instanceslot = function_bbf8e7e9f82d2b2(slot);
  return player function_41f811caf4053d98(1, instanceslot);
}

function function_9e6e0e24612d44e0(player, weaponobj, var_fbbec105d2e96d39, metadata) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(var_fbbec105d2e96d39) {
    function_b86acd5b5496f84d(player, 2, 0);
  }

  function_5b445333c898cc36(player, 11, 2, 0, weaponobj);
  function_1623eb4516fd9e08(player, 2, 0);

  if(isDefined(metadata)) {
    instance = player function_41f811caf4053d98(2, 0);
    var_1224d5ced03b60ae = function_81744e4202152fa2(metadata[0]);
    var_c11bbd62e8f23645 = function_81744e4202152fa2(metadata[1]);
    function_7ccc2499aab17e71(player, instance, var_1224d5ced03b60ae, var_c11bbd62e8f23645);

    function_9b3a7e3c2fa96341(player function_41f811caf4053d98(2, 0));
  }
}

function function_81744e4202152fa2(metadata) {
  var_6d622441899def04 = [];

  if(isDefined(metadata)) {
    foreach(data in metadata) {
      currentsize = var_6d622441899def04.size;
      var_6d622441899def04[currentsize] = [];
      var_6d622441899def04[currentsize][0] = data.key;
      var_6d622441899def04[currentsize][1] = int(data.value);
    }
  }

  return var_6d622441899def04;
}

function function_a13ba32f33d59647(keys, values, instance, var_c11bbd62e8f23645) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(!(isDefined(keys) && isDefined(values) && isDefined(instance))) {
    return;
  }

  if(!isarray(keys)) {
    keys = [keys];
  }

  if(!isarray(values)) {
    values = [values];
  }

  if(keys.size != values.size) {
    assertmsg("<dev string:x2f>");
  }

  var_92b95b284f1a3092 = [];
  var_747d95d8c40a796 = instance.metadata;

  if(var_c11bbd62e8f23645) {
    var_747d95d8c40a796 = instance.var_c11bbd62e8f23645;
  }

  var_6a8192f6dc846d84 = 0;

  if(var_c11bbd62e8f23645) {
    var_6a8192f6dc846d84 = 0;
  }

  foreach(index, key in keys) {
    unusedslot = undefined;

    foreach(dataindex, data in var_747d95d8c40a796) {
      if(data.key == key) {
        currentsize = var_92b95b284f1a3092.size;
        var_92b95b284f1a3092[currentsize] = [];
        var_92b95b284f1a3092[currentsize][0] = key;
        var_92b95b284f1a3092[currentsize][1] = values[index];
        unusedslot = undefined;
        break;
      }

      if(data.key == var_6a8192f6dc846d84) {
        unusedslot = dataindex;
      }
    }

    if(isDefined(unusedslot)) {
      var_747d95d8c40a796[unusedslot].key = key;
      var_747d95d8c40a796[unusedslot].value = values[index];
      currentsize = var_92b95b284f1a3092.size;
      var_92b95b284f1a3092[currentsize] = [];
      var_92b95b284f1a3092[currentsize][0] = key;
      var_92b95b284f1a3092[currentsize][1] = values[index];
    }
  }

  return var_92b95b284f1a3092;
}

function function_1623eb4516fd9e08(player, location, sublocation, var_4f355cc7efa14d56) {
  weaponstruct = function_4da778f38e8b3044(player, location, sublocation);
  rootname = weapon::getweaponrootname(weaponstruct.weaponref);
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "weapon", rootname);
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "variantID", weaponstruct.weaponvariant);
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "lootItemID", weaponstruct.lootitemid);
  playerdataindex = 0;

  if(isDefined(weaponstruct.attachmentrefs)) {
    for(attachmentindex = 0; attachmentindex < weaponstruct.attachmentrefs.size; attachmentindex++) {
      player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "attachment", weaponstruct.attachmentrefs[attachmentindex]);
      player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "variantID", weaponstruct.attachmentids[attachmentindex]);

      if(isDefined(weaponstruct.var_b3ca7b468de89ea3[attachmentindex])) {
        player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "customTune", 0, function_cc48710279fdc53e(weaponstruct.var_b3ca7b468de89ea3[attachmentindex][0]));
        player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "customTune", 1, function_cc48710279fdc53e(weaponstruct.var_b3ca7b468de89ea3[attachmentindex][1]));
      }

      playerdataindex++;
    }
  }

  if(isDefined(weaponstruct.weaponcamo)) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "camo", weaponstruct.weaponcamo);
  }

  if(isDefined(weaponstruct.weaponreticle)) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "reticle", weaponstruct.weaponreticle);
  }

  if(isDefined(weaponstruct.weaponcosmetic)) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "cosmeticAttachment", weaponstruct.weaponcosmetic);
  }

  if(isDefined(weaponstruct.weaponstickers)) {
    for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < weaponstruct.weaponstickers.size; var_f8f0e2ce91694637++) {
      if(isDefined(weaponstruct.weaponstickers[var_f8f0e2ce91694637])) {
        player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "sticker", var_f8f0e2ce91694637, weaponstruct.weaponstickers[var_f8f0e2ce91694637]);
      }
    }
  }

  namespace_b89e5a196c93a093::function_3b53d6fa7c7ed259(player);

  if(!var_4f355cc7efa14d56) {
    namespace_b89e5a196c93a093::function_ba03dc5a721b978b(player);
  }
}

function function_ce6e11615519b246(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  var_1827e45669a6c403 = player function_41f811caf4053d98(2, 0);
  player function_1fe0234f56138fe1(var_1827e45669a6c403.instanceid);
}

function function_72c9ea7f1f09c391(player, weaponobj, weaponslot, var_fbbec105d2e96d39, metadata) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  sublocation = function_bbf8e7e9f82d2b2(weaponslot);

  if(var_fbbec105d2e96d39) {
    function_b86acd5b5496f84d(player, 1, sublocation);
  }

  function_5b445333c898cc36(player, 11, 1, sublocation, weaponobj);

  if(isDefined(metadata)) {
    instance = player function_41f811caf4053d98(1, sublocation);
    var_1224d5ced03b60ae = function_81744e4202152fa2(metadata[0]);
    var_c11bbd62e8f23645 = function_81744e4202152fa2(metadata[1]);
    function_7ccc2499aab17e71(player, instance, var_1224d5ced03b60ae, var_c11bbd62e8f23645);

    function_9b3a7e3c2fa96341(player function_41f811caf4053d98(1, sublocation));
  }
}

function function_5b445333c898cc36(player, kind, location, sublocation, weaponobj) {
  rootname = weapon::getweaponrootname(weaponobj);
  lootid = weapon::getweaponlootid(weaponobj);
  attachmentindex = 0;
  subcomponents = [];

  for(var_ae71f5b7a842cc31 = 0; var_ae71f5b7a842cc31 <= 12; var_ae71f5b7a842cc31++) {
    subcomponents[var_ae71f5b7a842cc31] = 0;
  }

  if(isDefined(weaponobj.attachments)) {
    foreach(attachment in weaponobj.attachments) {
      if(utility::issharedfuncdefined(#"weapons", #"attachmentisselectable")) {
        if([[utility::getsharedfunc(#"weapons", #"attachmentisselectable")]](weaponobj, attachment)) {
          if(isDefined(weaponobj.attachmentvarindices) && isDefined(weaponobj.attachmentvarindices[attachment])) {
            attachmentlootid = weapons::function_1136b3843dc9e18d(weaponobj.basename, attachment, weaponobj.attachmentvarindices[attachment]);

            if(!isDefined(attachmentlootid)) {
              attachmentlootid = weapon::getattachmentlootid(rootname, attachment);
            }

            subcomponents[attachmentindex] = attachmentlootid;
          } else {
            subcomponents[attachmentindex] = weapon::getattachmentlootid(rootname, attachment);
          }

          attachmentindex += 1;
        }
      }
    }
  }

  if(isDefined(weaponobj.camo)) {
    subcomponents[5] = loot::getlootidfromref(weaponobj.camo);
  }

  if(isDefined(weaponobj.reticle)) {
    subcomponents[6] = loot::getlootidfromref(weaponobj.radical);
  }

  if(isDefined(weaponobj.stickerslot0) && weaponobj.stickerslot0 != "sticker_none") {
    subcomponents[8] = loot::getlootidfromref(weaponobj.stickerslot0);
  }

  if(isDefined(weaponobj.stickerslot1) && weaponobj.stickerslot1 != "sticker_none") {
    subcomponents[9] = loot::getlootidfromref(weaponobj.stickerslot1);
  }

  if(isDefined(weaponobj.stickerslot2) && weaponobj.stickerslot2 != "sticker_none") {
    subcomponents[10] = loot::getlootidfromref(weaponobj.stickerslot2);
  }

  if(isDefined(weaponobj.stickerslot3) && weaponobj.stickerslot3 != "sticker_none") {
    subcomponents[11] = loot::getlootidfromref(weaponobj.stickerslot3);
  }

  if(isDefined(weaponobj.var_73762c7cb8b2063) && weaponobj.var_73762c7cb8b2063 != "sticker_none") {
    subcomponents[12] = loot::getlootidfromref(weaponobj.var_73762c7cb8b2063);
  }

  player function_c178641b0ba5bf6f(lootid, kind, location, sublocation, subcomponents);
}

function function_43d0b80ae3044ee5(player, index, loadoutlocation, loadoutslot) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  backpackindex = 1 + index;
  assert(backpackindex < 12, "<dev string:x75>" + index);
  backpackinstance = player function_41f811caf4053d98(2, backpackindex);
  loadoutinstance = player function_41f811caf4053d98(loadoutlocation, loadoutslot);
  swapinstances(player, backpackinstance, loadoutinstance, 2, loadoutlocation, backpackindex, loadoutslot);
}

function function_98d8598f81420818(player, index, loadoutslot) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  backpackindex = 1 + index;
  assert(backpackindex <= 12, "<dev string:x75>" + index);
  backpackinstance = player function_41f811caf4053d98(2, backpackindex);
  player function_dfc68fe01598eb1a(backpackinstance.instanceid, 1, loadoutslot);
}

function function_36435954ba667ab8(player, index, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  backpackindex = 1 + index;
  assert(backpackindex < 12, "<dev string:x75>" + index);
  kind = 13;
  lootscriptable = loot::getscriptablefromlootid(lootid);

  if(br_pickups::iskey(lootscriptable) || br_pickups::function_659a09a211112eaa(lootscriptable)) {
    kind = 15;
  }

  player function_c178641b0ba5bf6f(lootid, kind, 2, backpackindex, []);
}

function function_b1116f6c1b474c9c(player, slot, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  instanceslot = function_5755958875a31ff8(slot);

  if(!isDefined(instanceslot)) {
    return;
  }

  if(lootid == 0) {
    return;
  }

  player function_c178641b0ba5bf6f(lootid, 13, 1, instanceslot, []);
}

function function_26cf1ad6f45e326d(player, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  player function_c178641b0ba5bf6f(lootid, 13, 65535, 0, []);
}

function function_b3ac69700bb1c081(player, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  player function_c178641b0ba5bf6f(lootid, 13, 65535, 1, []);
}

function function_db51f2f309aa5754(player, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  player function_c178641b0ba5bf6f(lootid, 13, 65535, 3, []);
}

function function_41df234a9777485a(player, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  player function_c178641b0ba5bf6f(lootid, 13, 65535, 4, []);
}

function function_f3867fdc89c40513(player, lootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  player function_c178641b0ba5bf6f(lootid, 13, 65535, 2, []);
}

function function_8685c66344a4bff0(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  operatorinstance = player function_41f811caf4053d98(65535, 6);

  if(isDefined(operatorinstance) && operatorinstance.instanceid != "0") {
    if(isDefined(operatorinstance.var_a834790f492b07f8[0])) {
      skinref = loot::function_f54ecb89dfab8e8c(operatorinstance.var_a834790f492b07f8[0]);

      if(isDefined(skinref)) {
        return operator::function_c203df33ce95f84c(skinref);
      }
    }
  }
}

function function_2c2d8215279b82ec(player, streak, perklootid) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  streakinstance = player function_41f811caf4053d98(65535, 5);
  subcomponents = [];
  numperks = 0;

  if(isDefined(streakinstance) && streakinstance.instanceid != "0") {
    if(isDefined(streakinstance.var_a834790f492b07f8)) {
      subcomponents = streakinstance.var_a834790f492b07f8;

      for(perkindex = 0; perkindex <= 9; perkindex++) {
        if(subcomponents[perkindex] != 0) {
          numperks++;
        }
      }
    }
  }

  if(isDefined(perklootid)) {
    assert(numperks <= 9);
    newperkindex = int(min(numperks, 9));
    subcomponents[newperkindex] = perklootid;
  }

  function_aea1e0f4c9f696f4(player);
  player function_c178641b0ba5bf6f(loot::getlootidfromref("dmz_exfil_streak"), 15, 65535, 5, subcomponents);
  streakinstance = player function_41f811caf4053d98(65535, 5);
  var_6eabc1c697a96269 = function_a13ba32f33d59647([2], [streak], streakinstance);
  function_7ccc2499aab17e71(player, streakinstance, var_6eabc1c697a96269);
}

function function_4ada68d31f55a039(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 1, 12);
}

function function_83bd703a16ccb4e1(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 1, 13);
}

function function_f0568f5eb07d293e(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 1, 14);
}

function function_2d30854f8d502e12(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 1, 15);
}

function function_47debdb2dc37fa17(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 1, 16);
}

function function_7ef1298fd0cf6a2(player) {
  function_4ada68d31f55a039(player);
  function_83bd703a16ccb4e1(player);
  function_f0568f5eb07d293e(player);
  function_2d30854f8d502e12(player);
  function_47debdb2dc37fa17(player);
}

function function_aea1e0f4c9f696f4(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 65535, 5);
}

function function_d697313dc15ad4e1(player) {
  if(!function_926a8f8643d34690()) {
    return [0, []];
  }

  streakinstance = player function_41f811caf4053d98(65535, 5);

  if(isDefined(streakinstance) && streakinstance.instanceid != "0") {
    if(isDefined(streakinstance.var_a834790f492b07f8) && isDefined(streakinstance.metadata)) {
      streak = function_9513862f69ec0498(2, streakinstance);

      if(!isDefined(streak)) {
        streak = 0;
      }

      return [int(streak), streakinstance.var_a834790f492b07f8];
    }
  }

  return [0, []];
}

function function_f927d5c3e2b0bdf0(player, index) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  index += 1;
  assert(index >= 1 && index <= 12, "<dev string:xa9>" + index);
  function_b86acd5b5496f84d(player, 2, index);
}

function function_1e5fd659146e4d80(player, slot, var_e108f07ba8fae9fd) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(var_e108f07ba8fae9fd && !function_5b82134531831158(player, slot)) {
    return;
  }

  if(slot == 2) {
    function_b86acd5b5496f84d(player, 2, 0);
    return;
  }

  instanceslot = function_bbf8e7e9f82d2b2(slot);
  function_b86acd5b5496f84d(player, 1, instanceslot);
}

function function_ba66e7c85bc79054(player, slot) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  instanceslot = function_5755958875a31ff8(slot);

  if(!isDefined(instanceslot)) {
    return;
  }

  function_b86acd5b5496f84d(player, 1, instanceslot);
}

function function_7575906b0512f675(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 65535, 0);
}

function function_bf3288672a33d4a2(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 65535, 4);
}

function function_29eb2f072ac8b7ac(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 65535, 3);
}

function function_3885ada2ac161b19(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 65535, 1);
}

function function_1ab1d8636982f8eb(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_b86acd5b5496f84d(player, 65535, 2);
}

function private swapinstances(player, instance1, instance2, location1, location2, var_5ee1b59c14923d9e, var_5ee1b49c14923b6b) {
  player function_dfc68fe01598eb1a(instance1.instanceid, 2, 13);
  player function_dfc68fe01598eb1a(instance2.instanceid, location1, var_5ee1b59c14923d9e);
  player function_dfc68fe01598eb1a(instance1.instanceid, location2, var_5ee1b49c14923b6b);
}

function function_b67271a75d20395f(player, var_1fa81a0e31f08222, location, sublocation, var_3a5eefa6c4a5557c) {
  weaponinstance = player function_41f811caf4053d98(location, sublocation);

  if(weaponinstance.instanceid != "0" && weaponinstance.lootid != 0 && weaponinstance.kind != 11) {
    var_fbd13e01aac60ff0 = function_9513862f69ec0498(15, weaponinstance, 1);

    if(function_2b7aebec4979c868(player, weaponinstance) > getsystemtime()) {
      player function_1fe0234f56138fe1(weaponinstance.instanceid);
    } else if(var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0]) {
      player function_1fe0234f56138fe1(weaponinstance.instanceid);
    } else {
      var_3a5eefa6c4a5557c[var_fbd13e01aac60ff0] = 1;
      var_6eabc1c697a96269 = function_a13ba32f33d59647([1], [var_1fa81a0e31f08222], weaponinstance);

      if(isDefined(var_6eabc1c697a96269)) {
        function_7ccc2499aab17e71(player, weaponinstance, var_6eabc1c697a96269);
      }

      weaponinstance = player function_41f811caf4053d98(location, sublocation);

      function_9b3a7e3c2fa96341(weaponinstance);

      player.var_6e667199e1eb456[player.var_6e667199e1eb456.size] = weaponinstance;
      return var_3a5eefa6c4a5557c;
    }
  }

  return var_3a5eefa6c4a5557c;
}

function function_5de91f11cdddbbc4(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(isDefined(player.var_6e667199e1eb456)) {
    return;
  }

  player.var_6e667199e1eb456 = [];
  var_1fa81a0e31f08222 = function_73b33c06af05a74a(player);
  var_3a5eefa6c4a5557c = [];
  var_3a5eefa6c4a5557c = function_b67271a75d20395f(player, var_1fa81a0e31f08222, 2, 0, var_3a5eefa6c4a5557c);
  var_3a5eefa6c4a5557c = function_b67271a75d20395f(player, var_1fa81a0e31f08222, 1, 0, var_3a5eefa6c4a5557c);
  var_3a5eefa6c4a5557c = function_b67271a75d20395f(player, var_1fa81a0e31f08222, 1, 1, var_3a5eefa6c4a5557c);
}

function function_db289c3d41d799a8(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  player.initialequipment = [];
  lethalinstance = player function_41f811caf4053d98(1, 2);

  if(lethalinstance.instanceid != "0" && lethalinstance.lootid != 0) {
    player.initialequipment[2] = lethalinstance.lootid;
  }

  tacticalinstance = player function_41f811caf4053d98(1, 3);

  if(tacticalinstance.instanceid != "0" && tacticalinstance.lootid != 0) {
    player.initialequipment[3] = tacticalinstance.lootid;
  }

  var_4233efaa7bdec091 = player function_41f811caf4053d98(1, 4);

  if(var_4233efaa7bdec091.instanceid != "0" && var_4233efaa7bdec091.lootid != 0) {
    player.initialequipment[4] = var_4233efaa7bdec091.lootid;
  }
}

function function_2c3478576a392389(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  println(player.name + "<dev string:xe0>");
  function_1623eb4516fd9e08(player, 2, 0);

  for(backpackindex = 0; backpackindex < 11; backpackindex++) {
    lootinstance = player function_41f811caf4053d98(2, 1 + backpackindex);
    lootid = lootinstance.lootid;
    quantity = function_9513862f69ec0498(3, lootinstance, 0);
    quantity = int(quantity ?? 1);
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzBackpack", backpackindex, "lootID", lootid);
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzBackpack", backpackindex, "quantity", quantity);
    player br_dmz_inventory::function_8cd50c5d893b2696(lootid);
  }

  println(player.name + "<dev string:x10c>");

  for(backpackindex = 0; backpackindex < 11; backpackindex++) {
    lootid = player common_inventory::inventory_getlootidatbackpackindex(backpackindex);
    quantity = player namespace_b89e5a196c93a093::getquantityatbackpackindex(backpackindex);
    ref = loot::function_f54ecb89dfab8e8c(lootid);

    println("<dev string:x11b>" + backpackindex + "<dev string:x11d>" + lootid + "<dev string:x124>" + ref + "<dev string:x127>" + lootid);
    println("<dev string:x11b>" + backpackindex + "<dev string:x12b>" + lootid + "<dev string:x124>" + ref + "<dev string:x127>" + quantity);
  }
}

function function_5755958875a31ff8(equipmentslot) {
  switch (equipmentslot) {
    case #"hash_325cb2e66f67d5b9":
      return 2;
    case #"hash_511d3c24fcedcdb1":
      return 3;
    case #"hash_e534fd8ec73eafb4":
      return 4;
    case #"hash_723175e1d432ccef":
    default:
      return;
  }
}

function function_c9159ed09ca117f1(player) {
  var_43aded0ab2780cdc = player function_41f811caf4053d98(1, 5);

  if(function_902ad22eabe0eeeb(player, 28) && isDefined(var_43aded0ab2780cdc) && var_43aded0ab2780cdc.instanceid != "0") {
    return var_43aded0ab2780cdc.quantity;
  }

  return function_e02bce4d8037e728(player);
}

function function_ae63647d5316af78(player) {
  var_43aded0ab2780cdc = player function_41f811caf4053d98(1, 5);

  if(function_902ad22eabe0eeeb(player, 28) && isDefined(var_43aded0ab2780cdc) && var_43aded0ab2780cdc.instanceid != "0") {
    return var_43aded0ab2780cdc.quantity;
  }

  return 0;
}

function function_478ce990fa01c15c(player, quantity) {
  var_43aded0ab2780cdc = player function_41f811caf4053d98(1, 5);

  if(function_902ad22eabe0eeeb(player, 28) && isDefined(var_43aded0ab2780cdc) && var_43aded0ab2780cdc.instanceid != "0") {
    player function_c17a2151cfca6224(var_43aded0ab2780cdc.instanceid, quantity);
  }
}

function function_c9b15d9526c2a885(player) {
  var_74660e749529d73d = 0;

  if(function_902ad22eabe0eeeb(player, 28)) {
    var_74660e749529d73d = 10000;
    var_f634d7f16fcd291e = int(min(getupgradecount(player, 15), 18));

    if(isDefined(var_f634d7f16fcd291e)) {
      var_74660e749529d73d += var_f634d7f16fcd291e * 5000;
    }
  }

  return var_74660e749529d73d;
}

function bankcash(player) {
  if(!function_902ad22eabe0eeeb(player, 28)) {
    return;
  }

  plundercount = 0;

  if(isDefined(player.plundercount) && player.plundercount > 0) {
    plundercount = player.plundercount;
  }

  var_74660e749529d73d = function_c9b15d9526c2a885(player);
  cashbalance = player function_d11510ad4f90a3b4();
  balancespace = var_74660e749529d73d - cashbalance;

  if(balancespace > 0) {
    intobalance = 0;

    if(balancespace >= plundercount) {
      intobalance = plundercount;
    } else {
      intobalance = balancespace;
    }

    player function_e9f2cdc9af3ba749(intobalance);
    plundercount -= intobalance;
  }

  function_478ce990fa01c15c(player, plundercount);
}

function function_38fa0fc4dc8c6178(player) {
  var_74660e749529d73d = function_c9b15d9526c2a885(player);
  cashbalance = player function_d11510ad4f90a3b4();

  if(cashbalance > var_74660e749529d73d) {
    player function_fe0f77569a3d77a8(var_74660e749529d73d);
  }

  var_671fbd34e20d4754 = function_ae63647d5316af78(player);

  if(var_671fbd34e20d4754 > 25000) {
    function_478ce990fa01c15c(player, 25000);
  }
}

function savecash(player) {
  plundercount = 0;

  if(isDefined(player.plundercount) && player.plundercount > 0) {
    plundercount = player.plundercount;
  }

  if(function_902ad22eabe0eeeb(player, 28)) {
    function_478ce990fa01c15c(player, plundercount);
    return;
  }

  player setplayerdata(level.var_6f9b00680ed002d8, "dmzPocketCash", plundercount);
}

function function_e8c1b0854cf1e3e2(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_a11a8bd2cccf057a(player, 1);
  function_5fb19cc857e53cb1(player);
}

function function_bed0e5a9d95456d4(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  ownedstashitems = [];
  player.pers["telemetry"].var_a18bd6cd1fda5b25 = [];
  var_4a6fe0e5b26a561d = namespace_b89e5a196c93a093::function_66b3b70a06d417(player);
  extractedstashitems = teams::getteamdata(player.team, "extractedStashItems");

  for(backpackindex = 0; backpackindex < 11; backpackindex++) {
    lootinstance = player function_41f811caf4053d98(2, 1 + backpackindex);

    if(lootinstance.instanceid != "0") {
      scriptableref = loot::getscriptablefromlootid(lootinstance.lootid);

      if(isDefined(scriptableref)) {
        var_659a09a211112eaa = br_pickups::function_659a09a211112eaa(scriptableref);
        player.pers["telemetry"].var_a18bd6cd1fda5b25[backpackindex] = 0;

        if(!br_pickups::iskey(scriptableref) && !var_659a09a211112eaa && !var_4a6fe0e5b26a561d) {
          player namespace_b89e5a196c93a093::function_39f0833282ad6f6(backpackindex);
          player.pers["telemetry"].var_a18bd6cd1fda5b25[backpackindex] = 1;
          continue;
        }

        if(var_659a09a211112eaa) {
          ownedstashitems[lootinstance.lootid] = 1;
          currentquantity = player namespace_b89e5a196c93a093::getquantityatbackpackindex(backpackindex);
          function_292fa6eedc00d8d0(player, lootinstance, currentquantity);
        }
      }
    }
  }

  if(var_4a6fe0e5b26a561d) {
    function_a11a8bd2cccf057a(player);
  }

  foreach(stashitemid, _ in extractedstashitems) {
    if(!ownedstashitems[stashitemid]) {
      backpackindex = player namespace_b89e5a196c93a093::getavailabledmzbackpackindex();

      if(isDefined(backpackindex)) {
        namespace_b89e5a196c93a093::function_d85bb3c0fe7a50a4(player, backpackindex, stashitemid, 1);
      }
    }
  }

  function_5fb19cc857e53cb1(player);
  function_98bfd9349e0b7c6f(player);
  bankcash(player);
}

function function_292fa6eedc00d8d0(player, lootinstance, quantity) {
  var_6eabc1c697a96269 = function_a13ba32f33d59647([3], [quantity], lootinstance);

  if(isDefined(var_6eabc1c697a96269)) {
    function_7ccc2499aab17e71(player, lootinstance, var_6eabc1c697a96269);
  }
}

function function_a11a8bd2cccf057a(player, var_de167d7c29b87d73, infil) {
  for(backpackindex = 0; backpackindex < 11; backpackindex++) {
    lootinstance = player function_41f811caf4053d98(2, 1 + backpackindex);

    if(lootinstance.instanceid != "0") {
      if(function_a6000dbe75c3408c(lootinstance.lootid, var_de167d7c29b87d73, infil)) {
        function_f927d5c3e2b0bdf0(player, backpackindex);

        if(var_de167d7c29b87d73) {
          method = challenges::function_a23641f33e985edb(0, ae_utility::function_2d1565a236387b2(#"loot_method_bitfield", #"extract"));
          challenges::reportlootitemevent(player, lootinstance.lootid, undefined, method, 1, 0);
        }

        continue;
      }

      if(!infil) {
        if(isDefined(player.var_4a8058894fecbe92) && !player.extracted && player.var_4a8058894fecbe92[backpackindex]["lootID"] == lootinstance.lootid) {
          currentquantity = player.var_4a8058894fecbe92[backpackindex]["quantity"];

          if(!isDefined(currentquantity)) {
            currentquantity = 1;
          }
        }

        function_292fa6eedc00d8d0(player, lootinstance, currentquantity);
      }
    }
  }
}

function function_a6000dbe75c3408c(lootid, var_de167d7c29b87d73, infil) {
  return !var_de167d7c29b87d73 && !(infil && level.var_e0e923b5d7a7d542) && namespace_b89e5a196c93a093::function_9ccb694d6c161351(lootid) || namespace_b89e5a196c93a093::function_9d250a96d122e7a6(lootid) || namespace_b89e5a196c93a093::function_5b4694471e56a8ef(lootid);
}

function function_49d1738f4bc74472(lootid, var_de167d7c29b87d73, infil) {
  scriptablename = loot::getscriptablefromlootid(lootid);
  var_91e817fdbacaef36 = isDefined(scriptablename) && supers_mp::function_91e817fdbacaef36(scriptablename);
  var_fedf4df091ef9a4e = isDefined(scriptablename) && (var_91e817fdbacaef36 || br_pickups::function_51c34ff3b6447bfe(scriptablename));
  return !var_de167d7c29b87d73 && !(infil && level.var_e0e923b5d7a7d542) && namespace_b89e5a196c93a093::function_9ccb694d6c161351(lootid) || var_fedf4df091ef9a4e && !var_de167d7c29b87d73 && !infil || var_91e817fdbacaef36 && var_de167d7c29b87d73;
}

function private function_98bfd9349e0b7c6f(player) {
  if(!level.var_724d02c20b4150fb) {
    return;
  }

  if(!isDefined(player.var_e248fd8806924e22)) {
    return;
  }

  function_1e5fd659146e4d80(player, player.var_e248fd8806924e22);
}

function function_7c3d5606261c1cc0(player) {
  if(!level.var_724d02c20b4150fb) {
    return;
  }

  foreach(weaponslot in [0, 1]) {
    weapon = br_pickups::function_5ef22d170cdde55e(player, weaponslot);

    if(isDefined(weapon) && weaponclass(weapon) == "sniper" && weapon hasattachment("unique_sn_alpha50_stpats")) {
      player.var_e248fd8806924e22 = weaponslot;
      return;
    }
  }

  if(!isDefined(player.var_e248fd8806924e22)) {
    weapon = namespace_b89e5a196c93a093::function_3b4976a12ea5037b(player);

    if(isDefined(weapon) && weaponclass(weapon) == "sniper" && weapon hasattachment("unique_sn_alpha50_stpats")) {
      player.var_e248fd8806924e22 = 2;
    }
  }
}

function private function_ea038b9b69942891(weaponinstance, prefix) {
  itemref = loot::function_f54ecb89dfab8e8c(weaponinstance.lootid);
  prefix = prefix + " ID: " + weaponinstance.lootid + " " + itemref + " ";

  if(isDefined(weaponinstance.var_a834790f492b07f8)) {
    foreach(childindex, childlootid in weaponinstance.var_a834790f492b07f8) {
      if(isDefined(childlootid) && childlootid != 0) {
        prefix = prefix + " Child " + childindex + ": " + childlootid + " ";
      }
    }
  }

  return prefix;
}

function private function_964c50c7ef3e1e41(instance, prefix) {
  itemref = loot::function_f54ecb89dfab8e8c(instance.lootid);
  return prefix + instance.lootid + " " + itemref;
}

function function_e02bce4d8037e728(player) {
  cash = player getplayerdata(level.var_6f9b00680ed002d8, "dmzPocketCash");
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzPocketCash", 0);
  return cash;
}

function function_41b9f29c838850e9(player, onconnect) {
  if(!function_926a8f8643d34690()) {
    return false;
  }

  operatorskin = function_8685c66344a4bff0(player);
  backpackinstance = player function_41f811caf4053d98(65535, 1);
  defaultbackpack = operator::function_bb4618718e086740(operatorskin);
  scriptable = loot::getscriptablefromlootid(backpackinstance.lootid);

  if(backpackinstance.instanceid != "0" && isDefined(scriptable) && br_pickups::function_cfce107ef35a347e(scriptable)) {
    backpacksize = namespace_b89e5a196c93a093::function_52727e682b6bb2d3(loot::getscriptablefromlootid(backpackinstance.lootid));
    namespace_b89e5a196c93a093::function_7fcce769f23a1428(player, backpacksize, undefined, backpackinstance.lootid);
  } else if(isDefined(operatorskin) && isDefined(defaultbackpack)) {
    scriptable = loot::getscriptablefromlootid(defaultbackpack);
    assert(br_pickups::function_cfce107ef35a347e(scriptable));
    function_b3ac69700bb1c081(player, defaultbackpack);
    backpacksize = namespace_b89e5a196c93a093::function_52727e682b6bb2d3(scriptable);
    namespace_b89e5a196c93a093::function_7fcce769f23a1428(player, backpacksize, undefined, defaultbackpack);
  } else {
    namespace_b89e5a196c93a093::function_7fcce769f23a1428(player, 5);
  }

  var_1827e45669a6c403 = player function_41f811caf4053d98(2, 0);
  loottype = loot::function_52cf8374c44a4ff5(var_1827e45669a6c403.lootid);

  if(var_1827e45669a6c403.instanceid != "0" && var_1827e45669a6c403.lootid > 0) {
    currentbackpack = loot::function_f54ecb89dfab8e8c(namespace_b89e5a196c93a093::function_677447af306a9120(player));
    var_6046dbc89191c40c = namespace_b89e5a196c93a093::function_345a6d7c5fc381ea(currentbackpack);

    if(loottype == "weapon" && var_6046dbc89191c40c) {
      function_1623eb4516fd9e08(player, 2, 0, onconnect);
    } else {
      function_ce6e11615519b246(player);
    }
  }

  var_787ffdcf58fccc0 = player function_41f811caf4053d98(65535, 4);

  if(var_787ffdcf58fccc0.instanceid != "0") {
    scriptable = loot::getscriptablefromlootid(var_787ffdcf58fccc0.lootid);

    if(isDefined(scriptable) && br_pickups::isgasmask(scriptable)) {
      player gasmask::init(undefined, scriptable);
    } else {
      function_bf3288672a33d4a2(player);
    }
  } else if(isDefined(operatorskin)) {
    var_a8c7828f121f568c = operator::function_4c23b4a4c457f40b(operatorskin);

    if(isDefined(var_a8c7828f121f568c)) {
      scriptable = loot::getscriptablefromlootid(var_a8c7828f121f568c);
      assert(br_pickups::isgasmask(scriptable));
      function_41df234a9777485a(player, var_a8c7828f121f568c);
      player gasmask::init(undefined, scriptable);
    }
  }

  var_879bf322864f2f6 = player function_41f811caf4053d98(65535, 3);
  scriptable = loot::getscriptablefromlootid(var_879bf322864f2f6.lootid);
  var_4b0acb5ae81aefb8 = undefined;

  if(isDefined(operatorskin)) {
    var_4b0acb5ae81aefb8 = operator::function_5b6aad02fe43f871(operatorskin);
  }

  if(var_879bf322864f2f6.instanceid != "0" && isDefined(scriptable) && br_pickups::isrevivepickup(scriptable)) {
    player br_pickups::function_19f92529593d1af9(1, var_879bf322864f2f6.lootid);
  } else if(isDefined(var_4b0acb5ae81aefb8)) {
    assert(br_pickups::isrevivepickup(loot::getscriptablefromlootid(var_4b0acb5ae81aefb8)));
    function_db51f2f309aa5754(player, var_4b0acb5ae81aefb8);
    player br_pickups::function_19f92529593d1af9(1, var_4b0acb5ae81aefb8);
  }

  var_7ea2bf559d0db7d7 = player function_41f811caf4053d98(65535, 5);
  featureref = loot::function_f54ecb89dfab8e8c(var_7ea2bf559d0db7d7.lootid);

  if(var_7ea2bf559d0db7d7.instanceid != "0" && isDefined(featureref) && featureref == "dmz_exfil_streak") {
    br_gametype_dmz::function_ae81222733a057cc(player);
  } else {
    player br_gametype_dmz::function_ff01c205a999d3ae();
  }

  function_a11a8bd2cccf057a(player, 0, 1);
  function_5de91f11cdddbbc4(player);
  function_db289c3d41d799a8(player);
  return true;
}

function function_de26efb0d098172f(player) {
  if(!function_926a8f8643d34690()) {
    return 0;
  }

  var_879bf322864f2f6 = player function_41f811caf4053d98(65535, 3);
  var_4b0acb5ae81aefb8 = undefined;
  operatorskin = function_8685c66344a4bff0(player);

  if(isDefined(operatorskin)) {
    var_4b0acb5ae81aefb8 = operator::function_5b6aad02fe43f871(operatorskin);
  }

  if(var_879bf322864f2f6.instanceid == "0" && !isDefined(var_4b0acb5ae81aefb8) && isDefined(player.team)) {
    if(function_902ad22eabe0eeeb(player, 30)) {
      teamplayers = teams::getteamdata(player.team, "players");

      if(isDefined(teamplayers) && teamplayers.size == 1) {
        function_db51f2f309aa5754(player, loot::getlootidfromref("brloot_self_revive"));
        player br_pickups::function_19f92529593d1af9(1);
      }
    }
  }
}

function function_3273e9456e3ea26(player, reductiontime) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  function_17cf8db03925278f(player, function_9a3bfdd3aa3af505(player, 0), reductiontime);
  function_17cf8db03925278f(player, function_9a3bfdd3aa3af505(player, 1), reductiontime);
  function_17cf8db03925278f(player, function_9a3bfdd3aa3af505(player, 2), reductiontime);
}

function function_17cf8db03925278f(player, instance, reductiontime) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  currentcooldown = int(instance.var_4a5a5bf2e8b42f6e ?? 0);

  if(currentcooldown <= getsystemtime()) {
    return;
  }

  newcooldown = int(max(currentcooldown - reductiontime, 0));
  player function_86c4417b398dd00(instance.instanceid, newcooldown);
}

function private function_d7c9d1b869d0c19c(player, instance) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  currentcooldown = function_2b7aebec4979c868(player, instance);

  if(currentcooldown > getsystemtime()) {
    return;
  }

  newcooldown = function_8f6940f94f97b5aa();

  if(getdvarint(@ "hash_6dc2f0452c76707d", 1) || getdvarint(@ "hash_257cb72a99900ef2", 1)) {
    newcooldown = function_52ff7827e27cac9e(player, instance);
  }

  newcooldown = getsystemtime() + newcooldown;
  var_7fed4344e9606a07 = function_cb3d350bbce3b87e(player, instance);
  player function_86c4417b398dd00(var_7fed4344e9606a07.instanceid, int(newcooldown));
}

function function_9a3bfdd3aa3af505(player, index) {
  return player function_41f811caf4053d98(5, index);
}

function function_cb3d350bbce3b87e(player, instance) {
  if(!(isDefined(instance) && isDefined(player) && isDefined(instance.var_c11bbd62e8f23645))) {
    return 0;
  }

  foreach(data in instance.var_c11bbd62e8f23645) {
    if(data.key == 15) {
      return player function_41f811caf4053d98(5, int(data.value) - 1);
    }
  }
}

function function_2b7aebec4979c868(player, instance) {
  var_7fed4344e9606a07 = function_cb3d350bbce3b87e(player, instance);
  return var_7fed4344e9606a07.var_4a5a5bf2e8b42f6e ?? 0;
}

function function_52ff7827e27cac9e(player, instance) {
  if(!(isDefined(instance) && isDefined(player) && isDefined(instance.var_c11bbd62e8f23645))) {
    return 0;
  }

  var_fbd13e01aac60ff0 = function_9513862f69ec0498(15, instance, 1);

  if(!isDefined(var_fbd13e01aac60ff0)) {
    return function_8f6940f94f97b5aa();
  }

  potentialcooldown = function_2daebbc84012609d(instance);

  if(potentialcooldown > 0) {
    return potentialcooldown;
  }

  if(!getdvarint(@ "hash_6dc2f0452c76707d", 1)) {
    return function_8f6940f94f97b5aa();
  }

  basecooldown = undefined;

  switch (var_fbd13e01aac60ff0) {
    case #"hash_31100fbc01bd387c":
      basecooldown = getdvarint(@ "hash_618c3ca8c4897d2c", 7200);
      break;
    case #"hash_311012bc01bd3d35":
      basecooldown = getdvarint(@ "hash_618c3fa8c48983c5", 14400);
      break;
    case #"hash_311011bc01bd3ba2":
      basecooldown = getdvarint(@ "hash_618c3ea8c4898192", 21600);
      break;
    default:
      basecooldown = function_8f6940f94f97b5aa();
      break;
  }

  var_169df7d81e5e1135 = function_e7d0a9ebc17e1239(player, var_fbd13e01aac60ff0);
  return max(0, basecooldown - basecooldown * var_169df7d81e5e1135);
}

function function_2daebbc84012609d(instance) {
  if(!isDefined(instance.lootid) || instance.lootid == 0) {
    return 0;
  }

  ref = loot::function_f54ecb89dfab8e8c(instance.lootid);

  if(!isDefined(ref)) {
    return 0;
  }

  rootname = weapon::getweaponrootname(ref);
  variantid = function_4d465a88a4c974d3(instance.lootid);
  cooldown = 0;
  return cooldown;
}

function function_ba4e5cfedfe04b10(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  for(i = 0; i < 3; i++) {
    instance = function_9a3bfdd3aa3af505(player, i);

    if(!isDefined(instance)) {
      continue;
    }

    currentcooldown = int(instance.var_4a5a5bf2e8b42f6e ?? 0);

    if(currentcooldown > getsystemtime()) {
      return 1;
    }
  }
}

function function_99a1c747e9d8f29a(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(!function_ba4e5cfedfe04b10(player)) {
    return;
  }

  mincooldown = undefined;

  for(i = 0; i < 3; i++) {
    instance = function_9a3bfdd3aa3af505(player, i);

    if(!isDefined(instance)) {
      continue;
    }

    currentcooldown = int(instance.var_4a5a5bf2e8b42f6e ?? 0);

    if(currentcooldown > getsystemtime()) {
      if(!isDefined(mincooldown)) {
        mincooldown = currentcooldown;
        continue;
      }

      mincooldown = int(min(mincooldown, currentcooldown));
    }
  }

  return mincooldown;
}

function function_8f6940f94f97b5aa() {
  return getdvarint(@ "hash_40eb514e313dd3ef", 14400);
}

function function_e78a9f9fcb7496cf() {
  return getdvarint(@ "hash_c5ac098e3a15af33", 3000);
}

function getcurrentweaponinstances(player) {
  currentweaponinstances = [];
  var_1827e45669a6c403 = player function_41f811caf4053d98(2, 0);

  if(var_1827e45669a6c403.instanceid != "0" && var_1827e45669a6c403.lootid != 0) {
    currentweaponinstances[currentweaponinstances.size] = var_1827e45669a6c403;
  }

  primaryweaponinstance = player function_41f811caf4053d98(1, 0);

  if(primaryweaponinstance.instanceid != "0" && primaryweaponinstance.lootid != 0) {
    currentweaponinstances[currentweaponinstances.size] = primaryweaponinstance;
  }

  secondaryweaponinstance = player function_41f811caf4053d98(1, 1);

  if(secondaryweaponinstance.instanceid != "0" && secondaryweaponinstance.lootid != 0) {
    currentweaponinstances[currentweaponinstances.size] = secondaryweaponinstance;
  }

  return currentweaponinstances;
}

function function_55fad71e8e81e9f0(player, weaponslot) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  weaponinstance = function_843e185e3cd37eb1(player, weaponslot);

  foreach(instance in player.var_6e667199e1eb456) {
    sameweapon = undefined;

    if(function_113616b084beaf67(instance, weaponinstance)) {
      return function_9513862f69ec0498(15, weaponinstance, 1);
    }
  }
}

function function_5fb19cc857e53cb1(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(!isDefined(player.var_6e667199e1eb456)) {
    return;
  }

  currentweaponinstances = getcurrentweaponinstances(player);

  foreach(instance in player.var_6e667199e1eb456) {
    sameweapon = undefined;

    foreach(currentinstance in currentweaponinstances) {
      if(function_113616b084beaf67(instance, currentinstance)) {
        sameweapon = currentinstance;
        break;
      }
    }

    if(!isDefined(sameweapon)) {
      function_d7c9d1b869d0c19c(player, instance);
      continue;
    }

    if(sameweapon.kind != 14) {
      function_1c2ce7050bd814fd(player, sameweapon);
    }
  }
}

function function_1c2ce7050bd814fd(player, instance) {
  player function_1fe0234f56138fe1(instance.instanceid);
  player function_c178641b0ba5bf6f(instance.lootid, 14, instance.location, instance.sublocation, instance.var_a834790f492b07f8);
  custominstance = player function_41f811caf4053d98(instance.location, instance.sublocation);

  if(isDefined(instance.metadata)) {
    var_6eabc1c697a96269 = function_81744e4202152fa2(instance.metadata);
    player function_c0d5d134ef5e068(custominstance.instanceid, 0, var_6eabc1c697a96269);
  }

  if(isDefined(instance.var_c11bbd62e8f23645)) {
    var_6eabc1c697a96269 = function_81744e4202152fa2(instance.var_c11bbd62e8f23645);
    player function_c0d5d134ef5e068(custominstance.instanceid, 1, var_6eabc1c697a96269);
  }
}

function function_15887a0388913565(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(!isDefined(player.var_6e667199e1eb456)) {
    return;
  }

  foreach(instance in player.var_6e667199e1eb456) {
    function_d7c9d1b869d0c19c(player, instance);
  }
}

function function_7ccc2499aab17e71(player, instance, metadata, var_c11bbd62e8f23645) {
  player function_c0d5d134ef5e068(instance.instanceid, 0, metadata);

  if(isDefined(var_c11bbd62e8f23645)) {
    player function_c0d5d134ef5e068(instance.instanceid, 1, var_c11bbd62e8f23645);
  }
}

function function_7d75082adab2ad30(key, metadata, var_fdb039ad3e8ca8ba) {
  if(isDefined(metadata)) {
    foreach(data in metadata) {
      if(key == data.key) {
        if(var_fdb039ad3e8ca8ba) {
          return [data.value, data.valuelow, data.valuehigh];
        }

        return data.value;
      }
    }
  }
}

function function_9513862f69ec0498(key, instance, var_c11bbd62e8f23645, var_fdb039ad3e8ca8ba) {
  if(!(isDefined(key) && isDefined(instance))) {
    return;
  }

  metadata = instance.metadata;

  if(var_c11bbd62e8f23645) {
    metadata = instance.var_c11bbd62e8f23645;
  }

  return function_7d75082adab2ad30(key, metadata, var_fdb039ad3e8ca8ba);
}

function function_15d4066789db807c(key, value, metadata) {
  foreach(data in metadata) {
    if(key == data.key) {
      data.value = value;
    }
  }

  return metadata;
}

function private function_113616b084beaf67(originalinstance, currentinstance) {
  var_c87b75bffa55c1a9 = function_9513862f69ec0498(1, originalinstance);
  var_f19dedcd90cc0a43 = function_9513862f69ec0498(1, currentinstance);

  if(!(isDefined(var_c87b75bffa55c1a9) && isDefined(var_f19dedcd90cc0a43))) {
    return false;
  }

  if(var_c87b75bffa55c1a9 == var_f19dedcd90cc0a43) {
    var_ba1a0b90fdafb91f = function_9513862f69ec0498(15, originalinstance, 1);
    var_f94ad5ca1fe3ad75 = function_9513862f69ec0498(15, currentinstance, 1);
    return (var_ba1a0b90fdafb91f == var_f94ad5ca1fe3ad75);
  }

  return false;
}

function private function_e0102812e8b32990(player, location, sublocation) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  instance = player function_41f811caf4053d98(location, sublocation);
  return [instance.metadata, instance.var_c11bbd62e8f23645];
}

function private function_4e566b2102dcb480(instance) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  return [instance.metadata, instance.var_c11bbd62e8f23645];
}

function function_6a05cf5689058e1f(player, slot) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  location = 1;
  sublocation = slot;

  if(slot == 2) {
    location = 2;
    sublocation = 0;
  }

  return function_e0102812e8b32990(player, location, sublocation);
}

function function_a06f3442460db38d(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  var_c669166873e45e91 = player function_41f811caf4053d98(65535, 2);
  operatorskin = function_8685c66344a4bff0(player);
  var_5ae22c86235c7b1f = operator::function_4c7f17b5ae87e7be(operatorskin);
  var_fceed365db8ae245 = loot::getscriptablefromlootid(var_c669166873e45e91.lootid);

  if(var_c669166873e45e91.instanceid != "0" && br_public::function_d115f1547e28f0c6(var_fceed365db8ae245)) {
    platelevel = br_pickups::function_402de4642e0ec93c(player, var_fceed365db8ae245, 1);
    return;
  }

  if(isDefined(operatorskin) && isDefined(var_5ae22c86235c7b1f)) {
    scriptable = loot::getscriptablefromlootid(var_c669166873e45e91.lootid);
    assert(br_public::function_d115f1547e28f0c6(scriptable));
    function_f3867fdc89c40513(player, var_5ae22c86235c7b1f);
    platelevel = br_pickups::function_402de4642e0ec93c(player, loot::getscriptablefromlootid(var_5ae22c86235c7b1f), 1);
    return;
  }

  br_pickups::function_f315be762bc7a779(player);
}

function function_e3303c5fbf83d1c3(player, instance, paramoffset, unlockeventparams, var_64feb473633a5d17) {
  lootid = weapons::function_636e43f4bcdc20b5(instance.lootid);

  if(!isDefined(lootid) || lootid == 0) {
    return [unlockeventparams, paramoffset];
  }

  if(!isDefined(var_64feb473633a5d17[lootid])) {
    unlockeventparams[unlockeventparams.size] = paramoffset;
    unlockeventparams[unlockeventparams.size] = lootid;
    var_64feb473633a5d17[lootid] = 1;
    paramoffset += 1;
  }

  variantref = loot::function_f54ecb89dfab8e8c(lootid);
  rootname = weapon::getweaponrootname(variantref);
  assetname = weapon::getweaponassetname(rootname);
  var_6da9218884498e4d = function_d71c82dac3ffb910(assetname);

  foreach(bundle in var_6da9218884498e4d) {
    if(isDefined(bundle)) {
      attachmentlootid = bundle.lootid;
    }

    if(!isDefined(attachmentlootid)) {
      continue;
    }

    if(!isDefined(var_64feb473633a5d17[attachmentlootid])) {
      unlockeventparams[unlockeventparams.size] = paramoffset;
      unlockeventparams[unlockeventparams.size] = attachmentlootid;
      var_64feb473633a5d17[attachmentlootid] = 1;
      paramoffset += 1;
    }
  }

  return [unlockeventparams, paramoffset, var_64feb473633a5d17];
}

function unlockitems(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  aeeventname = #"dmz_give_loot";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  unlockeventparams = [];
  var_64feb473633a5d17 = [];
  unlockeventparams[unlockeventparams.size] = ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version");
  unlockeventparams[unlockeventparams.size] = 1;
  var_b5e0bc8772b58b40 = ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id");
  var_4d0deed528845c35 = var_b5e0bc8772b58b40;
  primaryinstance = player function_41f811caf4053d98(1, 0);
  [unlockeventparams, var_4d0deed528845c35, var_64feb473633a5d17] = function_e3303c5fbf83d1c3(player, primaryinstance, var_4d0deed528845c35, unlockeventparams, var_64feb473633a5d17);
  secondaryinstance = player function_41f811caf4053d98(1, 1);
  [unlockeventparams, var_4d0deed528845c35, var_64feb473633a5d17] = function_e3303c5fbf83d1c3(player, secondaryinstance, var_4d0deed528845c35, unlockeventparams, var_64feb473633a5d17);
  var_1827e45669a6c403 = player function_41f811caf4053d98(2, 0);
  [unlockeventparams, var_4d0deed528845c35, var_64feb473633a5d17] = function_e3303c5fbf83d1c3(player, var_1827e45669a6c403, var_4d0deed528845c35, unlockeventparams, var_64feb473633a5d17);
  lethalinstance = player function_41f811caf4053d98(1, 2);
  unlockeventparams[unlockeventparams.size] = var_4d0deed528845c35;
  unlockeventparams[unlockeventparams.size] = lethalinstance.lootid;
  var_64feb473633a5d17[lethalinstance.lootid] = 1;
  var_4d0deed528845c35++;
  tacticalinstance = player function_41f811caf4053d98(1, 3);
  unlockeventparams[unlockeventparams.size] = var_4d0deed528845c35;
  unlockeventparams[unlockeventparams.size] = tacticalinstance.lootid;
  var_64feb473633a5d17[tacticalinstance.lootid] = 1;
  var_4d0deed528845c35++;
  var_4233efaa7bdec091 = player function_41f811caf4053d98(1, 4);
  unlockeventparams[unlockeventparams.size] = var_4d0deed528845c35;
  unlockeventparams[unlockeventparams.size] = var_4233efaa7bdec091.lootid;
  var_64feb473633a5d17[var_4233efaa7bdec091.lootid] = 1;
  var_4d0deed528845c35++;
  killstreakinstance = player function_41f811caf4053d98(65535, 0);
  unlockeventparams[unlockeventparams.size] = var_4d0deed528845c35;
  unlockeventparams[unlockeventparams.size] = killstreakinstance.lootid;
  var_64feb473633a5d17[killstreakinstance.lootid] = 1;
  var_4d0deed528845c35++;

  for(backpackindex = 1; backpackindex <= 12; backpackindex++) {
    backpackinstance = player function_41f811caf4053d98(2, backpackindex);

    if(!isDefined(var_64feb473633a5d17[backpackinstance.lootid])) {
      unlockeventparams[unlockeventparams.size] = var_4d0deed528845c35;
      unlockeventparams[unlockeventparams.size] = backpackinstance.lootid;
      var_64feb473633a5d17[backpackinstance.lootid] = 1;
      var_4d0deed528845c35++;
    }
  }

  var_57428ff197753ac7 = var_4d0deed528845c35 - ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id");
  assert(var_57428ff197753ac7 <= 49, "<dev string:x138>" + var_57428ff197753ac7 + "<dev string:x15b>" + 49 + "<dev string:x182>");

  if(utility::issharedfuncdefined(#"challenges", #"hash_f1f04b5cb4725de6")) {
    player utility::callsharedfunc(#"challenges", #"hash_f1f04b5cb4725de6", aeeventid, unlockeventparams);
  }
}

function function_9ffc5abb3b50d97d(player) {
  if(function_5b82134531831158(player, 0)) {
    function_b86acd5b5496f84d(player, 1, 0);
  }

  if(function_5b82134531831158(player, 1)) {
    function_b86acd5b5496f84d(player, 1, 1);
  }

  function_ce6e11615519b246(player);
  function_ba66e7c85bc79054(player, "primary");
  function_ba66e7c85bc79054(player, "secondary");
  function_ba66e7c85bc79054(player, "super");
  function_7575906b0512f675(player);
  function_bf3288672a33d4a2(player);
  function_29eb2f072ac8b7ac(player);
  function_3885ada2ac161b19(player);
  function_1ab1d8636982f8eb(player);

  if(!namespace_b89e5a196c93a093::function_66b3b70a06d417(player)) {
    function_e87bca754cd59b02(player);
  }
}

function function_b9ffb0377c528974(player) {
  if(!isDefined(player.initialequipment)) {
    return;
  }

  if(isDefined(player.initialequipment[2])) {
    equipref = loot::function_f54ecb89dfab8e8c(player.initialequipment[2]);
    isselectable = equipment_mp::isequipmentselectable(equipref);

    if(isselectable) {
      player function_c178641b0ba5bf6f(player.initialequipment[2], 13, 1, 2, []);
    }
  }

  if(isDefined(player.initialequipment[3])) {
    equipref = loot::function_f54ecb89dfab8e8c(player.initialequipment[3]);
    isselectable = equipment_mp::isequipmentselectable(equipref);

    if(isselectable) {
      player function_c178641b0ba5bf6f(player.initialequipment[3], 13, 1, 3, []);
    }
  }

  if(isDefined(player.initialequipment[4])) {
    superref = loot::function_f54ecb89dfab8e8c(player.initialequipment[4]);
    var_d4ee70327fda7d31 = supers_mp::function_3d6f3b9b75f1a86(superref);
    unlocksublocation = supers_mp::function_f8f61f6a3f73eff2(superref);

    if(!var_d4ee70327fda7d31 || isDefined(unlocksublocation) && function_902ad22eabe0eeeb(player, unlocksublocation)) {
      player function_c178641b0ba5bf6f(player.initialequipment[4], 13, 1, 4, []);
    }
  }
}

function function_de078ebf28199dd9(player) {
  function_9fae6f8f377b222c(player);
  function_478ce990fa01c15c(player, 0);
  function_b9ffb0377c528974(player);
}

function function_9fae6f8f377b222c(player) {
  function_15887a0388913565(player);
  function_b86acd5b5496f84d(player, 1, 0);
  function_b86acd5b5496f84d(player, 1, 1);
  function_ce6e11615519b246(player);
  function_ba66e7c85bc79054(player, "primary");
  function_ba66e7c85bc79054(player, "secondary");
  function_ba66e7c85bc79054(player, "super");
  function_7575906b0512f675(player);
  function_bf3288672a33d4a2(player);
  function_29eb2f072ac8b7ac(player);
  function_3885ada2ac161b19(player);
  function_1ab1d8636982f8eb(player);
  function_aea1e0f4c9f696f4(player);
  function_7ef1298fd0cf6a2(player);

  if(!namespace_b89e5a196c93a093::function_66b3b70a06d417(player)) {
    function_e87bca754cd59b02(player);
    return;
  }

  function_a11a8bd2cccf057a(player);
}

function function_e87bca754cd59b02(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  for(backpackindex = 0; backpackindex < 11; backpackindex++) {
    function_f927d5c3e2b0bdf0(player, backpackindex);
  }
}

function function_e041481cd4c56f32(player) {
  if(!inventoryisValid(player)) {
    return;
  }

  primaryinstance = player function_41f811caf4053d98(1, 0);
  weaponstring = "<dev string:x1e5>";
  println(function_ea038b9b69942891(primaryinstance, weaponstring));
  secondaryinstance = player function_41f811caf4053d98(1, 1);
  weaponstring = "<dev string:x1f7>";
  println(function_ea038b9b69942891(secondaryinstance, weaponstring));
  var_1827e45669a6c403 = player function_41f811caf4053d98(2, 0);
  weaponstring = "<dev string:x209>";
  println(function_ea038b9b69942891(var_1827e45669a6c403, weaponstring));
  lethalinstance = player function_41f811caf4053d98(1, 2);
  println("<dev string:x21a>" + lethalinstance.lootid);
  tacticalinstance = player function_41f811caf4053d98(1, 3);
  println("<dev string:x238>" + tacticalinstance.lootid);
  var_4233efaa7bdec091 = player function_41f811caf4053d98(1, 4);
  println("<dev string:x258>" + var_4233efaa7bdec091.lootid);
  killstreakinstance = player function_41f811caf4053d98(65535, 0);
  println("<dev string:x273>" + killstreakinstance.lootid);
  var_787ffdcf58fccc0 = player function_41f811caf4053d98(65535, 4);
  println("<dev string:x28b>" + var_787ffdcf58fccc0.lootid);
  backpackinstance = player function_41f811caf4053d98(65535, 1);
  println("<dev string:x2a1>" + backpackinstance.lootid);
  var_879bf322864f2f6 = player function_41f811caf4053d98(65535, 3);
  println("<dev string:x2b7>" + var_879bf322864f2f6.lootid);
  var_58caca511d01c9f7 = player function_41f811caf4053d98(1, 12);
  println("<dev string:x2d0>" + var_58caca511d01c9f7.lootid);
  var_3c403dab5af0fe5f = player function_41f811caf4053d98(1, 13);
  println("<dev string:x2ed>" + var_3c403dab5af0fe5f.lootid);
  var_f38f508f91d148ac = player function_41f811caf4053d98(1, 14);
  println("<dev string:x309>" + var_f38f508f91d148ac.lootid);
  var_a83427d7a98ef920 = player function_41f811caf4053d98(1, 15);
  println("<dev string:x324>" + var_a83427d7a98ef920.lootid);
  var_e06a074047acec81 = player function_41f811caf4053d98(1, 16);
  println("<dev string:x341>" + var_e06a074047acec81.lootid);

  for(backpackindex = 1; backpackindex <= 12; backpackindex++) {
    backpackinstance = player function_41f811caf4053d98(2, backpackindex);
    println("<dev string:x35d>" + backpackindex + "<dev string:x36c>" + backpackinstance.lootid);
  }
}

function function_e591bfac2b8eccb7(player) {
  var_7d64f8a3fc875ac9 = 7;
  player.var_3e00f0eda2ed92fb = [];

  for(i = 0; i <= var_7d64f8a3fc875ac9; i++) {
    player.var_3e00f0eda2ed92fb[i] = hud_util::createfontstring("default", 0.8);
  }
}

function function_b73ad23f8ea8473f(player) {
  if(!inventoryisValid(player)) {
    return;
  }

  while(true) {
    if(!isDefined(player.var_3e00f0eda2ed92fb)) {
      function_e591bfac2b8eccb7(player);
    }

    primaryinstance = player function_41f811caf4053d98(1, 0);

    player.var_3e00f0eda2ed92fb[0] setdevtext(function_ea038b9b69942891(primaryinstance, "<dev string:x1e5>"));

    player.var_3e00f0eda2ed92fb[0] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 30);
    player.var_3e00f0eda2ed92fb[0] clearalltextafterhudelem();
    secondaryinstance = player function_41f811caf4053d98(1, 1);

    player.var_3e00f0eda2ed92fb[1] setdevtext(function_ea038b9b69942891(secondaryinstance, "<dev string:x1f7>"));

    player.var_3e00f0eda2ed92fb[1] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 40);
    player.var_3e00f0eda2ed92fb[1] clearalltextafterhudelem();
    var_1827e45669a6c403 = player function_41f811caf4053d98(2, 0);

    player.var_3e00f0eda2ed92fb[2] setdevtext(function_ea038b9b69942891(var_1827e45669a6c403, "<dev string:x209>"));

    player.var_3e00f0eda2ed92fb[2] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 50);
    player.var_3e00f0eda2ed92fb[2] clearalltextafterhudelem();
    lethalinstance = player function_41f811caf4053d98(1, 2);
    tacticalinstance = player function_41f811caf4053d98(1, 3);

    player.var_3e00f0eda2ed92fb[3] setdevtext(function_964c50c7ef3e1e41(lethalinstance, "<dev string:x21a>") + "<dev string:x372>" + function_964c50c7ef3e1e41(tacticalinstance, "<dev string:x374>"));

    player.var_3e00f0eda2ed92fb[3] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 60);
    player.var_3e00f0eda2ed92fb[3] clearalltextafterhudelem();
    player.var_3e00f0eda2ed92fb[3].archived = 0;
    var_4233efaa7bdec091 = player function_41f811caf4053d98(1, 4);
    killstreakinstance = player function_41f811caf4053d98(65535, 0);

    player.var_3e00f0eda2ed92fb[4] setdevtext(function_964c50c7ef3e1e41(var_4233efaa7bdec091, "<dev string:x395>") + "<dev string:x372>" + function_964c50c7ef3e1e41(killstreakinstance, "<dev string:x3ba>"));

    player.var_3e00f0eda2ed92fb[4] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 80);
    player.var_3e00f0eda2ed92fb[4] clearalltextafterhudelem();
    player.var_3e00f0eda2ed92fb[4].archived = 0;
    var_787ffdcf58fccc0 = player function_41f811caf4053d98(65535, 4);
    backpackinstance = player function_41f811caf4053d98(65535, 1);
    var_c669166873e45e91 = player function_41f811caf4053d98(65535, 2);
    var_879bf322864f2f6 = player function_41f811caf4053d98(65535, 3);

    player.var_3e00f0eda2ed92fb[5] setdevtext(function_964c50c7ef3e1e41(var_787ffdcf58fccc0, "<dev string:x28b>") + "<dev string:x372>" + function_964c50c7ef3e1e41(backpackinstance, "<dev string:x3d4>") + "<dev string:x372>" + function_964c50c7ef3e1e41(var_879bf322864f2f6, "<dev string:x3eb>") + "<dev string:x372>" + function_964c50c7ef3e1e41(var_c669166873e45e91, "<dev string:x405>"));

    player.var_3e00f0eda2ed92fb[5] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 100);
    player.var_3e00f0eda2ed92fb[5] clearalltextafterhudelem();
    player.var_3e00f0eda2ed92fb[5].archived = 0;
    var_58caca511d01c9f7 = player function_41f811caf4053d98(1, 12);
    var_3c403dab5af0fe5f = player function_41f811caf4053d98(1, 13);
    var_f38f508f91d148ac = player function_41f811caf4053d98(1, 14);
    var_a83427d7a98ef920 = player function_41f811caf4053d98(1, 15);
    var_e06a074047acec81 = player function_41f811caf4053d98(1, 16);

    player.var_3e00f0eda2ed92fb[6] setdevtext(function_964c50c7ef3e1e41(var_58caca511d01c9f7, "<dev string:x421>") + "<dev string:x372>" + function_964c50c7ef3e1e41(var_3c403dab5af0fe5f, "<dev string:x438>") + "<dev string:x372>" + function_964c50c7ef3e1e41(var_f38f508f91d148ac, "<dev string:x44f>") + "<dev string:x372>" + function_964c50c7ef3e1e41(var_a83427d7a98ef920, "<dev string:x465>") + "<dev string:x372>" + function_964c50c7ef3e1e41(var_e06a074047acec81, "<dev string:x47d>"));

    player.var_3e00f0eda2ed92fb[6] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 140);
    player.var_3e00f0eda2ed92fb[6] clearalltextafterhudelem();
    player.var_3e00f0eda2ed92fb[6].archived = 0;
    backpackstring = "Backpack Items: ";

    for(backpackindex = 1; backpackindex <= 12; backpackindex++) {
      backpackinstance = player function_41f811caf4053d98(2, backpackindex);
      backpackstring = backpackstring + function_964c50c7ef3e1e41(backpackinstance, "") + ", ";
    }

    player.var_3e00f0eda2ed92fb[7] setdevtext(backpackstring);

    player.var_3e00f0eda2ed92fb[7] hud_util::setpoint("TOPLEFT", "TOPLEFT", 250, 190);
    player.var_3e00f0eda2ed92fb[7] clearalltextafterhudelem();
    player.var_3e00f0eda2ed92fb[7].archived = 0;
    wait 3;
  }
}

function function_73b33c06af05a74a(player) {
  if(!isDefined(level.var_dcf14cc71588a322)) {
    level.var_dcf14cc71588a322 = 0;
  }

  if(!isDefined(player.var_1fa81a0e31f08222)) {
    player.var_1fa81a0e31f08222 = level.var_dcf14cc71588a322;
    level.var_dcf14cc71588a322++;
  }

  return player.var_1fa81a0e31f08222;
}

function function_39eb177301b22065() {
  if(!isDefined(level.var_324e02e9cbfa8793)) {
    level.var_324e02e9cbfa8793 = getdvarint(@ "hash_b39534cbfce013c4", 0);
  }

  return level.var_324e02e9cbfa8793;
}

function function_3fb45a56195cbfa2(player) {
  if(player.var_290d4d2254c00062) {
    return true;
  }

  ticketid = loot::getlootidfromref("loot_key_gold_door");

  if(!isDefined(ticketid)) {
    return false;
  }

  for(backpackindex = 14; backpackindex >= 1; backpackindex--) {
    backpackinstance = player function_41f811caf4053d98(2, backpackindex);

    if(backpackinstance.instanceid != "0" && backpackinstance.lootid == ticketid) {
      player.var_290d4d2254c00062 = 1;

      if(backpackindex <= 12) {
        var_4071bcb00aad446f = backpackindex - 1;
        player setplayerdata(level.var_6f9b00680ed002d8, "dmzBackpack", var_4071bcb00aad446f, "lootID", 0);
        player setplayerdata(level.var_6f9b00680ed002d8, "dmzBackpack", var_4071bcb00aad446f, "quantity", 0);
      }

      function_b86acd5b5496f84d(player, 2, backpackindex);
      return true;
    }
  }

  return false;
}

function function_491497f7c079c6e1(player) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  if(!player isfireteamleader()) {
    return;
  }

  if(!function_3fb45a56195cbfa2(player) && function_39eb177301b22065()) {
    fireteammembers = player getfireteammembers();
    kick(player getentitynumber(), &"exe/playerkicked_no_bio_lab_ticket");

    foreach(fireteammember in fireteammembers) {
      kick(fireteammember getentitynumber(), &"exe/playerkicked_no_bio_lab_ticket");
    }
  }
}

function function_5b82134531831158(player, slot) {
  if(!(isDefined(player) && isDefined(player.var_933ae0aa91941d19))) {
    return true;
  }

  return !player.var_933ae0aa91941d19[slot];
}

function function_cbd51514c40a0b0f(player, weaponindex, oldinstance, newinstance) {
  if(!function_926a8f8643d34690()) {
    return;
  }

  var_6eabc1c697a96269 = function_4e566b2102dcb480(newinstance);

  if(function_9513862f69ec0498(7, newinstance, 1)) {
    var_6eabc1c697a96269[1] = function_15d4066789db807c(7, 0, var_6eabc1c697a96269[1]);
  }

  var_78f3437ed75d0ca8 = [];

  for(attachmentoffset = 0; attachmentoffset <= 4; attachmentoffset++) {
    attachmentindex = 0 + attachmentoffset;
    oldtuning = function_9513862f69ec0498(2 + attachmentoffset, oldinstance, 1);

    if(isDefined(oldtuning) && oldinstance.var_a834790f492b07f8[attachmentindex] != 0) {
      var_78f3437ed75d0ca8[oldinstance.var_a834790f492b07f8[attachmentindex]] = oldtuning;
    }
  }

  for(attachmentoffset = 0; attachmentoffset <= 4; attachmentoffset++) {
    attachmentindex = 0 + attachmentoffset;
    oldtuning = 0;

    if(isDefined(var_78f3437ed75d0ca8[newinstance.var_a834790f492b07f8[attachmentindex]])) {
      oldtuning = var_78f3437ed75d0ca8[newinstance.var_a834790f492b07f8[attachmentindex]];
    }

    var_6eabc1c697a96269[1] = function_15d4066789db807c(2 + attachmentoffset, oldtuning, var_6eabc1c697a96269[1]);
  }

  var_1224d5ced03b60ae = function_81744e4202152fa2(var_6eabc1c697a96269[0]);
  var_c11bbd62e8f23645 = function_81744e4202152fa2(var_6eabc1c697a96269[1]);
  function_7ccc2499aab17e71(player, newinstance, var_1224d5ced03b60ae, var_c11bbd62e8f23645);
}

function private function_558bd431b283bbab() {
  if(!isDefined(level.var_4398e1e72f9e4002)) {
    level.var_4398e1e72f9e4002 = getdvarfloat(@ "hash_4d31327236448d75", 0.05);
  }

  return level.var_4398e1e72f9e4002;
}

function function_e8c80d2fa9b2512e(player) {
  if(!function_926a8f8643d34690()) {
    return 0;
  }

  upgradecount = getupgradecount(player, 14);
  return upgradecount * function_558bd431b283bbab();
}

function private function_a9acb66e35043a48() {
  if(!isDefined(level.var_daa6bd578d61b210)) {
    level.var_daa6bd578d61b210 = getdvarfloat(@ "hash_aad2dc8050226460", 0.04);
  }

  return level.var_daa6bd578d61b210;
}

function private function_5724821303485dd9() {
  if(!isDefined(level.var_176bcb49685bdbd1)) {
    level.var_176bcb49685bdbd1 = getdvarfloat(@ "hash_1c2dc077c5758375", 0.05);
  }

  return level.var_176bcb49685bdbd1;
}

function private function_7a4942ad58942267() {
  if(!isDefined(level.var_fb85b48e53d65c2e)) {
    level.var_fb85b48e53d65c2e = getdvarfloat(@ "hash_c9a496baf46a5a42", 0.05);
  }

  return level.var_fb85b48e53d65c2e;
}

function private function_e9126db43d093bb4() {
  if(!isDefined(level.var_331a47d5363b6e94)) {
    level.var_331a47d5363b6e94 = getdvarfloat(@ "hash_ae4f2b9bfc7f50a8", 0.05);
  }

  return level.var_331a47d5363b6e94;
}

function function_fde5b7f7bf99327e(player, itemdata) {
  if(!function_926a8f8643d34690()) {
    return 0;
  }

  if(itemdata.ref == "armor") {
    upgradecount = getupgradecount(player, 13);
    return (function_a9acb66e35043a48() * upgradecount);
  }

  if(itemdata.ref == "dmz_exfil_personal") {
    upgradecount = getupgradecount(player, 11);
    return (function_5724821303485dd9() * upgradecount);
  }

  if(itemdata.type == "killstreak") {
    upgradecount = getupgradecount(player, 12);
    return (function_7a4942ad58942267() * upgradecount);
  }
}

function function_e7d0a9ebc17e1239(player, var_fbd13e01aac60ff0) {
  var_f9e9e04098b5c3cf = undefined;

  switch (var_fbd13e01aac60ff0) {
    case #"hash_31100fbc01bd387c":
      var_f9e9e04098b5c3cf = 16;
      break;
    case #"hash_311012bc01bd3d35":
      var_f9e9e04098b5c3cf = 17;
      break;
    case #"hash_311011bc01bd3ba2":
      var_f9e9e04098b5c3cf = 18;
      break;
  }

  if(isDefined(var_f9e9e04098b5c3cf)) {
    upgradecount = getupgradecount(player, var_f9e9e04098b5c3cf);
    return (upgradecount * function_e9126db43d093bb4());
  }

  return 0;
}

function private function_9a0213362a902bc3(player) {
  var_26a622f5c6ec57d6 = level.spawnarmorplates;

  if(!function_926a8f8643d34690()) {
    return var_26a622f5c6ec57d6;
  }

  return var_26a622f5c6ec57d6 + getupgradecount(player, 29);
}

function getnumstartupgradeplates(player) {
  var_3c9b8cee9fb2782a = armor::function_db9ebf086f67fe92();
  upgradecount = function_9a0213362a902bc3(player);
  return min(upgradecount, var_3c9b8cee9fb2782a);
}

function function_2b6831d1c23b80fd(player) {
  if(!function_926a8f8643d34690()) {
    return 0;
  }

  var_92de4061c012ef13 = function_9a0213362a902bc3(player);
  var_3c9b8cee9fb2782a = armor::function_db9ebf086f67fe92();
  return max(0, var_92de4061c012ef13 - var_3c9b8cee9fb2782a);
}

function function_902ad22eabe0eeeb(player, sublocation) {
  if(!function_926a8f8643d34690()) {
    return true;
  }

  return getupgradecount(player, sublocation) > 0;
}

function getupgradecount(player, sublocation) {
  if(function_e19d6e094a0f9a89()) {
    return 1;
  }

  return player function_d2d396f77637ea86(sublocation) ?? 0;
}

function function_f27d28bab3135f68(team, sublocation) {
  var_af1b313561dc03b7 = 0;
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    upgradecount = getupgradecount(player, sublocation);
    var_af1b313561dc03b7 = max(upgradecount, var_af1b313561dc03b7);
  }

  return int(var_af1b313561dc03b7);
}

function function_9b3a7e3c2fa96341(instance) {
  println("<dev string:x494>" + instance.instanceid);

  if(isDefined(instance.metadata)) {
    println("<dev string:x4b4>");

    foreach(data in instance.metadata) {
      println("<dev string:x4c5>" + data.key + "<dev string:x4cb>" + data.value);
    }
  }

  if(isDefined(instance.var_c11bbd62e8f23645)) {
    println("<dev string:x4d5>");

    foreach(data in instance.var_c11bbd62e8f23645) {
      println("<dev string:x4c5>" + data.key + "<dev string:x4cb>" + data.value);
    }
  }

  println("<dev string:x4e8>");
}

# /