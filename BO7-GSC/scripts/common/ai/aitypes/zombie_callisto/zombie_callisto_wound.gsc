/*******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_callisto\zombie_callisto_wound.gsc
*******************************************************************************/

#using scripts\common\status_effects\effect_wound.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_21febee0fcc93708;

function function_b845eaef22236e9() {
  function_f7598d582acf939a();
}

function function_90018a71767a3c15() {
  callback::add("zombie_melee", &function_58f69d3072f0ee4a);
}

function function_86914c233a243532(target) {
  if(isalive(target) && !target vehicle::is_vehicle()) {
    var_fdcf0e4f05822d02 = isPlayer(target) && target utility::callsharedfunc(#"hash_e7a7d049d5f06935", #"hash_81cf46be569bf3bb", "specialty_quickrevive");
    duration = var_fdcf0e4f05822d02 ? self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_35c67171e96fa06d : self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.woundduration;
    target namespace_7cd53dfa8f0a2c1b::wound(duration, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5164dd88e96d2b7d, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_665d6700a6efc4c1, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.woundgraceperiod, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.wounddamage, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9ba66c4bd3c676b1, self, self, self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_6be3c5a4cf98c430);
  }
}

function private function_58f69d3072f0ee4a(params) {
  target = params.var_2d2aab21299551f8;

  if(!isPlayer(target) && !(target && target vehicle::is_vehicle())) {
    thread function_e5cfdb64bf2cbc8a();
  }

  if(!target || !self) {
    return;
  }

  if(target.team != self.team) {
    if(!target vehicle::is_vehicle()) {
      self setscriptablepartstate(#"bitevfx", #"on", 0);
      function_86914c233a243532(target);
    } else {
      self setscriptablepartstate(#"bitevfx", #"on_veh", 0);
      function_afb37cb1e8cf8ab8(params.damagepoint, target);
    }
  }

  center = self getcentroid() + anglesToForward(self.angles) * 100;
  ai_array = getaiarrayinradius(center, 50);

  foreach(ai in ai_array) {
    ai notify(#"hash_a0c8fe3d0fbe8d85");
  }
}

function function_afb37cb1e8cf8ab8(var_694881bf52bbf2d7, target) {
  forcevec = anglesToForward(self.angles);
  strength = getdvarint(@ "hash_310d28c35979b32f", 200000);
  forcevec *= strength;
  hit_pos = var_694881bf52bbf2d7;
  end = coordtransformtranspose(hit_pos + forcevec, target.origin, target.angles);
  var_f9f15ececdc48ddf = target getboundsmidpoint();
  var_c163587045322fea = target getboundshalfsize();
  hit_pos = coordtransformtranspose(hit_pos, target.origin, target.angles);
  hit_pos = math::function_1243a6cc6a030f2a(hit_pos, var_f9f15ececdc48ddf, var_c163587045322fea, target.angles);
  start = hit_pos * 0.4 + (0, 0, var_c163587045322fea[2]);
  target vehphys_force(end - start, start, 0);
}

function private function_e5cfdb64bf2cbc8a() {
  self notify(#"hash_6b07137ba413310a");
  self endon(#"hash_6b07137ba413310a");
  self endon(#"death");
  var_29c7e12e5b50c906 = self._blackboard.var_4f59295d1d34e1a9;
  self._blackboard.var_4f59295d1d34e1a9 = -1;
  self waittill(#"bmeleeended");

  if(self) {
    self._blackboard.var_4f59295d1d34e1a9 = var_29c7e12e5b50c906;
  }
}

function function_f7598d582acf939a() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x54>", &function_e1ebeca156970035);
  devgui::function_77df7fe7dd273e10();
}

function private function_e1ebeca156970035() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x69>");

  if(isDefined(var_708b855859e4538b)) {
    var_708b855859e4538b function_58f69d3072f0ee4a({
      #var_2d2aab21299551f8: level.players[0]
    });
  }
}

# /