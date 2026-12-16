/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f3c7170aedfefd7.gsc
**********************************************/

#using script_54e6d1e4fb728cb8;
#using scripts\common\utility;

#namespace ftue_enemy;

function function_ce599a01d4e10939(callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"hash_ff569078340e8cc2");
  self[[callback]]();
}

function function_881bf60afbf4f8d2(delta, callback, onlybots) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  foreach(enemy in level.players) {
    if(onlybots) {
      if(!isbot(enemy)) {
        continue;
      }
    }

    function_cdf8209cee254414(enemy, delta, callback);
  }
}

function function_cdf8209cee254414(enemy, delta, callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_53ec9f3d22255466");
  self.var_584e86531718eb52 = callback;

  if(!isalliedsentient(self, enemy)) {
    foreach(item in enemy.var_d5e836adfb09a0ef) {
      if(!isDefined(item)) {
        continue;
      }

      childthread ftue_camera::function_7c311fa7c48e8381(item.origin, delta, &function_60388fa5ccb58ff0);
    }
  }
}

function function_d571f29fec698d6e(callback, onlybots) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  foreach(enemy in level.players) {
    if(onlybots) {
      if(!isbot(enemy)) {
        continue;
      }
    }

    function_43a36afe8d63fa08(enemy, callback);
  }
}

function function_43a36afe8d63fa08(enemy, callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isalliedsentient(self, enemy)) {
    foreach(item in enemy.var_d5e836adfb09a0ef) {
      if(!isDefined(item)) {
        continue;
      }

      thread function_9f7617e8618a5067(item, callback);
    }
  }
}

function function_60388fa5ccb58ff0() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self[[self.var_584e86531718eb52]]();
  self notify(#"hash_53ec9f3d22255466");
}

function function_9f7617e8618a5067(item, callback) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_31edcd8fb3f7e756");
  utility::waittill_any("self_pickedupitem_plunder", "self_pickedupitem_weapon", "self_pickedupitem_" + item.type);
  self[[callback]]();
  self notify(#"hash_31edcd8fb3f7e756");
}