/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63a08d721a3267bc.gsc
**********************************************/

#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using script_1ad67fd5a48925d;
#using script_1ade2fa7cae9593d;
#using scripts\mp\talking_gun.gsc;
#using scripts\mp\br\gametypes\br_strongholds.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_weapons.gsc;
#using script_353e34c229ca1589;
#using script_3a5f079804604bc4;
#using script_3c73e783818a9a01;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using script_5ae27f052cdec39;
#using scripts\mp\br\gametypes\br_headgear.gsc;
#using scripts\mp\br\gametypes\br_elite_broken_arrow.gsc;
#using scripts\mp\loot\common_instance_inventory.gsc;
#using script_68bfedf2ed730bd;
#using script_69ea0c12304c130;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using script_734dce84c468439b;
#using scripts\mp\br\gametypes\br_gametype_truckwar.gsc;
#using script_7bb4ef26531a632;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\laststand;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace namespace_b89e5a196c93a093;

function function_3c3f2e6d975dc468() {
  if(level.var_eda7b39474060e6) {
    level.backpackdata = "dmzBackpack";
    level.backpacksize = "dmzBackpackSize";
  } else {
    level.backpackdata = "brBackpack";
    level.backpacksize = "brBackpackSize";
  }

  level.var_436cd27dd88105b1 = game_utility_mp::privatematch();

  if(!isDefined(level.var_77acd6c239c79918)) {
    level.var_77acd6c239c79918 = [];
  }

  level.var_77acd6c239c79918[level.var_77acd6c239c79918.size] = "equip_c4";
  level.var_77acd6c239c79918[level.var_77acd6c239c79918.size] = "equip_throwing_knife";
  level.var_77acd6c239c79918[level.var_77acd6c239c79918.size] = "equip_claymore";
  level.var_77acd6c239c79918[level.var_77acd6c239c79918.size] = "equip_at_mine";
  level.var_77acd6c239c79918[level.var_77acd6c239c79918.size] = "equip_throwing_knife_fire";
}

function function_ba03dc5a721b978b(player, ammotype) {
  if(function_787d2ebb0cc2e86f(player)) {
    var_4ca7d90975eacf7f = function_3b4976a12ea5037b(player);
    weaponammotype = br_weapons::br_ammo_type_for_weapon(var_4ca7d90975eacf7f);

    if(isDefined(weaponammotype)) {
      if(isDefined(ammotype) && ammotype != weaponammotype) {
        return;
      }

      weaponstockammo = player.br_ammo[weaponammotype];
      maxstock = level.var_9a6a4b42eba220f6[weaponammotype];
      weaponstockammo = int(min(weaponstockammo, maxstock));

      if(weaponstockammo > 1023) {
        assertmsg("<dev string:x24>" + weaponstockammo + "<dev string:x65>" + var_4ca7d90975eacf7f.basename);
      }

      player setclientomnvar("ui_playerdata_weapon_ammo", weaponstockammo);
    }
  }
}

function function_4494ac60be615891(player, weapon, var_fbbec105d2e96d39, metadata, var_4f355cc7efa14d56) {
  if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
    namespace_947907a9df1b18c7::function_9e6e0e24612d44e0(player, weapon, var_fbbec105d2e96d39, metadata);
    return;
  }

  function_f2c0ee30b21c4387(player, weapon, var_4f355cc7efa14d56);
}

function function_d037aa7c60e3b4ce(player, var_998a48e5fb5c1925, sticker) {
  if(sticker == "sticker_none") {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "sticker", var_998a48e5fb5c1925, sticker);
    return;
  }

  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "sticker", var_998a48e5fb5c1925, getsubstr(sticker, 2));
}

function function_f2c0ee30b21c4387(player, weapon, var_4f355cc7efa14d56) {
  rootname = weapon::getweaponrootname(weapon);
  variantid = weapon.variantid ?? 0;
  lootid = weapon::getweaponlootid(weapon);
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "weapon", rootname);
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "variantID", variantid);
  player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "lootItemID", lootid);

  if(!var_4f355cc7efa14d56) {
    player.weaponslotclip = player getweaponammoclip(weapon);
    player.var_ee5ceae7ad99228 = player getweaponammoclip(weapon, "left");

    if(weapon.hasalternate) {
      weaponalt = weapon getaltweapon();
      player.var_655fababc6344d9f = player getweaponammoclip(weaponalt);
    }
  }

  attachments = getweaponattachments(weapon);
  playerdataindex = 0;
  attachmenttoidmap = weapon.attachmentvarindices;
  maxprimaryattachments = weapon::getmaxprimaryattachments(player class::function_facf39de1a82731a());

  for(attachmentindex = 0; attachmentindex < attachments.size && playerdataindex < maxprimaryattachments; attachmentindex++) {
    if(weapon::attachmentisselectable(weapon, attachments[attachmentindex])) {
      player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "attachment", attachments[attachmentindex]);
      player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "variantID", attachmenttoidmap[attachments[attachmentindex]]);
      playerdataindex++;
    }
  }

  for(attachmentindex = playerdataindex; playerdataindex < maxprimaryattachments; attachmentindex++) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "attachment", "none");
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "attachmentSetup", playerdataindex, "variantID", 0);
    playerdataindex++;
  }

  if(isDefined(weapon.camo)) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "camo", weapon.camo);
  }

  if(isDefined(weapon.reticle)) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "reticle", weapon.reticle);
  }

  if(isDefined(weapon.visual)) {
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "cosmeticAttachment", weapon.visual);
  }

  if(isDefined(weapon.stickerslot0)) {
    function_d037aa7c60e3b4ce(player, 0, weapon.stickerslot0);
  }

  if(isDefined(weapon.stickerslot1)) {
    function_d037aa7c60e3b4ce(player, 1, weapon.stickerslot1);
  }

  if(isDefined(weapon.stickerslot2)) {
    function_d037aa7c60e3b4ce(player, 2, weapon.stickerslot2);
  }

  if(isDefined(weapon.stickerslot3)) {
    function_d037aa7c60e3b4ce(player, 3, weapon.stickerslot3);
  }

  if(isDefined(weapon.var_73762c7cb8b2063)) {
    function_d037aa7c60e3b4ce(player, 4, weapon.var_73762c7cb8b2063);
  }

  function_3b53d6fa7c7ed259(player, weapon);
  function_ba03dc5a721b978b(player);
}

function function_3b53d6fa7c7ed259(player, weapon = function_4a9e65f11966819f(player)) {
  player.var_4ca7d90975eacf7f = weapon;
}

function function_3b4976a12ea5037b(player) {
  return player.var_4ca7d90975eacf7f;
}

function function_4a9e65f11966819f(player, statsgroup = level.var_6f9b00680ed002d8, weaponkey = "dmzWeapon") {
  weapon = player getplayerdata(statsgroup, weaponkey, "weapon");
  variantid = player getplayerdata(statsgroup, weaponkey, "variantID");
  attachments = [];
  attachmentids = [];
  var_b3ca7b468de89ea3 = [];
  maxprimaryattachments = weapon::getmaxprimaryattachments(player class::function_facf39de1a82731a());

  for(attachmentindex = 0; attachmentindex < maxprimaryattachments; attachmentindex++) {
    attachments[attachmentindex] = player getplayerdata(statsgroup, weaponkey, "attachmentSetup", attachmentindex, "attachment");
    attachmentids[attachmentindex] = player getplayerdata(statsgroup, weaponkey, "attachmentSetup", attachmentindex, "variantID");
    slider1 = player getplayerdata(statsgroup, weaponkey, "attachmentSetup", attachmentindex, "customTune", 0);
    slider2 = player getplayerdata(statsgroup, weaponkey, "attachmentSetup", attachmentindex, "customTune", 1);
    tuningvalues = class::function_30bf6ea7991aec2a(slider1, slider2);

    if(isDefined(tuningvalues)) {
      var_b3ca7b468de89ea3[attachments[attachmentindex]] = tuningvalues;
    }
  }

  camo = player getplayerdata(statsgroup, weaponkey, "camo");
  reticle = player getplayerdata(statsgroup, weaponkey, "reticle");
  cosmeticattachment = player getplayerdata(statsgroup, weaponkey, "cosmeticAttachment");
  stickers = [];

  for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
    stickers[var_f8f0e2ce91694637] = player getplayerdata(statsgroup, weaponkey, "sticker", var_f8f0e2ce91694637);
  }

  return weapon::buildweapon(weapon, attachments, camo, reticle, variantid, attachmentids, cosmeticattachment, stickers);
}

function function_787d2ebb0cc2e86f(player) {
  ret = isDefined(player.var_4ca7d90975eacf7f) && player.var_4ca7d90975eacf7f.basename != "none";

  if(level.var_29494481caeebcbc && namespace_8847b452ba111ea8::isenabled()) {
    data = player getplayerdata(level.var_6f9b00680ed002d8, "<dev string:x7c>", "<dev string:x86>");
    assert(data != "<dev string:x8d>" == ret, "<dev string:x92>" + data + "<dev string:xdd>" + ret);
  }

  return ret;
}

function function_2a1febd848e9d620(player) {
  return player getplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "lootItemID");
}

function function_f7c0ab39bb3170f(player) {
  if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
    namespace_947907a9df1b18c7::function_ce6e11615519b246(player);
  }

  function_41f1acd3a22c850e(player);
}

function function_92c689bad6f37a9(player, statsgroup = level.var_6f9b00680ed002d8, weaponkey = "dmzWeapon") {
  if(class::function_4d362babbfd5b4b1()) {
    player setplayerdata(statsgroup, weaponkey, "weaponLootID", 0);
    player setplayerdata(statsgroup, weaponkey, "lootItemID", 0);
    player setplayerdata(statsgroup, weaponkey, "camoLootID", 0);
    player setplayerdata(statsgroup, weaponkey, "reticleLootID", 0);
    player setplayerdata(statsgroup, weaponkey, "cosmeticAttachmentLootID", 0);
    player setplayerdata(statsgroup, weaponkey, "weaponVariantID", 0);
    player setplayerdata(statsgroup, weaponkey, "blueprintName", "");

    for(attachindex = 0; attachindex < 17; attachindex++) {
      player setplayerdata(statsgroup, weaponkey, "attachmentSetup", attachindex, "attachmentLootID", 0);
      player setplayerdata(statsgroup, weaponkey, "attachmentSetup", attachindex, "attachmentVariantID", 0);
    }

    for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 5; var_f8f0e2ce91694637++) {
      player setplayerdata(statsgroup, weaponkey, "stickerLootIDs", var_f8f0e2ce91694637, 0);
    }

    return;
  }

  player setplayerdata(statsgroup, weaponkey, "weapon", "none");
  player setplayerdata(statsgroup, weaponkey, "lootItemID", 0);
  player setplayerdata(statsgroup, weaponkey, "camo", "camo_none");
  player setplayerdata(statsgroup, weaponkey, "reticle", "none");
  player setplayerdata(statsgroup, weaponkey, "cosmeticAttachment", "charm_none");
  player setplayerdata(statsgroup, weaponkey, "variantID", 0);
  player setplayerdata(statsgroup, weaponkey, "blueprintName", "");

  for(attachindex = 0; attachindex < 5; attachindex++) {
    player setplayerdata(statsgroup, weaponkey, "attachmentSetup", attachindex, "attachment", "none");
    player setplayerdata(statsgroup, weaponkey, "attachmentSetup", attachindex, "variantID", 0);
  }

  for(var_f8f0e2ce91694637 = 0; var_f8f0e2ce91694637 < 4; var_f8f0e2ce91694637++) {
    player setplayerdata(statsgroup, weaponkey, "sticker", var_f8f0e2ce91694637, "sticker_none");
  }
}

