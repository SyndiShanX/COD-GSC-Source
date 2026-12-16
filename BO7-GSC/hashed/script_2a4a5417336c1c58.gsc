/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a4a5417336c1c58.gsc
**********************************************/

#using script_ac28d65e8605696;
#using script_e92a9717969a5cd;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_daf15362c2bc6ee0;

function private autoexec __init__system__() {
  system::register(#"hash_9727e0d184482cd", undefined, undefined, &post_main);
}

function private post_main() {
  level.var_3d28f53244672d49 = [];
  callback::add(#"europa_activated", &function_95620b3cb03d0ed9);
  utility::registersharedfunc(#"europa", #"hash_28df9ffe0637327e", &function_8cbe02709eb81338);
  utility::registersharedfunc(#"europa", #"hash_3ac6bb166921f4af", &function_b3a2e8914812e76d);

  debug_init();
}

function private function_95620b3cb03d0ed9(params) {
  self.europa.var_a40b8a3ef3e38ad1 = 0;
}

function function_8cbe02709eb81338(name, target, position, radius, angles, type, var_8ef7781f0cbd54b9, var_d7d8a562c7e3e38, var_526dd43ba7802c1a, var_bf8f0b27690d6415) {
  if(isstruct(name)) {
    return function_86729cc9c0f84300(name);
  }

  if(!isDefined(radius)) {
    radius = 100;
  }

  if(!isDefined(position) && isDefined(target)) {
    position = target.origin;
  }

  if(!isDefined(angles) && isDefined(target)) {
    angles = target.angles;
  }

  params = {
    #var_bf8f0b27690d6415: var_bf8f0b27690d6415, #var_526dd43ba7802c1a: var_526dd43ba7802c1a, #var_d7d8a562c7e3e38: var_d7d8a562c7e3e38, #var_8ef7781f0cbd54b9: var_8ef7781f0cbd54b9, #var_268620f07d7dadb6: type, #angles: angles, #radius: radius, #position: position, #target: target, #name: name
  };
  function_86729cc9c0f84300(params);
}

function function_86729cc9c0f84300(params) {
  level.var_3d28f53244672d49[params.name] = params;
}

function function_b3a2e8914812e76d(name) {
  level.var_3d28f53244672d49[name] = undefined;
}

function function_acd593afbb8bf67e(target) {
  foreach(var_386c01eb444cabb9 in level.var_3d28f53244672d49) {
    if(!isvector(target) && var_386c01eb444cabb9.target == target || function_fe3c06c3ad48c86a(target, var_386c01eb444cabb9)) {
      return var_386c01eb444cabb9;
    }
  }
}

function function_7aa0af620f357f22() {
  return self.europa.var_a40b8a3ef3e38ad1;
}

function function_7f41fd033431baff() {
  return self.europa.var_430f6ed1c3b7f11a;
}

function function_170c09b0fa122f9a(target) {
  return isDefined(function_acd593afbb8bf67e(target));
}

function function_fe3c06c3ad48c86a(target, var_2214efba0b03a263) {
  pos = isvector(target) ? target : target.origin;

  if(!pos) {
    return false;
  }

  return distancesquared(pos, var_2214efba0b03a263.position) <= var_2214efba0b03a263.radius * var_2214efba0b03a263.radius;
}

function function_74492292e039960b(target) {
  var_386c01eb444cabb9 = function_acd593afbb8bf67e(target);

  if(isDefined(var_386c01eb444cabb9)) {
    var_386c01eb444cabb9.var_dd6c7595918bbf3f = isvector(target) ? target : target.origin;
    function_178ff3054a1977b1(var_386c01eb444cabb9);
  }
}

function function_410ff034b17b5af9() {
  if(self.europa.var_f6d5db7778aa5cbe) {
    function_a50a559a92a05937(self.europa.var_f6d5db7778aa5cbe);
  }
}

function function_2d05ab0168426123() {
  level endon(#"game_ended");
  self endon(#"death");

  while(function_7aa0af620f357f22()) {
    wait 1;
  }
}

function private function_178ff3054a1977b1(var_386c01eb444cabb9) {
  if(function_7aa0af620f357f22()) {
    function_a50a559a92a05937(self.europa.var_f6d5db7778aa5cbe);
    return;
  }

  thread function_563a8a513d308d53(var_386c01eb444cabb9);
}

function private function_563a8a513d308d53(var_386c01eb444cabb9) {
  self notify(#"hash_dd2242753bb12037");
  self endon(#"hash_dd2242753bb12037");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_184874b290198094");
  self notify(#"hash_6828fefa009be0fe", var_386c01eb444cabb9);
  self.europa.var_a40b8a3ef3e38ad1 = 1;
  self.europa.var_f6d5db7778aa5cbe = var_386c01eb444cabb9;
  logstring("[EUROPA] Start operate: " + var_386c01eb444cabb9.name);
  val::set(#"europa", "ignoreall", 1);
  pos = getclosestpointonnavmesh(var_386c01eb444cabb9.position, self);

  if(!pos && var_386c01eb444cabb9.var_dd6c7595918bbf3f) {
    pos = var_386c01eb444cabb9.var_dd6c7595918bbf3f;
  }

  europa::move_to(pos, 0, {});
  self waittill(#"europa_move_to_end", result);
  europa::function_47761cd429bc0244();
  self notify(#"hash_6581f960ad6a757", var_386c01eb444cabb9);

  if(!function_fe3c06c3ad48c86a(self, var_386c01eb444cabb9)) {
    function_a50a559a92a05937(var_386c01eb444cabb9);
    return;
  }

  self.europa.var_430f6ed1c3b7f11a = 1;

  if(var_386c01eb444cabb9.var_8ef7781f0cbd54b9) {
    thread namespace_a68527531b15d998::play_scripted_anim("idle");
    var_d7b4cb454cc161d = 0.5;
    self motionwarp(var_386c01eb444cabb9.position, var_386c01eb444cabb9.angles, int(utility::function_4b74c15943231980(var_d7b4cb454cc161d)));
    wait var_d7b4cb454cc161d;

    if(self.origin != var_386c01eb444cabb9.position || self.angles != var_386c01eb444cabb9.angles) {
      self forceteleport(var_386c01eb444cabb9.position, var_386c01eb444cabb9.angles);
    }

    namespace_a68527531b15d998::function_4d732b0c87bec23e();
  }

  europa::function_47761cd429bc0244();

  if(!function_170c09b0fa122f9a(var_386c01eb444cabb9.target)) {
    function_a50a559a92a05937(var_386c01eb444cabb9);
    return;
  }

  if(isDefined(var_386c01eb444cabb9.var_d7d8a562c7e3e38)) {
    self[[var_386c01eb444cabb9.var_d7d8a562c7e3e38]](var_386c01eb444cabb9);
  }

  switch (var_386c01eb444cabb9.var_268620f07d7dadb6) {
    case 1:
      function_265c9e1df87d83f3(var_386c01eb444cabb9);
      break;
    case 2:
      function_88e622e47f9f7e03(var_386c01eb444cabb9);
      break;
    default:
      break;
  }

  function_653139d33fac0746(var_386c01eb444cabb9);
}

function private function_88e622e47f9f7e03(var_386c01eb444cabb9) {
  self notify(#"hash_b416bb45456c622a");
  self endon(#"hash_b416bb45456c622a");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_6828fefa009be0fe");
  utility::callsharedfunc(#"europa", #"hash_64cb0fdb3b92bee7", {
    #target: var_386c01eb444cabb9.target
  });
  utility::waittill_any_timeout(8, "europa_pick_whistle_end");
  wait 1;
}

function private function_653139d33fac0746(var_386c01eb444cabb9) {
  logstring("[EUROPA] Operate success: " + var_386c01eb444cabb9.name);

  if(isDefined(var_386c01eb444cabb9.var_526dd43ba7802c1a)) {
    self[[var_386c01eb444cabb9.var_526dd43ba7802c1a]](var_386c01eb444cabb9);
  }

  self.europa.var_a40b8a3ef3e38ad1 = 0;
  self.europa.var_430f6ed1c3b7f11a = 0;
  self.europa.var_f6d5db7778aa5cbe = undefined;
  val::set(#"europa", "ignoreall", 0);
  self notify(#"hash_abc966d3cdb0b6f0", var_386c01eb444cabb9);
}

function private function_a50a559a92a05937(var_386c01eb444cabb9) {
  logstring("[EUROPA] Operate failed: " + var_386c01eb444cabb9.name);

  if(isDefined(var_386c01eb444cabb9.var_bf8f0b27690d6415)) {
    self[[var_386c01eb444cabb9.var_bf8f0b27690d6415]](var_386c01eb444cabb9);
  }

  self.europa.var_a40b8a3ef3e38ad1 = 0;
  self.europa.var_430f6ed1c3b7f11a = 0;
  self.europa.var_f6d5db7778aa5cbe = undefined;
  val::set(#"europa", "ignoreall", 0);
  self notify(#"hash_184874b290198094", var_386c01eb444cabb9);
}

function private function_265c9e1df87d83f3(var_386c01eb444cabb9) {
  self notify(#"hash_b8579a80b1058770");
  self endon(#"hash_b8579a80b1058770");
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_6828fefa009be0fe");

  if(!callback::exists(#"hash_a22cade132a5709e", &function_bd594cb0ad1cf8c1)) {
    callback::add(#"hash_a22cade132a5709e", &function_bd594cb0ad1cf8c1);
  }

  utility::callsharedfunc(#"europa", #"hash_daff0d3946426012");
  self waittill(#"hash_f1b5ec4f83e6a6d5");

  if(callback::exists(#"hash_a22cade132a5709e", &function_bd594cb0ad1cf8c1)) {
    callback::remove(#"hash_a22cade132a5709e", &function_bd594cb0ad1cf8c1);
  }
}

function private function_bd594cb0ad1cf8c1(params) {
  self notify(#"hash_f1b5ec4f83e6a6d5");
}

function private debug_init() {
  if(getdvarint(@ "hash_68468fbf29519d87")) {
    if(!level callback::exists(#"on_ping", &function_f62d711319dfd45)) {
      level callback::add(#"on_ping", &function_f62d711319dfd45);
    }
  }

  thread function_30d4565d0fef2d45();
}

function private function_f62d711319dfd45(params) {
  player = params.player;
  var_d0ce069109a9b693 = player calloutmarkerping_getEnt(params.pingindex);

  if(isDefined(var_d0ce069109a9b693) && !function_acd593afbb8bf67e(var_d0ce069109a9b693) && !isai(var_d0ce069109a9b693) && !isai(var_d0ce069109a9b693.entity)) {
    fwd = anglesToForward(var_d0ce069109a9b693.angles);
    pos = var_d0ce069109a9b693.origin + fwd * 30;
    angles = vectortoangles(fwd * -1);
    utility::callsharedfunc(#"europa", #"hash_28df9ffe0637327e", "<dev string:x24>", var_d0ce069109a9b693, pos, 100, angles, 2, 1, &function_13906ce1fdbc284e, &function_89d92aa7a2b8e080, &function_f1ded49af226cf7d);
  }
}

function private function_13906ce1fdbc284e(params) {
  logstring("<dev string:x35>" + params.name);
}

function private function_89d92aa7a2b8e080(params) {
  logstring("<dev string:x4d>" + params.name);
  utility::callsharedfunc(#"europa", #"hash_3ac6bb166921f4af", "<dev string:x24>");
}

function private function_f1ded49af226cf7d(params) {
  logstring("<dev string:x67>" + params.name);
}

function private function_30d4565d0fef2d45() {
  level endon(#"end_game");

  while(true) {
    if(getdvarint(@ "hash_158d61374ebb2a49")) {
      foreach(var_386c01eb444cabb9 in level.var_3d28f53244672d49) {
        function_b5867f1421697f04(var_386c01eb444cabb9);
      }
    }

    waitframe();
  }
}

function private function_b5867f1421697f04(var_386c01eb444cabb9) {
  color = (1, 1, 0);
  forward = anglesToForward(var_386c01eb444cabb9.angles);
  line(var_386c01eb444cabb9.position, var_386c01eb444cabb9.position + forward * var_386c01eb444cabb9.radius, color);
  function_564ffaa01213f1bc(var_386c01eb444cabb9.position, var_386c01eb444cabb9.radius, color, 1);

  if(isDefined(var_386c01eb444cabb9.target)) {
    sphere(var_386c01eb444cabb9.target.origin, 10, color, 1);
  }
}

function private function_564ffaa01213f1bc(origin, radius, color, timeseconds) {
  numsegments = 16;
  i = 0;

  while(i < 360) {
    j = i + 360 / numsegments;
    thread utility::draw_line_for_time(origin + (radius * cos(i), radius * sin(i), 0), origin + (radius * cos(j), radius * sin(j), 0), color[0], color[1], color[2], timeseconds);
    i += 360 / numsegments;
  }
}

# /