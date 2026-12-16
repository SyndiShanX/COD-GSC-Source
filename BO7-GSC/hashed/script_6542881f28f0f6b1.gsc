/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6542881f28f0f6b1.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\trace;

#namespace namespace_78dfcc0f3dfc03ef;

function private autoexec __init__system__() {
  system::register(#"hash_4a29c2569252835d", #"grappling_hook", undefined, &post_main);
}

function private post_main() {
  level thread function_fd469ffb68d67e1f();
}

function private function_fd469ffb68d67e1f() {
  level endon(#"game_ended");

  while(getdvarint(@ "hash_b4a9cda36c45afb6", 0) == 0) {
    waitframe();
  }

  function_a00085ff07d2a1d6();
  function_2bfbe9913fb85bca();
}

function private function_a00085ff07d2a1d6() {
  level callback::add("grappling_hook_onUsed", &function_ef4aa27500a1a944);
  level callback::add("grapple_onFired", &function_650556231d7a8bda);
}

function private function_2bfbe9913fb85bca() {
  setdvarifuninitialized(@ "hash_bd79b63566fb6545", 0);
  setdvarifuninitialized(@ "hash_b4a9cda36c45afb6", 0);
  setdvarifuninitialized(@ "hash_cec3d9288cb961db", getdvarfloat(@ "hash_46e1dacd83928399"));
}

function private function_650556231d7a8bda(params) {
  tag_weapon_left = self gettagorigin("tag_weapon_left");
  trace = trace::ray_trace(tag_weapon_left, tag_weapon_left + anglesToForward(self getplayerangles()) * 2200);
  var_dd64920d3419047e = undefined;

  foreach(hit in trace) {
    if(isent(hit)) {
      if(hit.targetname == "s_test_rodeo") {
        var_dd64920d3419047e = hit;
        break;
      }

      if(hit.script_noteworthy == "grapple_ridable_missile") {
        params = spawnStruct();
        params.missile = hit;
        callback::callback("grappling_hook_vehicle_ride", params);
        break;
      }
    }
  }

  if(!isDefined(var_dd64920d3419047e)) {
    return;
  }

  setDvar(@ "hash_46e1dacd83928399", 0);
  self waittill(#"grapple_end");

  if(distance(self.origin, var_dd64920d3419047e.origin) > 120) {
    setDvar(@ "hash_46e1dacd83928399", getdvarfloat(@ "hash_cec3d9288cb961db"));
    return;
  }

  s_test_rodeo = getEnt(var_dd64920d3419047e.target, #targetname);
  s_test_rodeo.var_f64c7b9c2746af95 = [90, 90, 20, 60];
  self dontinterpolate();
  self setOrigin(s_test_rodeo.origin, 1);
  self playerlinkTo(s_test_rodeo);
  self.var_acc6c1949f5186b = 1;
  self setplayerangles(s_test_rodeo.angles);

  if(function_cdd5d90ca1bfeb9f()) {
    self setcamerathirdperson(1);
  }

  thread function_480896ff0e386254();
}

function private function_480896ff0e386254() {
  self endon(#"hash_b74a639a9cf451b3");

  while(!self jumpbuttonPressed()) {
    waitframe();
  }

  function_ef4aa27500a1a944();
}

function private function_ef4aa27500a1a944(params) {
  if(self.var_acc6c1949f5186b) {
    self.var_acc6c1949f5186b = 0;
    self unlink();

    if(function_cdd5d90ca1bfeb9f()) {
      self setcamerathirdperson(0);
    }

    waitframe();
    setDvar(@ "hash_46e1dacd83928399", getdvarfloat(@ "hash_cec3d9288cb961db"));
  }
}

function private function_cdd5d90ca1bfeb9f() {
  return getdvarint(@ "hash_bd79b63566fb6545", 0);
}