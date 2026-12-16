/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_305f0b63d23a7816.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using script_a195974d0e328b0;
#using scripts\common\callbacks;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\operator;

#namespace namespace_5ae7e87365d71371;

function autoexec function_45b639930fc7be78() {
  if(!level.gametypebundle.var_ef8b60468f8f3d13) {
    return;
  }

  level.var_c57ff57d8b66d391 = 1;
  connect_event_aggregator::registeronconnectcallback(&function_f920fea48ca9cec3);
  callback::add(#"player_spawned", &function_f211ce0104d7ece2);
  level ui::lui_registercallback("toggle_camera_view", &function_cc2b9d82ff228048);
}

function private function_f920fea48ca9cec3() {
  self endon(#"disconnect");

  if(!isbot(self)) {
    self notifyonplayercommand("third_person_down_press", "+actionslot 2");
    self notifyonplayercommand("third_person_down_release", "-actionslot 2");
    self notifyonplayercommand("third_person_toggle", "third_person_toggle");
  }

  thread function_5b4c404324c53c39();
}

function private function_f211ce0104d7ece2(params) {
  var_2f074dacf1c6f38f = self getclientomnvar("ui_toggle_third_person");

  if(var_2f074dacf1c6f38f) {
    thirdpersontoggle(1);
    return;
  }

  thirdpersontoggle(0);
}

function private function_cc2b9d82ff228048(value) {
  thirdpersontoggle();
}

function private function_5b4c404324c53c39() {
  self endon(#"disconnect");
  var_3cb45f3e8fffbb05 = 0;
  var_b5fa3e733d8bfb48 = 500;
  var_2e7980c6e49ab862 = var_b5fa3e733d8bfb48 / 1000;
  value = undefined;

  while(true) {
    if(var_3cb45f3e8fffbb05 == 0) {
      value = utility::waittill_any_return("third_person_down_press", "third_person_down_release", "third_person_toggle");
    } else {
      value = utility::waittill_any_timeout(var_2e7980c6e49ab862, "third_person_down_release");
    }

    if(!isalive(self) || !isDefined(value)) {
      continue;
    }

    var_f1a4fb89f4d20731 = 0;

    if(value == "third_person_down_release") {
      var_3cb45f3e8fffbb05 = 0;
    } else if(value == "timeout") {
      if(isDefined(self.var_bdfee86a924703e2) && gettime() - self.var_bdfee86a924703e2 <= var_b5fa3e733d8bfb48) {
        var_f1a4fb89f4d20731 = 0;
      } else if(self getclientomnvar("loot_container_open") != 0) {
        var_f1a4fb89f4d20731 = 0;
      } else {
        var_f1a4fb89f4d20731 = 1;
      }

      var_3cb45f3e8fffbb05 = 0;
    } else if(value == "third_person_toggle") {
      var_f1a4fb89f4d20731 = 1;
      var_3cb45f3e8fffbb05 = 0;
    } else if(var_3cb45f3e8fffbb05 == 0) {
      var_3cb45f3e8fffbb05 = gettime();
    }

    if(var_f1a4fb89f4d20731) {
      thirdpersontoggle();
    }
  }
}

function private thirdpersontoggle(override) {
  if(!isPlayer(self)) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(!function_df9891e65ed5dc6c()) {
    return;
  }

  if(isalive(self) && !self isvehicleactive() && !self.disable_third_person_toggle) {
    var_4e696c1264ef4e4a = self getcamerathirdperson();

    if(isDefined(override)) {
      var_4e696c1264ef4e4a = !override;
    }

    self setcamerathirdperson(!var_4e696c1264ef4e4a);
    self setclientomnvar("ui_toggle_third_person", !var_4e696c1264ef4e4a);

    if(!isDefined(override)) {
      function_89fa18ed2a9ae9f2(var_4e696c1264ef4e4a);
    }
  }
}

function private function_df9891e65ed5dc6c() {
  player = self;

  if(player.disable_third_person_toggle) {
    return false;
  }

  if(player isinexecutionattack() || player isinexecutionvictim()) {
    return false;
  }

  return true;
}

function private function_89fa18ed2a9ae9f2(var_4e696c1264ef4e4a) {
  player = self;

  if(!isDefined(player.var_593e0290995d195e)) {
    player.var_593e0290995d195e = int(gettime() / 1000);
  } else {
    player.var_593e0290995d195e = int(gettime() / 1000) - player.var_593e0290995d195e;
  }

  circleindex = -1;

  if(isDefined(level.br_circle) && isDefined(level.br_circle.circleindex)) {
    circleindex = level.br_circle.circleindex;
  }

  operatorref = player operator::getoperatorref() ?? % "";
  operatorskin = player operator::function_cc5d60d5178c5007() ?? % "";
  params = ["player_xuid", player getxuid(), "team", player.team, "player_entity_num", player getentitynumber(), "playlist_id", getplaylistid(), "playlist_name", getplaylistname(), "game_type", game_utility::getgametype(), "sub_game_type", game_utility::getgametype(), "circle_index", circleindex, "third_person", var_4e696c1264ef4e4a, "since_last_toggle", player.var_593e0290995d195e, "map", level.mapname, "operator_ref", operatorref, "operator_skin", operatorskin];
  player dlog_recordplayerevent("dlog_event_br_third_person_toggle", params);
}