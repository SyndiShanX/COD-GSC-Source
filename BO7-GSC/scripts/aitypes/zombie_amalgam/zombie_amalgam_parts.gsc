/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_amalgam\zombie_amalgam_parts.gsc
*******************************************************************/

#using script_33c0fc7c2218c82d;
#using script_769dd81873f99e4f;
#using script_7edf952f8921aa6b;
#using scripts\aitypes\zombie_amalgam\zombie_amalgam;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_ef593377fdc8b4e0;

function function_459d42e2661e79e3() {
  level.var_66ca2017cfdc58fc = ["head1_front_le", "head1_front_ri", "head1_top_front_le"];
  level.var_63c71d60e4c0b26e = ["head1_back_le", "head1_back_ri"];
  level.var_f0174f532e043846 = ["arm_back_le", "arm_back_ri", "arm_top_front", "arm_top_le", "arm_top_back_le", "arm_top_back_ri"];
  level.var_ec01df80fd50ff00 = ["leg_le", "leg_ri"];
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_80fa84c1d72876b6);

  function_6ddc2621f3963dff();
}

function function_4e46a3d0e07dd43b() {
  self endon(#"death");
  function_dd157cb5b46b49e(0);
  function_2e31afd1d19ca6d8(0);
  utility::flag_wait("scriptables_ready");
  waitframe();
  function_c6e7bb9763c8e2b1();
  self function_786bb6aa1b76c7ee("pain_stagger_cooldown_ms", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_10268c652e7dffa8 * 1000);
  thread function_9cfa33260efc406a();
  utility::ent_flag_set("amalgam_parts_inited");
}

function restore_metabones(params) {
  self endon(#"death");
  utility::ent_flag_wait("amalgam_parts_inited");
  utility::ent_flag_clear("amalgam_parts_inited", 1);
  metabone::restore_metabones(params.saved_metabones);
  function_2ec6981536d6b00d();

  function_8f373160f49620ac();
}

function private function_2ec6981536d6b00d() {
  var_eacf8197ad364090 = 0;

  if(!function_399fac204643c4f2("grab_arm")) {
    var_eacf8197ad364090++;
  }

  foreach(index in self.var_87630a961469b28e) {
    if(!function_399fac204643c4f2(function_98960fd16f504e5e(index))) {
      var_eacf8197ad364090++;
    }
  }

  function_dd157cb5b46b49e(var_eacf8197ad364090);
  var_5a63927a9df912b6 = 0;

  foreach(index in self.var_a2cb952f34ef148) {
    if(!function_399fac204643c4f2(function_f574ecef9a97c900(index))) {
      var_5a63927a9df912b6++;
    }
  }

  function_2e31afd1d19ca6d8(var_5a63927a9df912b6);
}

function private function_80fa84c1d72876b6(params) {
  if(isDefined(params.shitloc)) {
    leg = undefined;

    switch (params.shitloc) {
      case #"hash_168c74e879f0ba11":
      case #"hash_7b36142458a6c2d5":
      case #"hash_810a7426c8bac3ac":
        leg = "leg_le";
        break;
      case #"hash_1cbc508a2fe01b79":
      case #"hash_9536712388e65bce":
      case #"hash_a638fec9040cfcf4":
        leg = "leg_ri";

        if(isDefined(params.vpoint)) {
          forward = anglesToForward(self.angles);

          if(utility::isleft2d(self.origin, forward, params.vpoint)) {
            leg = "leg_le";
          }
        }

        break;
    }

    if(isDefined(leg)) {
      metabone::damage_metabone(leg, params.idamage, params.eattacker, params.einflictor, params.vdir);
    }
  }
}

function function_70dca028b76ae614() {
  return !function_399fac204643c4f2("grab_arm");
}

function private function_afebdbd31709abc0() {
  self.var_54abe71e7ddcaee0 = randomintrange(0, 2);
  self.var_cbe93a71d1b93656 = 3 - self.var_54abe71e7ddcaee0;
}

function private function_c6e7bb9763c8e2b1() {
  while(!isDefined(level.var_ec01df80fd50ff00)) {
    waitframe();
  }

  self.var_522914c02132cc64 = [];
  self.var_24c5169d1d7aa136 = [];
  self.var_87630a961469b28e = [];
  self.var_a2cb952f34ef148 = [];
  function_afebdbd31709abc0();
  self.var_522914c02132cc64 = function_1af45ee94b94f3a7(self.var_522914c02132cc64, self.var_cbe93a71d1b93656, level.var_66ca2017cfdc58fc.size);
  self.var_24c5169d1d7aa136 = function_1af45ee94b94f3a7(self.var_24c5169d1d7aa136, self.var_54abe71e7ddcaee0, level.var_63c71d60e4c0b26e.size);
  self.var_87630a961469b28e = function_1af45ee94b94f3a7(self.var_87630a961469b28e, 6, level.var_f0174f532e043846.size);
  self.var_a2cb952f34ef148 = function_1af45ee94b94f3a7(self.var_a2cb952f34ef148, 2, level.var_ec01df80fd50ff00.size);
  self.var_1e965f25e58fcda6 = 0;
  function_97ac5421a8fcb4c9();
  function_cfb2502312f62e3b("grab_arm", 1, 1);

  foreach(index in self.var_522914c02132cc64) {
    function_cfb2502312f62e3b(function_9f0edc5183cdd55e(index), 1, 1);
  }

  foreach(index in self.var_24c5169d1d7aa136) {
    function_cfb2502312f62e3b(function_c65f9af3c4269498(index), 1, 1);
  }

  foreach(index in self.var_87630a961469b28e) {
    function_cfb2502312f62e3b(function_98960fd16f504e5e(index), 1, 1);
  }

  foreach(index in self.var_a2cb952f34ef148) {
    function_cfb2502312f62e3b(function_f574ecef9a97c900(index), 1, 1);
  }

  function_8f373160f49620ac();
}

function private function_97ac5421a8fcb4c9() {
  function_9438409e1e98860c("grab_arm");

  foreach(part_name in level.var_66ca2017cfdc58fc) {
    function_9438409e1e98860c(part_name);
  }

  foreach(part_name in level.var_63c71d60e4c0b26e) {
    function_9438409e1e98860c(part_name);
  }

  foreach(part_name in level.var_f0174f532e043846) {
    function_9438409e1e98860c(part_name);
  }

  foreach(part_name in level.var_ec01df80fd50ff00) {
    function_9438409e1e98860c(part_name);
  }

  function_8f373160f49620ac();
}

function private function_dd157cb5b46b49e(count) {
  self.var_9f7246ae16ecec5 = count;
}

function private function_2e31afd1d19ca6d8(count) {
  if(self.var_6744fd67baf501f != count) {
    self.var_6744fd67baf501f = count;
    namespace_14bc21a938ce7ab8::function_a5316e87722b6ac4();
  }
}

function private function_3222bb54753ccdd4() {
  assert(isDefined(level.var_66ca2017cfdc58fc));
  return level.var_66ca2017cfdc58fc;
}

function private function_c21c5dd020c27110() {
  assert(isDefined(level.var_63c71d60e4c0b26e));
  return level.var_63c71d60e4c0b26e;
}

function private function_83f7c3535dc69e8a() {
  assert(isDefined(level.var_f0174f532e043846));
  return level.var_f0174f532e043846;
}

function private function_ed8adf979a8bdeb4() {
  assert(isDefined(level.var_ec01df80fd50ff00));
  return level.var_ec01df80fd50ff00;
}

function function_9f0edc5183cdd55e(index) {
  assert(index >= 0 && index < function_3222bb54753ccdd4().size);
  return function_3222bb54753ccdd4()[index];
}

function function_c65f9af3c4269498(index) {
  assert(index >= 0 && index < function_c21c5dd020c27110().size);
  return function_c21c5dd020c27110()[index];
}

function function_98960fd16f504e5e(index) {
  assert(index >= 0 && index < function_83f7c3535dc69e8a().size);
  return function_83f7c3535dc69e8a()[index];
}

function function_f574ecef9a97c900(index) {
  assert(index >= 0 && index < function_ed8adf979a8bdeb4().size);
  return function_ed8adf979a8bdeb4()[index];
}

function private function_399fac204643c4f2(part_name) {
  curr_state = "off";

  if(self isscriptable() && self getscriptablehaspart(part_name)) {
    curr_state = self getscriptablepartstate(part_name, 1);
    assert(isDefined(curr_state));
  }

  return curr_state == "off" || curr_state == "destroyed";
}

function function_cfb2502312f62e3b(part_name, var_dcb87574b1d90677, var_d48d62a7f69c6ec3) {
  if(var_d48d62a7f69c6ec3 && self.var_a96031a01ed6e18c) {
    utility::function_32b24db3127bff40(part_name, "on");
  } else {
    utility::function_32b24db3127bff40(part_name, "regen");
  }

  metabone::function_169ab69956ed127(part_name, 1);
  metabone::set_metabone_state(part_name, "grown");

  if(var_dcb87574b1d90677) {
    max_health = metabone::function_7b81be2ff0d35c4f(part_name, "grown");
    metabone::function_13685edc76d22c67(part_name, max_health, "grown");
  }

  if(isstartstr(part_name, "arm") || part_name == "grab_arm") {
    function_dd157cb5b46b49e(self.var_9f7246ae16ecec5 + 1);
  } else if(isstartstr(part_name, "leg")) {
    function_2e31afd1d19ca6d8(self.var_6744fd67baf501f + 1);
  } else if(isstartstr(part_name, "head") && zombie_utils::function_bf1464d09f4e4b40()) {
    utility::function_32b24db3127bff40(part_name, "brainrot");
  }

  self.var_d2cdd2dee55139b4 = gettime();

  function_8f373160f49620ac();
}

function private function_8b1cc503631b1e0e(part_name) {
  metabone::function_169ab69956ed127(part_name, 0);
  metabone::function_13685edc76d22c67(part_name, 0, "grown");
  metabone::set_metabone_state(part_name, "destroyed");
}

function private function_9438409e1e98860c(part_name) {
  utility::function_32b24db3127bff40(part_name, "off");
  function_8b1cc503631b1e0e(part_name);
}

function function_89631485e1e3ebec(part_name) {
  utility::function_32b24db3127bff40(part_name, "destroyed");
  function_8b1cc503631b1e0e(part_name);

  function_311b31d06d9068d7(part_name, metabone::function_30d906ccb9fe2142());

  namespace_22232c840a00551b::function_1c9fba8797fcebf2(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthregendelaydestruction);
  var_20bc9f80f5b31a3c = getdvarint(@ "hash_8e93baafb7ed1a9b", 1);
  var_2c199bda91ab03f3 = var_20bc9f80f5b31a3c == 1 || self getaiblackboarddynamic("in_grab_attack") <= 0;

  if(part_name == "grab_arm") {
    function_dd157cb5b46b49e(self.var_9f7246ae16ecec5 - 1);
  } else if(isstartstr(part_name, "head1_back")) {
    var_2c199bda91ab03f3 = var_2c199bda91ab03f3 || var_20bc9f80f5b31a3c == 2;
    ai::function_b60d6069848011a2("weakpoint_destroyed_pain_timeout", 250);
    self.var_24c5169d1d7aa136 = function_34a758ff040b8dc(self.var_24c5169d1d7aa136, function_c21c5dd020c27110(), part_name);
    function_afebdbd31709abc0();

    if(self.var_54abe71e7ddcaee0 == 0) {
      self.var_522914c02132cc64 = function_4c973772a79945f7(self.var_522914c02132cc64, function_3222bb54753ccdd4(), self.var_cbe93a71d1b93656);
    } else {
      self.var_24c5169d1d7aa136 = function_4c973772a79945f7(self.var_24c5169d1d7aa136, function_c21c5dd020c27110(), self.var_54abe71e7ddcaee0);
    }

    thread function_7dfe514b7f1a650f();
  } else if(isstartstr(part_name, "head1")) {
    var_2c199bda91ab03f3 = var_2c199bda91ab03f3 || var_20bc9f80f5b31a3c == 2;
    ai::function_b60d6069848011a2("weakpoint_destroyed_pain_timeout", 250);
    self.var_522914c02132cc64 = function_34a758ff040b8dc(self.var_522914c02132cc64, function_3222bb54753ccdd4(), part_name);

    if(self.var_54abe71e7ddcaee0 == 0) {
      function_afebdbd31709abc0();
      var_b4b184e67d3253f = self.var_54abe71e7ddcaee0 > 0;
    }

    if(var_b4b184e67d3253f) {
      self.var_24c5169d1d7aa136 = function_4c973772a79945f7(self.var_24c5169d1d7aa136, function_c21c5dd020c27110(), self.var_54abe71e7ddcaee0);
    } else {
      self.var_522914c02132cc64 = function_4c973772a79945f7(self.var_522914c02132cc64, function_3222bb54753ccdd4(), self.var_cbe93a71d1b93656);
    }

    thread function_7dfe514b7f1a650f();
  } else if(isstartstr(part_name, "arm")) {
    self.var_87630a961469b28e = function_34a758ff040b8dc(self.var_87630a961469b28e, function_83f7c3535dc69e8a(), part_name);
    self.var_87630a961469b28e = function_4c973772a79945f7(self.var_87630a961469b28e, function_83f7c3535dc69e8a(), 6);
    function_dd157cb5b46b49e(self.var_9f7246ae16ecec5 - 1);
  } else if(isstartstr(part_name, "leg")) {
    self.var_a2cb952f34ef148 = function_34a758ff040b8dc(self.var_a2cb952f34ef148, function_ed8adf979a8bdeb4(), part_name);
    self.var_a2cb952f34ef148 = function_4c973772a79945f7(self.var_a2cb952f34ef148, function_ed8adf979a8bdeb4(), 2);
    function_2e31afd1d19ca6d8(self.var_6744fd67baf501f - 1);
  }

  if(var_2c199bda91ab03f3 && self asmhaspainstate(self.asmname) && !self function_1b4c437a6367712b()) {
    self asmevalpaintransition(self.asmname);
  }

  self.var_1e965f25e58fcda6++;

  function_8f373160f49620ac();
}

function private function_34a758ff040b8dc(var_c191200e987ad232, parts_array, var_a91374561d4409b9) {
  for(i = 0; i < var_c191200e987ad232.size; i++) {
    if(parts_array[var_c191200e987ad232[i]] == var_a91374561d4409b9) {
      var_c191200e987ad232[i] = var_c191200e987ad232[var_c191200e987ad232.size - 1];
      var_c191200e987ad232[var_c191200e987ad232.size - 1] = undefined;
      break;
    }
  }

  return var_c191200e987ad232;
}

function private function_4c973772a79945f7(var_c191200e987ad232, parts_array, var_241688034d02498a) {
  var_49d78beb3115d1d1 = var_c191200e987ad232.size;
  var_c191200e987ad232 = function_1af45ee94b94f3a7(var_c191200e987ad232, var_241688034d02498a, parts_array.size);

  for(i = var_49d78beb3115d1d1; i < var_c191200e987ad232.size; i++) {
    function_8b1cc503631b1e0e(parts_array[var_c191200e987ad232[i]]);
  }

  return var_c191200e987ad232;
}

function private function_1af45ee94b94f3a7(var_c3dd234e7c825f94, var_1dd75569b32d56dc, var_63dbb96256d7f1f6) {
  var_63dbb96256d7f1f6 = var_63dbb96256d7f1f6 >= 0 ? var_63dbb96256d7f1f6 : 0;
  var_1dd75569b32d56dc = var_1dd75569b32d56dc >= 0 ? var_1dd75569b32d56dc : 0;
  var_1dd75569b32d56dc = var_1dd75569b32d56dc > var_63dbb96256d7f1f6 ? var_63dbb96256d7f1f6 : var_1dd75569b32d56dc;

  if(var_1dd75569b32d56dc < var_c3dd234e7c825f94.size) {
    for(i = var_c3dd234e7c825f94.size - 1; i > var_1dd75569b32d56dc; i--) {
      var_c3dd234e7c825f94[i] = undefined;
    }
  }

  if(var_1dd75569b32d56dc > var_c3dd234e7c825f94.size) {
    var_6aaa246915050ed = [];

    for(i = 0; i < var_c3dd234e7c825f94.size; i++) {
      var_6aaa246915050ed[var_c3dd234e7c825f94[i]] = i;
    }

    indices = arraycopy(var_c3dd234e7c825f94);

    for(i = 0; i < var_63dbb96256d7f1f6; i++) {
      if(!isDefined(var_6aaa246915050ed[i])) {
        indices[indices.size] = i;
      }
    }

    for(i = var_c3dd234e7c825f94.size; i < var_1dd75569b32d56dc; i++) {
      j = randomintrange(i, var_63dbb96256d7f1f6);
      var_c3dd234e7c825f94[i] = indices[j];
      indices[j] = indices[i];
    }
  }

  return var_c3dd234e7c825f94;
}

function function_748f95a1b04f7eb() {
  if(function_3846d9e728748d1("grab_arm")) {
    return;
  }

  foreach(index in self.var_a2cb952f34ef148) {
    if(function_3846d9e728748d1(function_f574ecef9a97c900(index))) {
      return;
    }
  }

  foreach(index in self.var_87630a961469b28e) {
    if(function_3846d9e728748d1(function_98960fd16f504e5e(index))) {
      return;
    }
  }
}

function private function_3846d9e728748d1(part_name) {
  if(function_399fac204643c4f2(part_name)) {
    function_cfb2502312f62e3b(part_name, 1);
    return true;
  }

  return false;
}

function private function_d32c2d5cd677f212() {
  for(i = self.var_87630a961469b28e.size - 1; i >= 0; i--) {
    if(function_ddd3740babe80e20(function_98960fd16f504e5e(self.var_87630a961469b28e[i]))) {
      return;
    }
  }

  for(i = self.var_24c5169d1d7aa136.size - 1; i >= 0; i--) {
    if(function_ddd3740babe80e20(function_c65f9af3c4269498(self.var_24c5169d1d7aa136[i]))) {
      return;
    }
  }

  for(i = self.var_522914c02132cc64.size - 1; i >= 0; i--) {
    if(function_ddd3740babe80e20(function_9f0edc5183cdd55e(self.var_522914c02132cc64[i]))) {
      return;
    }
  }

  for(i = self.var_a2cb952f34ef148.size - 1; i >= 0; i--) {
    if(function_ddd3740babe80e20(function_f574ecef9a97c900(self.var_a2cb952f34ef148[i]))) {
      return;
    }
  }

  function_ddd3740babe80e20("grab_arm");
}

function private function_ddd3740babe80e20(part_name) {
  if(!function_399fac204643c4f2(part_name)) {
    if(isstartstr(part_name, "arm") || part_name == "grab_arm") {
      function_dd157cb5b46b49e(self.var_9f7246ae16ecec5 - 1);
    } else if(isstartstr(part_name, "leg")) {
      function_2e31afd1d19ca6d8(self.var_6744fd67baf501f - 1);
    }

    function_9438409e1e98860c(part_name);

    function_8f373160f49620ac();

    return true;
  }

  return false;
}

function private function_9cfa33260efc406a() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_cb5f6c107ccd9d0a");

    if(!function_399fac204643c4f2("grab_arm")) {
      utility::function_32b24db3127bff40("grab_arm", "arm_extended");
      utility::waittill_any("amalgam_grab_arm_retract", "amalgam_grab_end");
      curr_state = self getscriptablepartstate("grab_arm", 1);

      if(curr_state == "arm_extended") {
        utility::function_32b24db3127bff40("grab_arm", "on");
      }
    }
  }
}

