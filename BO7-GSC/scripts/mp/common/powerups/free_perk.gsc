/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\free_perk.gsc
****************************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\common\powerups;
#using scripts\mp\common\powerups\powerups;

#namespace free_perk;

function autoexec main() {
  function_556636fd487dbcb0();
}

function function_556636fd487dbcb0() {
  powerups::register_powerup("free_perk", &function_a2539931c560cc44, &func_should_drop_with_regular_powerups);
}

function function_a2539931c560cc44(str_powerup, ent_powerup) {
  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup);

  foreach(player in a_players) {
    if(!player isspectatinganyone()) {
      player function_8dfcaa8f3c3d2482();
      player thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup);
    }
  }
}

function function_8dfcaa8f3c3d2482() {
  var_127234c5fdc9f8ae = zombie_perks::function_ab9b4123275d6153();
}

function func_should_drop_with_regular_powerups() {
  var_ff06637b610142ac = 0;

  if(!isDefined(level.var_caafd14b9b13924)) {
    level.var_caafd14b9b13924 = 0;
  }

  if(level.var_caafd14b9b13924 < 3 + level.players.size) {
    return false;
  }

  foreach(player in level.players) {
    if(player.perks_active.size < 6) {
      var_ff06637b610142ac = 1;
    }
  }

  if(var_ff06637b610142ac) {
    var_41410229d082dfb2 = 0.25 > randomfloat(1);

    if(var_41410229d082dfb2) {
      return true;
    }
  }

  return false;
}