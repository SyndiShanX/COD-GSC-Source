/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b686c47509152db.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_ee_headphones;

function private autoexec __init__system__() {
  system::register(#"ee_headphones", #"zm_quest", &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  setdvarifuninitialized(@ "enable_ee_headphones", 1);

  if(!getdvarint(@ "enable_ee_headphones", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level.var_96f7a2d32e3a7533 = zm_quest::get_quest(#"ee_headphones");
  zm_quest::register_quest_step(#"ee_headphones", #"headphones", &function_6af005f349aa0bf7, &function_64ff58234fcf866d);
  zm_quest::register_quest_step(#"ee_headphones", #"use_1", &setup_step_1, &function_2da96849bb2e5994);
  zm_quest::register_quest_step(#"ee_headphones", #"use_2", &setup_step_2, &function_2da96b49bb2e602d);
  zm_quest::register_quest_step(#"ee_headphones", #"use_3", &setup_step_3, &function_2da96a49bb2e5dfa);
}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "enable_ee_headphones", 0) || !getmatchrulesdata("zmData", "sideContentEnabled")) {
    return;
  }

  level utility::flag_wait("scriptables_ready");
  var_be003acb4a147459 = getentitylessscriptablearray("ee_headphones", #targetname);

  if(var_be003acb4a147459.size < 3) {
    return;
  }

  level utility::flag_wait("begin_round_logic");
  zm_save::function_1f44a48caae2acbf();
  thread zm_quest::start_quest(#"ee_headphones");
}

function private function_6af005f349aa0bf7(b_skipped, var_97787b06ac7d7c0f) {
  var_be003acb4a147459 = getentitylessscriptablearray("ee_headphones", #targetname);

  foreach(headphone in var_be003acb4a147459) {
    headphone setscriptablepartstate("body", "useable");

    switch (int(headphone.script_noteworthy)) {
      case 1:
        level.var_96f7a2d32e3a7533.var_26456974c80af9c0 = headphone;
        break;
      case 2:
        level.var_96f7a2d32e3a7533.var_26456c74c80b0059 = headphone;
        break;
      case 3:
        level.var_96f7a2d32e3a7533.var_26456b74c80afe26 = headphone;
        break;
    }
  }

  level.var_96f7a2d32e3a7533.activation_counter = 0;
  scriptable::scriptable_addusedcallback(&headphones_used);
}

function private function_64ff58234fcf866d(b_skipped, var_97787b06ac7d7c0f) {
  if(!var_97787b06ac7d7c0f) {
    wait 2;
    level musicbank_utility::function_5aca66c390aa347d(level.players, #"headphone_song");
  }
}

function private setup_step_1(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level.var_96f7a2d32e3a7533.var_26456974c80af9c0 waittill(#"headphones_used");
  }
}

function private function_2da96849bb2e5994(b_skipped, var_97787b06ac7d7c0f) {
  level.var_96f7a2d32e3a7533.activation_counter++;
  level.var_96f7a2d32e3a7533.var_26456974c80af9c0 setscriptablepartstate("body", "activated_" + level.var_96f7a2d32e3a7533.activation_counter);
}

function private setup_step_2(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level.var_96f7a2d32e3a7533.var_26456c74c80b0059 waittill(#"headphones_used");
  }
}

function private function_2da96b49bb2e602d(b_skipped, var_97787b06ac7d7c0f) {
  level.var_96f7a2d32e3a7533.activation_counter++;
  level.var_96f7a2d32e3a7533.var_26456c74c80b0059 setscriptablepartstate("body", "activated_" + level.var_96f7a2d32e3a7533.activation_counter);
}

function private setup_step_3(b_skipped, var_97787b06ac7d7c0f) {
  if(!b_skipped) {
    level.var_96f7a2d32e3a7533.var_26456b74c80afe26 waittill(#"headphones_used");
  }
}

function private function_2da96a49bb2e5dfa(b_skipped, var_97787b06ac7d7c0f) {
  level.var_96f7a2d32e3a7533.activation_counter++;
  level.var_96f7a2d32e3a7533.var_26456b74c80afe26 setscriptablepartstate("body", "activated_" + level.var_96f7a2d32e3a7533.activation_counter);
}

function private headphones_used(scriptable, part, state, player, bautouse, usestring) {
  if(!isDefined(scriptable) || scriptable.type != "zm_t10_ee_headphones" || scriptable.b_used) {
    return;
  }

  scriptable.b_used = 1;
  scriptable notify(#"headphones_used");
}