function private function_7dfe514b7f1a650f() {
  self endon(#"death");
  wait 2;

  foreach(index in self.var_522914c02132cc64) {
    if(function_3846d9e728748d1(function_9f0edc5183cdd55e(index))) {
      return;
    }
  }

  foreach(index in self.var_24c5169d1d7aa136) {
    if(function_3846d9e728748d1(function_c65f9af3c4269498(index))) {
      return;
    }
  }
}

function private function_8f373160f49620ac() {
  active_metabones = metabone::function_30d906ccb9fe2142();

  foreach(index in self.var_522914c02132cc64) {
    function_311b31d06d9068d7(function_9f0edc5183cdd55e(index), active_metabones);
  }

  foreach(index in self.var_24c5169d1d7aa136) {
    function_311b31d06d9068d7(function_c65f9af3c4269498(index), active_metabones);
  }

  var_eacf8197ad364090 = 0;
  var_55cbfca50f2a9bd4 = function_311b31d06d9068d7("<dev string:x24>", active_metabones);

  if(var_55cbfca50f2a9bd4) {
    var_eacf8197ad364090++;
  }

  foreach(index in self.var_87630a961469b28e) {
    var_55cbfca50f2a9bd4 = function_311b31d06d9068d7(function_98960fd16f504e5e(index), active_metabones);

    if(var_55cbfca50f2a9bd4) {
      var_eacf8197ad364090++;
    }
  }

  assert(self.var_9f7246ae16ecec5 == var_eacf8197ad364090);
  var_5a63927a9df912b6 = 0;

  foreach(index in self.var_a2cb952f34ef148) {
    var_55cbfca50f2a9bd4 = function_311b31d06d9068d7(function_f574ecef9a97c900(index), active_metabones);

    if(var_55cbfca50f2a9bd4) {
      var_5a63927a9df912b6++;
    }
  }

  assert(self.var_6744fd67baf501f == var_5a63927a9df912b6);
}

function private function_311b31d06d9068d7(part_name, active_metabones) {
  var_55cbfca50f2a9bd4 = !function_399fac204643c4f2(part_name);
  var_c8e90f78943a2acf = arraycontains(active_metabones, part_name);
  var_2f133074bb9ae38f = var_55cbfca50f2a9bd4 == var_c8e90f78943a2acf;
  var_ea77798e128c8961 = utility::ent_flag("<dev string:x2d>");
  var_b1251641bf5c1e88 = part_name == "<dev string:x24>" && var_55cbfca50f2a9bd4 && var_ea77798e128c8961;

  if(!var_2f133074bb9ae38f && !var_b1251641bf5c1e88) {
    assertmsg("<dev string:x3d>" + part_name + "<dev string:x58>" + (var_55cbfca50f2a9bd4 ? "<dev string:x67>" : "<dev string:x6a>") + "<dev string:x6e>" + (var_c8e90f78943a2acf ? "<dev string:x67>" : "<dev string:x6a>") + "<dev string:x7b>" + (var_ea77798e128c8961 ? "<dev string:x8b>" : "<dev string:x8f>"));
  }

  metabone_state = metabone::function_81906360882441d4(part_name);

  if(var_55cbfca50f2a9bd4 && metabone_state == "<dev string:x92>" || !var_55cbfca50f2a9bd4 && metabone_state == "<dev string:x9c>") {
    curr_state = self getscriptablepartstate(part_name, 1);
    is_metabone_destroyed = metabone::is_metabone_destroyed(part_name);
    assertmsg("<dev string:xa2>" + part_name + "<dev string:xb0>" + curr_state + "<dev string:xdb>" + metabone_state + "<dev string:xee>" + (is_metabone_destroyed ? "<dev string:x105>" : "<dev string:x10a>") + "<dev string:x110>" + (var_c8e90f78943a2acf ? "<dev string:x105>" : "<dev string:x10a>"));
  }

  return var_55cbfca50f2a9bd4;
}

function private function_6ddc2621f3963dff() {
  devgui::function_9082edeb5db93280("<dev string:x124>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13d>", "<dev string:x146>", &function_81e5e40da7870e50);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14f>", "<dev string:x15b>", &function_fa21a90fb2e212d7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x167>", "<dev string:x177>", &function_6d02a3dd3d73b5b4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x188>", "<dev string:x19b>", &function_bb6da2aba8971868);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ae>", "<dev string:x1ba>", &function_ddfb49bb21689a38);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c6>", "<dev string:x1dc>", &function_15e25ce123e4dfa9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ef>", "<dev string:x20a>", &function_83691236c631714a);
  devgui::function_77df7fe7dd273e10();
}

