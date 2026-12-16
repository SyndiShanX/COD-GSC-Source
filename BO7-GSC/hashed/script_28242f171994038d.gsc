/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28242f171994038d.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_d83e7ada0254ced3;

function private autoexec __init__system__() {
  system::register(#"hash_c04401646833b750", undefined, &function_116703ae731d6190, undefined);
}

function function_116703ae731d6190() {
  level thread function_e84a49aba650cdd7();
}

function function_e84a49aba650cdd7() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_f3713f274b871542", &function_ef25b626dc4072ab, &function_3779119a9e312926);
}

function function_ef25b626dc4072ab() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  level.var_65cedb384457695e.var_f74c6dbea99bce4c = 1;
  level.var_65cedb384457695e.var_241bbb5ec6264d69 = ["toma_strike", "dawg", "radiation_blast", "ground_drone_unit", "rcxd"];
  callback::add("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_3779119a9e312926() {
  zm_quest::function_61f7df5fddf96cd1();
  var_81a88c868799b089 = getscriptbundle(level.var_65cedb384457695e.bundle.var_ed2af4ca9756d69f);
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level callback::remove("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6);
  level.var_cdca5e730e05bc39 = 0;
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
      zombie zombie_utils::function_10c0c35c21e3ed9d(&function_6fd9eb6c8ad80bbc);
    }
  }

  wait 1;

  iprintlnbold("<dev string:x52>");
}

function private function_d6376e04f53b1f21() {
  level endon(level.var_65cedb384457695e.current_streak);
  level endon(#"hash_fdd9b3f6f53961fc");

  while(level.var_65cedb384457695e) {
    wait 60;

    foreach(var_3af4366c7b0be84c in level.var_fa3dd255ec3da526) {
      spawnoptions = common_item::function_65c7b093a7001815(getclosestpointonnavmesh(var_3af4366c7b0be84c.origin + (randomfloatrange(-20, 20), randomfloatrange(-20, 20), -25)), (0, randomfloatrange(0, 360), 0));
      common_item::function_325e28c0fb65c36a(level.var_65cedb384457695e.current_streak, 1, spawnoptions);
    }
  }
}

function private function_90fbd895de4e36d6(params) {
  if(level.var_65cedb384457695e.current_streak) {
    level notify(level.var_65cedb384457695e.current_streak);
  }

  var_81a88c868799b089 = getscriptbundle(level.var_65cedb384457695e.bundle.var_ed2af4ca9756d69f);
  zm_quest::function_fba942a1cfd85f5d(0, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  level.var_65cedb384457695e.current_streak = utility::array_random(level.var_65cedb384457695e.var_241bbb5ec6264d69);
  level.var_65cedb384457695e.var_241bbb5ec6264d69 = arrayremove(level.var_65cedb384457695e.var_241bbb5ec6264d69, level.var_65cedb384457695e.current_streak);

  if(level.var_65cedb384457695e.current_streak) {
    level.var_65cedb384457695e.bundle.ref = hashcat(#"hash_8fe2fc9b4c2a093a", level.var_65cedb384457695e.current_streak);

    foreach(player in level.players) {
      if(isDefined(player) && !player.var_e39ecdb6e8092826) {
        player namespace_9d8e359c3b1041e5::awardkillstreaksharedfunc(level.var_65cedb384457695e.current_streak, "other", undefined, undefined, undefined, 1);
      }
    }
  } else {
    level.var_65cedb384457695e.bundle.ref = #"hash_3e88f15b934d3081";
  }

  level endon(#"hash_46c89cade4c1c9cb");
  var_81a88c868799b089 = getscriptbundle(level.var_65cedb384457695e.bundle.var_ed2af4ca9756d69f);
  zm_quest::function_61f7df5fddf96cd1();
  zm_quest::function_cd1f2fee4749fb0a(1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_9f49b2a045ece8ae(0, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_bf63bf6d044ad598(level.var_65cedb384457695e.var_189abf4197963d87, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  zm_quest::function_49f2a6a3c1320a6d(level.var_65cedb384457695e.var_5a5572cb1045b08f, 1, var_81a88c868799b089.ref, level.var_65cedb384457695e.bundle.ref);
  var_bcea3474e557ed0d = level.var_65cedb384457695e.bundle.ref;
  zm_quest::function_612a9ad0db22c29c(level.var_65cedb384457695e.bundle.var_f528330bcb9dbd5c.timelimit * 1000, 1, var_81a88c868799b089.ref, var_bcea3474e557ed0d);
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(!(dmg_struct.einflictor.streakinfo.streakname == level.var_65cedb384457695e.current_streak)) {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return idamage;
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  zombie_utils::function_dfae6a5bd222c586(&function_6fd9eb6c8ad80bbc);
}

function function_6fd9eb6c8ad80bbc(params) {
  if(!(params.einflictor.streakinfo.streakname == level.var_65cedb384457695e.current_streak)) {
    params.idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return params.idamage;
}