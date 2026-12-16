/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5eeef020200d39f6.gsc
**********************************************/

#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6e312ce4b87057b2;

function private autoexec __init__system__() {
  system::register(#"hash_786febc7c504949b", undefined, undefined, &init);
}

function init() {
  level utility::flag_wait("scriptables_ready");

  level thread function_ec607680b6966673();
}

function function_ec607680b6966673() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f>", "<dev string:x47>", &function_b481ef5ef65096da);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x53>", "<dev string:x6a>", &function_5f89143bd586e355);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x75>", "<dev string:x8c>", &function_223745c59b31e661);
  devgui::function_77df7fe7dd273e10();
}

function function_b481ef5ef65096da() {
  fog_spawn = utility::getStruct("<dev string:x97>");
  level.fog_1 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_1 setscriptablepartstate("<dev string:xab>", "<dev string:xb1>");
}

function function_5f89143bd586e355() {
  level.fog_1 setscriptablepartstate("<dev string:xab>", "<dev string:xb6>");
}

function function_223745c59b31e661() {
  level.fog_1 setscriptablepartstate("<dev string:xab>", "<dev string:xbb>");
}

function function_a2cae7826148e9d7() {
  fog_spawn = utility::getStruct("<dev string:xbf>");
  level.fog_2 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_2 setscriptablepartstate("<dev string:xc7>", "<dev string:xb1>");
  wait 60;
  level.fog_2 setscriptablepartstate("<dev string:xc7>", "<dev string:xb6>");
}

function function_18b811753de8dbd6() {
  fog_spawn = utility::getStruct("<dev string:xbf>");
  level.fog_2 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_2 setscriptablepartstate("<dev string:xc7>", "<dev string:xb6>");
}

function function_203d0d5f93991e9e() {
  level.fog_2 setscriptablepartstate("<dev string:xc7>", "<dev string:xbb>");
}

function function_fa3c06e56704feac() {
  fog_spawn = utility::getStruct("<dev string:xcd>");
  level.fog_3 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_3 setscriptablepartstate("<dev string:xd5>", "<dev string:xb1>");
  wait 60;
  level.fog_3 setscriptablepartstate("<dev string:xd5>", "<dev string:xb6>");
}

function function_a0a36ef95abc14ff() {
  fog_spawn = utility::getStruct("<dev string:xcd>");
  level.fog_3 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_3 setscriptablepartstate("<dev string:xd5>", "<dev string:xb6>");
}

function function_f9969367981145f7() {
  level.fog_3 setscriptablepartstate("<dev string:xd5>", "<dev string:xbb>");
}

function function_21e5212b1e0f3bc1() {
  fog_spawn = utility::getStruct("<dev string:xdb>");
  level.fog_4 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_4 setscriptablepartstate("<dev string:xe3>", "<dev string:xb1>");
  wait 60;
  level.fog_4 setscriptablepartstate("<dev string:xe3>", "<dev string:xb6>");
}

function function_8d46b8cce7286088() {
  fog_spawn = utility::getStruct("<dev string:xdb>");
  level.fog_4 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_4 setscriptablepartstate("<dev string:xe3>", "<dev string:xb6>");
}

function function_a54fe856310127dc() {
  level.fog_4 setscriptablepartstate("<dev string:xe3>", "<dev string:xbb>");
}

function function_ef32a6241f9df6e6() {
  fog_spawn = utility::getStruct("<dev string:xe9>");
  level.fog_5 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_5 setscriptablepartstate("<dev string:xf1>", "<dev string:xb1>");
  wait 60;
  level.fog_5 setscriptablepartstate("<dev string:xf1>", "<dev string:xb6>");
}

function function_ce5dbe905c05c751() {
  fog_spawn = utility::getStruct("<dev string:xe9>");
  level.fog_5 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_5 setscriptablepartstate("<dev string:xf1>", "<dev string:xb6>");
}

function function_e4c70ea6d660a6ad() {
  level.fog_5 setscriptablepartstate("<dev string:xf1>", "<dev string:xbb>");
}

function function_9acefc27facfd9e3() {
  fog_spawn = utility::getStruct("<dev string:xf7>");
  level.fog_6 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_6 setscriptablepartstate("<dev string:xff>", "<dev string:xb1>");
  wait 60;
  level.fog_6 setscriptablepartstate("<dev string:xff>", "<dev string:xb6>");
}

function function_3317ffd9dbf47192() {
  fog_spawn = utility::getStruct("<dev string:xf7>");
  level.fog_6 = spawnscriptable("<dev string:x9f>", fog_spawn.origin, fog_spawn.angles);
  level.fog_6 setscriptablepartstate("<dev string:xff>", "<dev string:xb6>");
}

function function_7f005bc5db1c730a() {
  level.fog_6 setscriptablepartstate("<dev string:xff>", "<dev string:xbb>");
}

# /