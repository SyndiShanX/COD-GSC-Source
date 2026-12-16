/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\naughty_nice.gsc
*******************************************************/

#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\common\powerups\powerups;

#namespace naughty_nice;

function autoexec main() {
  function_ab48e30c8ad3b1d9();
}

function function_ab48e30c8ad3b1d9() {
  powerups::register_powerup("naughty_nice", &function_f265a1321964bfbb);
  powerups::register_powerup("naughty", &function_1f80755fc4c1b83);
  powerups::register_powerup("nice", &function_89c615c645f559a8);
}

function private function_6a9f3ced6bb5e6d9() {
  assert(isDefined(level.var_b76d1ff442b64065), "<dev string:x24>");
}

function function_f265a1321964bfbb(str_powerup, ent_powerup) {
  if(randomint(100) < 65) {
    function_e117a79da1e45047(self, str_powerup, ent_powerup);
    return;
  }

  function_a48520426af5930c(self, str_powerup, ent_powerup);
}

function function_1f80755fc4c1b83(str_powerup, ent_powerup) {
  function_a48520426af5930c(self, str_powerup, ent_powerup);
}

function function_89c615c645f559a8(str_powerup, ent_powerup) {
  function_e117a79da1e45047(self, str_powerup, ent_powerup);
}

function private function_e117a79da1e45047(var_f68dba34cd3fc5b5, str_powerup, ent_powerup) {
  iprintlnbold("<dev string:x5d>");

  assert(isDefined(level.var_d5d61d36f19f3ca6["<dev string:x62>"]), "<dev string:x67>");
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup);
  }

  var_1c648b526b53529d = {
    #ent_powerup: ent_powerup, #str_powerup: str_powerup, #var_f68dba34cd3fc5b5: var_f68dba34cd3fc5b5
  };
  self thread[[level.var_d5d61d36f19f3ca6["nice"]]](self, var_1c648b526b53529d);
}

function private function_a48520426af5930c(var_f68dba34cd3fc5b5, str_powerup, ent_powerup) {
  self notify(#"hash_fd65ed7a27c792c0");
  self endon(#"hash_fd65ed7a27c792c0");

  iprintlnbold("<dev string:xa5>");

  assert(isDefined(level.var_d5d61d36f19f3ca6["<dev string:xad>"]), "<dev string:xb5>");
  var_1c648b526b53529d = {
    #ent_powerup: ent_powerup, #str_powerup: str_powerup, #var_f68dba34cd3fc5b5: var_f68dba34cd3fc5b5
  };
  self thread[[level.var_d5d61d36f19f3ca6["naughty"]]](self, var_1c648b526b53529d);
}

function function_cff6d1657b25fb91(str_powerup, var_31688a0f3073df86) {
  self notify(#"hash_21c816e061e62f08");
  self endon(#"hash_21c816e061e62f08");
  thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup, var_31688a0f3073df86);
  utility::waittill_any_timeout(var_31688a0f3073df86, "end_naughty");
}