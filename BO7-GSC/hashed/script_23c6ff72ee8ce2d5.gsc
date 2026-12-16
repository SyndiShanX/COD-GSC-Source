/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23c6ff72ee8ce2d5.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_3d91366b290e8832;
#using script_678806a161fee2b3;
#using scripts\common\system;

#namespace namespace_8b2d24b7b01dee90;

function private autoexec __init__system__() {
  system::register(#"hash_f9dc92b286b3b035", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"weapon", #"use", &useweapon);

  foreach(var_ea94fc492cd8775f, _ in level.ztron.itemdef.itemdata) {
    bundle = getscriptbundlefieldvalues(var_ea94fc492cd8775f, [#"hash_19d96f2896a51b3", #"hash_120487cb7d780d84"]);
    type = bundle.genericstring;

    if(type == #"weapon") {
      var_c218def7b6eb54ad = level.ztron.itemdef.itemdata[var_ea94fc492cd8775f].weaponbundle;
      namespace_388683a08a841bc8::function_ca69007ed23675ee(var_c218def7b6eb54ad, var_ea94fc492cd8775f, bundle.var_ff314680bc39f1ef);
    }
  }

  level thread namespace_388683a08a841bc8::function_f331fb6858460752();
  level thread namespace_388683a08a841bc8::function_843cf77e99e3281();
  namespace_c6844df2197438db::function_4ac735395b173fe("weapon_pickup_generic_OS", "evt_ztron_pickup_weapon_generic");
}

function private useweapon(params) {
  var_c218def7b6eb54ad = level.ztron.itemdef.itemdata[params.scriptable.var_8593f17418a81b6e].weaponbundle;

  if(var_c218def7b6eb54ad == % "hash_7b269d83e9f2bfac") {
    params.player namespace_a9612201fa22447e::function_787d89891b886acf("JETGUN_HINT");
  } else {
    params.player namespace_a9612201fa22447e::function_787d89891b886acf("WEAPON_DROP_HINT");
  }

  params.player namespace_388683a08a841bc8::function_913be41a44d6ca7a(var_c218def7b6eb54ad, 1);
  namespace_c6844df2197438db::function_877f67a87f79e14d("weapon_pickup_generic_OS", self.origin);
}