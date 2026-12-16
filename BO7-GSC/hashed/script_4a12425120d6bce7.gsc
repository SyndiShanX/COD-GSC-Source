/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a12425120d6bce7.gsc
**********************************************/

#using script_19aec99df234f03a;
#using scripts\common\callbacks;
#using scripts\mp\challenges;
#using scripts\mp\rank;
#using scripts\mp\utility\game;
#using scripts\mp\utility\points;
#using scripts\mp\utility\stats;

#namespace namespace_cbc1baec478b39b9;

function autoexec main() {
  if(getdvarint(@ "hash_367510cfee2c43fc", 1)) {
    level callback::add(#"hash_d1a92de471252a4c", &init);
  }
}

function init(params) {
  bundle = game_utility_mp::function_4b7180ed8c2e9742("cheertunables");

  if(!isDefined(bundle)) {
    return;
  }

  level callback::add(#"hash_d06b059fdd983fc3", &function_fe02ea67f0552991);
  level callback::add(#"player_disconnect", &onplayerdisconnect);
  level callback::add(#"game_ended", &function_cf7e0fbbd1e7f02c);
  function_7cfb39090c195fe2(bundle);

  if(getdvarint(@ "hash_2e40cf82b0bb8fed")) {
    level thread function_eef7bec18adc2693();
  }
}

function function_7cfb39090c195fe2(bundle) {
  if(isDefined(game[#"hash_da5b8dd6f70941b1"])) {
    return;
  }

  bundle = game_utility_mp::function_4b7180ed8c2e9742("cheertunables");

  if(!isDefined(bundle)) {
    assertmsg("<dev string:x24>");
    return;
  }

  index = 0;
  level.var_f3bd8605b03dad4b = [];

  foreach(sfx in bundle.var_790f994fa73786d3) {
    level.var_f3bd8605b03dad4b[index] = sfx.sfxalias;
    index++;
  }

  game[#"hash_da5b8dd6f70941b1"] = [];
  level.var_a33bf168251ed52e = bundle.rewardinterval;

  foreach(var_a4fde6ff362f4b88 in bundle.var_56000118be575946) {
    scoreevent = var_a4fde6ff362f4b88.scoreevent;

    if(!isDefined(scoreevent)) {
      continue;
    }

    bonusscoreevent = var_a4fde6ff362f4b88.bonusscoreevent;

    if(!isDefined(bonusscoreevent)) {
      continue;
    }

    game[#"hash_da5b8dd6f70941b1"][scoreevent] = bonusscoreevent;
  }
}

function function_fe02ea67f0552991(params) {
  bonusevent = game[#"hash_da5b8dd6f70941b1"][params.event];

  if(!isDefined(bonusevent)) {
    return;
  }

  points::doscoreevent(bonusevent);

  if(!isDefined(self.var_3d511b45aac05a57)) {
    self.var_3d511b45aac05a57 = level.var_a33bf168251ed52e;
  }

  if(!isDefined(self.var_9bdc8acfc0e25417)) {
    self.var_9bdc8acfc0e25417 = 0;
  }

  basepoints = self.pers["extrascore5"] ?? 0;
  newpoints = rank::getscoreinfovalue(bonusevent);
  var_abe37d5e31a6b83e = basepoints + newpoints;
  stats::function_fe615555f60e88b9(var_abe37d5e31a6b83e, "extrascore5");

  while(var_abe37d5e31a6b83e >= self.var_3d511b45aac05a57 && self.var_9bdc8acfc0e25417 < level.gametypebundle.awardtiers.size) {
    namespace_69e3a436b5d8370e::function_65899efd82f98479(level.gametypebundle.awardtiers[self.var_9bdc8acfc0e25417]);

    if(isDefined(level.var_f3bd8605b03dad4b[self.var_9bdc8acfc0e25417])) {
      self playlocalsound(level.var_f3bd8605b03dad4b[self.var_9bdc8acfc0e25417], undefined, undefined, 1);
    }

    self.var_9bdc8acfc0e25417++;
    self.var_3d511b45aac05a57 += level.var_a33bf168251ed52e;
  }

  function_225417042839c73c(params.event, bonusevent, self.var_9bdc8acfc0e25417 ?? 0);
}

function private function_eef7bec18adc2693() {
  self notify("4557581b87e04cbb");
  self endon("4557581b87e04cbb");
  var_fffcd2dd46b4abb1 = getdvarfloat(@ "hash_87bae6334863567");
  assert(var_fffcd2dd46b4abb1, "<dev string:x8e>");

  if(!isDefined(var_fffcd2dd46b4abb1)) {
    var_fffcd2dd46b4abb1 = 30;
  }

  self waittill(#"matchStartTimer_done");

  while(true) {
    if(!level.var_89fedc7ebd00b7c8.size) {
      wait var_fffcd2dd46b4abb1 / 10;
      continue;
    }

    var_61c4c7985891912a = arraycopy(level.var_89fedc7ebd00b7c8);
    var_48386fe02f63e8b0 = var_fffcd2dd46b4abb1 / var_61c4c7985891912a.size;

    if(var_48386fe02f63e8b0 <= level.framedurationseconds) {
      var_48386fe02f63e8b0 = level.framedurationseconds;
    }

    foreach(player in var_61c4c7985891912a) {
      player thread challenges::function_982c8e69cf3fa5c4(#"ae_stringref_cheer_ltm", player function_fc5e246bd8a5a25c());
      wait var_48386fe02f63e8b0;
    }
  }
}

function private function_fc5e246bd8a5a25c() {
  var_e3426b7cf423e557 = {
    #var_4c35d13f1c15573: 0, #var_5b13a5f3f7a14abe: 0
  };
  var_e3426b7cf423e557.var_5b13a5f3f7a14abe = self.pers["extrascore5"] ?? 0;

  if(!isDefined(self.var_35f6acc30cd5ec76)) {
    var_e3426b7cf423e557.var_4c35d13f1c15573 = var_e3426b7cf423e557.var_5b13a5f3f7a14abe;
  } else {
    var_e3426b7cf423e557.var_4c35d13f1c15573 = var_e3426b7cf423e557.var_5b13a5f3f7a14abe - self.var_35f6acc30cd5ec76;
  }

  self.var_35f6acc30cd5ec76 = var_e3426b7cf423e557.var_5b13a5f3f7a14abe;
  return var_e3426b7cf423e557;
}

function private onplayerdisconnect(params) {
  if(!getdvarint(@ "hash_2e40cf82b0bb8fed")) {
    return;
  }

  thread challenges::function_982c8e69cf3fa5c4(#"ae_stringref_cheer_ltm", function_fc5e246bd8a5a25c());
}

function private function_cf7e0fbbd1e7f02c(params) {
  foreach(player in level.players) {
    player dlog_recordplayerevent("dlog_event_cheer_end_match", ["cheer_level", player.var_9bdc8acfc0e25417 ?? 0]);
  }

  if(!getdvarint(@ "hash_2e40cf82b0bb8fed")) {
    return;
  }

  foreach(player in level.var_89fedc7ebd00b7c8) {
    player thread challenges::function_982c8e69cf3fa5c4(#"ae_stringref_cheer_ltm", player function_fc5e246bd8a5a25c());
  }
}

function private function_225417042839c73c(scoreevent, var_3b18b2cbf6a6180d, var_c134cedd8c669c9) {
  self dlog_recordplayerevent("dlog_event_cheer_event_earned", ["original_event", scoreevent, "cheer_event", var_3b18b2cbf6a6180d, "cheer_level", var_c134cedd8c669c9, "time_earned", gettime()]);
}