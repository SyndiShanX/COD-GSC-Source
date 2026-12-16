/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\double_points.gsc
********************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\powerups;
#using scripts\common\utility;

#namespace double_points;

function autoexec main() {
  if(getdvarint(@ "hash_6a3719fb3017314", 0)) {
    return;
  }

  function_f992b591cfa2282e();
}

function function_f992b591cfa2282e(var_a53a6962d153065f) {
  powerups::register_powerup("double_points", &function_d80cb3ffd639de42);
}

function function_d80cb3ffd639de42(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = root.powerups["double_points"].var_3f03b937c69044df;

  if(isDefined(level.powerup_timeout_override)) {
    n_lifetime = self[[level.powerup_timeout_override]](n_lifetime);
  }

  foreach(player in a_players) {
    player thread function_8982134076c4ae80(n_lifetime, root);
  }

  level notify(#"hash_41412e7e2e973e85");
}

function function_8982134076c4ae80(n_lifetime, root) {
  self notify(#"hash_511081e0254ffbe6");
  self endon(#"hash_511081e0254ffbe6");
  scalar = getdvarfloat(@ "hash_f4f08198433d1d4d", 2);
  self[[root.var_a53a6962d153065f]](scalar);
  utility::callsharedfunc(#"powerup_double_points", #"hash_14419fea4b7064d5");
  thread namespace_9d8e359c3b1041e5::showpoweruphudsharedfunc("double_points", n_lifetime);
  utility::waittill_any_timeout(n_lifetime, "end_double_points", "death");

  if(isDefined(self)) {
    self[[root.var_a53a6962d153065f]](1);
    utility::callsharedfunc(#"powerup_double_points", #"hash_19683ecd41c4e13b");
    self notify(#"hash_ac5614462d6f7a81");
  }
}