function function_a8cbf99045215e0b(player, statsgroup, weaponkey) {
  function_92c689bad6f37a9(player, statsgroup, weaponkey);
  player.var_4ca7d90975eacf7f = undefined;
}

function function_41f1acd3a22c850e(player, weaponkey) {
  function_a8cbf99045215e0b(player, undefined, "dmzWeapon");
  player.weaponslotclip = undefined;
  player.var_655fababc6344d9f = undefined;
  player.var_ee5ceae7ad99228 = undefined;
}

function function_c167a667afff77a0(lootid) {
  if(lootid == 0) {
    return;
  }

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    currentlootid = getlootidatbackpackindex(i);

    if(lootid == currentlootid) {
      return i;
    }
  }
}

function function_2dea722d6c0344(lootid) {
  if(lootid == 0) {
    return;
  }

  indexes = [];

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    currentlootid = getlootidatbackpackindex(i);

    if(lootid == currentlootid) {
      indexes[i] = getquantityatbackpackindex(i);
    }
  }

  indexes = tablesort(indexes);
  return indexes;
}

function function_b7b8a2d7ac9eb88b() {
  if(issubstr(level.mapname, "<dev string:xf5>") || level.mapname == "<dev string:x102>") {
    return true;
  }

  var_dae3b14d684ab55b = game_utility_mp::privatematch() && !namespace_947907a9df1b18c7::function_926a8f8643d34690() && getdvarint(@ "hash_6f45a6cbb79f0513", 0) == 0;
  return game_utility_mp::matchmakinggame() || var_dae3b14d684ab55b || getdvarint(@ "force_ranking");
}

function getinventoryweapons(player) {
  weapons = [];
  primaries = player getweaponslistprimaries();

  foreach(weapon in primaries) {
    if(!weapons::isdroppableweapon(player, weapon) || weaponinventorytype(weapon) == "altmode") {
      continue;
    }

    weapons[weapons.size] = weapon;
  }

  return weapons;
}

function snapshotbackpack() {
  items = [];

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    [lootid, quantity] = function_c022fc696a9c0db2(i);

    if(lootid != 0) {
      item = spawnStruct();
      item.lootid = lootid;
      item.quantity = quantity;
      item.index = i;
      items[items.size] = item;
    }
  }

  if(function_787d2ebb0cc2e86f(self)) {
    item = spawnStruct();
    item.lootid = function_2a1febd848e9d620(self);
    item.quantity = 1;
    item.objweapon = function_3b4976a12ea5037b(self);
    weaponmetadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 2);

    if(isDefined(weaponmetadata)) {
      item.metadata = weaponmetadata;
    }

    items[items.size] = item;
  }

  return items;
}

function function_c022fc696a9c0db2(index) {
  lootid = getlootidatbackpackindex(index);
  quantity = getquantityatbackpackindex(index);
  lootedquantity = function_41e5f27c84ad38e9(index);
  return [lootid, quantity, lootedquantity];
}

function function_6f2fadfc318b9264(index, amount) {
  if(!function_b7b8a2d7ac9eb88b()) {
    return;
  }

  oldamount = getquantityatbackpackindex(index);
  newamount = int(max(0, oldamount + amount));
  lootid = getlootidatbackpackindex(index);
  function_6dae6e0cfd744f41(index, lootid, newamount);
}

function function_5429728066900449(player, index, lootid, quantity, loadoutlocation, loadoutslot, lootedquantity = 0) {
  namespace_947907a9df1b18c7::function_43d0b80ae3044ee5(player, index, loadoutlocation, loadoutslot);
  player function_6dae6e0cfd744f41(index, lootid, quantity, undefined, lootedquantity);
}

function function_d85bb3c0fe7a50a4(player, index, lootid, quantity, lootedquantity = 0, var_a41c16bd9265879e) {
  oldlootid = player getplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootID");

  if(oldlootid != lootid && (quantity > 0 || lootedquantity > 0)) {
    namespace_947907a9df1b18c7::function_36435954ba667ab8(player, index, lootid);
  }

  player function_6dae6e0cfd744f41(index, lootid, quantity, undefined, lootedquantity, var_a41c16bd9265879e);
}

function function_8dd4724906f22d8c(player, index) {
  namespace_947907a9df1b18c7::function_f927d5c3e2b0bdf0(player, index);
}

function function_d625d28b11a26654(player, index, quantity, var_ba8037d764bafa3f) {
  if(!isDefined(level.backpackdata)) {
    return;
  }

  oldlootid = player getlootidatbackpackindex(index);
  player function_6dae6e0cfd744f41(index, oldlootid, quantity, var_ba8037d764bafa3f);
}

function private function_6dae6e0cfd744f41(index, lootid, quantity, var_ba8037d764bafa3f, lootedquantity, var_a41c16bd9265879e) {
  if(!function_b7b8a2d7ac9eb88b()) {
    return;
  }

  if(!isDefined(lootedquantity)) {
    lootedquantity = 0;
  }

  if(!isDefined(quantity) || quantity < 0) {
    quantity = 0;
  }

  if(!isDefined(lootid) || lootid != 0 && quantity == 0 && !var_a41c16bd9265879e) {
    lootid = 0;
  }

  if(level.var_436cd27dd88105b1) {
    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootID", 1);
    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "quantity", 1);
  }

  self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootID", lootid);
  self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "quantity", quantity);
  self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootedQuantity", lootedquantity);

  if(quantity == 0 && lootedquantity == 0 && !var_a41c16bd9265879e || lootid == 0) {
    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootID", 0);
    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "quantity", 0);
    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootedQuantity", 0);

    if(!var_ba8037d764bafa3f) {
      function_8dd4724906f22d8c(self, index);
    }

    return;
  }

  pickup = spawnStruct();
  pickup.scriptablename = loot::getscriptablefromlootid(lootid);
  br_analytics::branalytics_lootpickup(self, pickup.scriptablename, quantity);
}

function function_791cfb45f0f0d66a() {
  function_7fcce769f23a1428(self, 5, 1);
  namespace_947907a9df1b18c7::function_3885ada2ac161b19(self);
  namespace_947907a9df1b18c7::function_1ab1d8636982f8eb(self);

  if(game_utility::getgametype() == "dmz") {
    br_pickups::function_402de4642e0ec93c(self);
    return;
  }

  var_476da819766fbb9b = level.platecarrierstartlevel;
  var_fceed365db8ae245 = br_public::function_3a7d2e84c32519a9(var_476da819766fbb9b);
  br_pickups::function_402de4642e0ec93c(self, var_fceed365db8ae245);
}

function clearbackpack(var_ba8037d764bafa3f) {
  for(packitemindex = 0; packitemindex < getplayerbackpacksize(self); packitemindex++) {
    function_39f0833282ad6f6(packitemindex, undefined, var_ba8037d764bafa3f);
  }

  if(var_ba8037d764bafa3f) {
    self.var_43af94eb90e19dfa = 1;
  }

  function_791cfb45f0f0d66a();
}

function function_c0b169f62dbfe988() {
  for(packitemindex = 0; packitemindex < getplayerbackpacksize(self); packitemindex++) {
    if(level.var_436cd27dd88105b1) {
      self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, packitemindex, "lootID", 1);
      self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, packitemindex, "quantity", 1);
    }

    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, packitemindex, "lootID", 0);
    self setplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, packitemindex, "quantity", 0);
  }
}

function canitemfitinbackpack(lootid, quantity) {
  initialquantity = quantity;
  lootname = loot::getscriptablefromlootid(lootid);

  if(!isDefined(lootname)) {
    lootname = loot::function_f54ecb89dfab8e8c(lootid);
  }

  maxcount = level.br_pickups.var_3444316dc55e4b0a[lootname];

  if(!isDefined(maxcount)) {
    maxcount = level.br_pickups.maxcounts[lootname];
  }

  result = utility::callsharedfunc(#"gametype", #"hash_feae692c62212250", lootid, lootname, quantity, maxcount);

  if(isDefined(result)) {
    return result;
  }

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    currentlootid = getlootidatbackpackindex(i);

    if(currentlootid == 0 && currentlootid != lootid) {
      return 1;
    }

    if(currentlootid == lootid) {
      currentquantity = getquantityatbackpackindex(i);

      if(currentquantity + quantity <= maxcount) {
        return 1;
      }

      quantity = currentquantity + quantity - maxcount;
    }
  }

  if(quantity == initialquantity) {
    return 0;
  }

  return 1;
}

function function_58dd112b3bffe0d3(lootid, quantity, drop) {
  if(!isDefined(lootid)) {
    return;
  }

  lootname = loot::getscriptablefromlootid(lootid);

  if(!isDefined(lootname)) {
    lootname = loot::function_f54ecb89dfab8e8c(lootid);
  }

  maxcount = level.br_pickups.var_3444316dc55e4b0a[lootname];

  if(!isDefined(maxcount)) {
    maxcount = level.br_pickups.maxcounts[lootname];
  }

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    currentlootid = getlootidatbackpackindex(i);

    if(currentlootid == lootid) {
      if(drop) {
        return i;
      }

      currentquantity = getquantityatbackpackindex(i);

      if(currentquantity < maxcount) {
        return i;
      }
    }
  }
}

function getlootidatbackpackindex(index) {
  return self getplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootID");
}

function getquantityatbackpackindex(index) {
  return self getplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "quantity");
}

function function_41e5f27c84ad38e9(index) {
  return self getplayerdata(level.var_6f9b00680ed002d8, level.backpackdata, index, "lootedQuantity");
}

