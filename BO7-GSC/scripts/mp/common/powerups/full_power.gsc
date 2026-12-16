/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\full_power.gsc
*****************************************************/

#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\common\powerups\powerups;
#using scripts\mp\supers;

#namespace full_power;

function autoexec main() {
  function_c6d9af6bbfb721a2();
}

function function_c6d9af6bbfb721a2() {
  powerups::register_powerup("full_power", &function_5f72e46fdf79c4e6, &function_3dd5ed51bfe6be58);
  utility::registersharedfunc(#"full_power", #"hash_cee7fddde600119a", &function_21f8005dcd5af7f9);
}

function function_3dd5ed51bfe6be58() {
  if(level.var_2568fb490fd45b34) {
    return true;
  }

  return false;
}

function function_5f72e46fdf79c4e6(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    player function_21f8005dcd5af7f9();
    player thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup);
  }

  level notify(#"hash_1254b8d07b365821");
}

function function_21f8005dcd5af7f9() {
  var_c0c4324d255baab3 = supers_mp::getcurrentsuper();

  if(!isalive(self) || !isDefined(var_c0c4324d255baab3)) {
    return;
  }

  if(isDefined(var_c0c4324d255baab3) && var_c0c4324d255baab3.isinuse) {
    if(!callback::exists(#"on_super_use_finished", &on_super_use_finished)) {
      callback::add(#"on_super_use_finished", &on_super_use_finished);
    }

    return;
  }

  var_d532e397ecea6843 = 0;
  var_857afd4c6e880e88 = supers_mp::issuperready();

  if(!var_857afd4c6e880e88) {
    var_3923f56bd3e748e9 = supers_mp::getsuperpointsneeded();
    var_d532e397ecea6843 = var_3923f56bd3e748e9 - supers_mp::getcurrentsuperpoints();
  }

  if(isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    var_ec53cb5847b1149b = supers_mp::function_7dcdfecb3848b30e();

    if(var_857afd4c6e880e88 && !var_ec53cb5847b1149b) {
      var_3923f56bd3e748e9 = supers_mp::getsuperpointsneeded();
      var_d532e397ecea6843 = var_3923f56bd3e748e9 - self.overclockcharge;
    }
  }

  if(var_d532e397ecea6843 != 0) {
    superpointsmod = level.var_8a3e2af27738ffdc[var_c0c4324d255baab3.staticdata.ref] ?? level.superpointsmod;
    var_56be6c1e4f1762fe = ceil(var_d532e397ecea6843 / superpointsmod);
    supers_mp::givesuperpoints(var_56be6c1e4f1762fe, undefined, 1);
  }

  if(isDefined(self.var_6b07486215a175b0) && isDefined(level.var_d8c17916fed09937)) {
    var_bdbce0670f93e9a8 = level.var_d8c17916fed09937 * getdvarfloat(@ "hash_ff34d3b7eb7fbab1", 1);

    if(self.var_6b07486215a175b0 >= var_bdbce0670f93e9a8) {
      self.var_6b07486215a175b0 -= var_bdbce0670f93e9a8;
    }
  }
}

function private on_super_use_finished(params) {
  self endon(#"death_or_disconnect");
  waitframe();

  if(isalive(self)) {
    function_21f8005dcd5af7f9();
    callback::remove(#"on_super_use_finished", &on_super_use_finished);
  }
}