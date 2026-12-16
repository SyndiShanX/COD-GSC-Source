/************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_shade\zombie_shade_vehicle_attack.gsc
************************************************************************/

#using script_16ea1b94f0f381b3;
#using script_adbe798997b1991;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_e6fcb3aad44421aa;

function function_7018a1ac4427fc74(var_4b4d72d84afd1ebd) {
  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("zombie_shade_vehicle_attack_crushed", var_4b4d72d84afd1ebd.var_8b37c573c77f5e5d);
  }
}

function function_95e08da3ea5ef9fb() {
  callback::get_template(self.animsetname) callback::add("on_zombie_vehicle_attack_latch_on_complete", &function_21d6830d1fc9e408);
  callback::get_template(self.animsetname) callback::add("on_zombie_vehicle_attack_hit", &function_120ab9e2bf4bf65c);
  callback::get_template(self.animsetname) callback::add("on_zombie_vehicle_attack_crushed_while_latched", &function_578b6e30d4c1bab);

  function_d5fe502d1e3a1b43();
}

function function_de521bec0fc77943() {
  namespace_20f61628c2a5aebc::function_55ad25f97fcf729d();
  namespace_20f61628c2a5aebc::function_279af5f35dbeba3e("scriptable_zombie_shade_hit_vehicle");
}

function private function_21d6830d1fc9e408(params) {
  if(isDefined(params.targetvehicle) && isDefined(params.var_fb8c55c535ed177e)) {
    if(params.var_fb8c55c535ed177e == "tag_ai_linkto_front_right") {
      var_3aad7a285aea251 = 1.25;
      namespace_20f61628c2a5aebc::function_cddc67295266ee84(self._blackboard.var_504b6217e686d548 + var_3aad7a285aea251);
    }

    if(getdvarint(@ "hash_d3e31a973b64462d", 1)) {
      thread function_9f63bd237a9702cb(params.targetvehicle, params.var_fb8c55c535ed177e);
    }
  }
}