function getavailabledmzbackpackindex() {
  for(i = 0; i < getplayerbackpacksize(self); i++) {
    currentlootid = getlootidatbackpackindex(i);

    if(currentlootid == 0) {
      return i;
    }
  }
}

function function_9ccb694d6c161351(lootid) {
  scriptable = loot::getscriptablefromlootid(lootid);
  return isDefined(scriptable) && level.br_pickups.br_itemtype[scriptable] == #"weaponcase";
}

function function_9d250a96d122e7a6(lootid) {
  scriptable = loot::getscriptablefromlootid(lootid);
  return scriptable == "brloot_radioactive_charge";
}

function function_5b4694471e56a8ef(lootid) {
  scriptable = loot::getscriptablefromlootid(lootid);
  return scriptable == "brloot_volatile_decoy_grenade";
}

function function_d1bdfe41ee9800f9(lootid) {
  return lootid == 8525;
}

function function_b0def2fa7869b25b(ref, type, quantity) {
  lootid = loot::getlootidfromref(ref);
  return function_56e5a2e9514cd067(lootid, quantity);
}

function function_56e5a2e9514cd067(lootid, quantity) {
  assert(isDefined(lootid) && isDefined(quantity), "<dev string:x10c>");

  if(!(isDefined(lootid) && isDefined(quantity))) {
    return;
  }

  lootname = loot::getscriptablefromlootid(lootid);

  if(!function_2fb5a15297b837d7(lootname)) {
    return 0;
  }

  if(br_pickups::function_bcc6dc9b2b7365e0(lootid)) {
    return isDefined(getavailabledmzbackpackindex());
  }

  return canitemfitinbackpack(lootid, quantity);
}

function gettotalitemcountinbag(lootid) {
  if(!isDefined(lootid)) {
    return 0;
  }

  backpacksize = getplayerbackpacksize(self);
  total = 0;

  for(i = 0; i < backpacksize; i++) {
    slotlootid = getlootidatbackpackindex(i);

    if(slotlootid == lootid) {
      total += getquantityatbackpackindex(i);
    }
  }

  return total;
}

function function_8ca9685ec86d37c1(var_8350fab4dc131852) {
  matchingitems = [];

  if(isDefined(var_8350fab4dc131852)) {
    for(i = 0; i < getplayerbackpacksize(self); i++) {
      slotlootid = getlootidatbackpackindex(i);

      if(arraycontains(var_8350fab4dc131852, slotlootid)) {
        matchingitems[matchingitems.size] = i;
      }
    }
  }

  return matchingitems;
}

function function_6cf02ae6b5f10a23() {
  matchingitems = [];

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    slotlootid = getlootidatbackpackindex(i);
    ref = loot::function_f54ecb89dfab8e8c(slotlootid);

    if(arraycontains(level.br_pickups.br_killstreakreference, ref)) {
      matchingitems[matchingitems.size] = i;
    }
  }

  return matchingitems;
}

function function_1df0c39d75e5fbc5(index, lootid, maxcount, pickupquantity, slotquantity) {
  leftover = slotquantity + pickupquantity - maxcount;
  thread function_d625d28b11a26654(self, index, maxcount);
  return leftover;
}

