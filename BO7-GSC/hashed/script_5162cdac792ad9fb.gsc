/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5162cdac792ad9fb.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\scriptable;
#using scripts\common\utility;

#namespace ob_intel;

function function_8b2bbbb5b2347c13() {
  if(getdvarint(@ "hash_1fbc80ee0748782c", 1) > 0) {
    level.var_e77f5b3233d81308 = [];
    var_dde6b920793f245f = utility::getStructArray("deadbolt_audio_intel", "targetname");
    level.var_e77f5b3233d81308["deadbolt_audio_intel"] = function_b57d979dd382572e("ob_intel_deadbolt_audio", var_dde6b920793f245f);
    var_cdb323ff4174490a = utility::getStructArray("deadbolt_radio_intel", "targetname");
    level.var_e77f5b3233d81308["deadbolt_radio_intel"] = function_b57d979dd382572e("ob_intel_deadbolt_radio", var_cdb323ff4174490a);
    var_964ae40593a0deeb = utility::getStructArray("terminus_audio_intel", "targetname");
    level.var_e77f5b3233d81308["terminus_audio_intel"] = function_b57d979dd382572e("ob_intel_terminus_audio", var_964ae40593a0deeb);
    var_340c90bc277ad5be = utility::getStructArray("terminus_radio_intel", "targetname");
    level.var_e77f5b3233d81308["terminus_radio_intel"] = function_b57d979dd382572e("ob_intel_terminus_radio", var_340c90bc277ad5be);
    var_484248d5b93412a0 = utility::getStructArray("terminus_audio_intel_warlord", "targetname");
    level.ob.var_b4cffd23970a7f45 = var_484248d5b93412a0;
    level.var_e77f5b3233d81308["note_intel"] = getentitylessscriptablearray("note_intel", #targetname);
    thread function_b74897a1f86119b1();
    scriptable::scriptable_addusedcallback(&function_96eed1c6d9490130);
  }
}

function private function_b57d979dd382572e(scriptable_name, struct_array) {
  scriptable_array = [];

  foreach(struct in struct_array) {
    if(isDefined(struct.season) && int(struct.season) > getdvarint(@ "hash_ddc349005b4d9cbb", 0)) {
      return;
    }

    radio = spawnscriptable(scriptable_name, struct.origin, struct.angles);

    if(isDefined(struct.script_noteworthy)) {
      radio.var_937bb8893d6bb1a9 = struct.script_noteworthy;

      radio thread function_5bd0fc90e1217464();
    }

    scriptable_array[scriptable_array.size] = radio;
  }

  return scriptable_array;
}

function private function_b74897a1f86119b1() {
  if(isDefined(level.var_e77f5b3233d81308["note_intel"])) {
    foreach(note in level.var_e77f5b3233d81308["note_intel"]) {
      note setscriptablepartstate("state", note.script_noteworthy);

      note thread function_3eb7be3ebc787879();
    }
  }
}

function function_5bd0fc90e1217464() {
  while(true) {
    if(getdvarint(@ "debug_intel", 0)) {
      print3d(self.origin + (0, 0, 10), self.var_937bb8893d6bb1a9, undefined, undefined, 0.5, undefined, 1);
    }

    waitframe();
  }
}

function function_3eb7be3ebc787879() {
  while(true) {
    if(getdvarint(@ "debug_intel", 0)) {
      print3d(self.origin + (0, 0, 10), self.script_noteworthy, undefined, undefined, 0.5, undefined, 1);
    }

    waitframe();
  }
}

function function_96eed1c6d9490130(instance, part, state, player, bautouse, usestring) {
  if(!isDefined(instance) || !issubstr(instance.type, "ob_intel")) {
    return;
  }

  instance setscriptablepartstate("state", "unusable");
  function_332e655b8aca6130(instance);
  wait 1;

  if(isDefined(instance.var_937bb8893d6bb1a9)) {
    overlord::playconversation(instance.var_937bb8893d6bb1a9, undefined, undefined, 0, instance.origin + (0, 0, 10), "overlord_intel");
  }

  instance setscriptablepartstate("intel_sfx", "stop");
  instance thread function_42ac30af53617d51();
}

function private function_42ac30af53617d51() {
  level endon(#"game_ended");
  wait 5;
  self setscriptablepartstate("state", "usable");
}

function private function_332e655b8aca6130(instance) {
  switch (instance.var_937bb8893d6bb1a9) {
    case #"hash_450ee5bc3bffa66b":
      instance setscriptablepartstate("intel_sfx", "start_mistake");
      break;
    case #"hash_25899687670ee5e6":
      instance setscriptablepartstate("intel_sfx", "start_mobilearmor");
      break;
    case #"hash_b04f01e7240b4bf6":
      instance setscriptablepartstate("intel_sfx", "start_chaosdown");
      break;
    case #"hash_77e01a6cb42f6303":
      instance setscriptablepartstate("intel_sfx", "start_testing");
      break;
    case #"hash_a202261611d5d72":
      instance setscriptablepartstate("intel_sfx", "start_whoisthisguy");
      break;
    default:
      instance setscriptablepartstate("intel_sfx", "start");
      break;
  }
}