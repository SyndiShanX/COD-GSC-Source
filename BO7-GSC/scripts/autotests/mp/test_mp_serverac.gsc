/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_serverac.gsc
*****************************************************/

#using script_1c11c2bfe421dedc;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;

#namespace test_mp_serverac;

function event_handler[testautomation] main() {
  autotests::function_af110396fd3e2290(#"hash_96990858eee2c91d", #"test", &function_42cd59071d9b50ed, &function_f8cc620ed9fd5ad);
}

function function_f8cc620ed9fd5ad() {
  return autotests::function_5c8c87763724c132();
}

function function_42cd59071d9b50ed() {
  autotests::function_236bde2f214dc486(@ "hash_9e49766c62b3af0d", 600);
  autotests::function_4ddb63d6ba60493b("Test setup");
  var_e0643153a905428 = namespace_ade63d6e2c178471::function_51f2fb6bd8a20fdc() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Test setup", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_serverac.gsc", 30);
  autotests::function_6bea76bb2060a98a("Test setup");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  testplayers = level.autotests.var_2d8db9854390eecd.testplayers;
  player = autotests_utility_player::get_player();
  autotests::function_4ddb63d6ba60493b("Prematch completed");
  var_e0643153a905428 = player autotests_utility::function_45bd3f7c256d2e0e() ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Prematch completed", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_serverac.gsc", 33);
  autotests::function_6bea76bb2060a98a("Prematch completed");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 1;
  autotests::function_4ddb63d6ba60493b("Weapon Fire Damage Mitigate");
  var_e0643153a905428 = namespace_ade63d6e2c178471::function_a4e48481317ca099(testplayers) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Weapon Fire Damage Mitigate", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_serverac.gsc", 37);
  autotests::function_6bea76bb2060a98a("Weapon Fire Damage Mitigate");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 1;
  autotests::function_4ddb63d6ba60493b("Lethal Damage Mitigate");
  var_e0643153a905428 = namespace_ade63d6e2c178471::function_e17c9be06527a2bc(testplayers) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Lethal Damage Mitigate", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_serverac.gsc", 41);
  autotests::function_6bea76bb2060a98a("Lethal Damage Mitigate");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 1;
  autotests::function_4ddb63d6ba60493b("Killstreak Damage Mitigate");
  var_e0643153a905428 = namespace_ade63d6e2c178471::function_bbcca9e23639037c(testplayers, function_dc5daf40a8b8fe60(), function_538c0c0b13258ef3()) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Killstreak Damage Mitigate", var_e0643153a905428, undefined, undefined, "scripts/autotests/mp/test_mp_serverac.gsc", 45);
  autotests::function_6bea76bb2060a98a("Killstreak Damage Mitigate");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  return false;
}

function private function_dc5daf40a8b8fe60() {
  return ["uav", "airdrop", "airdrop_escort", "directional_uav", "counter_uav", "radar_ping", "emp_blast", "auto_drone", "missile_turret", "gunship", "hellstorm_missile", "napalm_strike", "rcxd", "air_patrol", "dawg", "sniper_drone", "remote_robot", "vtol_warship", "radiation_blast"];
}

function private function_538c0c0b13258ef3() {
  return ["toma_strike", "valkyrie_rocket", "remote_turret", "hand_cannon", "ground_drone_unit", "sniper_briefcase", "skewer", "war_machine_launcher", "death_machine_gun", "m202_launcher", "combat_bow", "smart_gun"];
}

function function_1236e4d4315f32c() {
  level endon(#"hash_eb2ef89a287f4e93");
  player2 = level.autotests.var_2d8db9854390eecd.player2;
  thread function_a16614c4aa918090();
  level waittill(#"hash_189a8eed47ca0b73", winner);
  autotests::function_e50d1006e5d65c04("Winner check", player2.team, winner, "scripts/autotests/mp/test_mp_serverac.gsc", 121);
  return false;
}

function function_a16614c4aa918090() {
  level endon(#"hash_189a8eed47ca0b73");
  wait 5;
  level notify(#"hash_eb2ef89a287f4e93");
}