function private setbackpackitem(lootid, pickup) {
  if(utility::issharedfuncdefined(#"gametype", #"hash_934cf301e836759e")) {
    result = utility::callsharedfunc(#"gametype", #"hash_934cf301e836759e", lootid, pickup);

    if(result >= 0) {
      return result;
    }
  }

  quantity = pickup.count;
  maxcount = level.br_pickups.var_3444316dc55e4b0a[pickup.scriptablename];

  if(!isDefined(maxcount) || maxcount == 0) {
    maxcount = level.br_pickups.maxcounts[pickup.scriptablename];
  }

  ref = loot::function_f54ecb89dfab8e8c(lootid);

  if(br_pickups::function_34f22d7446d00286(ref)) {
    for(i = 0; i < getplayerbackpacksize(self); i++) {
      currentlootid = getlootidatbackpackindex(i);

      if(currentlootid == lootid) {
        slotquantity = getquantityatbackpackindex(i);

        if(slotquantity + quantity <= maxcount) {
          function_d85bb3c0fe7a50a4(self, i, lootid, slotquantity + quantity);
          return 0;
        } else {
          quantity = function_1df0c39d75e5fbc5(i, lootid, maxcount, quantity, slotquantity);
        }
      }

      if(!isDefined(quantity)) {
        quantity = 0;
      }

      if(quantity <= 0) {
        return 0;
      }
    }
  }

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    currentlootid = getlootidatbackpackindex(i);

    if(currentlootid == 0 && currentlootid != lootid) {
      if(quantity <= maxcount) {
        function_d85bb3c0fe7a50a4(self, i, lootid, quantity);
        return 0;
      } else {
        function_d85bb3c0fe7a50a4(self, i, lootid, maxcount);
        quantity -= maxcount;
      }
    }

    if(quantity <= 0) {
      return 0;
    }
  }

  return quantity;
}

function additemtobackpackbyref(ref, type, quantity) {
  lootid = loot::getlootidfromref(ref);
  fakepickup = spawnStruct();
  fakepickup.scriptablename = loot::getscriptablefromlootid(lootid);
  fakepickup.count = quantity;
  return additemtobackpack(lootid, fakepickup);
}

function additemtobackpack(lootid, pickup, dontdropleftover, var_14b1046a6c91dad9, fromkiosk) {
  assert(isDefined(lootid) || isDefined(pickup), "<dev string:x15f>");

  if(!(isDefined(lootid) && isDefined(pickup))) {
    return;
  }

  if(utility::issharedfuncdefined(lootid, #"pickedUp")) {
    result = utility::callsharedfunc(lootid, #"pickedUp", pickup.instance, self);

    if(isDefined(result)) {
      return;
    }
  }

  if(br_pickups::function_bcc6dc9b2b7365e0(lootid, pickup.scriptablename)) {
    index = getavailabledmzbackpackindex();

    if(!isDefined(index)) {
      return 0;
    }

    function_6ed807ce42209fe5(lootid);
    thread function_d85bb3c0fe7a50a4(self, index, lootid, pickup.count, undefined, 1);
    return 0;
  } else if(br_pickups::function_e44a0803d593564(undefined, pickup.scriptablename)) {
    index = getavailabledmzbackpackindex();

    if(!isDefined(index)) {
      return 0;
    }

    br_gametype_truckwar::function_337995b87b58fe3c();
  } else if(br_pickups::function_1578d9983da7761a(pickup.scriptablename)) {
    index = getavailabledmzbackpackindex();

    if(!isDefined(index)) {
      return 0;
    }

    br_elite_broken_arrow::function_5a5d9ae50671e96a(self, pickup, index);
  }

  talking_gun::function_e043166fb3a22498(self);

  if(br_public::isammo(pickup.scriptablename)) {
    if(self.br_ammo[pickup.scriptablename] < level.var_9a6a4b42eba220f6[pickup.scriptablename]) {
      ammomissing = level.var_9a6a4b42eba220f6[pickup.scriptablename] - self.br_ammo[pickup.scriptablename];
      var_8bb1b2bde27b267c = int(min(ammomissing, pickup.count));

      if(pickup.isautouse && br_pickups::function_b82b55355bb1c31f(pickup.scriptablename)) {
        quantity = pickup.count - var_8bb1b2bde27b267c;
        dropstruct = pickups::function_f71dd588dc4f6288();

        if(isDefined(var_14b1046a6c91dad9)) {
          dropstruct.count = var_14b1046a6c91dad9;
        }

        dropinfo = pickups::getitemdroporiginandangles(dropstruct, self.origin, self.angles, self, undefined, pickup.overridedist, undefined, undefined, pickup.origin);
        item = br_pickups::spawnpickup(pickup.scriptablename, dropinfo, quantity, 1, undefined, 0);
        return 0;
      } else {
        br_weapons::br_ammo_give_type(self, pickup.scriptablename, var_8bb1b2bde27b267c);
        pickup.count -= var_8bb1b2bde27b267c;
      }
    } else if(pickup.isautouse && br_pickups::function_b82b55355bb1c31f(pickup.scriptablename) && !getdvarint(@ "hash_b5db5ff4b3f9e052", 0) && getdvarint(@ "hash_d116b9023292a13e", 1)) {
      [index, quantity] = function_6aa57f97cc4e33f3(pickup.scriptablename);
      maxstack = function_fa36808768ac232(pickup.scriptablename);

      if(quantity >= 0 && quantity + pickup.count > maxstack) {
        var_42698d12fe8d2dd9 = pickup.count;
        pickup.count = maxstack - quantity;
        var_42698d12fe8d2dd9 -= pickup.count;
        dropstruct = pickups::function_f71dd588dc4f6288();

        if(isDefined(var_14b1046a6c91dad9)) {
          dropstruct.count = var_14b1046a6c91dad9;
        }

        dropinfo = pickups::getitemdroporiginandangles(dropstruct, self.origin, self.angles, self, undefined, pickup.overridedist, undefined, undefined, pickup.origin);
        item = br_pickups::spawnpickup(pickup.scriptablename, dropinfo, var_42698d12fe8d2dd9, 1, undefined, 0);
      }
    }
  }

  quantity = setbackpackitem(lootid, pickup);

  if(lootid == armor::function_5bc2f16f9885ef8c()) {
    var_22a509995e00c122 = armor::function_d3aa416001bf116c();
    var_3e4a8206d50c9e34 = armor::function_22290101992e4874();
    br_public::updatebrscoreboardstat("armorPlateCount", var_3e4a8206d50c9e34 + var_22a509995e00c122);

    if(getdvarint(@ "hash_47b9da0c2a37475b", 0)) {
      self setclientomnvar("ui_equipment_id_health_numStowed", var_22a509995e00c122);
    }
  }

  if(quantity > 0) {
    if(!dontdropleftover) {
      baseorigin = self.origin;
      baseangles = self.angles;
      dropstruct = pickups::function_f71dd588dc4f6288();
      overridedist = pickup.overridedist;
      overrideorigin = pickup.origin;

      if(fromkiosk && isDefined(self.br_kiosk) && isDefined(self.br_kiosk.dropstruct)) {
        slotindex = self.br_kiosk br_pickups::function_ef8a0f215f5f8b92();
        self.br_kiosk.dropstruct.dropidx = slotindex;
        dropstruct = self.br_kiosk.dropstruct;
        baseorigin = self.br_kiosk.centerbottom ?? self.br_kiosk.origin;
        baseangles = self.br_kiosk.angles;
        overrideorigin = undefined;
        overridedist = undefined;
      } else if(isDefined(pickup.dropstruct)) {
        dropstruct = pickup.dropstruct;
      }

      dropinfo = pickups::getitemdroporiginandangles(dropstruct, baseorigin, baseangles, self, undefined, overridedist, undefined, undefined, overrideorigin);
      item = br_pickups::spawnpickup(pickup.scriptablename, dropinfo, quantity, 1, undefined, 0);

      if(isDefined(pickup.dropstruct)) {
        pickup.dropstruct = dropstruct;
      }

      return 0;
    } else {
      return quantity;
    }
  }

  return 0;
}

function function_39f0833282ad6f6(index, var_4151769dbb2c435a, var_ba8037d764bafa3f) {
  if(!function_b7b8a2d7ac9eb88b()) {
    return 0;
  }

  [lootid, _, _] = function_c022fc696a9c0db2(index);
  currentquantity = getquantityatbackpackindex(index);

  if(!isDefined(var_4151769dbb2c435a)) {
    var_4151769dbb2c435a = currentquantity;
  }

  newquantity = int(max(0, currentquantity - var_4151769dbb2c435a));
  thread function_d625d28b11a26654(self, index, newquantity, var_ba8037d764bafa3f);
  function_2a16a700fa75db2c(lootid);

  if(lootid == armor::function_5bc2f16f9885ef8c()) {
    var_22a509995e00c122 = armor::function_d3aa416001bf116c();
    var_3e4a8206d50c9e34 = armor::function_22290101992e4874();
    br_public::updatebrscoreboardstat("armorPlateCount", var_3e4a8206d50c9e34 + var_22a509995e00c122);

    if(getdvarint(@ "hash_47b9da0c2a37475b", 0)) {
      self setclientomnvar("ui_equipment_id_health_numStowed", var_22a509995e00c122);
    }
  }

  return lootid;
}

function function_511e6d4f61a60220(lootid) {
  if(!function_b7b8a2d7ac9eb88b()) {
    return false;
  }

  index = function_58dd112b3bffe0d3(lootid, undefined, 1);
  return isDefined(index);
}

function function_f0398a1e115d3553(lootid, quantity) {
  if(!function_b7b8a2d7ac9eb88b()) {
    return 0;
  }

  itemtype = loot::function_52cf8374c44a4ff5(lootid);

  if(itemtype == "weapon") {
    function_f7c0ab39bb3170f(self);
    return;
  }

  index = function_58dd112b3bffe0d3(lootid, undefined, 1);

  if(!isDefined(index)) {
    return 0;
  }

  function_39f0833282ad6f6(index, quantity);
  return 1;
}

function function_a1bcc9f2ad9eef33(scriptablename) {
  if(!function_b7b8a2d7ac9eb88b()) {
    return 0;
  }

  lootid = loot::function_d3e3bcaea591a6a2(scriptablename);
  removedcount = 0;

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    if(getlootidatbackpackindex(i) == lootid) {
      removedcount += getquantityatbackpackindex(i);
      function_39f0833282ad6f6(i);
    }
  }

  return removedcount;
}

function removesmallestitemstackbackpack(scriptablename, amountremoved) {
  lootid = loot::function_d3e3bcaea591a6a2(scriptablename);
  assert(isDefined(lootid), "<dev string:x1a9>");

  if(!isDefined(lootid)) {
    return;
  }

  var_b92cc403285a534f = [];

  for(i = 0; i < getplayerbackpacksize(self); i++) {
    if(getlootidatbackpackindex(i) == lootid) {
      var_b92cc403285a534f[i] = getquantityatbackpackindex(i);
    }
  }

  if(var_b92cc403285a534f.size <= 0) {
    return amountremoved;
  }

  var_911da54fd3f991a6 = tablesort(var_b92cc403285a534f);

  foreach(index in var_911da54fd3f991a6) {
    slotquantity = getquantityatbackpackindex(index);

    if(amountremoved <= slotquantity) {
      function_39f0833282ad6f6(index, amountremoved);
      return 0;
    }

    amountremoved -= slotquantity;
    function_39f0833282ad6f6(index, slotquantity);
  }

  return amountremoved;
}

function function_6aa57f97cc4e33f3(scriptablename) {
  if(!isDefined(scriptablename)) {
    return;
  }

  lootid = loot::function_d3e3bcaea591a6a2(scriptablename);
  backpacksize = getplayerbackpacksize(self);
  largeststack = -1;
  largestindex = undefined;

  for(i = 0; i < backpacksize; i++) {
    [tmplootid, quantity, _] = function_c022fc696a9c0db2(i);

    if(lootid == tmplootid && quantity > largeststack) {
      largeststack = quantity;
      largestindex = i;
    }
  }

  return [largestindex, largeststack];
}

function function_8200c6fadac262d4(scriptablename) {
  if(!isDefined(scriptablename)) {
    return false;
  }

  maxcount = function_fa36808768ac232(scriptablename);
  lootid = loot::function_d3e3bcaea591a6a2(scriptablename);
  backpacksize = getplayerbackpacksize(self);

  for(i = 0; i < backpacksize; i++) {
    [tmplootid, quantity, _] = function_c022fc696a9c0db2(i);

    if(lootid == tmplootid && quantity >= maxcount) {
      return true;
    }
  }

  return false;
}

function function_fa36808768ac232(scriptablename) {
  if(!(isDefined(scriptablename) && isDefined(level.br_pickups.var_3444316dc55e4b0a[scriptablename]))) {
    return;
  }

  return level.br_pickups.var_3444316dc55e4b0a[scriptablename];
}

function function_bb231745c730734d(scriptablename) {
  if(!(isDefined(scriptablename) && isDefined(level.br_pickups.var_33a79b2c287b7771[scriptablename]))) {
    return;
  }

  return level.br_pickups.var_33a79b2c287b7771[scriptablename];
}

function function_1c4df4a60ee9b86a(lootid) {
  currentquantity = 0;
  index = function_c167a667afff77a0(lootid);

  if(!isDefined(index)) {
    return currentquantity;
  }

  backpacksize = getplayerbackpacksize(self);

  for(i = index; i < backpacksize; i++) {
    [tmplootid, _, _] = function_c022fc696a9c0db2(i);

    if(lootid == tmplootid) {
      if(br_pickups::function_bcc6dc9b2b7365e0(lootid)) {
        currentquantity += 1;
        continue;
      }

      currentquantity = getquantityatbackpackindex(i) + currentquantity;
    }
  }

  return currentquantity;
}

function function_f901b681f79c70b9(lootid) {
  index = function_c167a667afff77a0(lootid);

  if(!isDefined(index)) {
    return 0;
  }

  if(!isDefined(self.team)) {
    return function_1c4df4a60ee9b86a(index);
  }

  teamplayers = teams::getteamdata(self.team, "players");
  teamquantity = 0;

  foreach(player in teamplayers) {
    playerquantity = player function_1c4df4a60ee9b86a(lootid);
    teamquantity += playerquantity;
  }

  return teamquantity;
}

function function_6ed807ce42209fe5(lootid) {
  if(!isDefined(lootid)) {
    return;
  }

  type = loot::function_52cf8374c44a4ff5(lootid);
  ref = loot::function_f54ecb89dfab8e8c(lootid);

  switch (type) {
    case #"hash_1cac65e1b8bf24a7":
    case #"hash_27124c6c97ccffa1":
    case #"hash_325cb2e66f67d5b9":
    case #"hash_339227cb650975db":
    case #"hash_511d3c24fcedcdb1":
    case #"hash_850999d7864fa3b4":
    case #"hash_93c71e7b6c0b81d7":
    case #"hash_ab671284a3fc4e3d":
    case #"hash_b60679835e82a584":
    case #"hash_e534fd8ec73eafb4":
      return;
    case #"hash_7d516d84d0a82f2":
      if(isDefined(level.var_621f7bbf74943efa) && isDefined(level.var_621f7bbf74943efa["onPickup"]) && isDefined(level.var_621f7bbf74943efa["onPickup"][ref])) {
        [[level.var_621f7bbf74943efa["onPickup"][ref]]](self);
      }

      return;
  }
}

function function_2a16a700fa75db2c(lootid) {
  if(!isDefined(lootid)) {
    return;
  }

  type = loot::function_52cf8374c44a4ff5(lootid);

  if(!isDefined(type)) {
    return;
  }

  ref = loot::function_f54ecb89dfab8e8c(lootid);

  switch (type) {
    case #"hash_ff2e175bfcc4f32":
    case #"hash_1cac65e1b8bf24a7":
    case #"hash_27124c6c97ccffa1":
    case #"hash_325cb2e66f67d5b9":
    case #"hash_339227cb650975db":
    case #"hash_511d3c24fcedcdb1":
    case #"hash_850999d7864fa3b4":
    case #"hash_93c71e7b6c0b81d7":
    case #"hash_ab671284a3fc4e3d":
    case #"hash_b60679835e82a584":
    case #"hash_e534fd8ec73eafb4":
      return;
    case #"hash_7d516d84d0a82f2":
      if(isDefined(level.var_621f7bbf74943efa) && isDefined(level.var_621f7bbf74943efa["onDrop"]) && isDefined(level.var_621f7bbf74943efa["onDrop"][ref])) {
        [[level.var_621f7bbf74943efa["onDrop"][ref]]](self);
      }

      return;
  }
}

function function_46da5d3784eb9b40(lootid) {
  return isDefined(function_c167a667afff77a0(lootid));
}

function function_1923cc02d05e07c5(oldequipment) {
  return arraycontains(level.var_77acd6c239c79918, oldequipment);
}

function function_c9881d78b87650af(player, slot, oldequipment) {
  if(!(isDefined(player) && isDefined(slot))) {
    return false;
  }

  if(function_1923cc02d05e07c5(oldequipment)) {
    return false;
  }

  if(getdvarint(@ "hash_ced962345ff6ecd0", 0)) {
    return false;
  }

  var_b42870ef959951f8 = undefined;
  var_3a750069e1abea5 = "";
  var_ee98adae537b0397 = 0;
  var_98d9c7223174251f = 0;

  for(packitemindex = 0; packitemindex < getplayerbackpacksize(player); packitemindex++) {
    quantity = player getquantityatbackpackindex(packitemindex);
    lootid = player getlootidatbackpackindex(packitemindex);

    if(quantity > 0 && lootid > 0) {
      type = loot::function_52cf8374c44a4ff5(lootid);
      assert(isDefined(type), "<dev string:x1df>" + lootid + "<dev string:x1e8>");

      if(type == "equipment") {
        itemref = loot::function_f54ecb89dfab8e8c(lootid);

        if(itemref == oldequipment) {
          var_b42870ef959951f8 = packitemindex;
          var_3a750069e1abea5 = itemref;
          var_ee98adae537b0397 = quantity;
          var_98d9c7223174251f = lootid;
          break;
        }

        if(!isDefined(var_b42870ef959951f8)) {
          itemslot = equipment_mp::getdefaultslot(itemref);

          if(itemslot == slot) {
            var_b42870ef959951f8 = packitemindex;
            var_3a750069e1abea5 = itemref;
            var_ee98adae537b0397 = quantity;
            var_98d9c7223174251f = lootid;
          }
        }
      }
    }
  }

  if(isDefined(var_b42870ef959951f8)) {
    player equipment_mp::giveequipment(var_3a750069e1abea5, slot);
    player equipment_mp::setequipmentammo(var_3a750069e1abea5, var_ee98adae537b0397);

    if(var_3a750069e1abea5 == "equip_hb_sensor") {
      hb_sensor_equipment::function_567ca388ed18e28c(var_ee98adae537b0397);
      function_39f0833282ad6f6(var_b42870ef959951f8);
    } else {
      equipmax = player equipment_mp::getequipmentmaxammo(var_3a750069e1abea5);
      newamount = min(equipmax, var_ee98adae537b0397);
      oldamount = getquantityatbackpackindex(var_b42870ef959951f8);
      player function_6f2fadfc318b9264(var_b42870ef959951f8, -1 * newamount);
      namespace_947907a9df1b18c7::function_b1116f6c1b474c9c(player, slot, var_98d9c7223174251f);
    }

    player setclientomnvar("ui_notify_show_minimal_hud", gettime());
    return true;
  }

  return false;
}

function function_d06e80af607e8338(victim, dropstruct) {
  backpackcontents = [];
  hasweaponcase = 0;

  for(packitemindex = 0; packitemindex < getplayerbackpacksize(victim); packitemindex++) {
    quantity = victim getquantityatbackpackindex(packitemindex);
    lootid = victim getlootidatbackpackindex(packitemindex);

    if(quantity > 0 && lootid > 0) {
      if(function_d1bdfe41ee9800f9(lootid)) {
        victim br_strongholds::function_30128ad2ab80b07d(dropstruct, victim.blacksite);
        continue;
      }

      if(isDefined(br_elite_broken_arrow::function_a246dc01c1d8e60e(lootid, 5))) {
        victim br_pickups::function_14e6129340c2ff2d(dropstruct, packitemindex, lootid);
        continue;
      }

      backpackcontents[packitemindex] = [];
      backpackcontents[packitemindex]["lootID"] = lootid;
      backpackcontents[packitemindex]["quantity"] = quantity;
    }
  }

  dogtag = undefined;

  if(getdvarint(@ "hash_6d0beef651f58a69", 0)) {
    victim br_pickups::dropdogtag(dropstruct);
  } else if(dmz_dog_tag::hasdogtag(victim)) {
    dmz_dog_tag::function_ff4a0e3c9d3674dc(victim, 0);
    dogtag = [];
    dogtag["lootID"] = dmz_dog_tag::function_d19864f8c32f315f(victim);
    dogtag["quantity"] = 1;
  }

  return [backpackcontents, hasweaponcase, dogtag];
}

function function_74094436399c71fe(victim, dogtag) {
  loadoutitems = victim function_af60747a2da55b77(1, 1);
  loadoutcontents = [];
  index = 0;
  firstweapon = 1;
  weaponslotcontents = undefined;
  weaponslotobj = undefined;
  var_f7cb5f756a346f4a = undefined;
  weapondropindex = undefined;

  if(isDefined(loadoutitems)) {
    foreach(indextype, itemtype in loadoutitems) {
      if(!itemtype.size) {
        loadoutcontents[index] = [];
        loadoutcontents[index]["lootID"] = 0;
        loadoutcontents[index]["quantity"] = 0;
        index++;
        continue;
      }

      foreach(slotindex, slot in itemtype) {
        if(!isDefined(slot) && indextype != 1) {
          loadoutcontents[index] = [];
          loadoutcontents[index]["lootID"] = 0;
          loadoutcontents[index]["quantity"] = 0;
          index++;
          continue;
        }

        lootid = slot[0];
        quantity = slot[1];

        if(!(isDefined(lootid) && isDefined(quantity))) {
          continue;
        }

        if(indextype == 1) {
          if(itemtype.size > 1) {
            if(!firstweapon) {
              weaponslotcontents = lootid;
              weaponslotobj = slot[2];
            } else {
              var_f7cb5f756a346f4a = slot[2];
              weapondropindex = slotindex;
            }

            firstweapon = 0;
          }

          continue;
        }

        loadoutcontents[index] = [];
        loadoutcontents[index]["lootID"] = lootid;
        loadoutcontents[index]["quantity"] = quantity;
        index++;
      }
    }
  }

  if(isDefined(dogtag)) {
    loadoutcontents[8] = [];
    loadoutcontents[8]["lootID"] = dogtag["lootID"];
    loadoutcontents[8]["quantity"] = dogtag["quantity"];
    index++;
  }

  if(isDefined(victim.var_c76f30f749911ef)) {
    loadoutcontents[9] = [];
    loadoutcontents[9]["lootID"] = victim.backpackid;
    loadoutcontents[9]["quantity"] = 1;
    index++;
  }

  var_d80f548b9b26d1fb = undefined;
  return [loadoutcontents, weaponslotobj, weaponslotcontents, var_d80f548b9b26d1fb, var_f7cb5f756a346f4a, weapondropindex];
}

function function_966bd6b9b374c712(victim, dropstruct) {
  if(victim.extracted) {
    return;
  }

  [backpackcontents, hasweaponcase, dogtag] = function_d06e80af607e8338(victim, dropstruct);
  [loadoutcontents, var_9185433e2ad9ec33, var_38135a805694e23b, var_d770d062d2277817, var_f7cb5f756a346f4a, weapondropindex] = function_74094436399c71fe(victim, dogtag);

  if(backpackcontents.size > 0 || loadoutcontents.size > 0) {
    if(level.uselootablecorpse && game_utility_mp::isteamreviveenabled() && !getdvarint(@ "scr_test_backpack", 0)) {
      weaponslotcontents = undefined;
      weaponslotobj = undefined;
      weaponslotclip = undefined;
      var_655fababc6344d9f = undefined;
      var_d80f548b9b26d1fb = undefined;
      var_e595072846ee89cd = undefined;
      var_57e4f32ca2ab5da8 = undefined;

      if(function_787d2ebb0cc2e86f(victim)) {
        weaponslotcontents = function_2a1febd848e9d620(victim);
        weaponslotobj = function_3b4976a12ea5037b(victim);
        weaponslotclip = victim.weaponslotclip ?? weaponclipsize(weaponslotobj);

        if(weapon::isakimbo(weaponslotobj)) {
          var_57e4f32ca2ab5da8 = victim.var_ee5ceae7ad99228 ?? weaponclipsize(weaponslotobj);
        }

        if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
          var_e595072846ee89cd = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 2);
        }

        if(weaponslotobj.hasalternate) {
          weaponalt = weaponslotobj getaltweapon();
          var_655fababc6344d9f = victim.var_655fababc6344d9f ?? weaponclipsize(weaponalt);
        }
      }

      var_280e5815dca53303 = undefined;

      if(namespace_947907a9df1b18c7::function_926a8f8643d34690() && isDefined(var_9185433e2ad9ec33) && isDefined(var_38135a805694e23b)) {
        var_280e5815dca53303 = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 1);
      }

      namespace_3d7a3a075e03c757::function_68530aaf19ab95f3(victim, backpackcontents, 6, undefined, weaponslotcontents, weaponslotobj, weaponslotclip, var_655fababc6344d9f, var_d80f548b9b26d1fb, hasweaponcase, loadoutcontents, var_38135a805694e23b, var_9185433e2ad9ec33, var_e595072846ee89cd, var_280e5815dca53303, var_d770d062d2277817, var_57e4f32ca2ab5da8);
    } else {
      dropinfo = pickups::getitemdroporiginandangles(dropstruct, victim.origin, victim.angles, victim);
      teamindex = function_f02c63b99c9614c9(level.allteamnamelist, victim.team);
      squadindex = victim.sessionuimemberindex;

      if(squadindex < 0 && isDefined(victim.var_64f4581741c21af7)) {
        squadindex = victim.var_64f4581741c21af7;
      }

      spawnedbackpack = victim br_pickups::spawnpickup(function_f01e74b7f0c54677(self.attached_bag), dropinfo, 1, undefined, undefined, undefined, teamindex, squadindex);

      if(isDefined(spawnedbackpack)) {
        if(level.var_eda7b39474060e6) {
          spawnedbackpack.criticalitem = 1;
        } else if(game_utility::getgametype() == "resurgence") {
          thread function_e9b807a15a8c58e5(spawnedbackpack);
        } else {
          thread function_22538cc7bbfaead5(spawnedbackpack);
        }

        spawnedbackpack.contents = backpackcontents;
        spawnedbackpack.loadoutcontents = loadoutcontents;

        if(function_787d2ebb0cc2e86f(victim)) {
          spawnedbackpack.weaponslotcontents = function_2a1febd848e9d620(victim);
          spawnedbackpack.weaponslotobj = function_3b4976a12ea5037b(victim);
          spawnedbackpack.weaponslotclip = victim.weaponslotclip ?? weaponclipsize(spawnedbackpack.weaponslotobj);

          if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
            spawnedbackpack.metadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 2);
          }

          if(spawnedbackpack.weaponslotobj.hasalternate) {
            weaponalt = spawnedbackpack.weaponslotobj getaltweapon();
            spawnedbackpack.var_655fababc6344d9f = victim.var_655fababc6344d9f ?? weaponclipsize(weaponalt);
          }

          if(weapon::isakimbo(spawnedbackpack.weaponslotobj)) {
            spawnedbackpack.var_ee5ceae7ad99228 = victim.var_ee5ceae7ad99228 ?? weaponclipsize(spawnedbackpack.weaponslotobj);
          }
        }

        spawnedbackpack.containertype = 6;
        spawnedbackpack.owner = victim;
        spawnedbackpack.backpacksize = getplayerbackpacksize(victim);
        victim.var_a883ec236391a6bf = spawnedbackpack;

        if(isDefined(var_9185433e2ad9ec33) && isDefined(var_38135a805694e23b)) {
          spawnedbackpack.var_64df982caf48609c = var_38135a805694e23b;
          spawnedbackpack.var_9185433e2ad9ec33 = var_9185433e2ad9ec33;
          spawnedbackpack.var_d770d062d2277817 = var_d770d062d2277817;
          spawnedbackpack.var_83d5ec579c0923f0 = victim getweaponammoclip(var_9185433e2ad9ec33);
          spawnedbackpack.var_d5f1431744f9428c = victim getweaponammoclip(var_9185433e2ad9ec33, "left");

          if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
            spawnedbackpack.var_962180b9fb127fd7 = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 1);
          }
        }

        foreach(item in spawnedbackpack.contents) {
          utility::callsharedfunc(item["lootID"], #"hash_9f56ee5ad640666b", spawnedbackpack, victim);
        }
      }
    }
  }

  if(isDefined(victim.attached_bag) && !level.uselootablecorpse) {
    victim backpack::detachbag();
  }

  if(isDefined(var_f7cb5f756a346f4a) && br_pickups::shoulddropbrprimary(var_f7cb5f756a346f4a, victim)) {
    newweapondrop = br_pickups::dropbrweapon(var_f7cb5f756a346f4a, dropstruct);

    if(isDefined(newweapondrop)) {
      if(level.var_eda7b39474060e6) {
        newweapondrop.criticalitem = 1;
      } else {
        thread function_22538cc7bbfaead5(newweapondrop);
      }

      if(isDefined(newweapondrop.var_48da44f99291b04a)) {
        victim.var_37cd7f847541be2d = newweapondrop.var_48da44f99291b04a;
      }

      if(isDefined(weapondropindex) && namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
        newweapondrop.metadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, weapondropindex);
      }

      victim.var_1f118d02fac7e8eb = newweapondrop;
    }
  }

  if(function_66b3b70a06d417(victim)) {
    victim.var_4a8058894fecbe92 = backpackcontents;
  }

  if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
    namespace_947907a9df1b18c7::function_9ffc5abb3b50d97d(victim);
  }
}

