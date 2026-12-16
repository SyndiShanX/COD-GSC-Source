/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69e82e1f2f6d8101.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_leap_attack.gsc;
#using script_359c9cda9983c8fc;
#using script_670486d63d6d8151;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_3f0963034c4f6bb2;

function function_5b0ef362924bacb0(var_4b4d72d84afd1ebd) {
  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("triton_leap_slam_ground_impact_fx", var_4b4d72d84afd1ebd.var_eb748021d8b0c1fd);
  }
}

function function_8c574e3645d9a0d7() {
  namespace_f0563419ebc8af00::function_a546b564e51125f();

  function_bab5c9fdb99049d();
}

function function_b992691c4ad426f() {
  self.var_38d233852f7395bb = "leap_slam_in";
  var_efcd7b34b543c7e7 = 0;
  namespace_f0563419ebc8af00::function_6d2fd2ce4f250de7(var_efcd7b34b543c7e7);
  namespace_f0563419ebc8af00::function_a15391bc3465623d((-168.945, 0, 0));
  self._blackboard.var_4753718265e552e0 = 1;
  self function_786bb6aa1b76c7ee("minDistToLeapSlam", 400);
  thread function_8d09e21fafb9f3f4();
  thread function_7270adfa4fa3e7f();
  thread function_ae42c691c41a89ea();
}

function function_3ece4fadd14643a9(var_aff6dbd249be7f2d) {
  self.var_bbf5c2b42bfe40bc = var_aff6dbd249be7f2d;
}

function function_70de57f35247ce32(var_59edd2f4a4cfd940) {
  self.var_d6fff8ffca6f2d9c = var_59edd2f4a4cfd940;
}

function function_f369021c13ba1f5(var_58017e64b922618f) {
  self.var_ff7608ac9cb1e797 = var_58017e64b922618f;
}

