/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_589df2aa09741eb8.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using scripts\mp\gametypes\frune_free_run_evo.gsc;
#using script_44280f644740bac;
#using scripts\common\utility;

#namespace namespace_596312de8f8f3064;

function init() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_2fbbb592a4127a39)) {
    var_cc391870082dcf41.var_2fbbb592a4127a39 = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_frune");
  }

  var_cc391870082dcf41.var_56b190e460735239 = getdvarint(@ "hash_1c728887cadb3d4", var_cc391870082dcf41.var_2fbbb592a4127a39.var_8e0a79f66f5e734f ?? 0);
  var_cc391870082dcf41.var_95308d876e968342 = {};

  if(!isDefined(var_cc391870082dcf41.var_95308d876e968342.var_ab8a0a6c56c28b2c)) {
    var_cc391870082dcf41.var_95308d876e968342.var_ab8a0a6c56c28b2c = ["biome_water": (0, 1, 1), "biome_snow_water": (0, 0, 1), "biome_snow": (1, 1, 1), "biome_sand_snow": (1, 0.5, 0), "biome_sand": (1, 1, 0), "biome_none_sand": (1, 1, 0), "biome_none": (0.75, 0.75, 0.75)];
  }

  var_cc391870082dcf41.var_95308d876e968342.var_a9a61a02ae7b488b = getEntArray("biome", #script_noteworthy);

  foreach(trigger in var_cc391870082dcf41.var_95308d876e968342.var_a9a61a02ae7b488b) {
    trigger.biome = trigger.targetname;
    trigger.var_5a316e72c750d457 = var_cc391870082dcf41.var_95308d876e968342.var_ab8a0a6c56c28b2c[trigger.biome];
    trigger::makeenterexittrigger(trigger, &function_94fcb9cff61db3d);
  }

  var_cc391870082dcf41.var_95308d876e968342.var_32cc2f071aebbae = utility::array_combine_multiple([getscriptablearray("scriptable_mp_sat_free_run_evo_dynamic_portal", #classname)]);

  if(var_cc391870082dcf41.var_56b190e460735239) {
    foreach(var_cdf51a5dc82f76e4 in var_cc391870082dcf41.var_95308d876e968342.var_32cc2f071aebbae) {
      foreach(trigger in var_cc391870082dcf41.var_95308d876e968342.var_a9a61a02ae7b488b) {
        if(trigger istouching(var_cdf51a5dc82f76e4)) {
          var_cdf51a5dc82f76e4 utility::function_32b24db3127bff40(#"biome_effect", trigger.biome);
          break;
        }
      }
    }
  }

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x4d>", "<dev string:x5d>", &frune_free_run_evo::function_d73a3ff7943a2f95, var_579f0804528a0dd2, "<dev string:x61>", ["<dev string:x67>", "<dev string:x7a>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x85>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xae>", "<dev string:x5d>", &frune_free_run_evo::function_d73a3ff7943a2f95, var_579f0804528a0dd2, "<dev string:x61>", ["<dev string:x67>", "<dev string:xbe>"]);
  }

  var_579f0804528a0dd2 = "<dev string:xc9>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xfb>", "<dev string:x5d>", &frune_free_run_evo::function_d73a3ff7943a2f95, var_579f0804528a0dd2, "<dev string:x61>", ["<dev string:x67>", "<dev string:x10f>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x11f>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x148>", "<dev string:x5d>", &frune_free_run_evo::function_d73a3ff7943a2f95, var_579f0804528a0dd2, "<dev string:x61>", ["<dev string:x67>", "<dev string:x158>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x163>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x196>", "<dev string:x5d>", &frune_free_run_evo::function_d73a3ff7943a2f95, var_579f0804528a0dd2, "<dev string:x61>", ["<dev string:x67>", "<dev string:x1ab>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x1bc>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x1e6>", "<dev string:x5d>", &frune_free_run_evo::function_d73a3ff7943a2f95, var_579f0804528a0dd2, "<dev string:x61>", ["<dev string:x67>", "<dev string:x1f7>"]);
  }

  var_579f0804528a0dd2 = "<dev string:x203>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x22c>", "<dev string:x5d>", &function_e39baed314da06d, var_579f0804528a0dd2, "<dev string:x61>", undefined);
  }
}

function private function_94fcb9cff61db3d(player, trigger) {
  if(!isPlayer(player) || !isalive(player)) {
    return;
  }

  player utility::function_32b24db3127bff40("frune_biome_effect", trigger.biome);
  setglobalsoundcontext("freerun_biome", trigger.biome, 1);
}

function private function_e39baed314da06d(host, args) {
  var_e192ef1147f518ac = namespace_ec33f26de741e14e::function_7fb3afaa98ee9eeb("<dev string:x5d>");
  var_e192ef1147f518ac.var_19f45166adf5c70e = !var_e192ef1147f518ac.var_19f45166adf5c70e;
  level thread function_3402a2986319570d(var_e192ef1147f518ac.var_19f45166adf5c70e);
}

function private function_3402a2986319570d(enabled) {
  self notify(#"hash_315598cc0dd4578c");
  self endon(#"hash_315598cc0dd4578c");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    player = level.players[0];

    if(!player) {
      return;
    }

    foreach(trigger in var_cc391870082dcf41.var_95308d876e968342.var_a9a61a02ae7b488b) {
      function_100c5c3149a47bb4(trigger);
    }

    waitframe();
  }
}

function private function_100c5c3149a47bb4(trigger) {
  drawtrigger(trigger, trigger.var_5a316e72c750d457, 1);
  print3d(trigger.origin, "<dev string:x23d>" + trigger.biome, trigger.var_5a316e72c750d457 ?? (0.75, 0.75, 0.75), 1, 1, 1, 1);
}

# /