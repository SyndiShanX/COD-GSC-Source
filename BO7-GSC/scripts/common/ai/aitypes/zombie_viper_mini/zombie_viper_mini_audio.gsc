/***********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper_mini\zombie_viper_mini_audio.gsc
***********************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_5bb62e04d5b4ab12;

function function_dac9152f7581d586() {
  if(utility::flag("viper_mini_audio")) {
    return;
  }

  utility::flag_set("viper_mini_audio");
  zombie_vox::function_28083d2f068d5967("vox_taunt", "vox_taunt", "dx_zm_aiuk_adbt_klub_aikbtcmbcht", 2, 5200);
  zombie_vox::function_28083d2f068d5967("vox_downs_player", "vox_downs_player", "dx_zm_aiuk_adbt_klub_aikbtdnpl", 3, 5300);
  zombie_vox::function_28083d2f068d5967("vox_self_destruct", "vox_self_destruct", "dx_zm_aiuk_adbt_klub_aikbtsfdt", 3, 5900);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7920cd06bcb55c15);

  if(!isDefined(level.var_76ee2d6ca72d307c)) {
    level.var_76ee2d6ca72d307c = [];
  }
}

function init() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.enablevo) {
    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f5b742fa9be69b95) {
      self.var_651f886e839b954e = &function_b39fce6a03245e09;
      thread play_zombie_ambient_repeating();
    }

    zombie_vox::function_7d3ef48380693515(&function_8dbbaafd4479600f);
  }
}

function function_726ea9c78a3aeb64() {
  if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.enablevo) {
    curr_time = gettime();
    cooldown_ms = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f5b742fa9be69b95 ? 5000 : 10000;

    if(!isDefined(level.var_76ee2d6ca72d307c["vox_self_destruct"]) || curr_time - level.var_76ee2d6ca72d307c["vox_self_destruct"] > cooldown_ms) {
      level.var_76ee2d6ca72d307c["vox_self_destruct"] = curr_time;
      var_41fd1f667b65256d = zombie_vox::function_60b4e7f5dcc09735();

      if(function_9ab89894f4bcc56c(var_41fd1f667b65256d)) {
        self stopsoundchannel(var_41fd1f667b65256d);
      }

      level function_8dbbaafd4479600f("vox_self_destruct", self, "vox_self_destruct", "dx_zm_aiuk_adbt_klub_aikbtsfdt", 3);
    }
  }
}

function private function_8dbbaafd4479600f(event, zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618) {
  if(!zombie val::get("allow_vo")) {
    return;
  }

  switch (event) {
    case #"hash_8f4226cc8eb98081":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(3), 1);
      break;
    case #"hash_9eb589cf515a9ddc":
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(3), 1);
      zombie zombie_vox::function_bb5be6a2c88bc5f4(utility::function_4b74c15943231980(3), 2);
      break;
    default:
      break;
  }

  level thread zombie_vox::function_e7828eef0e4316d6(zombie, scriptable_state, alias, priority, var_9a3bc44f9b1e1618);
}

function private function_7920cd06bcb55c15(params) {
  if(isDefined(self)) {
    if(self isscriptable()) {
      utility::function_7c10ea82c1e305b8("sound_vo", "off");
    }

    var_41fd1f667b65256d = zombie_vox::function_60b4e7f5dcc09735();

    if(function_9ab89894f4bcc56c(var_41fd1f667b65256d)) {
      self stopsoundchannel(var_41fd1f667b65256d);
    }
  }
}

function private function_b39fce6a03245e09(player) {
  thread function_15ee0d5ebcf2c0c6();
}

function private function_15ee0d5ebcf2c0c6(player) {
  self endon(#"death");
  wait 4;

  if(self isscriptable()) {
    utility::function_7c10ea82c1e305b8("sound_vo", "off");
  }

  var_41fd1f667b65256d = zombie_vox::function_60b4e7f5dcc09735();

  if(function_9ab89894f4bcc56c(var_41fd1f667b65256d)) {
    self stopsoundchannel(var_41fd1f667b65256d);
  }

  waitframe();
  level thread function_8dbbaafd4479600f("vox_downs_player", self, "vox_downs_player", "dx_zm_aiuk_adbt_klub_aikbtdnpl", 3, 5300);
}

function play_zombie_ambient_repeating() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  waitframe();
  var_a50f94f03edff6b3 = 0;

  while(true) {
    b_played_vo = 0;

    if(val::get("play_ambient_vo") && val::get("allow_vo") && !utility::ent_flag("playing_vo") && !self._blackboard.zombieunreachableisattacking && (!isDefined(level.var_7538460147be1e93) || level.var_7538460147be1e93 < 3)) {
      params = function_1b87ac2ceedba500();
      curr_time = gettime();

      if(params.var_dc8cb35f39318c8e > 0 && isDefined(params.var_a2ca231ce4d6b000) && (utility::percent_chance(params.var_dc8cb35f39318c8e) || var_a50f94f03edff6b3 >= 30) && (!isDefined(level.var_76ee2d6ca72d307c[params.var_a2ca231ce4d6b000]) || curr_time - level.var_76ee2d6ca72d307c[params.var_a2ca231ce4d6b000] > 5000)) {
        b_played_vo = 1;
        var_a50f94f03edff6b3 = 0;

        if(!isDefined(level.var_7538460147be1e93)) {
          level.var_7538460147be1e93 = 0;
        }

        level.var_7538460147be1e93++;
        level.var_76ee2d6ca72d307c[params.var_a2ca231ce4d6b000] = curr_time;
        zombie_vox::function_5ac4bed4a907abf5(params.var_a2ca231ce4d6b000);
        waitframe();
        utility::function_adae3a467e19ce3("playing_vo");
        level.var_7538460147be1e93--;

        if(level.var_7538460147be1e93 < 0) {
          level.var_7538460147be1e93 = 0;
        }
      } else {
        var_a50f94f03edff6b3++;
      }
    }

    wait b_played_vo ? 10 : 1;
  }
}

function private function_1b87ac2ceedba500() {
  params = spawnStruct();

  if(isDefined(self.enemy)) {
    var_419305557a246c4c = ["vox_taunt"];
    params.var_a2ca231ce4d6b000 = var_419305557a246c4c[randomintrange(0, var_419305557a246c4c.size)];
    params.var_dc8cb35f39318c8e = 10;
  }

  return params;
}