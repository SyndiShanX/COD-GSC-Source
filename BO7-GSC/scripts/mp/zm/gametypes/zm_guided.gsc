/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_guided.gsc
*************************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\systems\zm_exfil_sat.gsc;
#using scripts\mp\zm\gametypes\zm_rb.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zm_guided;

function main() {
  zm_rb::main();

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_1e1564f4cf6aa674 = spawnStruct();
  }

  level.var_1e1564f4cf6aa674.var_f1879f50f4eeaca3 = [];
  level.var_1e1564f4cf6aa674.var_fcdcd383b4f959ed = "";

  if(!isDefined(level.var_1e1564f4cf6aa674.var_23edf8dfb11e1bf)) {
    level.var_1e1564f4cf6aa674.var_23edf8dfb11e1bf = [];
  }

  if(!isDefined(level.var_1e1564f4cf6aa674.var_8c6c59fc89ab90d1)) {
    level.var_1e1564f4cf6aa674.var_8c6c59fc89ab90d1 = [];
  }

  utility::registersharedfunc(#"hash_7bccf9be907a0c7d", #"hash_705192ed21807ad9", &function_24e98ea3375ecee8);
  utility::registersharedfunc(#"hash_7bccf9be907a0c7d", #"hash_74b3d58bf2db2276", &function_c358da595b2bed3f);
  level thread zm_quest::function_ad7936cf139a7fd7(3, 1, 0);
  level magicbox::function_2e49cd8681e36211(1);
  callback::add("doorbuy_opened", &function_65f47ae0e7bcbab0);
  namespace_6538eb3d75c4239b::function_5f8dd7f4c8fd2bd9();
}

function private function_65f47ae0e7bcbab0(params) {
  if(isDefined(params.door.var_fc824b622a52db8d[0].s_doorbuy.var_11e530db74c0a830)) {
    level thread zm_quest::function_ad7936cf139a7fd7(params.door.var_fc824b622a52db8d[0].s_doorbuy.var_11e530db74c0a830);
  }
}

function function_d82e443000e67c1d(ref, func) {
  assert(game_utility::getgametype() == "<dev string:x24>", "<dev string:x2e>");
  assert(isxhash(ref) || isxhashasset(ref), "<dev string:x70>");
  assert(isfunction(func), "<dev string:x84>");

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_1e1564f4cf6aa674 = {
      #var_8c6c59fc89ab90d1: [], #var_23edf8dfb11e1bf: []
    };
  }

  level.var_1e1564f4cf6aa674.var_23edf8dfb11e1bf[ref] = func;
}

function function_24e98ea3375ecee8(ref) {
  assert(game_utility::getgametype() == "<dev string:x24>", "<dev string:x2e>");
  assert(isxhash(ref) || isxhashasset(ref), "<dev string:x70>");
  assert(isDefined(level.var_1e1564f4cf6aa674.var_23edf8dfb11e1bf[ref]), "<dev string:xa2>");
  return level.var_1e1564f4cf6aa674.var_23edf8dfb11e1bf[ref];
}

function function_7438ea36f7e0a54a(ref, loc) {
  assert(game_utility::getgametype() == "<dev string:x24>", "<dev string:x2e>");
  assert(isxhash(ref) || isxhashasset(ref), "<dev string:x70>");
  assert(isistring(loc), "<dev string:xc4>");

  if(!isDefined(level.var_1e1564f4cf6aa674)) {
    level.var_1e1564f4cf6aa674 = {
      #var_8c6c59fc89ab90d1: [], #var_23edf8dfb11e1bf: []
    };
  }

  level.var_1e1564f4cf6aa674.var_8c6c59fc89ab90d1[ref] = loc;
}

function function_c358da595b2bed3f(ref) {
  assert(game_utility::getgametype() == "<dev string:x24>", "<dev string:x2e>");
  assert(isxhash(ref) || isxhashasset(ref), "<dev string:x70>");
  assert(isDefined(level.var_1e1564f4cf6aa674.var_8c6c59fc89ab90d1[ref]), "<dev string:xda>");
  return level.var_1e1564f4cf6aa674.var_8c6c59fc89ab90d1[ref];
}