function private function_81e5e40da7870e50() {
  var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(var_5c51666f49f49cb4)) {
    var_5c51666f49f49cb4 function_748f95a1b04f7eb();

    if(getdvarint(@ "hash_d2c68757eb25e691", 0)) {
      thread function_f2b1a623cfaaece0(var_5c51666f49f49cb4);
    }
  }
}

function private function_fa21a90fb2e212d7() {
  var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(var_5c51666f49f49cb4)) {
    var_5c51666f49f49cb4 function_d32c2d5cd677f212();

    if(getdvarint(@ "hash_d2c68757eb25e691", 0)) {
      thread function_f2b1a623cfaaece0(var_5c51666f49f49cb4);
    }
  }
}

function private function_6d02a3dd3d73b5b4() {
  var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(var_5c51666f49f49cb4)) {
    var_5c51666f49f49cb4 function_97ac5421a8fcb4c9();

    if(getdvarint(@ "hash_d2c68757eb25e691", 0)) {
      thread function_f2b1a623cfaaece0(var_5c51666f49f49cb4);
    }
  }
}

function private function_bb6da2aba8971868() {
  var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(var_5c51666f49f49cb4)) {
    var_5c51666f49f49cb4 function_c6e7bb9763c8e2b1();

    if(getdvarint(@ "hash_d2c68757eb25e691", 0)) {
      thread function_f2b1a623cfaaece0(var_5c51666f49f49cb4);
    }
  }
}

