/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f3d142a8fc37a4a.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using scripts\mp\crafting_table.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\damage;

#namespace namespace_228fca64858bedb;

function private autoexec __init__system__() {
  system::register(#"hash_38f3ec5a0b500ebc", #"maneki_neko", &main, undefined);
}

function private main() {
  callback::add(#"hash_87cda323aeaa1d00", &function_42ca9c787e73ec9c);
  callback::add(#"grenade_fire", &function_14fce744c7c053e0);
  callback::add(#"hash_c946c50c706ce5fc", &function_1dff160fff0074b9);
  damage::function_53c615e576394a8e(&on_player_damaged);
}

function private on_player_damaged(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, psoffsettime) {
  if(self.var_7611db099b00e722) {
    if(objweapon.basename && issubstr(objweapon.basename, "ranged_attack")) {
      return 0;
    }
  }

  return idamage;
}

function private function_d25b0a9f592d7503(player, trigger) {
  if(isPlayer(player)) {
    if(!isDefined(player.var_cedd2caa8b177df7)) {
      player.var_cedd2caa8b177df7 = [];
    }

    player.var_cedd2caa8b177df7[player.var_cedd2caa8b177df7.size] = trigger;
    player.var_7611db099b00e722 = 1;
  }
}

function private function_4eb4d948e018db7(player, trigger) {
  if(isPlayer(player)) {
    player.var_cedd2caa8b177df7 = arrayremove(player.var_cedd2caa8b177df7, trigger);

    if(player.var_cedd2caa8b177df7.size == 0) {
      player.var_7611db099b00e722 = undefined;
    }
  }
}

function private function_9fb54876c0e03e91(trigger) {
  if(!isDefined(trigger)) {
    return;
  }

  trigger::function_29686027a52afd93(trigger, 1);

  if(isDefined(trigger)) {
    trigger delete();
  }
}

function private function_42ca9c787e73ec9c(params) {
  if(params.objweapon.basename === "sat_maneki_neko_zm") {}
}

function private function_14fce744c7c053e0(params) {
  maneki_neko = params.grenade;
  player = maneki_neko.owner;

  if(maneki_neko.weapon_name != "sat_maneki_neko_zm" || !isPlayer(player)) {
    return;
  }

  callback::callback(#"hash_4cc399a485ab171d", params);
}

function function_1dff160fff0074b9(params) {
  var_adbac5ed5088b381 = params.grenade.owner;
  v_org = params.grenade.origin;
  params.grenade delete();

  if(isDefined(var_adbac5ed5088b381.maneki_neko)) {
    level thread function_93f3713249aa9d80(var_adbac5ed5088b381.maneki_neko, "timeout");
  }

  var_adbac5ed5088b381.maneki_neko = spawn("script_model", v_org);
  var_adbac5ed5088b381.maneki_neko setModel("offhand_sat_wm_zm_beckoning_cat");
  var_adbac5ed5088b381.maneki_neko scriptmodelplayanim("sat_zm_beckoning_cat_wave_01");

  foreach(var_5aefb2099cdb9cc5 in level.var_52412a9ae42a2461) {
    if(var_adbac5ed5088b381.maneki_neko istouching(var_5aefb2099cdb9cc5) && !var_5aefb2099cdb9cc5.var_720d76073251b89a) {
      level thread function_93f3713249aa9d80(var_adbac5ed5088b381.maneki_neko, "lava");
      return;
    }
  }

  var_adbac5ed5088b381.maneki_neko.var_c2316feef877d120 = spawn("trigger_radius", v_org, 0, 100, 32);
  trigger::makeenterexittrigger(var_adbac5ed5088b381.maneki_neko.var_c2316feef877d120, &function_d25b0a9f592d7503, &function_4eb4d948e018db7);
  var_adbac5ed5088b381.maneki_neko.var_c2316feef877d120.var_7c00f823b7c297d4 = createnavobstaclebyent(var_adbac5ed5088b381.maneki_neko.var_c2316feef877d120);
  var_adbac5ed5088b381.maneki_neko thread function_c5f4c69f0efbae1f();
  var_adbac5ed5088b381.maneki_neko thread function_de1c3737239e75bc();
  params = spawnStruct();
  params.owner = var_adbac5ed5088b381;
  callback::callback(#"hash_c677129e3ed530bc", params);
}

function function_93f3713249aa9d80(equip, var_5a74003d195f2cde) {
  var_8a93c8d541818cdf = spawnscriptable(%"zmloot_sat_offhand_maneki_neko", equip.origin);
  var_8a93c8d541818cdf setscriptablepartstate("zmloot_sat_offhand_maneki_neko", "hidden");
  waitframe();

  if(var_8a93c8d541818cdf) {
    if(var_5a74003d195f2cde == "lava") {
      var_8a93c8d541818cdf setscriptablepartstate("zmloot_sat_offhand_maneki_neko", "lava");
    } else if(var_5a74003d195f2cde == "timeout") {
      var_8a93c8d541818cdf setscriptablepartstate("zmloot_sat_offhand_maneki_neko", "timeout");
    }
  }

  if(isDefined(equip.var_c2316feef877d120.var_7c00f823b7c297d4)) {
    destroynavobstacle(equip.var_c2316feef877d120.var_7c00f823b7c297d4);
  }

  function_9fb54876c0e03e91(equip.var_c2316feef877d120);
  waitframe();

  if(isDefined(var_8a93c8d541818cdf)) {
    var_8a93c8d541818cdf freescriptable();
  }

  if(isDefined(equip)) {
    equip delete();
  }
}

function function_c24d326feeaad4bf(usable, player) {
  if(player.interactions_disabled) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"equipment/pickup", #type: "HINT_BUTTON"};
}

function function_9a4d0ba32b118c59(player) {
  player crafting_table::function_6da43ede35295d5b("equip_attractor", "secondary");

  if(isDefined(player.maneki_neko)) {
    level thread function_93f3713249aa9d80(self, "timeout");
  }
}

function function_c5f4c69f0efbae1f() {
  self endon(#"death");
  wait 20;

  if(isDefined(self)) {
    level thread function_93f3713249aa9d80(self, "timeout");
  }
}

function function_de1c3737239e75bc() {
  self endon(#"death");
  self waittill(#"hash_da8a4908fbc5fa65");

  if(isDefined(self)) {
    level thread function_93f3713249aa9d80(self, "timeout");
  }
}