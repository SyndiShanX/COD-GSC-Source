/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f770f4f52b1ecf6.gsc
**********************************************/

#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_b0dcc24b66949d4;

function function_999613718bee9338() {}

function function_a45f0f32c558af3() {
  thread function_bdf648aa7e1dabb1();
  thread deathcleanup();
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"showing_final_killcam");
  childthread function_a3a5fcd034c5275b();
}

function function_a3a5fcd034c5275b() {
  while(true) {
    if(isDefined(self.currentweapon) && function_229f7625af5913c5(self.currentweapon)) {
      if(level.var_2533fed4bfa1bf75) {
        childthread targetdistanceupdate();
      } else {
        childthread function_40341a3ce5f8cfd6();
      }

      childthread function_8c7098e6b98bba02();
    }

    self waittill(#"weapon_change");
  }
}

function function_229f7625af5913c5(weaponobj) {
  if(isDefined(weaponobj) && isDefined(weaponobj.scope) && isstartstr(weaponobj.scope, "snscope_drop")) {
    return true;
  }

  return false;
}

function function_40341a3ce5f8cfd6() {
  self endon(#"weapon_change");
  contents = trace::create_contents(1, 1, 1, 0, 0, 1, 0, 0, 0, 0);

  while(true) {
    waitframe();

    if(!self playerads()) {
      continue;
    }

    start = self getEye();
    end = trace::ray_trace(start, start + anglesToForward(level.player getplayerangles()) * 99999, undefined, contents)["position"];
    distance = length(start - end);
    self setclientomnvar("ui_scope_range_finder_distance", int(distance * 0.0254));
  }
}

function targetdistanceupdate() {
  self endon(#"weapon_change");
  thread targetenemychanged();
  contents = trace::create_contents(1, 1, 1, 0, 0, 1, 0, 0, 0, 0);

  while(true) {
    waitframe();

    while(isDefined(level.target_guy)) {
      waitframe();
    }

    thread function_ec1236c1c91dbd49(contents);

    while(!isDefined(level.target_guy)) {
      waitframe();
    }

    level notify(#"hash_edf260ea4d1b4aef");
  }
}

function function_ec1236c1c91dbd49(contents) {
  level endon(#"hash_edf260ea4d1b4aef");

  while(true) {
    waitframe();

    if(!self playerads()) {
      continue;
    }

    start = self getEye();
    end = trace::ray_trace(start, start + anglesToForward(level.player getplayerangles()) * 99999, undefined, contents)["position"];
    distance = length(start - end);
    self setclientomnvar("ui_scope_range_finder_distance", int(distance * 0.0254));
  }
}

function targetenemychanged() {
  lastenemy = undefined;
  thread function_5c184fd6b31df0f1();

  while(true) {
    waitframe();
    enemies = getaiarray("axis");

    if(enemies.size <= 0) {
      while(enemies.size <= 0) {
        waitframe();
        enemies = getaiarray("axis");
      }
    }

    currentenemy = [[self.var_3ae8574fa2a9b542]](enemies);

    if(!isDefined(currentenemy)) {
      continue;
    }

    if(lastenemy != currentenemy) {
      level notify(#"target_changed");
    }

    lastenemy = currentenemy;
    waittillframeend();
    thread targetenemy(currentenemy);
  }
}

function function_5c184fd6b31df0f1() {
  for(startingenemies = undefined; !isDefined(startingenemies); startingenemies = getaiarray("axis")) {
    waitframe();
  }

  while(true) {
    waitframe();
    currentenemies = getaiarray("axis");

    if(!isDefined(currentenemies)) {
      continue;
    }

    if(currentenemies.size < startingenemies.size) {
      startingenemies = currentenemies;
      continue;
    }

    if(currentenemies.size > startingenemies.size) {
      level notify(#"scope_timeout");
      startingenemies = currentenemies;
    }
  }
}

function targetenemy(enemy) {
  enemy endon(#"death");
  level endon(#"target_changed");

  while(true) {
    waitframe();

    if(!self playerads()) {
      continue;
    }

    start = self getEye();
    distance = length(start - enemy.origin);
    self setclientomnvar("ui_scope_range_finder_distance", int(distance * 0.0254));
  }
}

function function_8c7098e6b98bba02() {
  self endon(#"weapon_change");

  while(true) {
    if(level.var_2533fed4bfa1bf75) {
      function_6a38bb706c36fc23();
    } else if(self playerads() == 1 && self sprintbuttonPressed()) {
      pressstarttime = gettime();

      while(self playerads() == 1 && self sprintbuttonPressed()) {
        waitframe();
      }

      if(self playerads() == 1) {
        timepressed = gettime() - pressstarttime;

        if(timepressed < 200) {
          function_6a38bb706c36fc23();
        }
      }
    }

    waitframe();
  }
}

function function_6a38bb706c36fc23() {
  range = self getclientomnvar("ui_scope_range_finder_distance");

  if(range < 30) {
    range = 0;
  }

  self setclientomnvar("ui_scope_range_finder_distance_locked", int(range));
  drop = function_63a8f1f9d911afa9(range);
  self setclientomnvar("ui_scope_range_finder_bulletdrop", int(drop));
  self setclientomnvar("ui_scope_range_finder_bulletdrop_update", 1);
  waitframe();
  self setclientomnvar("ui_scope_range_finder_bulletdrop_update", 0);
}

function function_63a8f1f9d911afa9(range) {
  drop = math::normalize_value(0, 2000, range);
  factor = math::factor_value(0, 200, drop);

  if(isDefined(level.var_e8e70aa080e87f22)) {
    factor *= 2.9;
  } else {
    factor *= 1.2;
  }

  return factor;
}

function function_bdf648aa7e1dabb1() {
  utility::waittill_any("death", "disconnect", "showing_final_killcam");
}

function deathcleanup() {
  self endon(#"disconnect");
  utility::waittill_any("death", "showing_final_killcam");
}