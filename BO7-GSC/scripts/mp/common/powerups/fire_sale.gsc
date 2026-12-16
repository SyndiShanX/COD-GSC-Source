/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\fire_sale.gsc
****************************************************/

#using scripts\mp\magicbox.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\mp\common\powerups\powerups;

#namespace fire_sale;

function autoexec main() {
  function_c4e4599b13ea73b9();
}

function function_c4e4599b13ea73b9() {
  powerups::register_powerup("fire_sale", &function_33e4267e44e0d9fd, &function_afdeacc5c5edeb2a);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x34>", "<dev string:x50>", &powerups::function_8b1f8d27becba0c6);
  devgui::function_cd4e263c1f3018ae("<dev string:x70>", "<dev string:x8c>", &powerups::function_8b1f8d27becba0c6);
  devgui::function_77df7fe7dd273e10();
}

function function_afdeacc5c5edeb2a() {
  if(utility::flag("magicbox_moving") || utility::flag("powerup_fire_sale_active") || level.var_1c98168ff9213851 < 1) {
    return false;
  }

  if(level.var_d387a7914df3c24a.var_7d3d84e96a1a43b5) {
    return false;
  }

  return true;
}

function function_33e4267e44e0d9fd(str_powerup, ent_powerup) {
  thread run_fire_sale();
}

function run_fire_sale() {
  level notify(#"run_fire_sale");
  level endon(#"run_fire_sale");
  utility::flag_set("powerup_fire_sale_active");
  level callback::callback(#"firesale_start");
  level thread magicbox::firesale_start();
  root = powerups::function_8ee77fc699f9d8c3();
  n_lifetime = root.powerups["fire_sale"].var_3f03b937c69044df;

  if(isDefined(level.powerup_timeout_override)) {
    n_lifetime = self[[level.powerup_timeout_override]](n_lifetime);
  }

  a_players = powerups::function_d9e236f6cd5a99a4("fire_sale");

  foreach(player in a_players) {
    player thread namespace_567218689409ed7a::function_52318afc13635e7c("fire_sale", n_lifetime);
    player utility::ent_flag_set("powerup_fire_sale_active");
  }

  level utility::delaythreadendon(n_lifetime - 10, "run_fire_sale", &magicbox::function_6d085c8f7f79538d);
  level utility::waittill_any_timeout(n_lifetime - 1, "end_fire_sale");
  utility::flag_clear("powerup_fire_sale_active");
  level callback::callback(#"firesale_end");

  foreach(player in a_players) {
    if(isDefined(player)) {
      player utility::ent_flag_clear("powerup_fire_sale_active");
    }
  }
}