function function_22538cc7bbfaead5(item) {
  item endon(#"death");
  level endon(#"game_ended");
  item.criticalitem = 1;
  wait getdvarint(@ "hash_2b4f8183903e67ef", 180);

  if(!isDefined(item)) {
    return;
  }

  item.criticalitem = undefined;
}

function function_89372de057456bf3(victim, dropstruct) {
  backpackcontents = [];
  var_d732d9fb3715dcb = 0;
  hasweaponcase = 0;

  for(packitemindex = 0; packitemindex < getplayerbackpacksize(victim); packitemindex++) {
    quantity = victim getquantityatbackpackindex(packitemindex);
    lootid = victim getlootidatbackpackindex(packitemindex);

    if(quantity > 0 && lootid > 0) {
      if(dmz_dog_tag::function_7b2fcbd8d8d2e2a3(lootid)) {
        dropinfo = pickups::getitemdroporiginandangles(dropstruct, victim.origin, victim.angles, victim);
        scriptable = loot::getscriptablefromlootid(lootid);
        br_pickups::spawnpickup(scriptable, dropinfo, quantity, 0, undefined, 0);
        continue;
      }

      if(function_d1bdfe41ee9800f9(lootid)) {
        victim br_strongholds::function_30128ad2ab80b07d(dropstruct, victim.blacksite);
        continue;
      }

      if(isDefined(br_elite_broken_arrow::function_a246dc01c1d8e60e(lootid, 5))) {
        victim br_pickups::function_14e6129340c2ff2d(dropstruct, packitemindex, lootid);
        continue;
      }

      backpackcontents[packitemindex] = [];
      backpackcontents[packitemindex]["lootID"] = lootid;
      backpackcontents[packitemindex]["quantity"] = quantity;

      if(function_9ccb694d6c161351(lootid)) {
        hasweaponcase = 1;
      }

      var_d732d9fb3715dcb++;
    }
  }

  if(level.var_29494481caeebcbc && level.var_45a89e982ebc0183) {
    if(function_787d2ebb0cc2e86f(victim)) {
      var_d732d9fb3715dcb++;
    }
  }

  if(dmz_dog_tag::hasdogtag(victim)) {
    var_be594f31ef60272b = dmz_dog_tag::function_a084b2fcf3307a37(victim);
    dropinfo = pickups::getitemdroporiginandangles(dropstruct, victim.origin, victim.angles, victim);
    spawneddogtag = br_pickups::spawnpickup(var_be594f31ef60272b, dropinfo, 1, 0, undefined, 0);

    if(isDefined(spawneddogtag)) {
      dmz_dog_tag::function_ff4a0e3c9d3674dc(victim, 0);
      victim.dogtag = spawneddogtag;

      if(isDefined(victim.var_d5e836adfb09a0ef)) {
        victim.var_d5e836adfb09a0ef[victim.var_d5e836adfb09a0ef.size] = spawneddogtag;
      }
    }

    if(isDefined(level.var_cd27949416787694) && isDefined(level.var_cd27949416787694.var_5b2415e555a89a01)) {
      [[level.var_cd27949416787694.var_5b2415e555a89a01]](victim);
    }
  }

  if(var_d732d9fb3715dcb > 0) {
    if(level.uselootablecorpse && game_utility_mp::isteamreviveenabled()) {
      weaponslotcontents = undefined;
      weaponslotobj = undefined;
      weaponslotclip = undefined;
      var_655fababc6344d9f = undefined;
      var_d80f548b9b26d1fb = undefined;
      var_e595072846ee89cd = undefined;
      var_ee5ceae7ad99228 = undefined;

      if(function_787d2ebb0cc2e86f(victim)) {
        weaponslotcontents = function_2a1febd848e9d620(victim);
        weaponslotobj = function_3b4976a12ea5037b(victim);
        weaponslotclip = victim.weaponslotclip ?? weaponclipsize(weaponslotobj);

        if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
          var_e595072846ee89cd = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 2);
        }

        if(weaponslotobj.hasalternate) {
          weaponalt = weaponslotobj getaltweapon();
          var_655fababc6344d9f = victim.var_655fababc6344d9f ?? weaponclipsize(weaponalt);
        }

        if(weapon::isakimbo(weaponslotobj)) {
          var_ee5ceae7ad99228 = victim.var_ee5ceae7ad99228 ?? weaponclipsize(weaponslotobj);
        }
      }

      namespace_3d7a3a075e03c757::function_68530aaf19ab95f3(victim, backpackcontents, 6, undefined, weaponslotcontents, weaponslotobj, weaponslotclip, var_655fababc6344d9f, var_d80f548b9b26d1fb, hasweaponcase, undefined, undefined, undefined, var_e595072846ee89cd, undefined, undefined, var_ee5ceae7ad99228);
    } else {
      dropinfo = pickups::getitemdroporiginandangles(dropstruct, victim.origin, victim.angles, victim);
      teamindex = function_f02c63b99c9614c9(level.allteamnamelist, victim.team);
      squadindex = victim.sessionuimemberindex;
      spawnedbackpack = br_pickups::spawnpickup(function_f01e74b7f0c54677(self.attached_bag), dropinfo, 1, undefined, undefined, undefined, teamindex, squadindex);

      if(isDefined(spawnedbackpack)) {
        spawnedbackpack.contents = backpackcontents;

        if(level.var_29494481caeebcbc && level.var_45a89e982ebc0183) {
          if(function_787d2ebb0cc2e86f(victim)) {
            spawnedbackpack.weaponslotcontents = function_2a1febd848e9d620(victim);
            spawnedbackpack.weaponslotobj = function_3b4976a12ea5037b(victim);
            spawnedbackpack.weaponslotclip = victim.weaponslotclip ?? weaponclipsize(spawnedbackpack.weaponslotobj);

            if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
              spawnedbackpack.metadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 2);
            }

            if(spawnedbackpack.weaponslotobj.hasalternate) {
              weaponalt = spawnedbackpack.weaponslotobj getaltweapon();
              spawnedbackpack.var_655fababc6344d9f = victim.var_655fababc6344d9f ?? weaponclipsize(weaponalt);
            }

            if(weapon::isakimbo(spawnedbackpack.weaponslotobj)) {
              spawnedbackpack.var_ee5ceae7ad99228 = victim.var_ee5ceae7ad99228 ?? weaponclipsize(spawnedbackpack.weaponslotobj);
            }
          }
        }

        spawnedbackpack.containertype = 6;
        spawnedbackpack.owner = victim;
        victim.var_a883ec236391a6bf = spawnedbackpack;

        foreach(item in spawnedbackpack.contents) {
          utility::callsharedfunc(item["lootID"], #"hash_9f56ee5ad640666b", spawnedbackpack, victim);
        }
      }
    }
  }

  if(isDefined(victim.attached_bag) && !level.uselootablecorpse) {
    victim backpack::detachbag();
  }
}

