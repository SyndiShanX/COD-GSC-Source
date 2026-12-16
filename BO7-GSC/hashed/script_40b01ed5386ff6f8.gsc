/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_40b01ed5386ff6f8.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_1cf66580240d2df6;

function private autoexec __init__system__() {
  system::register(#"hash_8dbaf69f85bdb98c", undefined, undefined, &function_b6be002ded91274c);
}

function private function_b6be002ded91274c() {
  if(!getdvarint(@ "hash_1389eb7dad9f9d83", 0) && !level.var_73a9d94b186eeab5) {
    return;
  }

  level.var_ca03036ae0af1c8e = zm_quest::get_quest(#"hash_20b74f12ce8f37ea");
  zm_quest::register_quest_step(#"hash_20b74f12ce8f37ea", #"step_1", &setup_step_1, &function_61e5b348e99af311);
  level utility::flag_wait_all("zm_sat_scarab_ee_song_cs_completed", "zm_quest_initialized", "scriptables_ready", "begin_round_logic");
  level zm_save::function_1f44a48caae2acbf();
  level thread zm_quest::start_quest(#"hash_20b74f12ce8f37ea");
}

function private setup_step_1(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    return;
  }

  var_a7a67b26da8b709d = utility::getStruct("ee_song_gramophone", "script_noteworthy");

  if(var_a7a67b26da8b709d) {
    level.var_ca03036ae0af1c8e.var_b093ebc9d3c58622 = utility::spawn_model("t10_zm_gramophone", var_a7a67b26da8b709d.origin, var_a7a67b26da8b709d.angles);
    level.var_ca03036ae0af1c8e.interaction = zm_quest::function_91f9590e98d57ff6(var_a7a67b26da8b709d.origin + (0, 0, 0), &function_62cea65d150dfbe2, &function_54047004ac8f03b6);
    level.var_ca03036ae0af1c8e.var_a897304b0b75679 = 0;
    var_dfe156b1a8246ea0 = utility::getStruct("ee_song_gramophone_record", "script_noteworthy");
    level.var_ca03036ae0af1c8e.var_904656f3af1be11b = utility::spawn_model("t10_zm_gramophone_record", var_dfe156b1a8246ea0.origin, var_dfe156b1a8246ea0.angles);
    level utility::flag_wait("ee_song_music_played");
  }
}

function private function_61e5b348e99af311(b_skipped, var_97787b06ac7d7c0f) {
  if(b_skipped || var_97787b06ac7d7c0f) {
    var_a7a67b26da8b709d = utility::getStruct("ee_song_gramophone", "script_noteworthy");
    utility::spawn_model("t10_zm_gramophone", var_a7a67b26da8b709d.origin, var_a7a67b26da8b709d.angles);
    var_dfe156b1a8246ea0 = utility::getStruct("ee_song_gramophone_record", "script_noteworthy");
    utility::spawn_model("t10_zm_gramophone_record", var_dfe156b1a8246ea0.origin, var_dfe156b1a8246ea0.angles);
  }
}

function private function_62cea65d150dfbe2(player) {
  level utility::flag_set("ee_song_music_played");
  playsoundatpos(level.var_ca03036ae0af1c8e.var_b093ebc9d3c58622.origin, "mus_scarab_phonography_sams_dream");
  level.var_ca03036ae0af1c8e.var_904656f3af1be11b thread function_7103da14c8dd286e();
  level thread function_34fe4bf341fd3306();
  waitframe();
  self freescriptable();
}

function private function_54047004ac8f03b6(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_7103da14c8dd286e() {
  level endon(#"game_ended");
  level endon(#"hash_6dd9c024b675eef8");

  while(true) {
    newangles = combineangles(self.angles, (0, -45, 0));
    self rotateTo(newangles, 0.625);
    self waittill(#"rotatedone");
  }
}

function function_34fe4bf341fd3306() {
  level endon(#"game_ended");
  wait 30;
  level notify(#"hash_6dd9c024b675eef8");
}