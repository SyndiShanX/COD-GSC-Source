/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63bd613ea1d02b87.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace namespace_f9987a438e66cf18;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_vfx_capture.gsc", #"test", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests_utility::function_8ea000c274f2063e();
  autotests::function_5c8c87763724c132();
  return true;
}

function function_534e1d8cb37f9049() {
  for(attempt = 0; attempt < 60; attempt++) {
    if(isautopilot(self)) {
      return true;
    }

    autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("<dev string:x24>" + attempt, 1, "<dev string:x36>", 31));
    autotests::function_9b1a7c6c9511053d("<dev string:x63>");
    adddebugcommand("<dev string:x82>");

    msg = utility::waittill_any_in_array_or_timeout(["enter_autopilot"], 3);

    if(isDefined(msg) && msg != "timeout") {
      autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("enter_autopilot found, autopilot enabled?", isautopilot(self), "scripts/autotests/mp/test_mp_vfx_capture.gsc", 38));
    }
  }

  return false;
}

function function_749fab9fb8e11de7() {
  var_b95c5e9ab5477ebd = getdvarint(@ "hash_eca3c8b3c6b554ec", getmaxclients());

  if(var_b95c5e9ab5477ebd != -1) {
    var_de41b0ea7b684104 = var_b95c5e9ab5477ebd - level.players.size;
    setDvar(@ "dev_spawnbots", var_de41b0ea7b684104);
    autotests::function_9b1a7c6c9511053d("Spawning Max Bots (set dev_spawnBots " + var_de41b0ea7b684104 + ")");
  }

  var_565caf5149264872 = utility::callsharedfunc(#"game_utility", #"hash_c7bd2494f8cf6f3c");

  if(!var_565caf5149264872) {
    player = autotests_utility_player::get_player();
    var_fcf748ce352fc8a3 = player function_534e1d8cb37f9049();
    autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Autopilot Enabled?", var_fcf748ce352fc8a3, "scripts/autotests/mp/test_mp_vfx_capture.gsc", 60));
  }

  wait 60;
  autotests::function_d84657f448aaeef6("Turning ON particle_profile_trace", 1, "scripts/autotests/mp/test_mp_vfx_capture.gsc", 64);
  setomnvarforallclients("particle_profiler", 1);
  wait 30;
  setomnvarforallclients("particle_profiler", 0);
  autotests::function_d84657f448aaeef6("Turning OFF particle_profile_trace", 1, "scripts/autotests/mp/test_mp_vfx_capture.gsc", 68);
  wait 5;
  level thread gamelogic_mp::forceend();
  autotests_utility::function_4cd42a15157be748();
  return false;
}