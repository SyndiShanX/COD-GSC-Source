/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\electric_power_switch.gsc
************************************************/

#using scripts\mp\interaction.gsc;
#using scripts\mp\doorbuy.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace electric_power_switch;

function function_a47e3b0aafcc9895() {
  level thread function_4d81bf7f9da07a8();
}

function private function_4d81bf7f9da07a8() {
  content_manager::function_3209da123476142f("electric_power_switch", &function_24e680edb575e5b1);
  level.var_5e4c2eee8a74dff0 = [];
  utility::flag_init("electric_power_switch_init_complete");
  var_959dbddcfff2592d = utility::getStructArray("content_destination", "variantname");

  if(isDefined(var_959dbddcfff2592d) && var_959dbddcfff2592d.size > 0) {
    level.var_84ff4b746ce65cd4 = function_5e0adddca3ff112e(var_959dbddcfff2592d[0]);
    level thread function_605a8d53c17ec2fa(var_959dbddcfff2592d[0]);
  } else {
    return;
  }

  if(level.var_84ff4b746ce65cd4 == 0) {
    utility::flag_set("electric_power_switch_init_complete");
  }

  level thread function_ee784be966ea1d5();
}

function private function_5e0adddca3ff112e(destination) {
  count = 0;

  foreach(location in destination.locations) {
    var_3adc81ea20cc8649 = location.instances["electric_power_switch"];

    if(isDefined(var_3adc81ea20cc8649)) {
      foreach(instance in var_3adc81ea20cc8649.versions) {
        var_6ef5bb7453229b53 = instance.var_1d6cddfc47031bff["elec_switch_trigger"];

        if(isarray(var_6ef5bb7453229b53)) {
          count += var_6ef5bb7453229b53.size;
        }
      }
    }
  }

  return count;
}

function function_dec0a4e06ef0b6b2() {
  if(!isDefined(level.var_5e4c2eee8a74dff0)) {
    return 0;
  }

  return level.var_5e4c2eee8a74dff0.size;
}

function function_605a8d53c17ec2fa(destination) {
  foreach(location in destination.locations) {
    var_3adc81ea20cc8649 = location.instances["electric_power_switch"];

    if(isDefined(var_3adc81ea20cc8649)) {
      foreach(instance in var_3adc81ea20cc8649.versions) {
        content_manager::function_67e4b7678fb21e11(instance);
      }
    }
  }
}

function private function_24e680edb575e5b1(instance) {
  instance function_14adb110a3ecf636();
  instance function_88b81c9b3e9330d8(0);
}

function function_ee784be966ea1d5() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x4c>", &function_58549ab1a754b62d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x60>", "<dev string:x6f>", &function_e2b601cd18848cd1);
  devgui::function_77df7fe7dd273e10();
}

function function_58549ab1a754b62d() {
  function_2d462dbfcc76b0db(1);
}

function function_e2b601cd18848cd1() {
  function_2d462dbfcc76b0db(0);
}

function function_2d462dbfcc76b0db(state) {
  var_6ef5bb7453229b53 = utility::getStructArray("elec_switch_trigger", "targetname");

  if(isarray(var_6ef5bb7453229b53)) {
    foreach(SS in var_6ef5bb7453229b53) {
      if(!isDefined(SS.interact)) {
        continue;
      }

      if(SS.interact.var_48d55ecef3da3786 && state) {
        continue;
      }

      if(!SS.interact.var_48d55ecef3da3786 && !state) {
        continue;
      }

      if(!isDefined(SS.var_aa7ea4e3d22120df) || SS.var_aa7ea4e3d22120df) {
        iprintlnbold("POWER CAN ONLY TURN ON ONCE. But we are forcing to turn now!");
        SS.var_aa7ea4e3d22120df = 0;
      }

      SS.interact function_e17b8c37ab7db9f2(level.players[0]);
    }
  }
}

function private function_14adb110a3ecf636() {
  var_6ef5bb7453229b53 = self.var_1d6cddfc47031bff["elec_switch_trigger"];

  if(isarray(var_6ef5bb7453229b53)) {
    foreach(SS in var_6ef5bb7453229b53) {
      SS thread function_b79f2853ce904152();
    }
  }
}

function private function_b79f2853ce904152() {
  self.interact = interaction::register_interact(self.origin, self.radius, &function_e17b8c37ab7db9f2, &"shared_hintstrings/electric_switch_off_hint");
  self.interact.struct = self;
  var_ba0fb417fd6f6a49 = utility::getStruct(self.target2, "targetname");
  var_8c24f9b0dce9fc08 = var_ba0fb417fd6f6a49.script_noteworthy ?? "t10_zm_power_switch_handle";
  self.var_98a008d15f044e1c = content_manager::spawn_script_model(var_ba0fb417fd6f6a49, var_8c24f9b0dce9fc08, 1, 1);
  level.var_5e4c2eee8a74dff0[level.var_5e4c2eee8a74dff0.size] = self;

  if(level.var_84ff4b746ce65cd4 > 0) {
    level.var_84ff4b746ce65cd4--;

    if(level.var_84ff4b746ce65cd4 == 0) {
      utility::flag_set("electric_power_switch_init_complete");
    }

    return;
  }

  assertmsg("<dev string:x84>");
}

