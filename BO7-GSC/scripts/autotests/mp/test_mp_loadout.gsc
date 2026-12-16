/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_loadout.gsc
****************************************************/

#using script_1ade2fa7cae9593d;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\validation;

#namespace test_mp_loadout;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_loadout.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout.gsc", 45);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  testcases = function_c8b39bada1a18f12();
  autotests::function_4ddb63d6ba60493b("Weapon validation works");
  var_e0643153a905428 = player function_4a06ce3f3e6b5e5(testcases) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Weapon validation works", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout.gsc", 48);
  autotests::function_6bea76bb2060a98a("Weapon validation works");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  testcases = function_86b8e588938f4e09();
  autotests::function_4ddb63d6ba60493b("Attachment validation works");
  var_e0643153a905428 = player function_28a69989244bc4ef(testcases) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Attachment validation works", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout.gsc", 51);
  autotests::function_6bea76bb2060a98a("Attachment validation works");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  testcases = function_8f4709154c296741();
  autotests::function_4ddb63d6ba60493b("Perk validation works");
  var_e0643153a905428 = player function_a0bfcdbdddc33e50(testcases) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Perk validation works", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout.gsc", 54);
  autotests::function_6bea76bb2060a98a("Perk validation works");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  testcases = function_825d3c9305163f9f();
  autotests::function_4ddb63d6ba60493b("Equipment validation works");
  var_e0643153a905428 = player function_5d23f1300f341e55(testcases) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Equipment validation works", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_loadout.gsc", 57);
  autotests::function_6bea76bb2060a98a("Equipment validation works");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  autotests_utility::setup();
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_loadout.gsc", 68);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  level.autotests.var_2d8db9854390eecd.bundle = bundle;
  autotests::function_236bde2f214dc486(@ "unlockallitems", 0);
  level.autotests.var_2d8db9854390eecd.var_ff164eb2cd7a2415 = level.gamemodebundle.var_ff164eb2cd7a2415;
  function_bc9ffda702500936();
  function_5608325c346e26c7(bundle, level.autotests.var_2d8db9854390eecd.var_52e684e6c86ae13e);
  return 1;
}

function private cleanup() {
  namespace_7f6baf0172616aef::kick_all_bots();
  autotests_utility::cleanup();
  level.gamemodebundle.var_ff164eb2cd7a2415 = level.autotests.var_2d8db9854390eecd.var_ff164eb2cd7a2415;
  loot::function_36413802e4a9f188();
}