function private function_9f63bd237a9702cb(targetvehicle, var_fb8c55c535ed177e) {
  self endon(#"death");
  self endon(#"hash_71c68974d7fff1df");
  self endon(#"vehicle_attack_end");
  self endon(#"vehicle_attack_disabled");

  while(true) {
    var_8ff0877c23775e0a = utility::waittill_any_return("vehicle_attack_rocking_pulling", "vehicle_attack_rocking_pushing");
    var_7cadbbb28ef5fb82 = targetvehicle function_1dcd1edbad560a45() == targetvehicle function_dd8036d3c66a69c();
    var_c4f6dde4eae85fd3 = var_7cadbbb28ef5fb82 && getdvarint(@ "hash_d3e31a973b64462d", 1);

    if(var_c4f6dde4eae85fd3) {
      var_305b4e7d0254e40e = 32000;
      forcevec = targetvehicle.origin + function_c175c99137ef4ead(var_8ff0877c23775e0a);
      forcevec = coordtransformtranspose(forcevec, targetvehicle.origin, targetvehicle.angles);
      forcevec = vectorNormalize(forcevec);
      forcevec *= getdvarfloat(@ "hash_5ead7ce8ee69199d", function_56f9c90ae520e79(var_fb8c55c535ed177e));

      if(var_fb8c55c535ed177e == "tag_ai_linkto_rear_left") {
        var_b0403b3aa92f70a1 = 0.05;
      } else {
        var_b0403b3aa92f70a1 = 0;
      }

      targetvehicle vehphys_force(forcevec, coordtransformtranspose(targetvehicle gettagorigin(var_fb8c55c535ed177e), targetvehicle.origin, targetvehicle.angles), getdvarfloat(@ "hash_a723251865c84cd5", var_b0403b3aa92f70a1));
    }
  }
}

function private function_c175c99137ef4ead(var_8ff0877c23775e0a) {
  switch (var_8ff0877c23775e0a) {
    case #"hash_6516d25267c972fe":
      return (-1 * anglestoup(self.angles));
    case #"hash_c95f7350f6084487":
      dir = -1 * anglesToForward(self.angles);
      return rotatepointaroundvector(anglestoright(self.angles), dir, 15);
    case #"hash_34cc1c0857939ae2":
      return (-1 * anglesToForward(self.angles));
    case #"hash_8d0ed1411e381ef3":
      return anglesToForward(self.angles);
  }
}

function private function_56f9c90ae520e79(var_fb8c55c535ed177e) {
  switch (var_fb8c55c535ed177e) {
    case #"hash_d2ca974134337660":
      return 30000;
    case #"hash_897050f424482c86":
      return 40000;
    case #"hash_728085424a2d586f":
      return 400000;
    case #"hash_45fbf808083bcca":
      return 150000;
    default:
      return 30000;
  }
}

function private function_120ab9e2bf4bf65c(params) {
  if(isDefined(params.hitvehicle)) {
    if(self._blackboard.var_16bcf486107e6291 == "tag_ai_linkto_front_right") {
      var_fea62b66eb7388ba = 13;
      params.hitvehicle dodamage(var_fea62b66eb7388ba, self.origin, self, self, "MOD_MELEE");
    }

    if(isDefined(params.var_4fe75e13164e5ab7)) {
      var_5911cb551186cc4a = 0.5;
      thread function_df97d651e6de3ec9(params.var_4fe75e13164e5ab7);

      if(params.var_4fe75e13164e5ab7 == "both_legs") {
        params.var_4fe75e13164e5ab7 = "tag_origin";
      }

      var_36960dc561931084 = self gettagorigin(params.var_4fe75e13164e5ab7);
      var_6a0ff9b2c8e46362 = params.hitvehicle function_1dcd1edbad560a45() == params.hitvehicle function_dd8036d3c66a69c();
      var_c4f6dde4eae85fd3 = var_6a0ff9b2c8e46362 && !params.var_fe3e86e233a02f92 && getdvarint(@ "hash_d3e31a973b64462d", 1);

      if(var_c4f6dde4eae85fd3) {
        var_82eed42c55c7a10c = 72000;
        forcevec = params.hitvehicle.origin + function_d8cd004c0868932b(self._blackboard.var_16bcf486107e6291);
        forcevec = coordtransformtranspose(forcevec, params.hitvehicle.origin, params.hitvehicle.angles);
        forcevec = vectorNormalize(forcevec);
        forcevec *= getdvarfloat(@ "hash_5ff3fc1c425c3a00", var_82eed42c55c7a10c);
        params.hitvehicle vehphys_force(forcevec, coordtransformtranspose(var_36960dc561931084, params.hitvehicle.origin, params.hitvehicle.angles));
      }

      playrumbleonposition("zombie_vehicle_attack_impact_rumble", var_36960dc561931084);
    }
  }
}

function private function_df97d651e6de3ec9(var_4fe75e13164e5ab7) {
  self endon(#"death");

  switch (var_4fe75e13164e5ab7) {
    case #"hash_de9ffaed3aaf2f50":
      utility::function_32b24db3127bff40("vehicle_hit", "head");
      break;
    case #"hash_f084fe13d20c80bc":
      utility::function_32b24db3127bff40("vehicle_hit", "mouth");
      break;
    case #"hash_490819a022507b47":
      utility::function_32b24db3127bff40("vehicle_hit", "right_arm");
      break;
    case #"hash_572b1015a5a7e37a":
      utility::function_32b24db3127bff40("vehicle_hit", "left_arm");
      break;
    case #"hash_c50161d69a58f7b5":
      utility::function_32b24db3127bff40("vehicle_hit", "right_leg");
      break;
    case #"hash_e98e93069693d456":
      utility::function_32b24db3127bff40("vehicle_hit", "both_legs");
      break;
  }

  wait 0.15;

  if(isDefined(self)) {
    utility::function_32b24db3127bff40("vehicle_hit", "off");
  }
}

function private function_d8cd004c0868932b(var_651a76a27944889d) {
  switch (var_651a76a27944889d) {
    case #"hash_adbda7454599a63f":
    case #"hash_d2ca974134337660":
      return (-1 * anglesToForward(self.angles));
    case #"hash_abf2feca4c74873b":
      return (-1 * anglestoup(self.angles));
    case #"hash_897050f424482c86":
    case #"hash_9651b96345d56e12":
      return (-1 * anglesToForward(self.angles));
    case #"hash_728085424a2d586f":
      return anglesToForward(self.angles);
    case #"hash_34da89bdd1112aa2":
      return (-1 * anglestoup(self.angles));
    case #"hash_45fbf808083bcca":
    case #"hash_8e1148f5d1a3c359":
    case #"hash_988fc3758df3eccc":
      return (-1 * anglestoup(self.angles));
  }
}

function private function_578b6e30d4c1bab(params) {
  var_3ac21f70dfa7911 = 20;
  self.forceannihilate = 1;
  self.var_a3a36028f994972a = 1;
  var_4c80401f846e3e34 = self gettagorigin("j_mainroot") + anglesToForward(self.angles) * var_3ac21f70dfa7911;
  playFX(utility::getfx("zombie_shade_vehicle_attack_crushed"), var_4c80401f846e3e34);
}

function function_d5fe502d1e3a1b43() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b>", "<dev string:x85>", &function_77a8d593f09a9d15, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_77a8d593f09a9d15() {
  targetvehicle = level.players[0] getlinkedparent();

  if(isDefined(targetvehicle)) {
    aitype = function_b3988325430ce242("<dev string:xbd>");
    var_3806cc51bf524794 = namespace_20f61628c2a5aebc::function_cf284e8470c97328(targetvehicle);
    var_4b8f16d4eb1b690f = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, var_3806cc51bf524794.origin, var_3806cc51bf524794.angles, level.var_ece703e3d116381c ?? "<dev string:xca>");
    var_4b8f16d4eb1b690f namespace_20f61628c2a5aebc::function_b2f3f65e87ad25af(targetvehicle, var_3806cc51bf524794.var_309a32167a388a30);
  }
}

# /