function function_7ee02b5481912409(victim, dropstruct) {
  victim.var_d5e836adfb09a0ef = victim function_af60747a2da55b77();

  if(level.var_32411caa1b74d35c && isDefined(victim.var_d5e836adfb09a0ef)) {
    bagmodel = victim.attached_bag;

    if(!isDefined(bagmodel)) {
      bagmodel = "brloot_backpack";
    }

    loadoutcontents = [];
    index = 0;
    firstweapon = 1;
    weaponslotcontents = undefined;
    weaponslotobj = undefined;

    foreach(indextype, itemtype in victim.var_d5e836adfb09a0ef) {
      if(!itemtype.size) {
        continue;
      }

      foreach(slot in itemtype) {
        if(!isDefined(slot)) {
          continue;
        }

        lootid = slot[0];
        quantity = slot[1];

        if(!lootid || !quantity) {
          continue;
        }

        if(indextype == 1) {
          if(itemtype.size > 1) {
            if(!firstweapon) {
              weaponslotcontents = lootid;
              weaponslotobj = slot[2];
            }

            firstweapon = 0;
          }

          continue;
        }

        loadoutcontents[index] = [];
        loadoutcontents[index]["lootID"] = lootid;
        loadoutcontents[index]["quantity"] = quantity;
        index++;
      }
    }

    if(loadoutcontents.size > 0) {
      dropinfo = pickups::getitemdroporiginandangles(dropstruct, victim.origin, victim.angles, victim);
      teamindex = function_f02c63b99c9614c9(level.allteamnamelist, victim.team);
      squadindex = victim.sessionuimemberindex;
      loadoutbackpack = br_pickups::spawnpickup(function_f01e74b7f0c54677(bagmodel), dropinfo, 1, undefined, undefined, undefined, teamindex, squadindex);

      if(!isDefined(loadoutbackpack)) {
        return;
      }

      if(isDefined(weaponslotcontents) && isDefined(weaponslotobj)) {
        loadoutbackpack.weaponslotcontents = weaponslotcontents;
        loadoutbackpack.weaponslotobj = weaponslotobj;

        if(namespace_947907a9df1b18c7::function_926a8f8643d34690()) {
          loadoutbackpack.metadata = namespace_947907a9df1b18c7::function_6a05cf5689058e1f(self, 1);
        }
      }

      loadoutbackpack.contents = loadoutcontents;
      loadoutbackpack.containertype = 6;
      loadoutbackpack.owner = victim;
      victim.var_7389c8904dba82f7 = loadoutbackpack;
    }
  }
}