function function_e17b8c37ab7db9f2(player) {
  var_632cf5e6ec540668 = 1;

  if(isDefined(self.struct.var_aa7ea4e3d22120df)) {
    var_632cf5e6ec540668 = self.struct.var_aa7ea4e3d22120df;
  }

  if(self.struct.var_f0957ca9999a3ac3) {
    level notify(#"hash_79599f9044df4715", player);
    return;
  }

  if(!self.var_48d55ecef3da3786) {
    function_6447817686339f69(var_632cf5e6ec540668);

    if(isDefined(self)) {
      self.var_48d55ecef3da3786 = 1;
    }

    return;
  }

  if(!var_632cf5e6ec540668) {
    function_bd04b6a923af2585();

    if(isDefined(self)) {
      self.var_48d55ecef3da3786 = 0;
    }
  }
}

function private function_6447817686339f69(var_f1fd13650a7f80eb) {
  var_41a7b79236ee0d86 = self.struct.script_noteworthy;
  var_bb3cfcbf65750e32 = self.struct.script_flag_set;

  if(!isDefined(var_41a7b79236ee0d86)) {
    level utility::flag_set(var_bb3cfcbf65750e32);
  } else {
    var_bb3cfcbf65750e32 += var_41a7b79236ee0d86;
    level utility::flag_set(var_bb3cfcbf65750e32);
  }

  function_81e2d3a895247813(1, var_41a7b79236ee0d86);
  thread function_fa855f4cd1e06df1(1, var_f1fd13650a7f80eb);
  params = spawnStruct();
  params.on = 1;
  params.flag = var_bb3cfcbf65750e32;
  level callback::callback("power_switch_state_changed", params);
}

function private function_bd04b6a923af2585() {
  var_41a7b79236ee0d86 = self.struct.script_noteworthy;
  var_bb3cfcbf65750e32 = self.struct.script_flag_set;

  if(!isDefined(var_41a7b79236ee0d86)) {
    level utility::flag_clear(var_bb3cfcbf65750e32);
  } else {
    var_bb3cfcbf65750e32 += var_41a7b79236ee0d86;
    level utility::flag_clear(var_bb3cfcbf65750e32);
  }

  function_81e2d3a895247813(0, var_41a7b79236ee0d86);
  thread function_fa855f4cd1e06df1(0);
  params = spawnStruct();
  params.on = 0;
  params.flag = var_bb3cfcbf65750e32;
  level callback::callback("power_switch_state_changed", params);
}

function function_fa855f4cd1e06df1(state, var_f1fd13650a7f80eb) {
  if(!isDefined(self.struct.var_98a008d15f044e1c)) {
    return;
  }

  var_7d70982f1785969a = self.struct.var_db75a0fa00f96406.off ?? 30;
  var_97ac9faafb330a8e = self.struct.var_db75a0fa00f96406.on ?? -90;
  var_2d10abea2d2e97e4 = self.struct.var_2d10abea2d2e97e4 ?? 2;
  var_98a008d15f044e1c = self.struct.var_98a008d15f044e1c;

  if(var_2d10abea2d2e97e4 == 2) {
    var_2528da57d8392810 = (var_98a008d15f044e1c.angles[0], var_98a008d15f044e1c.angles[1], var_7d70982f1785969a);

    if(state) {
      var_2528da57d8392810 = (var_98a008d15f044e1c.angles[0], var_98a008d15f044e1c.angles[1], var_97ac9faafb330a8e);
    }
  } else if(var_2d10abea2d2e97e4 == 1) {
    var_2528da57d8392810 = (var_98a008d15f044e1c.angles[0], var_7d70982f1785969a, var_98a008d15f044e1c.angles[2]);

    if(state) {
      var_2528da57d8392810 = (var_98a008d15f044e1c.angles[0], var_97ac9faafb330a8e, var_98a008d15f044e1c.angles[2]);
    }
  } else if(var_2d10abea2d2e97e4 == 0) {
    var_2528da57d8392810 = (var_7d70982f1785969a, var_98a008d15f044e1c.angles[1], var_98a008d15f044e1c.angles[2]);

    if(state) {
      var_2528da57d8392810 = (var_97ac9faafb330a8e, var_98a008d15f044e1c.angles[1], var_98a008d15f044e1c.angles[2]);
    }
  } else {
    assertmsg("<dev string:xd0>");
    return;
  }

  var_98a008d15f044e1c rotateTo(var_2528da57d8392810, 0.5);

  if(var_f1fd13650a7f80eb) {
    self makeunusable();
    var_98a008d15f044e1c utility::function_7c10ea82c1e305b8("base", "hide");
    return;
  }

  self makeusable();

  if(state) {
    self setHintString(&"shared_hintstrings/electric_switch_on_hint");
    return;
  }

  self setHintString(&"shared_hintstrings/electric_switch_off_hint");
}

function function_81e2d3a895247813(state, var_41a7b79236ee0d86) {
  level thread doorbuy::function_f036c23977df35fc(state, var_41a7b79236ee0d86);
  level thread function_88b81c9b3e9330d8(state, var_41a7b79236ee0d86);
}

function function_88b81c9b3e9330d8(state, var_41a7b79236ee0d86) {
  lights = getEntArray("electric_power_light", #targetname);
  var_9fff375aea3cfc44 = !isDefined(var_41a7b79236ee0d86);

  foreach(light in lights) {
    var_a507e285448e8204 = light.script_noteworthy == var_41a7b79236ee0d86;

    if(!var_a507e285448e8204 && !var_9fff375aea3cfc44) {
      continue;
    }

    intensity = 0;

    if(state) {
      intensity = 1;
    }

    light setlightintensity(intensity);
  }
}