function private function_bc9ffda702500936() {
  fallbackloadout = validation::function_b7ff987740639b18();
  [var_43a009d2d9b82ac2, var_d669c4ecf5c814f] = autotests_utility::function_fc09add23c4398c1("pi", 0, fallbackloadout.fallbacksecondary);
  level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2 = var_43a009d2d9b82ac2;
  [var_45d14500581f17bf, var_99fad39c8ce161e8] = autotests_utility::function_fc09add23c4398c1("sm", 0, fallbackloadout.fallbackprimary);
  level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf = var_45d14500581f17bf;
  [var_3fa95b44fb04da83, var_30e5f5c3e8d34f44] = autotests_utility::function_fc09add23c4398c1("sm", 1, fallbackloadout.fallbackprimary);
  level.autotests.var_2d8db9854390eecd.var_3fa95b44fb04da83 = var_3fa95b44fb04da83;
  [var_ccaa2f35b6c7a8ae, var_d351671007c5a3d3] = autotests_utility::function_fc09add23c4398c1("sh", 0, fallbackloadout.fallbackprimary);
  level.autotests.var_2d8db9854390eecd.var_ccaa2f35b6c7a8ae = var_ccaa2f35b6c7a8ae;
  [var_93e08faf02964be2, var_322bbc600bca8aef] = autotests_utility::function_fc09add23c4398c1("ar", 0, fallbackloadout.fallbackprimary);
  level.autotests.var_2d8db9854390eecd.var_93e08faf02964be2 = var_93e08faf02964be2;
  [var_7e9bf83562354b71, var_827ed1e513999f34] = autotests_utility::function_fc09add23c4398c1("me", 0, fallbackloadout.var_7c1530a43edd06f2, undefined, undefined, "weapon_melee2");
  level.autotests.var_2d8db9854390eecd.var_7e9bf83562354b71 = var_7e9bf83562354b71;
  [var_9315750321bb1e1, var_3bd049bc9cc7c464] = autotests_utility::function_fc09add23c4398c1("me", 1, fallbackloadout.var_7c1530a43edd06f2, undefined, undefined, "weapon_melee2");
  level.autotests.var_2d8db9854390eecd.var_9315750321bb1e1 = var_9315750321bb1e1;
  level.autotests.var_2d8db9854390eecd.var_ae9e3cddb778c008 = getweapondefaultattachments(var_99fad39c8ce161e8);
  level.autotests.var_2d8db9854390eecd.var_f8b4d9d432138a8d = getweapondefaultattachments(var_d669c4ecf5c814f);
  var_ba89ebfc3a45cdf9 = getweapondefaultattachments(var_d351671007c5a3d3);
  var_9e5e18b15d5f4e84 = var_ba89ebfc3a45cdf9[var_ba89ebfc3a45cdf9.size - 1];
  var_ba89ebfc3a45cdf9[var_ba89ebfc3a45cdf9.size - 1] = undefined;
  level.autotests.var_2d8db9854390eecd.var_ba89ebfc3a45cdf9 = var_ba89ebfc3a45cdf9;
  level.autotests.var_2d8db9854390eecd.var_9e5e18b15d5f4e84 = var_9e5e18b15d5f4e84;
  var_52e684e6c86ae13e = [var_3fa95b44fb04da83, var_9315750321bb1e1, var_9e5e18b15d5f4e84];
  level.autotests.var_2d8db9854390eecd.var_52e684e6c86ae13e = var_52e684e6c86ae13e;
}

