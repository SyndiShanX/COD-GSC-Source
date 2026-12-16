/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1260535c202c8074.gsc
**********************************************/

#using script_36d7680b337b15b;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_6698c489bf4d184b;

function function_99e731f751967d69() {
  self.var_37a9fb5377b0af05 = undefined;
  self.var_88ab1c52f71478cb = 0;
  self.var_349b707e6f202680 = 400;
  self.var_723b02cf115e5831 = (0, 0, 0);
  self.var_e0198e6a85755d57 = (0, 0, 0);
  thread function_e6790de79fa0b70e();

  function_3ec995479068e9dc();
}

function private function_101b0b9cb270970e() {
  self endon(#"death");
  self endon(#"head_banger_end");
  self.var_723b02cf115e5831 = function_f2b86b6fe8ffbd05();

  while(true) {
    lerp_speed = getdvarfloat(@ "hash_a306914883c4c84c", 1);
    self.var_e0198e6a85755d57 = vectorlerp(self.var_e0198e6a85755d57, self.var_723b02cf115e5831, lerp_speed * level.framedurationseconds);
    self.var_88ab1c52f71478cb = math::remap(self.var_e0198e6a85755d57[0], -1, 1, -10, 10);
    self.var_349b707e6f202680 = math::remap(self.var_e0198e6a85755d57[1], -1, 1, 500, 1000);
    self function_536f8624346a747b(self.var_88ab1c52f71478cb);
    self function_ba5334b674dfb9d0(self.var_349b707e6f202680);

    if(function_e17c89e6019b224c()) {
      var_f06c3d8143b76949 = self gettagorigin("<dev string:x24>");
      line(self.origin, var_f06c3d8143b76949, (1, 0, 0));
      function_f650d1d5637bd140("<dev string:x2b>" + distance2d(self.origin, var_f06c3d8143b76949), var_f06c3d8143b76949);
    }

    waitframe();
  }
}

function private function_e6790de79fa0b70e() {
  self endon(#"death");

  while(true) {
    self waittill(#"head_banger_start");
    thread function_101b0b9cb270970e();
    thread function_7baa0613d6ea18c2();
    ai::function_b60d6069848011a2("head_banger_cooldown", getdvarint(@ "worm_head_banger_cooldown", 15000));
  }
}

function private function_7baa0613d6ea18c2() {
  self endon(#"death");
  self endon(#"head_banger_start");
  self endon(#"head_banger_end");
  var_9c18eb30cf6a1214 = [[self.var_3c8a8a999d3d0d2e]]();

  while(true) {
    self waittill(#"head_banger_hit");
    var_f06c3d8143b76949 = self gettagorigin("j_head");
    self.var_723b02cf115e5831 = function_f2b86b6fe8ffbd05();
    self setscriptablepartstate("audio", "headbanger_impact");
    damage = 2000;

    if(self.var_60d920f687db580a && var_9c18eb30cf6a1214 >= 0.5 && self.var_6005157a6615b97f > 1) {
      damage *= 10;
    }

    namespace_636cb8a8ba015294::function_48dcfbf83d16e7a5(0, 800, damage);
  }
}

function private function_278a495c25216158(player, damage_point) {
  player utility::knockback_flat(player.origin - damage_point, 400);
  player playRumbleOnEntity("heavy_1s");
}

function private function_f2b86b6fe8ffbd05() {
  target_point = (randomfloat(1) - 0.5, randomfloat(1) - 0.5, 0);
  target_point = rotatepointaroundvector((0, 0, 1), target_point, 45);
  return target_point;
}

function function_3ec995479068e9dc() {
  devgui::function_9082edeb5db93280("<dev string:x3e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a>", "<dev string:x6c>", &function_10074a6025bb6f5c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x83>", "<dev string:x95>", &function_f91d0e8ef3068223);
  devgui::function_77df7fe7dd273e10();
}

function private function_10074a6025bb6f5c() {
  var_f39d8960915f9a15 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:xac>");

  if(!isDefined(var_f39d8960915f9a15)) {
    return;
  }

  var_f39d8960915f9a15 function_786bb6aa1b76c7ee("<dev string:xbd>", 1);
}

function private function_e17c89e6019b224c() {
  return getdvarint(@ "hash_2602a364f90130b2", 0) > 0;
}

function private function_f91d0e8ef3068223() {
  devgui::function_3f8a26ec96988e80("<dev string:xcc>", @ "hash_2602a364f90130b2");
}

function private function_f650d1d5637bd140(text, pos) {
  if(function_e17c89e6019b224c()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:xe8>" + text, (1, 0, 0));
  }
}

# /