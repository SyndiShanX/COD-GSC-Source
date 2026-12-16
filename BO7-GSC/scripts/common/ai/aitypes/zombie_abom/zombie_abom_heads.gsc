/***********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_abom\zombie_abom_heads.gsc
***********************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_swallow.gsc;
#using scripts\common\ai\aitypes\zombie_abom\zombie_abom_metabones;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_4534ec50a27d4156;

function function_149e7962d78b5ea7() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_105c160346f8e1eb);
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_ba437e055dc116a8);
}

function function_6881aad7c0f7bdff() {
  self.var_96070850cb57b4e1 = undefined;
  self.var_b532e24af8a28b7 = [];
  self.var_b532e24af8a28b7[0] = 0;
  self.var_b532e24af8a28b7[1] = 0;
  self.var_b532e24af8a28b7[2] = 0;
  thread function_1d08aa30a2eacf21();
  thread function_1f091843a79a6ff5();

  function_d0a88666aaee23d4();
}

function function_46d7c08d843dc02f() {
  for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b <= 2; var_e8b483d049d7276b++) {
    if(zombie_abom_metabones::function_a8e3c474f908cbab(self, var_e8b483d049d7276b)) {
      utility::function_32b24db3127bff40(self.var_885001fb6c6706f8[var_e8b483d049d7276b], "attached");
      continue;
    }

    utility::function_32b24db3127bff40(self.var_885001fb6c6706f8[var_e8b483d049d7276b], "destroyed");
  }
}

function function_d66ba3b0e131ffef() {
  utility::function_32b24db3127bff40("head_le", "off");
  utility::function_32b24db3127bff40("head_mid", "off");
  utility::function_32b24db3127bff40("head_ri", "off");
}

function private function_1d08aa30a2eacf21() {
  self endon(#"death");

  while(true) {
    if(function_6378cb1b9bdcdf1a()) {
      waitframe();
      continue;
    }

    wait 5;

    if(isDefined(self.var_96070850cb57b4e1)) {
      self.var_f1399edbb1cd756f = self.var_96070850cb57b4e1;
      self.var_96070850cb57b4e1 = undefined;
      var_4aa611939344b56a = 0.5;

      if(zombie_abom_metabones::function_b8c9b0522d56f2a8(self).size <= 1) {
        round_number = zombie_utils::function_4bf8f8029470b1a();
        var_b53261e80c263351 = clamp(math::remap(round_number, 20, 50, 0, 5), 0, 5);
        var_4aa611939344b56a += var_b53261e80c263351;
      }

      wait var_4aa611939344b56a;
    }

    var_b383b7eba88eae0d = zombie_abom_metabones::function_621da7a4dc0c0695(self);

    if(isDefined(self.var_f1399edbb1cd756f) && var_b383b7eba88eae0d.size > 1) {
      var_b383b7eba88eae0d = arrayremove(var_b383b7eba88eae0d, self.var_f1399edbb1cd756f);
    }

    var_5996cebf292f06cd = utility::array_random(var_b383b7eba88eae0d);
    self.var_96070850cb57b4e1 = var_5996cebf292f06cd;
  }
}

function private function_1f091843a79a6ff5() {
  self endon(#"death");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  var_b267f289d57ea806 = 0;
  var_fe8f72e69a247472 = undefined;

  while(true) {
    if(function_be0ee721fcb0de8e()) {
      var_75bd3818905237d6 = function_6378cb1b9bdcdf1a();
      var_f38aaa84d5e5d34a = function_6b19a952ba6bce9e();

      if(var_75bd3818905237d6 || var_f38aaa84d5e5d34a) {
        var_b267f289d57ea806 = 0;
        var_fe8f72e69a247472 = undefined;
      } else if(!var_b267f289d57ea806) {
        if(!isDefined(var_fe8f72e69a247472)) {
          var_fe8f72e69a247472 = gettime();
        }

        var_e7ee87bae20add18 = gettime() - var_fe8f72e69a247472;

        if(var_e7ee87bae20add18 >= 1000) {
          var_b267f289d57ea806 = 1;
          var_fe8f72e69a247472 = undefined;
        } else {
          function_5dcda37da381780d("<dev string:x24>" + 1000 - var_e7ee87bae20add18);
        }
      }

      state_name = undefined;

      if(isDefined(self.asmname)) {
        state_name = self asmgetcurrentstate(self.asmname);
      }

      if(!var_b267f289d57ea806) {
        var_f38aaa84d5e5d34a = 1;
      }

      for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b <= 2; var_e8b483d049d7276b++) {
        if(zombie_abom_metabones::function_a8e3c474f908cbab(self, var_e8b483d049d7276b)) {
          if(var_75bd3818905237d6) {
            function_7abbcb9b5c7313e5(self, var_e8b483d049d7276b, 2);
          } else if(var_f38aaa84d5e5d34a) {
            function_7abbcb9b5c7313e5(self, var_e8b483d049d7276b, 1);
          } else if(var_e8b483d049d7276b == self.var_96070850cb57b4e1) {
            function_7abbcb9b5c7313e5(self, var_e8b483d049d7276b, 2);
          } else {
            function_7abbcb9b5c7313e5(self, var_e8b483d049d7276b, 1);
          }

          continue;
        }

        function_7abbcb9b5c7313e5(self, var_e8b483d049d7276b, 0);
      }
    } else {
      function_477109a9a88a0eb8();
      var_b267f289d57ea806 = 1;
      var_fe8f72e69a247472 = undefined;
    }

    waitframe();
  }
}

function private function_be0ee721fcb0de8e() {
  if(self.in_melee) {
    return false;
  }

  if(self.var_3e29de3ad9354cd2) {
    return false;
  }

  if(self getaiblackboarddynamic("in_bull_charge")) {
    function_5dcda37da381780d("<dev string:x49>");

    return false;
  }

  if((self getaiblackboarddynamic("recent_bull_charge_stun") ?? 0) > gettime() && !self getaiblackboarddynamic("in_roar_loop")) {
    function_5dcda37da381780d("<dev string:x62>");

    return false;
  }

  if(self getaiblackboarddynamic("in_react")) {
    function_5dcda37da381780d("<dev string:x7a>");

    return false;
  }

  return true;
}

function private function_6378cb1b9bdcdf1a() {
  if(self getaiblackboarddynamic("in_roar_loop") || self getaiblackboarddynamic("in_beam_attack")) {
    function_5dcda37da381780d("<dev string:x8d>");

    return true;
  }

  return false;
}

function private function_6b19a952ba6bce9e() {
  if(namespace_2c5c73b3013cc64a::function_c9a7c90debe6517a()) {
    function_5dcda37da381780d("<dev string:xb4>");

    return true;
  }

  if(isDefined(self.asmname)) {
    state_name = self asmgetcurrentstate(self.asmname);

    if(state_name == "move_exit") {
      function_5dcda37da381780d("<dev string:xd2>");

      return true;
    }
  }

  return false;
}

function function_4d8041968fa55039(entity, var_e8b483d049d7276b) {
  return entity.var_b532e24af8a28b7[var_e8b483d049d7276b];
}

function private function_7abbcb9b5c7313e5(entity, var_e8b483d049d7276b, state) {
  if(entity.var_b532e24af8a28b7[var_e8b483d049d7276b] == state) {
    return;
  }

  entity.var_b532e24af8a28b7[var_e8b483d049d7276b] = state;
  assert(isDefined(var_e8b483d049d7276b));
  entity function_68f2f6fd8a4ffcae(var_e8b483d049d7276b, state);

  function_5dcda37da381780d("<dev string:xef>" + var_e8b483d049d7276b + "<dev string:xf3>" + state, self.origin + (0, 0, 100 + 20 * var_e8b483d049d7276b));

  zombie_abom_metabones::function_41626de6f9e2def8(entity, var_e8b483d049d7276b, state == 2);
  scriptable_state = "weakpoint_" + (state == 2 && !self getaiblackboarddynamic("in_beam_attack") ? "on" : "off");
  utility::function_32b24db3127bff40(entity.var_885001fb6c6706f8[var_e8b483d049d7276b] + "_weakpoint", scriptable_state);
}

function private function_477109a9a88a0eb8() {
  function_7abbcb9b5c7313e5(self, 0, 0);
  function_7abbcb9b5c7313e5(self, 1, 0);
  function_7abbcb9b5c7313e5(self, 2, 0);
}

function private function_ba437e055dc116a8(params) {
  if(isDefined(self.last_dmg_struct)) {
    if(self.last_dmg_struct.biscritical && isDefined(self.last_dmg_struct.metabonename)) {
      params.body utility::function_32b24db3127bff40(self.last_dmg_struct.metabonename, "destroyed");

      if(isPlayer(self.last_dmg_struct.eattacker)) {
        var_dead3393656a4eff = 1;

        for(var_e8b483d049d7276b = 0; var_e8b483d049d7276b <= 2; var_e8b483d049d7276b++) {
          metabone = level.var_93e6be4b24339ce4[var_e8b483d049d7276b];

          if(metabone != self.last_dmg_struct.metabonename && zombie_abom_metabones::function_a8e3c474f908cbab(self, var_e8b483d049d7276b)) {
            var_dead3393656a4eff = 0;
            break;
          }
        }

        if(var_dead3393656a4eff) {
          self.last_dmg_struct.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"abom_guillotined");
        }
      }
    }
  }
}

function private function_105c160346f8e1eb(params) {
  var_850a457725b15e0f = params.metabonename;

  if(!isDefined(var_850a457725b15e0f)) {
    return;
  }

  var_e8b483d049d7276b = zombie_abom_metabones::function_316f556358b6282b(var_850a457725b15e0f);

  if(!isDefined(var_e8b483d049d7276b)) {
    return;
  }

  var_d5fe158ae1ee58f6 = function_4d8041968fa55039(self, var_e8b483d049d7276b);

  if(var_d5fe158ae1ee58f6 != 2) {
    return;
  }

  if(var_e8b483d049d7276b == 0) {
    utility::function_32b24db3127bff40("head_le_weakpoint_impact", "weakpoint_impact");
    return;
  }

  if(var_e8b483d049d7276b == 1) {
    utility::function_32b24db3127bff40("head_mid_weakpoint_impact", "weakpoint_impact");
    return;
  }

  if(var_e8b483d049d7276b == 2) {
    utility::function_32b24db3127bff40("head_ri_weakpoint_impact", "weakpoint_impact");
  }
}

function function_d0a88666aaee23d4() {
  devgui::function_9082edeb5db93280("<dev string:xfa>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x117>", "<dev string:x129>", &function_c8ab84dc2e952398);
  devgui::function_77df7fe7dd273e10();
}

function private function_c8ab84dc2e952398() {
  devgui::function_3f8a26ec96988e80("<dev string:x140>", @ "hash_c6978e619bf9de3b");
}

function private function_e713e927057e56cb() {
  return getdvarint(@ "hash_c6978e619bf9de3b", 0) > 0;
}

function private function_5dcda37da381780d(text, pos) {
  if(function_e713e927057e56cb()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x157>" + text, (1, 0, 0));
  }
}

# /