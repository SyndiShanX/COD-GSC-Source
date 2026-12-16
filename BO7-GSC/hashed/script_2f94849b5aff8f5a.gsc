/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f94849b5aff8f5a.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_2c8ce58377654932;
#using script_33cd8a7250381109;
#using scripts\mp\gametypes\skirmish_util.gsc;
#using scripts\mp\hud_message;

#namespace namespace_a0bf8ee672af8086;

function function_cda6f4dac114bdbd(activitytype, activityname, var_c6bcf4c3f536e7f0, var_371c88e48945b1da, var_6cfc9f6f8887e477, var_43477c690a900669, var_949d47838d9eda4, var_45e622ba19d5ec65) {
  self endon(#"game_ended");
  self waittill(#"hash_686b852d5ec37ae0");
  var_abeeeb468698d789 = spawn("trigger_radius", var_c6bcf4c3f536e7f0 + (0, 0, level.var_fd5a14340d3320e9 * -1), 0, level.var_fd5a14340d3320e9, level.var_fd5a14340d3320e9 * 2);
  trigger::makeenterexittrigger(var_abeeeb468698d789, &function_f75f61241bfdf2a7, &function_2d48344bae366b03);
  var_abeeeb468698d789.activitytype = activitytype;
  var_abeeeb468698d789.activityname = activityname;
  var_abeeeb468698d789.var_43477c690a900669 = var_43477c690a900669;
  var_abeeeb468698d789.var_371c88e48945b1da = var_371c88e48945b1da;
  var_abeeeb468698d789.var_6cfc9f6f8887e477 = var_6cfc9f6f8887e477;
  var_abeeeb468698d789.var_949d47838d9eda4 = var_949d47838d9eda4;

  if(activitytype == #"secure") {
    var_abeeeb468698d789 enablelinkTo();
    var_abeeeb468698d789 linkTo(var_949d47838d9eda4);
  }

  level.var_85b177faa9935b2a.running[activitytype][activityname].var_abeeeb468698d789 = var_abeeeb468698d789;
}

function private function_471f1fdff7d8eb7f(var_949d47838d9eda4) {
  self.var_b34a3f453cfe9ffe = var_949d47838d9eda4;

  if(!isDefined(self.var_2c4f16e89cedf224)) {
    self.var_2c4f16e89cedf224 = [];
  }

  self.var_2c4f16e89cedf224[self.var_2c4f16e89cedf224.size] = var_949d47838d9eda4.objidnum;
  self setclientomnvar("ui_focused_objective_index", self.var_2c4f16e89cedf224[0]);

  if(var_949d47838d9eda4.activitytype == #"secure") {
    self.var_1deff603af6f44b2 = var_949d47838d9eda4;
    thread function_16aa1e0f34495129();
  }
}

function private function_16aa1e0f34495129() {
  level endon(#"disconnect");
  level endon(#"game_ended");
  self endon(#"hash_e05b1b6558d36625");

  while(self.var_1deff603af6f44b2) {
    var_16061c4a3e725c9a = skirmish_util::function_afc407a06438534e(self.var_1deff603af6f44b2) ? 2 : 1;
    self setclientomnvar("ui_skr_transmit_nearby_transmit_progress_friendly", self.var_1deff603af6f44b2.teamprogress[self.team] / 20 * var_16061c4a3e725c9a);
    self setclientomnvar("ui_skr_transmit_nearby_transmit_progress_enemy", (self.team == "axis" ? self.var_1deff603af6f44b2.teamprogress["allies"] : self.var_1deff603af6f44b2.teamprogress["axis"]) / 20 * var_16061c4a3e725c9a);
    waitframe();
  }
}

function function_b6c6158306afa9d8() {
  self.var_2c4f16e89cedf224 = [];
  self setclientomnvar("ui_focused_objective_index", -1);
}

function function_edfaa54bcb41517d(var_113dab568cb3b1c) {
  self.var_b34a3f453cfe9ffe = undefined;
  self.var_2c4f16e89cedf224 = arrayremove(self.var_2c4f16e89cedf224, var_113dab568cb3b1c.objidnum);

  if(self.var_2c4f16e89cedf224.size != 0) {
    self setclientomnvar("ui_focused_objective_index", self.var_2c4f16e89cedf224[0]);
  } else {
    self setclientomnvar("ui_focused_objective_index", -1);
  }

  if(var_113dab568cb3b1c.activitytype == #"secure") {
    self notify(#"hash_e05b1b6558d36625");
    self.var_1deff603af6f44b2 = undefined;
  }
}

function private function_e8b6a4bc3e20b809(trigger) {
  function_471f1fdff7d8eb7f(trigger.var_949d47838d9eda4);

  if(trigger.activitytype == #"secure") {
    trigger.var_949d47838d9eda4 namespace_e965e5c30872dcae::function_868bd071bd89616(self);
  }
}

function private function_f75f61241bfdf2a7(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  if(skirmish_util::function_afc407a06438534e(trigger)) {
    namespace_ccc9a50b2d185e5::function_75e6074c25cd3167(player, trigger);
  }

  foreach(activitytype in level.var_85b177faa9935b2a.running) {
    foreach(objective in activitytype) {
      if(isDefined(objective.var_abeeeb468698d789) && objective.var_abeeeb468698d789 != trigger) {
        [[objective.var_abeeeb468698d789.var_6cfc9f6f8887e477]](objective.var_abeeeb468698d789.var_949d47838d9eda4, player);
      }
    }
  }

  if(player.classname == "script_vehicle") {
    player.var_8866643b5017db0a = 1;

    if(isDefined(player.occupants)) {
      foreach(passenger in player.occupants) {
        passenger function_e8b6a4bc3e20b809(trigger);
        passenger.invehicle = player;
      }
    }

    return;
  }

  player function_e8b6a4bc3e20b809(trigger);
}

function private function_2d48344bae366b03(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  if(skirmish_util::function_afc407a06438534e(trigger)) {
    namespace_ccc9a50b2d185e5::function_e6efed248e069b22(player, trigger);
  }

  foreach(activitytype in level.var_85b177faa9935b2a.running) {
    foreach(objective in activitytype) {
      if(isDefined(objective.var_abeeeb468698d789) && objective.var_abeeeb468698d789 != trigger) {
        [[objective.var_abeeeb468698d789.var_371c88e48945b1da]](objective.var_abeeeb468698d789.var_949d47838d9eda4, player);
      }
    }
  }

  if(player.classname == "script_vehicle") {
    player.var_8866643b5017db0a = 0;

    if(isDefined(player.occupants)) {
      foreach(passenger in player.occupants) {
        passenger function_edfaa54bcb41517d(trigger.var_949d47838d9eda4);
      }
    }

    return;
  }

  if(!(isDefined(player.invehicle) && player.invehicle.var_8866643b5017db0a)) {
    player function_edfaa54bcb41517d(trigger.var_949d47838d9eda4);
  }
}

function function_b119ccd8bdd22fa5(activitytype, activityname, winningteam) {
  var_84d2fdc51186038e = "dom";

  if(activitytype == #"destroy") {
    var_84d2fdc51186038e = "destroy";
  } else if(activitytype == #"secure") {
    var_84d2fdc51186038e = "secure";
  }

  if(isDefined(level.var_85b177faa9935b2a.running[activitytype][activityname].var_abeeeb468698d789)) {
    var_abeeeb468698d789 = level.var_85b177faa9935b2a.running[activitytype][activityname].var_abeeeb468698d789;

    foreach(ent in var_abeeeb468698d789.triggerenterents) {
      if(isDefined(ent)) {
        if(isPlayer(ent)) {
          actualscore = undefined;

          if(activitytype == #"secure") {
            var_38e34c30519dde90 = level.var_85b177faa9935b2a.running[activitytype][activityname].var_949d47838d9eda4;
            var_b9b74b48fa884c8f = var_38e34c30519dde90.var_98a051b80739a41e;
            var_b8ef9992ea47b27 = 0;

            if(var_38e34c30519dde90.teamprogress && var_38e34c30519dde90.teamprogress[ent.team]) {
              actualscore = var_38e34c30519dde90.teamprogress[ent.team];
              var_b8ef9992ea47b27 = 1;
            }

            var_259d6175ec2b7ffb = !var_b8ef9992ea47b27;
          } else {
            var_b8ef9992ea47b27 = ent.team == winningteam;
            var_259d6175ec2b7ffb = !var_b8ef9992ea47b27;
            var_b9b74b48fa884c8f = var_b8ef9992ea47b27 && ent.var_bf516d5ed5a5050d == 1;
          }

          if(var_b8ef9992ea47b27) {
            if(var_b9b74b48fa884c8f) {
              ent hud_message::function_78fedf6f526825f4("skirmish_objective_" + var_84d2fdc51186038e + "_heat_completed", level.gametypebundle.var_e662dd7f27d462eb, actualscore);
            } else {
              ent hud_message::function_78fedf6f526825f4("skirmish_objective_" + var_84d2fdc51186038e + "_completed", level.gametypebundle.var_e662dd7f27d462eb, actualscore);
            }
          } else if(var_259d6175ec2b7ffb) {
            ent playsoundtoplayer("uin_sat_skirmish_objective_complete_by_enemies", ent);
            ent hud_message::function_78fedf6f526825f4("skirmish_objective_" + var_84d2fdc51186038e + "_failed", level.gametypebundle.var_e662dd7f27d462eb);
          }
        }

        function_2d48344bae366b03(ent, var_abeeeb468698d789);
      }
    }

    var_abeeeb468698d789 delete();
    level.var_85b177faa9935b2a.running[activitytype][activityname].var_abeeeb468698d789 = undefined;
  }
}