function private function_7270adfa4fa3e7f() {
  self endon(#"death");
  self.var_ddb5f072baccd78f = asm::function_27be172b46a89235();

  while(true) {
    self waittill(#"leap_attack_start");
    var_e91841b4763100e7 = rotatepointaroundvector((0, 0, 1), (168.945, 0, 0), vectortoyaw(self._blackboard.var_497e751941b50bed - self.origin));
    self setscriptablepartstate("snd_leap_warning", "on", 0);
    self.var_928147b83c6ff8f0 = spawnscriptable("scriptable_zombie_triton_leap_slam_marker", self._blackboard.var_497e751941b50bed + var_e91841b4763100e7, self.angles);
    self.var_928147b83c6ff8f0 setscriptablepartstate("leap", "marker");
    self.var_fbd2b9707b5bd16f = 1;
  }
}

function private function_ae42c691c41a89ea() {
  self endon(#"death");

  while(true) {
    self waittill(#"leap_attack_end");
    self function_a8fe8d86843b9cee(0);
    self.var_fbd2b9707b5bd16f = 0;
  }
}

function private function_8d09e21fafb9f3f4() {
  self endon(#"death");
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb), "<dev string:x24>");
  var_cf13477fe2b9fc7d = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3accfb5f7b51fdf6;
  var_3f9fe6c6d730bba8 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_66a4a6acfc45e68b;
  self.var_d6fff8ffca6f2d9c = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_2e315b592f2bc8ba;
  self.var_ff7608ac9cb1e797 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_49987df7e050e3a5;
  function_3ece4fadd14643a9(3);
  var_8b666b505a33e562 = getdvarfloat(@ "hash_be163b21db15ac7f", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_a4b9402108e1bf0b);
  var_a94e904d0c12c3fc = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_c95d2bb263e931f5;
  var_15e5ac1494adad82 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f8f70a51a69e2cf4;

  while(true) {
    self waittill(#"hash_241129ced6c94348");
    self setscriptablepartstate("snd_leap_warning", "off", 0);

    if(isDefined(self.var_928147b83c6ff8f0)) {
      self.var_928147b83c6ff8f0 freescriptable();
    }

    var_3e492d4e02dc2d37 = namespace_3983e8e0079b02ba::function_e74f6966d8d02489("tag_hammer_top", var_cf13477fe2b9fc7d, var_3f9fe6c6d730bba8, "MOD_EXPLOSIVE", self.var_ff7608ac9cb1e797, self.var_d6fff8ffca6f2d9c, "triton_leap_slam_ground_impact_fx", undefined, "triton_slam_impact_concussive_wave_fx", 60, undefined, undefined, undefined, 1, 3000, 0.38, 1.4);
    function_61449dcd2d0aa94e(var_3e492d4e02dc2d37.var_e5049d59fedd8c2f);
    var_ccbd7328bbe4384 = spawnscriptable("scriptable_zombie_triton_ground_slam_line_impact", var_3e492d4e02dc2d37.var_e5049d59fedd8c2f, self.angles);
    var_ccbd7328bbe4384 thread function_5542a11c1bd7d775(var_3e492d4e02dc2d37.var_e5049d59fedd8c2f);
    thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(var_3e492d4e02dc2d37.var_e5049d59fedd8c2f, self.angles, var_8b666b505a33e562, var_a94e904d0c12c3fc, var_15e5ac1494adad82);
  }
}

function private function_61449dcd2d0aa94e(var_8022b3fd4c424617) {
  var_39853d35e9d119b8 = 15;
  var_e8db7a4531b48b6c = self.grenadeweapon;
  var_f3b790776b52f8b1 = getdvarfloat(@ "hash_2a7ae4df023af021", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b8144f7b59a3349e);
  var_2d878075b68d25ef = getdvarfloat(@ "hash_f2f44d343a2af8e7", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_14c32d46969f54dc);
  assert(var_2d878075b68d25ef >= var_f3b790776b52f8b1, "<dev string:x98>");
  var_e2f2d99e1bebd5d7 = getdvarfloat(@ "hash_b57e2233ee22d32e", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bd3d0adbd4d95212);
  var_e729b2cc10577af5 = getdvarfloat(@ "hash_828613d2d727101c", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_f5ac56588edd3c58);
  assert(var_e729b2cc10577af5 >= var_e2f2d99e1bebd5d7, "<dev string:xdc>");
  var_6d87808ca6ffabdd = [];

  for(i = 0; i < self.var_bbf5c2b42bfe40bc; i++) {
    var_8cca82df82cc29dc = function_e51d65bab87effbb(var_8022b3fd4c424617, var_f3b790776b52f8b1, var_2d878075b68d25ef, var_6d87808ca6ffabdd);
    var_640e280f2ed8fb1a = function_1a157086131b7c56(var_8022b3fd4c424617, var_8cca82df82cc29dc, var_e2f2d99e1bebd5d7, var_e729b2cc10577af5);
    var_b1d6b55ebe9b5978 = magicgrenademanual(var_e8db7a4531b48b6c, var_8022b3fd4c424617, var_640e280f2ed8fb1a, var_39853d35e9d119b8, self);
    var_b1d6b55ebe9b5978 thread namespace_e6756f0c82737c63::function_f7f5dd74398250bc();
    var_b1d6b55ebe9b5978.angles = vectortoangles(var_8cca82df82cc29dc - var_8022b3fd4c424617);
    var_b1d6b55ebe9b5978 utility::function_32b24db3127bff40("projectile", "aerial");
    var_b1d6b55ebe9b5978 thread namespace_e6756f0c82737c63::function_4205d8c2663ce650();
    thread namespace_e6756f0c82737c63::function_966d048b40987b44(var_b1d6b55ebe9b5978);
  }
}

function private function_e51d65bab87effbb(var_8022b3fd4c424617, var_f3b790776b52f8b1, var_2d878075b68d25ef, var_6d87808ca6ffabdd) {
  var_86bb17d8612b1a5b = -0.5;
  var_394424a6eec737d7 = 8;
  var_b0ff344f6a3ece07 = 30;
  var_7ca8c3e1dc2ec464 = anglesToForward(self.angles);
  randomradius = randomfloatrange(var_f3b790776b52f8b1, var_2d878075b68d25ef);

  for(var_9c69b54ae65e631e = 0; var_9c69b54ae65e631e <= var_b0ff344f6a3ece07; var_9c69b54ae65e631e++) {
    var_ace2168417180935 = utility::function_8ae0ea62537eafc5(var_8022b3fd4c424617, randomradius);
    var_4164dddaedd33cf3 = vectorNormalize(var_ace2168417180935 - var_8022b3fd4c424617);

    if(vectordot(var_7ca8c3e1dc2ec464, var_4164dddaedd33cf3) >= var_86bb17d8612b1a5b) {
      var_bdf9e2e3cc447cec = 0;

      foreach(var_8cca82df82cc29dc in var_6d87808ca6ffabdd) {
        var_9c98196d0486a572 = vectorNormalize(var_8cca82df82cc29dc - var_8022b3fd4c424617);

        if(acos(vectordot(var_9c98196d0486a572, var_4164dddaedd33cf3)) < var_394424a6eec737d7) {
          var_bdf9e2e3cc447cec = 1;
          break;
        }
      }

      if(!var_bdf9e2e3cc447cec) {
        return var_ace2168417180935;
      }
    }
  }

  var_a90a480c361409ab = self.origin + randomradius * var_7ca8c3e1dc2ec464;
  return var_a90a480c361409ab;
}

function private function_1a157086131b7c56(var_63173ac7223c84d9, var_8cca82df82cc29dc, var_e2f2d99e1bebd5d7, var_e729b2cc10577af5) {
  var_33159b783d485922 = randomfloatrange(var_e2f2d99e1bebd5d7, var_e729b2cc10577af5);
  gravity = getdvarfloat(@ "bg_lowgravity", 400);
  var_ad3962d87d567be = (var_8cca82df82cc29dc[0], var_8cca82df82cc29dc[1], var_63173ac7223c84d9[2]);
  var_9e615ad533573d69 = vectorNormalize(var_ad3962d87d567be - var_63173ac7223c84d9);
  var_75969cbd73e180ce = distance(var_63173ac7223c84d9, var_ad3962d87d567be);
  var_e41d79640730d420 = sqrt(2 * gravity * var_33159b783d485922);
  a = -0.5 * gravity;
  b = var_e41d79640730d420;
  c = abs(var_9e615ad533573d69[2]);
  var_4a70118a9411a59 = (-1 * b - sqrt(squared(b) - 4 * a * c)) / 2 * a;
  var_76cfd46cb7c85258 = var_75969cbd73e180ce / var_4a70118a9411a59;
  var_395f52bed6460929 = var_76cfd46cb7c85258 * var_9e615ad533573d69;
  var_640e280f2ed8fb1a = (var_395f52bed6460929[0], var_395f52bed6460929[1], var_e41d79640730d420);
  return var_640e280f2ed8fb1a;
}

function private function_5542a11c1bd7d775(var_337dc12be9bb7a51) {
  self endon(#"death");

  if(!utility::ispointinwater(var_337dc12be9bb7a51 - (0, 0, 32))) {
    var_f69727fd3a663df2 = 9;
    self setscriptablepartstate("impact", "impact");
    wait var_f69727fd3a663df2;
    self freescriptable();
  }
}

function function_bab5c9fdb99049d() {
  devgui::function_9082edeb5db93280("<dev string:x11c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x134>", "<dev string:x145>", &function_68092ddfbeec4b4b, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_68092ddfbeec4b4b() {
  Triton = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x156>");

  if(isDefined(Triton)) {
    if(Triton namespace_f0563419ebc8af00::function_f5c158d473a1ee80()) {
      print3d(Triton.origin, "<dev string:x164>", (1, 0, 0), 1, 1, 1, 1);
      Triton namespace_f0563419ebc8af00::function_eafb6625dd7cdf2e();
      return;
    }

    print3d(Triton.origin, "<dev string:x177>", (1, 0, 0), 1, 1, 1, 1);
    Triton namespace_f0563419ebc8af00::function_a10b3f1036dd7569();
  }
}

# /