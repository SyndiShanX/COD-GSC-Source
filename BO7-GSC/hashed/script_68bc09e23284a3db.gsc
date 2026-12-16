/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_68bc09e23284a3db.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_8bccee4a1ef68229;

function private autoexec __init__system__() {
  system::register(#"hash_ccfb9db009a6c2d4", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  level.package_airdrop.droppeditems = [];

  utility::registersharedfunc(#"hash_9977cea9e8e46540", #"loot", &utility::always_true);
  utility::registersharedfunc(#"hash_c0543f4480543c68", #"loot", &function_a1b78d399321671b);
  utility::registersharedfunc(#"hash_270838ed4fd5716e", #"loot", &utility::empty_init_func);

  utility::registersharedfunc(#"hash_957e5882bc1fa7c5", #"loot", &function_f7e29d453612651c);
  utility::registersharedfunc(#"hash_da0b3038771ec485", #"loot", &function_f455d7b04ff59498);
}

function private function_a1b78d399321671b(var_43afd42204b001ce, dropposition, dropdestination, dropangles, initialvelocity) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  itemspawnentry = var_9515ae8f5098529b.itemspawnentry;

  if(!isDefined(itemspawnentry)) {
    return;
  }

  groundlocation = namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(dropdestination, 1);
  itembundle = getscriptbundle("itemspawnentry:" + itemspawnentry);
  item = common_item::function_47324f290423b2d1(itembundle, dropdestination, groundlocation + (0, 0, 20), undefined, 1);

  level.package_airdrop.droppeditems[level.package_airdrop.droppeditems.size] = item;
  item.var_45394fecf9989389 = var_43afd42204b001ce.var_80bfe8b1a7e67c58;

  return item;
}

function function_f7e29d453612651c() {
  foreach(item in level.package_airdrop.droppeditems) {
    if(!item) {
      continue;
    }

    level thread common_item::function_869d7676e359a627(item);
  }

  level.package_airdrop.droppeditems = [];
}

function function_f455d7b04ff59498() {
  foreach(item in level.package_airdrop.droppeditems) {
    if(!item) {
      continue;
    }

    namespace_9f3964457e09acb7::function_cbfae468752db826(item.origin, item.var_45394fecf9989389, (1, 1, 0));
  }
}

# /