/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1bf28363845a6d52.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_92bb7d99b8d81ff1;

function autoexec function_5afa246ac7081c85() {
  level.var_76cc75e86aa86cd9 = spawnStruct();
  level thread function_21892cddecdf43fe();
}

function function_21892cddecdf43fe() {
  level waittill(#"player_spawned");
  level.var_76cc75e86aa86cd9.var_ee7ffc4da903f21d = getEntArray("drawbridge_root", #script_noteworthy);

  if(!level.var_76cc75e86aa86cd9.var_ee7ffc4da903f21d.size) {
    return;
  }

  foreach(var_a7964317c85f0a1c in level.var_76cc75e86aa86cd9.var_ee7ffc4da903f21d) {
    var_a7964317c85f0a1c setmoverantilagged(1);
    var_a7964317c85f0a1c setmoveroptimized(1);
    var_a7964317c85f0a1c.var_58d4b735e6f93fc7 = [];
    var_a7964317c85f0a1c.var_58d4b735e6f93fc7 = getEntArray(var_a7964317c85f0a1c.targetname, #target);

    if(!var_a7964317c85f0a1c.var_58d4b735e6f93fc7.size) {
      return;
    }

    foreach(var_4a486ddfe23006e in var_a7964317c85f0a1c.var_58d4b735e6f93fc7) {
      if(var_4a486ddfe23006e.script_label == var_a7964317c85f0a1c.script_label) {
        var_4a486ddfe23006e linkTo(var_a7964317c85f0a1c);
        var_4a486ddfe23006e forcenetfieldhighlod(1);
        var_4a486ddfe23006e.moverdoesnotkill = 1;
        var_4a486ddfe23006e setmoverantilagged(1);
        var_4a486ddfe23006e setmoveroptimized(1);

        if(var_4a486ddfe23006e.script_noteworthy == "bridge_clip_road") {
          var_a7964317c85f0a1c.var_33d66c3bfdab45fb = var_4a486ddfe23006e;
          var_a7964317c85f0a1c.var_33d66c3bfdab45fb.var_1c2692052bde8ec1 = 1;
          var_a7964317c85f0a1c.var_33d66c3bfdab45fb dockmovingplatform(undefined);
          var_a7964317c85f0a1c.var_33d66c3bfdab45fb.docked = 1;
          waitframe();
        }

        continue;
      }

      var_a7964317c85f0a1c.var_58d4b735e6f93fc7 = arrayremove(var_a7964317c85f0a1c.var_58d4b735e6f93fc7, var_4a486ddfe23006e);
    }

    if(var_a7964317c85f0a1c.angles[0] > -5) {
      var_a7964317c85f0a1c.var_91464b621ee2db74 = #"down";
    } else {
      var_a7964317c85f0a1c.var_91464b621ee2db74 = #"up";
    }

    var_a7964317c85f0a1c.var_cb3ab61bce63775c = getentitylessscriptablearray(var_a7964317c85f0a1c.targetname, #target);

    foreach(var_5d1a08bcc28f3af8 in var_a7964317c85f0a1c.var_cb3ab61bce63775c) {
      var_5d1a08bcc28f3af8 setscriptablepartstate(#"health_listener", #"disabled_no_notify");
    }

    if(utility::issharedfuncdefined(#"hash_36a29236314b7c74", #"hash_8145eea3e9d095c")) {
      utility::callsharedfunc(#"hash_36a29236314b7c74", #"hash_8145eea3e9d095c", var_a7964317c85f0a1c);

      foreach(var_4a486ddfe23006e in var_a7964317c85f0a1c.var_58d4b735e6f93fc7) {
        utility::callsharedfunc(#"hash_36a29236314b7c74", #"hash_8145eea3e9d095c", var_4a486ddfe23006e);
      }
    }

    var_a7964317c85f0a1c thread function_b9a48dacecc9c657();
  }

  level utility::flag_set("flag_bridge_setup_complete");
}

function private function_b9a48dacecc9c657() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"activate", var_5d1a08bcc28f3af8, e_user);

    if(var_5d1a08bcc28f3af8 && self.var_8e46bb141b3990d6) {
      if(var_5d1a08bcc28f3af8 getscriptablepartstate(#"arcwire_transmitter", undefined, 1) != #"BLOCKED") {
        var_5d1a08bcc28f3af8 setscriptablepartstate(#"arcwire_transmitter", #"BLOCKED");
      }

      continue;
    }

    function_bb6fb59d56a7129a();
  }
}

function private function_bb6fb59d56a7129a() {
  self endon(#"death");

  foreach(var_5d1a08bcc28f3af8 in self.var_cb3ab61bce63775c) {
    var_5d1a08bcc28f3af8 setscriptablepartstate(#"arcwire_transmitter", #"activate");
  }

  self.var_8e46bb141b3990d6 = 1;

  if(self.var_33d66c3bfdab45fb.docked) {
    self.var_33d66c3bfdab45fb undockmovingplatform(0);
    self.var_33d66c3bfdab45fb.docked = 0;
  }

  if(self.var_91464b621ee2db74 == #"up") {
    playsoundatpos(self.origin + (0, 0, 12), "emt_sat_avalon_drawbridge_lower");

    while(self.angles[0] <= 0) {
      self.angles += (0.2, 0, 0);
      waitframe();
    }

    self.var_91464b621ee2db74 = #"down";
  } else if(self.var_91464b621ee2db74 == #"down") {
    playsoundatpos(self.origin + (0, 0, 12), "emt_sat_avalon_drawbridge_raise");
    self.origin_angles = self.angles;

    while(self.angles[0] >= -25) {
      self.angles += (-0.2, 0, 0);
      waitframe();
    }

    self.var_91464b621ee2db74 = #"up";
  }

  if(!self.var_33d66c3bfdab45fb.docked) {
    self.var_33d66c3bfdab45fb dockmovingplatform(undefined);
    self.var_33d66c3bfdab45fb.docked = 1;
  }

  self.var_8e46bb141b3990d6 = undefined;

  foreach(var_5d1a08bcc28f3af8 in self.var_cb3ab61bce63775c) {
    var_5d1a08bcc28f3af8 setscriptablepartstate(#"arcwire_transmitter", #"standby");
  }
}