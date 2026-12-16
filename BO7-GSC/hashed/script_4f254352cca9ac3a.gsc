/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4f254352cca9ac3a.gsc
**********************************************/

#using scripts\mp\gametypes\frun_free_run.gsc;
#using scripts\common\callbacks;
#using scripts\common\hud_util;
#using scripts\common\utility;

#namespace namespace_9f314779f547470c;

function init() {
  if(getdvarint(@ "hash_6f3357d1c86aa3c1", 1)) {
    level thread function_bda772536e8623ca();
    level callback::add(#"hash_6cd8138b7ddba849", &function_415ed4c7fc6c6f1b);
  }
}

function private function_bda772536e8623ca() {
  self notify(#"hash_6fddea6a09bfd739");
  self endon(#"hash_6fddea6a09bfd739");
  level endon(#"game_ended");
  level waittill(#"match_start_real_countdown", var_5dd764a22509ad15);

  if(var_5dd764a22509ad15 > 2) {
    wait var_5dd764a22509ad15 - 2;
  }

  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();
  var_cc391870082dcf41.var_15be1c6b49bd819d = 1;
  var_2bd7c18f5f8edad7 = [];

  foreach(player in level.players) {
    if(player.var_1ae950ea7671389d.var_60182941a9b030ae && !player.var_1ae950ea7671389d.var_1f220541f4ab586) {
      player.var_1ae950ea7671389d.var_1f220541f4ab586 = 1;
      var_2bd7c18f5f8edad7[var_2bd7c18f5f8edad7.size] = player;
      level thread utility::fadetoblackforplayer(player, 1, 0.6);
    }
  }

  wait 0.6;
  stopcinematicforall();

  foreach(player in var_2bd7c18f5f8edad7) {
    if(isDefined(player)) {
      level thread utility::fadetoblackforplayer(player, 0, 0.6);
    }
  }

  foreach(player in level.players) {
    player utility::function_232160414793eaa0(0);
  }
}

function private function_415ed4c7fc6c6f1b(params) {
  thread function_dbd82f3e03a65244();
}

function private function_dbd82f3e03a65244() {
  self notify(#"hash_85f48044544cb41c");
  self endon(#"hash_85f48044544cb41c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::ent_flag_wait("bink_complete");

  if(!self) {
    return;
  }

  hud_util::fade_out(0, "black");
  utility::ent_flag_wait_or_timeout("loading_done", 2);

  if(!self) {
    return;
  }

  var_cc391870082dcf41 = frun_free_run::function_97dc8f6dff0a9255();

  if(!var_cc391870082dcf41.var_15be1c6b49bd819d) {
    self.var_1ae950ea7671389d.var_60182941a9b030ae = 1;
    self playcinematicforplayer("sat_mp_freerun_intro", 1);
    utility::function_232160414793eaa0(1);
    thread hud_util::fade_in(0.5);
    wait 7.5;
    self.var_1ae950ea7671389d.var_60182941a9b030ae = 0;

    if(!self.var_1ae950ea7671389d.var_1f220541f4ab586) {
      self.var_1ae950ea7671389d.var_1f220541f4ab586 = 1;
      level thread utility::fadetoblackforplayer(self, 1, 0.6);
      wait 1;

      if(!self) {
        return;
      }

      level thread utility::fadetoblackforplayer(self, 0, 0.6);
    }

    utility::function_232160414793eaa0(0);
    return;
  }

  thread hud_util::fade_in(0.5);
}