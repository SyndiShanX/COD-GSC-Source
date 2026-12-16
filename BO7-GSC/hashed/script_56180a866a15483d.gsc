/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56180a866a15483d.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_dd551179d4bb8c8;

function private autoexec __init__system__() {
  system::register("reign_drops", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("reign_drops", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  self endon(#"disconnect", #"bled_out");
  root = powerups::function_8ee77fc699f9d8c3();
  var_8e2d6c266da0bfdd = [function_754fedba6365be89(1), function_754fedba6365be89(2), function_754fedba6365be89(3), function_754fedba6365be89(4), function_754fedba6365be89(5), function_754fedba6365be89(6), function_754fedba6365be89(7), function_754fedba6365be89(8), function_754fedba6365be89(9)];
  var_9529a4f450c98260 = bgb::function_5e53a4c5e5a4250e(var_8e2d6c266da0bfdd);

  if(isDefined(root.powerups["full_power"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("full_power", function_754fedba6365be89(1));
    } else {
      thread powerups::powerup_activate("full_power");
    }
  }

  if(isDefined(root.powerups["bonus_points_team"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("bonus_points_team", function_754fedba6365be89(2));
    } else {
      thread powerups::powerup_activate("bonus_points_team");
    }
  }

  if(isDefined(root.powerups["nuke"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("nuke", function_754fedba6365be89(3));
    } else {
      thread bgb::function_9ecd75f64d86a93f("nuke", undefined, 1);
    }
  }

  if(isDefined(root.powerups["full_armor"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("full_armor", function_754fedba6365be89(4));
    } else {
      thread powerups::powerup_activate("full_armor");
    }
  }

  if(isDefined(root.powerups["free_perk"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("free_perk", function_754fedba6365be89(5));
    } else {
      thread powerups::powerup_activate("free_perk");
    }
  }

  if(isDefined(root.powerups["fire_sale"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("fire_sale", function_754fedba6365be89(6));
    } else {
      thread powerups::powerup_activate("fire_sale");
    }
  }

  if(isDefined(root.powerups["insta_kill"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("insta_kill", function_754fedba6365be89(7));
    } else {
      thread powerups::powerup_activate("insta_kill");
    }
  }

  if(isDefined(root.powerups["full_ammo"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("full_ammo", function_754fedba6365be89(8));
    } else {
      thread powerups::powerup_activate("full_ammo");
    }
  }

  if(isDefined(root.powerups["double_points"])) {
    if(var_9529a4f450c98260) {
      level thread bgb::function_9ecd75f64d86a93f("double_points", function_754fedba6365be89(9));
    } else {
      thread powerups::powerup_activate("double_points");
    }
  }

  self.var_c62e4fea49c6f881 = 1;
  thread function_2cac3890e63bc89();
}

function validation() {
  return true;
}

function function_2cac3890e63bc89() {
  waitframe();
  n_start_time = gettime();
  n_total_time = 0;

  while(isDefined(level.active_powerups) && level.active_powerups.size) {
    wait 0.5;
    n_current_time = gettime();
    n_total_time = (n_current_time - n_start_time) / 1000;

    if(n_total_time >= 28) {
      break;
    }
  }

  self.var_c62e4fea49c6f881 = undefined;
}

function function_754fedba6365be89(var_14d261fa908e3926) {
  var_65b05724b1d344d7 = bgb::function_d38deee41dc2c68b();
  v_up = (0, 0, 5);
  var_4e17aad4283fd15e = var_65b05724b1d344d7 + anglesToForward(self.angles) * 60 + v_up;
  var_4e17abd4283fd391 = var_4e17aad4283fd15e + anglesToForward(self.angles) * 60 + v_up;

  switch (var_14d261fa908e3926) {
    case 1:
      v_origin = var_65b05724b1d344d7 + anglestoright(self.angles) * -60 + v_up;
      break;
    case 2:
      v_origin = var_65b05724b1d344d7;
      break;
    case 3:
      v_origin = var_65b05724b1d344d7 + anglestoright(self.angles) * 60 + v_up;
      break;
    case 4:
      v_origin = var_4e17aad4283fd15e + anglestoright(self.angles) * -60 + v_up;
      break;
    case 5:
      v_origin = var_4e17aad4283fd15e;
      break;
    case 6:
      v_origin = var_4e17aad4283fd15e + anglestoright(self.angles) * 60 + v_up;
      break;
    case 7:
      v_origin = var_4e17abd4283fd391 + anglestoright(self.angles) * -60 + v_up;
      break;
    case 8:
      v_origin = var_4e17abd4283fd391;
      break;
    case 9:
      v_origin = var_4e17abd4283fd391 + anglestoright(self.angles) * 60 + v_up;
      break;
    default:
      v_origin = var_65b05724b1d344d7;
      break;
  }

  return v_origin;
}