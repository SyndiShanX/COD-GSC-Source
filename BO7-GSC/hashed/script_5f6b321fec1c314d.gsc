/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f6b321fec1c314d.gsc
**********************************************/

#using scripts\common\utility;

#namespace t10_mp_execution_powerkick;

function private autoexec main() {
  utility::registersharedfunc(#"execution", hashcat(#"hash_4d1bbe3897b62769", "t10_mp_execution_powerkick"), &function_999dc84de6fe752f);
}

function private function_999dc84de6fe752f(attacker, victim, var_d3cdbd00ed96a2dd) {
  attacker endon(#"death_or_disconnect");
  attacker endon(#"execution_stopped");
  victim endon(#"disconnect");

  if(var_d3cdbd00ed96a2dd) {
    return;
  }

  victimstance = victim getstance();

  switch (victimstance) {
    case #"hash_c6775c88e38f7803":
      wait 0;
      function_c86a3dce1a829533(attacker, victim);
      break;
    case #"hash_3fed0cbd303639eb":
      wait 0;
      function_c86a3dce1a829533(attacker, victim);
      break;
    case #"hash_d91940431ed7c605":
      if(victim.inlaststand) {
        wait 0;
        function_c86a3dce1a829533(attacker, victim);
        break;
      } else {
        wait 0;
        function_c86a3dce1a829533(attacker, victim);
        break;
      }
    default:
      break;
  }
}

function private function_c86a3dce1a829533(attacker, victim) {
  thread function_8849a2c0b875e141(attacker, ["death_or_disconnect", "execution_stopped"]);
  thread function_8849a2c0b875e141(victim, ["disconnect", "begin_killcam"]);
  attacker playcinematicforplayer("t10_mp_execution_powerkick");
  victim playcinematicforplayer("t10_mp_execution_powerkick");
}

function private function_8849a2c0b875e141(player, var_8ddf371283a9665f) {
  level endon(#"game_ended");
  player utility::waittill_any_in_array_or_timeout(var_8ddf371283a9665f, 5);
  player stopcinematicforplayer();
}