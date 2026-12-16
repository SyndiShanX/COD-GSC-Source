/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_equipment_gas_grenade.gsc
******************************************************************/

#using scripts\mp\common\equipment\gas_grenade.gsc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_agents;
#using scripts\autotests\mp\autotests_utility_equipment;
#using scripts\common\utility;

#namespace test_mp_equipment_gas_grenade;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", #"test", &function_749fab9fb8e11de7, &function_d186dae8aa9c53df, &function_94a72e7164e569fc);
}

function function_749fab9fb8e11de7() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Player found?", player, "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 22);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  wait 0.1;
  autotests::function_4ddb63d6ba60493b("Test gas grenade brainrots agent");
  var_e0643153a905428 = function_7bad775f37a6d332(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test gas grenade brainrots agent", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 26);
  autotests::function_6bea76bb2060a98a("Test gas grenade brainrots agent");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  autotests::function_4ddb63d6ba60493b("Test gas grenade assigns turning player");
  var_e0643153a905428 = function_b0a1e54e615b2e32(player) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test gas grenade assigns turning player", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 27);
  autotests::function_6bea76bb2060a98a("Test gas grenade assigns turning player");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return 0;
}

function private function_d186dae8aa9c53df() {
  if(!namespace_cf82be547ef2f4f6::function_431f880b3bd252a2("equip_gas_grenade")) {
    return 0;
  }

  function_391c6d6c542778e1();
  autotests::function_5c8c87763724c132();
  return namespace_6508192fe2511688::setup();
}

function private function_94a72e7164e569fc() {
  function_e3e79bce3df7abfa();
  function_6ee6956075b12856();
  namespace_6508192fe2511688::function_822b5642b4c4993d();
}

function private function_341d724c8e891288() {
  function_6ee6956075b12856();
  namespace_6508192fe2511688::function_822b5642b4c4993d();
}

function private function_7bad775f37a6d332(player) {
  var_84258aacce9d3140 = namespace_6508192fe2511688::spawn_ai(player);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Is agent not experiencing brainrot?", var_84258aacce9d3140 utility::callsharedfunc(#"zombie_utils", #"hash_ed46e37d3efd53d3"), "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 63);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_cf82be547ef2f4f6::function_985cc981faf48b19("equip_gas_grenade", var_84258aacce9d3140.origin, player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Is agent experiencing brainrot?", var_84258aacce9d3140 utility::callsharedfunc(#"zombie_utils", #"hash_ed46e37d3efd53d3"), "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 67);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_341d724c8e891288();
}

function private function_b0a1e54e615b2e32(player) {
  var_84258aacce9d3140 = namespace_6508192fe2511688::spawn_ai(player);
  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71("Does agent not have a turning player assigned?", var_84258aacce9d3140.var_fb2e0070ae6f04e4, "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 76);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_cf82be547ef2f4f6::function_985cc981faf48b19("equip_gas_grenade", var_84258aacce9d3140.origin, player);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Does agent have a turning player assigned?", var_84258aacce9d3140.var_fb2e0070ae6f04e4 == player, "scripts/autotests/mp/test_mp_equipment_gas_grenade.gsc", 80);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_341d724c8e891288();
}

function private function_391c6d6c542778e1() {
  var_c0e0101cfb2c733b = utility::getsharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7");
  level.autotests.var_2d8db9854390eecd.var_c0e0101cfb2c733b = var_c0e0101cfb2c733b;
  utility::registersharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7", &function_591ddbb78df6d17b);
}

function private function_6ee6956075b12856() {
  player = autotests_utility_player::get_player();

  if(!player) {
    return;
  }

  foreach(trigger in player.var_76859c7605be8ce0) {
    if(!trigger) {
      continue;
    }

    trigger gas_grenade::gas_destroytrigger();
  }
}

function private function_e3e79bce3df7abfa() {
  var_c0e0101cfb2c733b = level.autotests.var_2d8db9854390eecd.var_c0e0101cfb2c733b;

  if(var_c0e0101cfb2c733b) {
    utility::registersharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7", var_c0e0101cfb2c733b);
  } else {
    utility::clearsharedfunc("equip_gas_grenade", #"hash_fd15fd23829c9df7");
  }

  level.autotests.var_2d8db9854390eecd.var_c0e0101cfb2c733b = undefined;
}

function private function_591ddbb78df6d17b() {
  return true;
}