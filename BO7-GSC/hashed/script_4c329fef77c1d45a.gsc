/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c329fef77c1d45a.gsc
**********************************************/

#namespace scripted_weapons;

function init() {
  bundlename = level.gamemodebundle.var_3a0206d545998851;

  if(!isDefined(bundlename)) {
    return;
  }

  bundle = getscriptbundle(bundlename);
  weaponlist = bundle.var_3a0206d545998851;

  foreach(weaponstruct in weaponlist) {
    if(isDefined(weaponstruct.weaponref)) {
      weaponstruct.objweapon = makeweapon(weaponstruct.weaponref);
    }
  }

  level.var_363840efc0e8a5a0 = weaponlist;
  level notify(#"hash_41fda8f2291881f8");
}

function function_caecacdee1ff27f4(basenamehash) {
  assert(isDefined(level.var_363840efc0e8a5a0), "<dev string:x24>");
  return level.var_363840efc0e8a5a0[basenamehash].objweapon;
}