function function_ec61d7588b044316(player, lootid, quantity, indexlength) {
  dropstruct = pickups::function_f71dd588dc4f6288();
  dropinfo = pickups::getitemdroporiginandangles(dropstruct, player.origin, player.angles, player);
  teamindex = function_f02c63b99c9614c9(level.allteamnamelist, player.team);
  squadindex = player.sessionuimemberindex;
  spawnedbackpack = br_pickups::spawnpickup(function_f01e74b7f0c54677(self.attached_bag), dropinfo, 1, undefined, undefined, undefined, teamindex, squadindex);

  if(isDefined(spawnedbackpack)) {
    backpackcontents = [];

    for(var_f4d0d32878a4ec21 = 0; var_f4d0d32878a4ec21 < indexlength; var_f4d0d32878a4ec21++) {
      backpackcontents[var_f4d0d32878a4ec21] = [];
      backpackcontents[var_f4d0d32878a4ec21]["lootID"] = lootid;
      backpackcontents[var_f4d0d32878a4ec21]["quantity"] = quantity;
    }

    spawnedbackpack.contents = backpackcontents;
    spawnedbackpack.containertype = 6;
    spawnedbackpack.owner = player;
  }
}

function function_f01e74b7f0c54677(xmodelname) {
  if(isDefined(xmodelname)) {
    switch (xmodelname) {
      case #"hash_dca6f419e607e1f7":
        return "brloot_backpack_player_small";
      case #"hash_d9938108fa8eb85f":
        return "brloot_backpack_player_medium";
      case #"hash_e3731b91d944f82f":
        return "brloot_backpack_player_large";
      case #"hash_e6d61aa8716cb5e3":
        return "brloot_backpack_player_secure";
      case #"hash_1dc65c7b5858c244":
        return "brloot_backpack_player_scav";
    }
  }

  return "brloot_backpack";
}

function function_269d933ef7b39d72(player) {
  var_6d9ba0f7d86e7134 = function_677447af306a9120(player);

  if(var_6d9ba0f7d86e7134 != 0) {
    backpacktype = function_3e0bcfe5e9c5bd35(var_6d9ba0f7d86e7134);

    switch (backpacktype) {
      case 1:
        return "parts_backpack_inventory_medium";
      case 2:
        return "parts_backpack_inventory_large";
      case 3:
        return "dmz_backpack_secured";
      case 4:
        return "dmz_backpack_scavenger";
      default:
        return "parts_backpack_inventory_small";
    }

    return "parts_backpack_inventory_small";
  }

  size = getplayerbackpacksize(player);

  switch (size) {
    case 5:
      return "parts_backpack_inventory_small";
    case 7:
      return "parts_backpack_inventory_medium";
    case 9:
      return "parts_backpack_inventory_large";
    case 11:
      return "dmz_backpack_scavenger";
    default:
      return "parts_backpack_inventory_small";
  }

  return "parts_backpack_inventory_small";
}

function function_52727e682b6bb2d3(lootname) {
  if(!isDefined(lootname)) {
    return 5;
  }

  switch (lootname) {
    case #"hash_75ca97f27fab119c":
      return 7;
    case #"hash_5cdbaa0bf3e5ebfe":
      return 9;
    case #"hash_7e7616dbf5a436f2":
      return 5;
    case #"hash_c2b5d7ec929a9d4a":
      return 11;
    default:
      break;
  }

  return 5;
}

function function_4360250f13201aee(size) {
  if(isDefined(size)) {
    switch (size) {
      case 5:
        return;
      case 7:
        return loot::function_d3e3bcaea591a6a2("brloot_backpack_medium");
      case 9:
        return loot::function_d3e3bcaea591a6a2("brloot_backpack_large");
      default:
        break;
    }
  }
}

function function_3e0bcfe5e9c5bd35(lootid) {
  if(!isDefined(lootid)) {
    return 0;
  }

  scriptablename = loot::getscriptablefromlootid(lootid);

  if(!isDefined(scriptablename)) {
    return 0;
  }

  switch (scriptablename) {
    case #"hash_75ca97f27fab119c":
      return 1;
    case #"hash_5cdbaa0bf3e5ebfe":
      return 2;
    case #"hash_7e7616dbf5a436f2":
      return 3;
    case #"hash_c2b5d7ec929a9d4a":
      return 4;
    default:
      return 0;
  }

  return 0;
}

function function_66b3b70a06d417(player) {
  if(player.extracted) {
    return function_4a6fe0e5b26a561d(player);
  }

  return (function_4a6fe0e5b26a561d(player) || player.var_43af94eb90e19dfa) && getdvarint(@ "hash_ff574f42cbb4f9f7", 1);
}

function function_4a6fe0e5b26a561d(player) {
  var_6d9ba0f7d86e7134 = function_677447af306a9120(player);

  if(var_6d9ba0f7d86e7134 == 0) {
    return false;
  }

  var_a34ea5577d202618 = loot::function_d3e3bcaea591a6a2("brloot_backpack_secure");

  if(!isDefined(var_a34ea5577d202618)) {
    return false;
  }

  return var_6d9ba0f7d86e7134 == var_a34ea5577d202618;
}

function function_677447af306a9120(player) {
  if(!isDefined(player.backpackid)) {
    return 0;
  }

  return player.backpackid;
}

function function_ea8b0d4fb96856a5(lootid) {
  backpackname = loot::getscriptablefromlootid(lootid);

  if(!isDefined(backpackname)) {
    backpackname = loot::function_f54ecb89dfab8e8c(lootid);
  }

  return backpackname;
}

function isbackpackinventoryenabled() {
  if(!isDefined(level.noinventory)) {
    return false;
  }

  if(!namespace_a974e4dd85555bc2::function_831861a029b85f4c()) {
    return false;
  }

  if(!level.noinventory) {
    return true;
  }

  return false;
}

