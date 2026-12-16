/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_71ff9011516fa2fc.gsc
**********************************************/

#using script_e92a9717969a5cd;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;

#namespace europa_blow_whistle;

function private autoexec __init__system__() {
  system::register(#"europa_blow_whistle", undefined, undefined, &post_main);
}

function post_main() {
  devgui_init();

  callback::add(#"hash_beea74f72e2a35fe", &on_init);
}

function private on_init(params) {
  utility::registersharedfunc(#"europa", #"hash_64cb0fdb3b92bee7", &pickup_whistle);
  utility::registersharedfunc(#"europa", #"hash_eabd008e66cba461", &function_5bb8076a0cac3dcd);
  utility::registersharedfunc(#"europa", #"hash_6b1dc50e85b392ca", &function_c183d0cd4b0422da);
  utility::registersharedfunc(#"europa", #"hash_5f5fd94d52a75c86", &function_9f5b0fb199adb256);
}

function private function_8843641e9933ff21() {
  return namespace_a68527531b15d998::is_playing("europa_blow_whistle");
}

function private get_state() {
  return self.var_ccbbbdae342727c2;
}

function private set_state(state) {
  self.var_ccbbbdae342727c2 = state;
}

function private pickup_whistle(params) {
  thread function_424a70789aacdfa8(params);
}

function private function_424a70789aacdfa8(params) {
  level endon(#"game_ended");
  self endon(#"death");
  model = "sat_zm_death_whistle";

  if(params.target) {
    pos = params.target.origin;
    angles = params.target.angles;
  } else {
    pos = self gettagorigin("tag_inhand");
    angles = self gettagangles("tag_inhand");
  }

  var_f5faf167b9b3cb0c = utility::spawn_model(model, pos, angles);
  self.var_6e87f5c738510b31 = var_f5faf167b9b3cb0c;
  self.var_f13b901f97986fb7 = 0;
  thread utility::delete_on_death(var_f5faf167b9b3cb0c);

  if(getdvarint(@ "hash_2bb4b155390de1fc")) {
    thread function_805f9a3b5bcb4965();
  }

  thread namespace_a68527531b15d998::play_scripted_anim("pickup_whistle");
  childthread function_f5ba2757c8d1e818(var_f5faf167b9b3cb0c, params);
  self waittill(#"hash_bc3ca7f4d458ff42");
  self notify(#"hash_e65483609c6d649e");
}

function private function_f5ba2757c8d1e818(var_f5faf167b9b3cb0c, params) {
  self waittill(#"hash_fb89cf4864027019");
  var_f5faf167b9b3cb0c.origin = self gettagorigin("tag_inhand");
  var_f5faf167b9b3cb0c.angles = self gettagangles("tag_inhand");
  var_f5faf167b9b3cb0c linktoblendtotag(self, "tag_inhand");
  self waittill(#"hash_6bf89c4f4b6dbea1");

  if(var_f5faf167b9b3cb0c) {
    var_f5faf167b9b3cb0c unlink();
    var_f5faf167b9b3cb0c hide();
  }
}

function private function_c183d0cd4b0422da(params) {
  namespace_a68527531b15d998::function_2bc66fee84f67ab3("europa_blow_whistle", "cap_europa_blow_whistle");
  thread function_fb9349f8c945cdb5(params);
}

function private function_fb9349f8c945cdb5(params) {
  self notify(#"hash_4b0b27618d5be74c");
  self endon(#"hash_4b0b27618d5be74c");
  level endon(#"game_ended");
  self endon(#"death");
  set_state(1);
  self waittill(#"hash_a232ce13559b95d4");
  origin = self gettagorigin("tag_inhand");
  angles = self gettagangles("tag_inhand");

  if(!self.var_6e87f5c738510b31) {
    self.var_6e87f5c738510b31 = utility::spawn_model("sat_zm_death_whistle", origin, angles);
    thread utility::delete_on_death(self.var_6e87f5c738510b31);
  } else {
    self.var_6e87f5c738510b31.origin = origin;
    self.var_6e87f5c738510b31.angles = angles;
  }

  self.var_6e87f5c738510b31 linktoblendtotag(self, "tag_inhand");
  self.var_6e87f5c738510b31 show();
  thread function_566bf3849664d0b0();

  if(getdvarint(@ "hash_2bb4b155390de1fc")) {
    thread function_805f9a3b5bcb4965();
  }
}

function private function_566bf3849664d0b0() {
  self notify(#"hash_214eb0512df1bd71");
  self endon(#"hash_214eb0512df1bd71");
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_6e87f5c738510b31) {
    self.var_6e87f5c738510b31 endon(#"death");
  }

  while(function_8843641e9933ff21()) {
    self waittill(#"hash_40e7da488396368");
    set_state(2);
  }
}

function private function_9f5b0fb199adb256(params) {
  thread function_d75ba3e75539e063(params);
}

function private function_d75ba3e75539e063(params) {
  self notify(#"hash_847650ef6b6546d9");
  self endon(#"hash_847650ef6b6546d9");
  level endon(#"game_ended");
  self endon(#"death");

  if(get_state() == 3) {
    self waittill(#"hash_5af5c454c112c9b7");
    wait 0.5;
  }

  namespace_a68527531b15d998::function_6bcab73c78e9c7f9("exit_loop");

  if(self.var_6e87f5c738510b31) {
    self.var_6e87f5c738510b31 unlink();
    self.var_6e87f5c738510b31 delete();
    self.var_6e87f5c738510b31 = undefined;
    set_state(0);
  }
}

function private function_5bb8076a0cac3dcd(params) {
  thread function_f7a0c5d411f9a658(params);
}

function private function_f7a0c5d411f9a658(params) {
  self notify(#"hash_2f5db3ba895c9da7");
  self endon(#"hash_2f5db3ba895c9da7");
  level endon(#"game_ended");
  self endon(#"death");

  if(!function_8843641e9933ff21()) {
    function_c183d0cd4b0422da();
  }

  if(get_state() == 1) {
    self waittill(#"hash_40e7da488396368");
    wait 0.1;
  }

  if(get_state() == 2) {
    namespace_a68527531b15d998::function_6bcab73c78e9c7f9("blow");
    set_state(3);
  }
}

function private devgui_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x4a>", &function_88cebdfb463b0b71);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x57>", "<dev string:x6d>", &function_87548397de6ce301);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7b>", "<dev string:x90>", &function_e16632d3bb128d08);
  devgui::function_77df7fe7dd273e10();
}

function private function_88cebdfb463b0b71() {
  if(level.europa) {
    level.europa pickup_whistle();
  }
}

function private function_87548397de6ce301() {
  Klaus = level.europa;

  if(!Klaus get_state()) {
    Klaus function_c183d0cd4b0422da();
    return;
  }

  Klaus function_9f5b0fb199adb256();
}

function private function_e16632d3bb128d08() {
  if(isDefined(level.europa)) {
    level.europa utility::callsharedfunc(#"europa", #"hash_eabd008e66cba461");
  }
}

function private function_805f9a3b5bcb4965() {
  self notify(#"hash_e53507ec0c0bff2d");
  self endon(#"hash_e53507ec0c0bff2d");
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(self.var_6e87f5c738510b31) {
      sphere(self.var_6e87f5c738510b31.origin, 1, (1, 0, 0));
      fwd = anglesToForward(self.var_6e87f5c738510b31.angles);
      line(self.var_6e87f5c738510b31.origin, self.var_6e87f5c738510b31.origin + fwd * 5, (1, 0, 0));
    }

    waitframe();
  }
}

# /