function private function_ddfb49bb21689a38() {
  devgui::function_3f8a26ec96988e80("<dev string:x222>", @ "hash_d2c68757eb25e691");

  if(getdvarint(@ "hash_d2c68757eb25e691", 0)) {
    var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

    if(isDefined(var_5c51666f49f49cb4)) {
      thread function_f2b1a623cfaaece0(var_5c51666f49f49cb4);
    }
  }
}

function private function_f2b1a623cfaaece0(var_5c51666f49f49cb4) {
  self notify("2891c68d3c2f8d14");
  self endon("2891c68d3c2f8d14");
  var_5c51666f49f49cb4 endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_d2c68757eb25e691", 0) == 0) {
      return;
    }

    count = 0;
    var_5c51666f49f49cb4 function_5386875773ab6f47("<dev string:x24>", count);
    count++;

    foreach(index in var_5c51666f49f49cb4.var_a2cb952f34ef148) {
      var_5c51666f49f49cb4 function_5386875773ab6f47(var_5c51666f49f49cb4 function_f574ecef9a97c900(index), count);
      count++;
    }

    foreach(index in var_5c51666f49f49cb4.var_87630a961469b28e) {
      var_5c51666f49f49cb4 function_5386875773ab6f47(var_5c51666f49f49cb4 function_98960fd16f504e5e(index), count);
      count++;
    }

    foreach(index in var_5c51666f49f49cb4.var_522914c02132cc64) {
      var_5c51666f49f49cb4 function_5386875773ab6f47(var_5c51666f49f49cb4 function_9f0edc5183cdd55e(index), count);
      count++;
    }

    foreach(index in var_5c51666f49f49cb4.var_24c5169d1d7aa136) {
      var_5c51666f49f49cb4 function_5386875773ab6f47(var_5c51666f49f49cb4 function_c65f9af3c4269498(index), count);
      count++;
    }

    waitframe();
  }
}

