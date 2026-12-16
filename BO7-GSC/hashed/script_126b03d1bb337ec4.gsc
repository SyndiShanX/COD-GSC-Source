/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_126b03d1bb337ec4.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6d6ec850528a1fee;

function private autoexec __init__system__() {
  system::register(#"hash_c132ee75cea61c3", undefined, &function_843ee96d3b71f03, undefined);
}

function function_843ee96d3b71f03() {
  level thread function_2aa207909f0440c0();
}

function function_2aa207909f0440c0() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_6c62f668f025089f", &function_82e5dfb7e736b072, &function_c91763ff10242db1);
}

function function_82e5dfb7e736b072() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_3e474408af46ce1a);
  level thread function_148acc58de674d08();
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level callback::add("on_turned", &function_19758dc9dbeec87e);
  level callback::add("on_brainrot_end", &on_brainrot_end);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c91763ff10242db1() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level callback::remove("on_turned", &function_19758dc9dbeec87e);
  level callback::remove("on_brainrot_end", &on_brainrot_end);
  level.var_cdca5e730e05bc39 = 0;
  level notify(#"hash_707697430ec03e8a");
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    }
  }

  wait 1;

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player.var_d979f5d362b549ab = undefined;
      player.var_21b6849991ff8d5d = undefined;
      player.var_1db20ec8603de2ad = undefined;
      player.var_3c03e691e10ab42d = undefined;
    }
  }

  wait 1;

  iprintlnbold("<dev string:x59>");
}

function private function_3e474408af46ce1a(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(dmg_struct.eattacker && dmg_struct.eattacker zombie_utils::function_bf1464d09f4e4b40() || dmg_struct.einflictor && dmg_struct.einflictor zombie_utils::function_bf1464d09f4e4b40() || dmg_struct.einflictor.agentteam == level.player.team || dmg_struct.sweapon.basename == "sat_gas_grenade_zm") {
    idamage *= 3;
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  } else {
    idamage = 3;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  }

  return idamage;
}

function private function_148acc58de674d08() {
  level endon(#"game_ended");
  level endon(#"hash_707697430ec03e8a");

  while(true) {
    foreach(player in level.players) {
      if(isPlayer(player)) {
        player.var_d979f5d362b549ab = 1;
        player.var_21b6849991ff8d5d = 0.2;
        player.var_1db20ec8603de2ad = 0.1;
        player.var_3c03e691e10ab42d = 0.05;
        break;
      }
    }

    wait 1;
  }
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}

function private on_brainrot_end(params) {
  if(isagent(self) && self.aicategory != "normal") {
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  }
}

function private function_19758dc9dbeec87e(params) {
  if(isagent(self)) {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }
}