function private function_c8b39bada1a18f12() {
  testcases = [];
  testcases[testcases.size] = function_48659094169156d5(1, "Test valid primary", level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf, "Primary", undefined, 0, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test banned primary", level.autotests.var_2d8db9854390eecd.var_3fa95b44fb04da83, "Primary", undefined, 0, 0);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as primary (give wildcard)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Primary", #"wildcard", 1, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as primary (no wildcard)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Primary", #"wildcard", 0, 0);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as primary (give perk)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Primary", #"perk", 1, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as primary (no perk)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Primary", #"perk", 0, 0);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as primary (always)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Primary", #"always", undefined, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as secondary (no wildcard)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Secondary", #"wildcard", 0, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as secondary (no perk)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Secondary", #"perk", 0, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test giving pistol as secondary (always)", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Secondary", #"always", undefined, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test sm secondary (give wildcard)", level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf, "Secondary", #"wildcard", 1, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test sm secondary (no wildcard)", level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf, "Secondary", #"wildcard", 0, 0);
  testcases[testcases.size] = function_48659094169156d5(1, "Test sm secondary (give perk)", level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf, "Secondary", #"perk", 1, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test sm secondary (no perk)", level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf, "Secondary", #"perk", 0, 0);
  testcases[testcases.size] = function_48659094169156d5(1, "Test sm secondary (always)", level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf, "Secondary", #"always", undefined, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test me tertiary", level.autotests.var_2d8db9854390eecd.var_7e9bf83562354b71, "Tertiary", undefined, undefined, 1);
  testcases[testcases.size] = function_48659094169156d5(1, "Test pi tertiary", level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2, "Tertiary", undefined, undefined, 0);
  testcases[testcases.size] = function_48659094169156d5(1, "Test banned tertiary", level.autotests.var_2d8db9854390eecd.var_9315750321bb1e1, "Tertiary", undefined, undefined, 0);
  return testcases;
}

function private function_48659094169156d5(active, name, weaponref, weaponslot, var_5a791aff04606221, var_396a0d5499a9f699, var_8742a2ee6bc28504) {
  return {
    #var_8742a2ee6bc28504: var_8742a2ee6bc28504, #var_396a0d5499a9f699: var_396a0d5499a9f699, #var_5a791aff04606221: var_5a791aff04606221, #weaponslot: weaponslot, #weaponref: weaponref, #name: name, #active: active
  };
}

function private function_86b8e588938f4e09() {
  testcases = [];
  var_b404c0303e872784 = weapon::getmaxprimaryattachments();
  var_a99010684f3e4377 = weapon::getmaxprimaryattachments("wildcard_gunfighter");
  var_f8b4d9d432138a8d = [];
  var_ae9e3cddb778c008 = [];

  for(index = 0; index < var_b404c0303e872784; index++) {
    var_ae9e3cddb778c008[var_ae9e3cddb778c008.size] = level.autotests.var_2d8db9854390eecd.var_ae9e3cddb778c008[index];
    var_f8b4d9d432138a8d[var_f8b4d9d432138a8d.size] = level.autotests.var_2d8db9854390eecd.var_f8b4d9d432138a8d[index];
  }

  var_45d14500581f17bf = level.autotests.var_2d8db9854390eecd.var_45d14500581f17bf;
  var_43a009d2d9b82ac2 = level.autotests.var_2d8db9854390eecd.var_43a009d2d9b82ac2;
  var_ccaa2f35b6c7a8ae = level.autotests.var_2d8db9854390eecd.var_ccaa2f35b6c7a8ae;
  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("SMG " + var_45d14500581f17bf + " has enough attachments for invalid test?", level.autotests.var_2d8db9854390eecd.var_ae9e3cddb778c008.size, var_b404c0303e872784 + 1, "scripts/autotests/mp/test_mp_loadout.gsc", 194);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Pi " + var_43a009d2d9b82ac2 + " has enough attachments for invalid test?", level.autotests.var_2d8db9854390eecd.var_f8b4d9d432138a8d.size, var_b404c0303e872784 + 1, "scripts/autotests/mp/test_mp_loadout.gsc", 195);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test default max num sm attachments", var_45d14500581f17bf, "Primary", var_ae9e3cddb778c008, 0, 1);
  testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test default max num pi attachments", var_43a009d2d9b82ac2, "Secondary", var_f8b4d9d432138a8d, 0, 1);
  var_ba89ebfc3a45cdf9 = [];
  var_ba89ebfc3a45cdf9[var_ba89ebfc3a45cdf9.size] = level.autotests.var_2d8db9854390eecd.var_ba89ebfc3a45cdf9[index];
  var_ba89ebfc3a45cdf9[var_ba89ebfc3a45cdf9.size] = level.autotests.var_2d8db9854390eecd.var_9e5e18b15d5f4e84;
  testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test banned sh attachment", var_ccaa2f35b6c7a8ae, "Primary", var_ba89ebfc3a45cdf9, 0, 0);

  if(false) {
    testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test too many sm attachments", var_45d14500581f17bf, "Primary", level.autotests.var_2d8db9854390eecd.var_ae9e3cddb778c008, 0, 0);
    testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test too many pi attachments", var_43a009d2d9b82ac2, "Secondary", level.autotests.var_2d8db9854390eecd.var_f8b4d9d432138a8d, 0, 0);
  }

  if(0 && var_b404c0303e872784 != var_a99010684f3e4377) {
    var_f8b4d9d432138a8d = [];
    var_ae9e3cddb778c008 = [];

    for(index = 0; index < var_a99010684f3e4377; index++) {
      var_ae9e3cddb778c008 = level.autotests.var_2d8db9854390eecd.var_ae9e3cddb778c008[index];
      var_f8b4d9d432138a8d = level.autotests.var_2d8db9854390eecd.var_f8b4d9d432138a8d[index];
    }

    testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test default max num sm attachments", var_45d14500581f17bf, "Primary", var_ae9e3cddb778c008, 1, 1);
    testcases[testcases.size] = function_df6cc1bcf22a8aa0(1, "Test default max num pi attachments", var_43a009d2d9b82ac2, "Secondary", var_f8b4d9d432138a8d, 1, 1);
  } else {
    autotests::function_9b1a7c6c9511053d("Skip gunfighter checks as gunfighter not supported in current mode");
  }

  return testcases;
}

function private function_df6cc1bcf22a8aa0(active, name, weaponref, weaponslot, attachmentrefs, var_b163b096f469e7c8, var_8742a2ee6bc28504) {
  return {
    #var_8742a2ee6bc28504: var_8742a2ee6bc28504, #var_4a47d2e2db41163d: var_b163b096f469e7c8, #attachmentrefs: attachmentrefs, #weaponslot: weaponslot, #weaponref: weaponref, #name: name, #active: active
  };
}

function private function_5608325c346e26c7(bundle, var_59fa6a8f5a4a4007) {
  var_52e684e6c86ae13e = arraycopy(var_59fa6a8f5a4a4007);

  for(index = 0; index < var_52e684e6c86ae13e.size; index++) {
    var_52e684e6c86ae13e[var_52e684e6c86ae13e.size] = bundle.var_738aec820910dd90[index].itemref;
  }

  if(!var_52e684e6c86ae13e.size) {
    return;
  }

  autotests::function_236bde2f214dc486(@ "scr_loadout_validate_banned_items", 1);
  var_634f07bdc32e184f = "";

  for(index = 0; index < var_52e684e6c86ae13e.size; index++) {
    var_a11d62180dff47b9 = var_52e684e6c86ae13e[index];
    var_634f07bdc32e184f += var_a11d62180dff47b9;

    if(index != var_52e684e6c86ae13e.size - 1) {
      var_634f07bdc32e184f += "|";
    }
  }

  autotests::function_236bde2f214dc486(@ "hash_18d43c13f449a92b", var_634f07bdc32e184f);
  loot::function_36413802e4a9f188();
}

function private function_28a57d0ecea5acbf(var_c5a48ebc812153f3) {
  if(!isDefined(var_c5a48ebc812153f3)) {
    return [];
  }

  ret = [];

  foreach(testcase in var_c5a48ebc812153f3) {
    if(testcase.active) {
      ret[ret.size] = testcase;
    }
  }

  return ret;
}

function private function_8f4709154c296741() {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  return function_28a57d0ecea5acbf(bundle.var_75dd79c4f2b25cea);
}

function private function_825d3c9305163f9f() {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  return function_28a57d0ecea5acbf(bundle.var_894b0e2dbf6d7f3a);
}

function private function_73558af6263ca519() {
  class = "custom1";
  struct = class::loadout_getclassstruct();
  var_4d5575c6f9ec8a5b = class::function_ad7e91d3dac61546();
  class::loadout_updateclasscustom(struct, class, var_4d5575c6f9ec8a5b);
  return struct;
}

function private function_642692fa47462209(weaponref, slot, var_5a791aff04606221, var_396a0d5499a9f699) {
  struct = function_73558af6263ca519();

  switch (slot) {
    case #"hash_fccfcd8277773719":
      struct.loadoutprimary = weaponref;
      break;
    case #"hash_4ca1718be0cc7311":
      struct.loadoutsecondary = weaponref;
      break;
    case #"hash_acf717b438051903":
      struct.loadouttertiary = weaponref;
      break;
  }

  level.gamemodebundle.var_ff164eb2cd7a2415 = var_5a791aff04606221 ?? level.gamemodebundle.var_ff164eb2cd7a2415;

  if(var_396a0d5499a9f699) {
    switch (level.gamemodebundle.var_ff164eb2cd7a2415) {
      case #"wildcard":
        struct.loadoutwildcard = "wildcard_overkill";
        break;
      case #"perk":
        struct.loadoutperks[struct.loadoutperks.size] = "specialty_munitions_2";
        break;
      case #"always":
        break;
      default:
        break;
    }
  }

  var_25cd9baa4bdd20fd = validation::validateloadout(struct);

  switch (slot) {
    case #"hash_fccfcd8277773719":
      return (struct.loadoutprimary == weaponref);
    case #"hash_4ca1718be0cc7311":
      return (struct.loadoutsecondary == weaponref);
    case #"hash_acf717b438051903":
      return (struct.loadouttertiary == weaponref);
  }

  var_63a718d91714219d = 1;

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_5b3d472351a90dd0(var_74247ea4bbdcc695) {
  refs = [];

  foreach(struct in var_74247ea4bbdcc695) {
    refs[refs.size] = struct.value;
  }

  return refs;
}

function private function_77a15d6ae313cfc9(weaponref, slot, attachmentrefs, var_4a47d2e2db41163d) {
  struct = function_73558af6263ca519();

  switch (slot) {
    case #"hash_fccfcd8277773719":
      struct.loadoutprimary = weaponref;
      struct.loadoutprimaryattachments = arraycopy(attachmentrefs);
      break;
    case #"hash_4ca1718be0cc7311":
      struct.loadoutsecondary = weaponref;
      struct.loadoutsecondaryattachments = arraycopy(attachmentrefs);
      break;
    case #"hash_acf717b438051903":
      struct.loadouttertiary = weaponref;
      struct.var_c6ea1bb7cfd9e16e = arraycopy(attachmentrefs);
      break;
  }

  struct.loadoutwildcard = var_4a47d2e2db41163d ? "wildcard_gunfighter" : "wildcard_none";
  var_25cd9baa4bdd20fd = validation::validateloadout(struct);

  switch (slot) {
    case #"hash_fccfcd8277773719":
      return arraycompare(struct.loadoutprimaryattachments, attachmentrefs);
    case #"hash_4ca1718be0cc7311":
      return arraycompare(struct.loadoutsecondaryattachments, attachmentrefs);
    case #"hash_acf717b438051903":
      return arraycompare(struct.var_c6ea1bb7cfd9e16e, attachmentrefs);
  }

  var_63a718d91714219d = 1;

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_a1982c461e367abf(var_323eaba7a9c6e678) {
  struct = function_73558af6263ca519();
  struct.loadoutperks = arraycopy(var_323eaba7a9c6e678);
  var_25cd9baa4bdd20fd = validation::validateloadout(struct);
  return arraycompare(struct.loadoutperks, var_323eaba7a9c6e678);
}

function private function_41edf86eb1cba3f5(equipmentref, equipmenttype) {
  struct = function_73558af6263ca519();

  switch (equipmenttype) {
    case #"hash_bcda913af2b6eabb":
      struct.loadoutequipmentprimary = equipmentref;
      break;
    case #"hash_7b1a9c590ae0ac94":
      struct.loadoutequipmentsecondary = equipmentref;
      break;
  }

  var_25cd9baa4bdd20fd = validation::validateloadout(struct);

  switch (equipmenttype) {
    case #"hash_bcda913af2b6eabb":
      return (struct.loadoutequipmentprimary == equipmentref);
    case #"hash_7b1a9c590ae0ac94":
      return (struct.loadoutequipmentsecondary == equipmentref);
  }

  var_63a718d91714219d = 1;

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_4a06ce3f3e6b5e5(testcases) {
  foreach(testcase in testcases) {
    autotests::function_9b1a7c6c9511053d("Testing " + testcase.weaponref);

    if(testcase.var_8742a2ee6bc28504) {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6(testcase.name + " correctly passes " + testcase.weaponslot + " Validation", function_642692fa47462209(testcase.weaponref, testcase.weaponslot, testcase.var_5a791aff04606221, testcase.var_396a0d5499a9f699), "scripts/autotests/mp/test_mp_loadout.gsc", 461);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      continue;
    }

    var_63a718d91714219d = autotests::function_ae5837f8e14d9b71(testcase.name + " correctly fails " + testcase.weaponslot + "Validation", function_642692fa47462209(testcase.weaponref, testcase.weaponslot, testcase.var_5a791aff04606221, testcase.var_396a0d5499a9f699), "scripts/autotests/mp/test_mp_loadout.gsc", 465);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_28a69989244bc4ef(testcases) {
  foreach(testcase in testcases) {
    attachmentstring = "";
    spacer = "";

    foreach(attachmentref in testcase.attachmentrefs) {
      attachmentstring += spacer;
      attachmentstring += attachmentref;
      spacer = ", ";
    }

    autotests::function_9b1a7c6c9511053d("Testing " + testcase.weaponref);
    autotests::function_9b1a7c6c9511053d("Attachments " + attachmentstring);

    if(testcase.var_8742a2ee6bc28504) {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6(testcase.name + " correctly passes attachment Validation", function_77a15d6ae313cfc9(testcase.weaponref, testcase.weaponslot, testcase.attachmentrefs, testcase.var_4a47d2e2db41163d), "scripts/autotests/mp/test_mp_loadout.gsc", 488);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      continue;
    }

    var_63a718d91714219d = autotests::function_ae5837f8e14d9b71(testcase.name + " correctly fails attachment Validation", function_77a15d6ae313cfc9(testcase.weaponref, testcase.weaponslot, testcase.attachmentrefs, testcase.var_4a47d2e2db41163d), "scripts/autotests/mp/test_mp_loadout.gsc", 492);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_a0bfcdbdddc33e50(testcases) {
  foreach(testcase in testcases) {
    autotests::function_9b1a7c6c9511053d("Testing " + testcase.var_79bb0194285050e + ", " + testcase.var_3518afd46aac831d + ", " + testcase.var_13f7efe7a522d64c);

    if(testcase.var_8742a2ee6bc28504) {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6(testcase.name + " correctly passes perk Validation", function_a1982c461e367abf([testcase.var_79bb0194285050e, testcase.var_3518afd46aac831d, testcase.var_13f7efe7a522d64c]), "scripts/autotests/mp/test_mp_loadout.gsc", 505);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      continue;
    }

    var_63a718d91714219d = autotests::function_ae5837f8e14d9b71(testcase.name + " correctly fails perk Validation", function_a1982c461e367abf([testcase.var_79bb0194285050e, testcase.var_3518afd46aac831d, testcase.var_13f7efe7a522d64c]), "scripts/autotests/mp/test_mp_loadout.gsc", 509);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}

function private function_5d23f1300f341e55(testcases) {
  foreach(testcase in testcases) {
    autotests::function_9b1a7c6c9511053d("Testing " + testcase.equipmentref);

    if(testcase.var_8742a2ee6bc28504) {
      var_63a718d91714219d = autotests::function_d84657f448aaeef6(testcase.name + " correctly passes equipment Validation", function_41edf86eb1cba3f5(testcase.equipmentref, testcase.equipmenttype), "scripts/autotests/mp/test_mp_loadout.gsc", 522);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      continue;
    }

    var_63a718d91714219d = autotests::function_ae5837f8e14d9b71(testcase.name + " correctly fails equipment Validation", function_41edf86eb1cba3f5(testcase.equipmentref, testcase.equipmenttype), "scripts/autotests/mp/test_mp_loadout.gsc", 526);

    if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
      if(autotests::function_561cb32cd7469145()) {
        return;
      }

      autotests::function_fd908a9139754710(var_63a718d91714219d);
    }
  }
}