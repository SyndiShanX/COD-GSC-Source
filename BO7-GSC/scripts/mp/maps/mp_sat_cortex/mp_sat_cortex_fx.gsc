/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_cortex\mp_sat_cortex_fx.gsc
**************************************************************/

#using scripts\common\scene;
#using scripts\common\utility;

#namespace mp_sat_cortex_fx;

function main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  var_861cdf549ddef0ca = ["twitch_a", "twitch_b", "twitch_c"];
  var_7290f4afcb38a695 = [2, 4];
  var_3397fa5c44b006f1 = utility::getStructArray("sat_mp_vig_cortex_lab_pose", "script_noteworthy");

  foreach(var_6d5072615954479d in var_3397fa5c44b006f1) {
    if(isDefined(var_6d5072615954479d)) {
      var_6d5072615954479d thread function_21d92089d62ecf52("idle_loop", var_861cdf549ddef0ca, var_7290f4afcb38a695);
    }
  }

  var_1135787fbcc7058e = getEntArray("world_event_trigger", #script_noteworthy);

  foreach(var_6556aa2b18078c7d in var_1135787fbcc7058e) {
    if(isDefined(var_6556aa2b18078c7d.script_fxid)) {
      var_6556aa2b18078c7d thread function_ebe77017f3f164c1(var_6556aa2b18078c7d.script_fxid);
    }
  }
}

function private function_21d92089d62ecf52(var_b197379cba9f569a, var_377b575de709460a, var_7290f4afcb38a695) {
  level endon(#"hash_ee6c6cbce51ca4db");
  level waittill(#"scriptables_ready");
  wait randomfloatrange(0.1, 0.5);

  while(true) {
    var_5a9b7554af738f6 = utility::array_random(var_377b575de709460a);
    scene::play(undefined, var_5a9b7554af738f6, undefined);
    n_rand = randomintrange(var_7290f4afcb38a695[0], var_7290f4afcb38a695[1]);

    for(i = 0; i < n_rand; i++) {
      scene::play(undefined, var_b197379cba9f569a, undefined);
    }
  }
}

function private function_ebe77017f3f164c1(s_world_event) {
  level endon(#"hash_ee6c6cbce51ca4db");
  var_8898b613c7c4a85 = 0;

  while(true) {
    if(!var_8898b613c7c4a85) {
      self waittill(#"trigger");
      activateworldevent(s_world_event);
      var_8898b613c7c4a85 = 1;
    } else {
      var_3a5d4c8e1bad474e = 0;

      foreach(player in level.players) {
        if(player istouching(self)) {
          var_3a5d4c8e1bad474e = 1;
          break;
        }
      }

      if(var_3a5d4c8e1bad474e == 0) {
        deactivateworldevent(s_world_event);
        var_8898b613c7c4a85 = 0;
      }
    }

    wait 0.25;
  }
}