function private function_5386875773ab6f47(part_name, count) {
  curr_state = self getscriptablepartstate(part_name, 1);
  health = metabone::function_906751e54d1bf5b3(part_name, "<dev string:x9c>");
  var_e494c40a50d04e76 = function_72bf764bf7935e83(part_name, curr_state, health);

  printtoscreen2d(500, 100 + count * 20, part_name + "<dev string:x236>" + curr_state + "<dev string:x239>" + health, var_e494c40a50d04e76);
}

function private function_72bf764bf7935e83(part_name, curr_state, health) {
  if(function_399fac204643c4f2(part_name)) {
    return (1, 0, 0);
  } else {
    max_health = metabone::function_7b81be2ff0d35c4f(part_name, "<dev string:x9c>");

    if(health < max_health) {
      return (1, 1, 0);
    }
  }

  return (1, 1, 1);
}

function private function_15e25ce123e4dfa9() {
  var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(var_5c51666f49f49cb4)) {
    var_5c51666f49f49cb4 asm::function_7256f5ba459c840b("<dev string:x244>");
  }
}

function private function_83691236c631714a() {
  var_5c51666f49f49cb4 = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(var_5c51666f49f49cb4)) {
    var_5c51666f49f49cb4 asm::function_7256f5ba459c840b("<dev string:x24c>");
  }
}

# /