function function_2fb5a15297b837d7(itemname) {
  var_7bd99e1c7579e4f4 = isbackpackinventoryenabled();

  if(var_7bd99e1c7579e4f4 && utility::issharedfuncdefined(#"gametype", #"lootallowedinbackpack")) {
    var_7bd99e1c7579e4f4 = utility::callsharedfunc(#"gametype", #"lootallowedinbackpack", itemname);
  }

  return var_7bd99e1c7579e4f4;
}

function function_a073e760594105c6(player) {
  for(weaponindex = 0; weaponindex < 3; weaponindex++) {
    var_e281cbb02eb921e1 = br_pickups::function_5ef22d170cdde55e(player, weaponindex);

    if(isDefined(var_e281cbb02eb921e1) && !weapon::isfistsonly(var_e281cbb02eb921e1) && !weapon::isgunlessweapon(var_e281cbb02eb921e1)) {
      rootname = weapon::getweaponrootname(var_e281cbb02eb921e1);

      if(rootname != "none") {
        return true;
      }
    }
  }

  return false;
}

function function_7efe1c7f7b48fea7(itemtype, itemindex, var_5a243e377908307f, var_29cb73c63100f914, getsingle) {
  var_5a243e377908307f = istrue(var_5a243e377908307f);

  switch (itemtype) {
    case 0:
      if(level.var_2be71dc0ef8c6dc2) {
        plundercount = 0;

        if(isDefined(self.plundercount) && self.plundercount > 0) {
          plundercount = br_pickups::getquickdropplundercount(!istrue(getsingle));
        }

        if(plundercount <= 0) {
          if(var_5a243e377908307f) {
            return [8395, 0];
          } else {
            return;
          }
        }

        if(!var_29cb73c63100f914) {
          br_plunder::playersetplundercount(0);
        }

        return [8395, plundercount];
      }

      dropinfo = br_plunder::function_45807c0351387038();
      var_a6085d27206e04f0 = dropinfo.var_a6085d27206e04f0;
      var_f8cbc86c55703cf4 = dropinfo.var_f8cbc86c55703cf4;

      if(utility::issharedfuncdefined(#"gametype", #"hash_ddcd32d167d46c69")) {
        [var_a6085d27206e04f0, var_f8cbc86c55703cf4] = utility::callsharedfunc(#"gametype", #"hash_ddcd32d167d46c69", var_a6085d27206e04f0, var_f8cbc86c55703cf4);
      }

      self.plundercountondeath = var_a6085d27206e04f0;
      br_plunder::playersetplundercount(var_a6085d27206e04f0);

      if(var_f8cbc86c55703cf4 <= 0) {
        if(var_5a243e377908307f) {
          return [8395, 0];
        } else {
          return;
        }
      }

      return [8395, var_f8cbc86c55703cf4];
    case 1:
      if(itemindex == 2) {
        if(!function_787d2ebb0cc2e86f(self)) {
          return [0, 0, undefined];
        }

        lootid = self getplayerdata(level.var_6f9b00680ed002d8, "dmzWeapon", "lootItemID");
        var_f7cb5f756a346f4a = function_3b4976a12ea5037b(self);
        return [lootid, self getweaponammoclip(var_f7cb5f756a346f4a), var_f7cb5f756a346f4a];
      }

      var_f7cb5f756a346f4a = br_pickups::function_5ef22d170cdde55e(self, itemindex);

      if(!isDefined(var_f7cb5f756a346f4a)) {
        if(var_5a243e377908307f) {
          return [0, 0, undefined];
        } else {
          return;
        }
      }

      rootname = weapon::getweaponrootname(var_f7cb5f756a346f4a);
      variantid = var_f7cb5f756a346f4a.variantid;

      if(!isDefined(var_f7cb5f756a346f4a.variantid)) {
        variantid = 0;
      }

      lootid = weapon::getweaponlootid(var_f7cb5f756a346f4a);
      return [lootid, self getweaponammoclip(var_f7cb5f756a346f4a), var_f7cb5f756a346f4a];
    case 10:
      return function_c022fc696a9c0db2(itemindex);
    case 2:
      slot = equipment_mp::function_b1928e5713e81b5e(itemindex);

      if(!isDefined(self.equipment[slot])) {
        if(var_5a243e377908307f) {
          return [0, 0];
        } else {
          return;
        }
      }

      ref = self.equipment[slot];
      var_f7e41c4e8421f7d3 = function_f02c63b99c9614c9(level.br_pickups.br_equipname, self.equipment[slot]);
      lootid = loot::function_d3e3bcaea591a6a2(var_f7e41c4e8421f7d3);
      ammocount = 0;

      if(ref == "equip_hb_sensor") {
        ammocount = hb_sensor_equipment::function_4bae610387dbbea0();
      } else if(getsingle) {
        ammocount = 1;
      } else {
        ammocount = equipment_mp::getequipmentslotammo(slot);
      }

      return [lootid, ammocount];
    case 3:
      if(!isDefined(self.streakdata.streaks[1])) {
        if(var_5a243e377908307f) {
          return [0, 0];
        } else {
          return;
        }
      }

      scriptable = level.br_pickups.var_5515c706eaccd3[self.streakdata.streaks[1].streakname];
      lootid = loot::function_d3e3bcaea591a6a2(scriptable);
      return [lootid, 1];
    case 4:
      if(!isDefined(self.equipment["super"])) {
        if(var_5a243e377908307f) {
          return [0, 0];
        } else {
          return;
        }
      }

      var_f7e41c4e8421f7d3 = function_f02c63b99c9614c9(level.br_pickups.br_equipname, self.equipment["super"]);
      lootid = loot::function_d3e3bcaea591a6a2(var_f7e41c4e8421f7d3);
      ammocount = br_pickups::function_d743bcc9a06c3bb2();

      if(isDefined(ammocount) && ammocount == 0) {
        if(self.var_33129007db246c94 || supers_mp::function_31f00fe6e0334d03() && supers_mp::issuperready()) {
          ammocount = 1;
        }
      }

      if(!isDefined(ammocount)) {
        ammocount = 0;
      }

      return [lootid, ammocount];
    case 6:
      headgeartype = self.headgeartype;

      if(!br_headgear::hasheadgear(headgeartype, self) || self.var_e6e238756ba13f0c) {
        if(var_5a243e377908307f) {
          return [0, 0];
        } else {
          return;
        }
      }

      headgearref = br_headgear::function_6435617c4427123a(headgeartype, self);
      lootid = loot::function_d3e3bcaea591a6a2(headgearref);
      quantity = br_headgear::function_d26be71b65916bb0(headgeartype, self);
      return [lootid, quantity];
    case 7:
      if(!laststand::hasselfrevivetoken()) {
        if(var_5a243e377908307f) {
          return [0, 0];
        } else {
          return;
        }
      }

      if(game_utility::getgametype() == "resurgence") {
        if(level.br_circle.circleindex == 0) {
          if(!isDefined(self.var_1dfdbc5526b5bef5)) {
            self.var_1dfdbc5526b5bef5 = 1;

            if(var_5a243e377908307f) {
              return [0, 0];
            } else {
              return;
            }
          }
        }
      }

      var_211800d4a92a5adb = br_public::function_a62f204c9c901e6f(self);
      lootid = loot::function_d3e3bcaea591a6a2(var_211800d4a92a5adb);
      return [lootid, 1];
    case 13:
      if(var_5a243e377908307f) {
        return [0, 0];
      } else {
        return;
      }
    default:
      assertmsg("<dev string:x203>" + itemtype);
      return;
  }
}

function getplayerbackpacksize(player) {
  backpacksize = function_51749caf406febcf(player);

  if(isDefined(backpacksize)) {
    return backpacksize;
  }

  return 0;
}

function function_51749caf406febcf(player) {
  if(level.var_34f728a694b965f7) {
    return level.var_415fc308a7faccd9;
  }

  if(!(isDefined(level.var_6f9b00680ed002d8) && isDefined(level.backpacksize))) {
    return;
  }

  if(isbot(player)) {
    return common_inventory::function_ddf98332913ae51();
  }

  return player getplayerdata(level.var_6f9b00680ed002d8, level.backpacksize);
}

function function_7fcce769f23a1428(player, size, var_756e9aa2b7f492de, backpackid) {
  player.backpackid = backpackid;

  if(!isDefined(backpackid)) {
    player.backpackid = function_4360250f13201aee(size);
  }

  backpacktype = function_3e0bcfe5e9c5bd35(player.backpackid);
  player setclientomnvar("ui_loot_backpack_type", backpacktype);
  player setplayerdata(level.var_6f9b00680ed002d8, level.backpacksize, size);
  player setplayerdata(level.var_6f9b00680ed002d8, "backpackSize", size);

  if(var_756e9aa2b7f492de) {
    return;
  }

  var_71057ccb7dc45dc0 = function_269d933ef7b39d72(player);
  player backpack::attachbag(var_71057ccb7dc45dc0);
}

function function_c0277b9c26d57ffc(player, currentsize, backpackname) {
  dropstruct = pickups::function_f71dd588dc4f6288();

  for(i = currentsize; i < 11; i++) {
    [lootid, quantity, _] = function_c022fc696a9c0db2(i);

    if(!(isDefined(lootid) && isDefined(quantity))) {
      continue;
    }

    if(lootid == 0 || quantity == 0) {
      continue;
    }

    br_pickups::function_1c6552d4cf849261(player, 10, i, 1);
  }

  if(!function_345a6d7c5fc381ea(backpackname) && function_787d2ebb0cc2e86f(player)) {
    br_pickups::quickdropweapon(player, 1, 2);
  }
}

function function_345a6d7c5fc381ea(backpackname) {
  if(!isDefined(backpackname)) {
    return false;
  }

  switch (backpackname) {
    case #"hash_5cdbaa0bf3e5ebfe":
    case #"hash_75ca97f27fab119c":
      return true;
    case #"hash_7e7616dbf5a436f2":
    case #"hash_c2b5d7ec929a9d4a":
      return false;
    default:
      return false;
  }

  return false;
}

function function_3e818c02bf6469d3(player, onconnect) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  while(namespace_947907a9df1b18c7::function_926a8f8643d34690() && !self function_bcc29d70f0e86b37()) {
    waitframe();
  }

  restored = namespace_947907a9df1b18c7::function_41b9f29c838850e9(player, onconnect);

  if(!level.var_34f728a694b965f7) {
    backpacksize = getplayerbackpacksize(player);
    backpackid = restored ? player.backpackid : undefined;
    function_7fcce769f23a1428(player, backpacksize, 1, backpackid);
  }

  flags::function_2f3408423ccc9b2e("prematch_done");
  restored = namespace_947907a9df1b18c7::function_de26efb0d098172f(player);
}

function function_af60747a2da55b77(doublebackpack, var_5a243e377908307f, var_29cb73c63100f914) {
  loadoutcontents = [];
  loadoutcontents[0] = [];
  loadoutcontents[0][0] = function_7efe1c7f7b48fea7(0, 0, var_5a243e377908307f, var_29cb73c63100f914);
  loadoutcontents[1] = [];
  loadoutcontents[1][0] = function_7efe1c7f7b48fea7(1, 0, var_5a243e377908307f);
  loadoutcontents[1][1] = function_7efe1c7f7b48fea7(1, 1, var_5a243e377908307f);
  loadoutcontents[2] = [];
  loadoutcontents[2][0] = function_7efe1c7f7b48fea7(2, 0, var_5a243e377908307f);
  loadoutcontents[2][1] = function_7efe1c7f7b48fea7(2, 1, var_5a243e377908307f);
  loadoutcontents[2][2] = function_7efe1c7f7b48fea7(2, 2, var_5a243e377908307f);
  loadoutcontents[3] = [];

  if(doublebackpack) {
    loadoutcontents[3][0] = function_7efe1c7f7b48fea7(3, 0, var_5a243e377908307f);
  }

  loadoutcontents[4] = [];
  loadoutcontents[4][0] = function_7efe1c7f7b48fea7(4, 0, var_5a243e377908307f);

  if(doublebackpack) {
    loadoutcontents[6] = [];
    loadoutcontents[6][0] = function_7efe1c7f7b48fea7(6, 0, var_5a243e377908307f);
    loadoutcontents[7] = [];
    loadoutcontents[7][0] = function_7efe1c7f7b48fea7(7, 0, var_5a243e377908307f);
  }

  return loadoutcontents;
}

function function_82aa3e95249d3364(player) {
  if(!level.var_eda7b39474060e6 || namespace_947907a9df1b18c7::function_926a8f8643d34690() || level.var_82aa3e95249d3364) {
    player function_c0b169f62dbfe988();
    function_41f1acd3a22c850e(player);
    function_7fcce769f23a1428(player, 5, 1);
    player setplayerdata(level.var_6f9b00680ed002d8, "dmzPlateCarrierLevel", 1);
    function_41f1acd3a22c850e(player);
  }
}

function function_387c873743af544a(itemtype) {
  if(!isDefined(itemtype)) {
    return false;
  }

  itemtype = getxhash(itemtype);
  return itemtype == #"plunder" || itemtype == #"valuable" || itemtype == #"personal" || itemtype == #"dogtag";
}

function function_e9b807a15a8c58e5(backpack) {
  if(isDefined(self.dropped_backpack)) {
    self.dropped_backpack.criticalitem = undefined;
    self.dropped_backpack notify(#"hash_4bafc5ece88ac90");
  }

  self.dropped_backpack = backpack;
  self.dropped_backpack.criticalitem = 1;
  self.dropped_backpack thread backpack_empty_watcher();
}

function backpack_empty_watcher() {
  level endon(#"game_ended");
  self endon(#"hash_4bafc5ece88ac90");

  while(isDefined(self) && !isDefined(self.loadoutcontents)) {
    wait 0.05;
  }

  while(isDefined(self) && isDefined(self.loadoutcontents)) {
    b_empty = 1;

    for(i = 0; i < self.loadoutcontents.size - 1; i++) {
      if(self.loadoutcontents[i]["quantity"]) {
        b_empty = 0;
      }
    }

    if(b_empty) {
      self.criticalitem = undefined;
      return;
    }

    wait 1;
  }
}

function function_86f211f994ea95a3(itemsonspawn, quantity = 1) {
  items = strtok(itemsonspawn, ",");

  foreach(itemname in items) {
    backpackindex = getavailabledmzbackpackindex();

    if(!isDefined(backpackindex)) {
      break;
    }

    fakepickup = spawnStruct();
    fakepickup.scriptablename = itemname;
    fakepickup.count = quantity;
    lootid = loot::function_d3e3bcaea591a6a2(fakepickup.scriptablename);
    additemtobackpack(lootid, fakepickup);
  }
}