/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_142c4b49b738e3d8.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\zombie_amalgam\zombie_amalgam_parts.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\zombie_amalgam\zombie_amalgam;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_22232c840a00551b;

function function_840215f8bcd481f6() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_80fa84c1d72876b6);

  function_1dbe28112fa43b5e();
}

function function_b6cd61cbc2cd5470() {
  self.var_9767f3df71ac6508 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthregenpercent * 0.01;
}

function private function_2afd9050bbe6ea7a() {
  if(self.var_60e8636c644ce30a > gettime()) {
    return;
  }

  zombie_stun::stun_ai(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_bf64ba83352ccf24);
  self.var_60e8636c644ce30a = gettime() + self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_97471bbdb4029a79 * 1000;
}

function private function_c05ed475e35a63d1(part_name, var_564950be1e24e158) {
  health = metabone::function_906751e54d1bf5b3(part_name, "grown");
  max_health = metabone::function_7b81be2ff0d35c4f(part_name, "grown");
  var_abd0e9e671ff084a = max_health - health;
  var_abd0e9e671ff084a = var_abd0e9e671ff084a > var_564950be1e24e158 ? var_564950be1e24e158 : var_abd0e9e671ff084a;

  if(var_abd0e9e671ff084a > 0) {
    metabone::function_dbe4a2c3b0797294(part_name, var_abd0e9e671ff084a, "grown");

    if(health + var_abd0e9e671ff084a >= max_health * 0.5 && self.var_d2cdd2dee55139b4 != gettime()) {
      curr_state = self getscriptablepartstate(part_name);

      if(curr_state == "off" || curr_state == "destroyed") {
        namespace_ef593377fdc8b4e0::function_cfb2502312f62e3b(part_name);
        self.var_19c07e250767547 = 1;
      }
    }
  }

  return var_564950be1e24e158 - var_abd0e9e671ff084a;
}

function private function_b75a34c6bdcdc561(var_564950be1e24e158) {
  var_564950be1e24e158 = function_c05ed475e35a63d1("grab_arm", var_564950be1e24e158);

  if(var_564950be1e24e158 > 0) {
    foreach(index in self.var_a2cb952f34ef148) {
      var_564950be1e24e158 = function_c05ed475e35a63d1(namespace_ef593377fdc8b4e0::function_f574ecef9a97c900(index), var_564950be1e24e158);

      if(var_564950be1e24e158 <= 0) {
        break;
      }
    }
  }

  if(var_564950be1e24e158 > 0) {
    foreach(index in self.var_87630a961469b28e) {
      var_564950be1e24e158 = function_c05ed475e35a63d1(namespace_ef593377fdc8b4e0::function_98960fd16f504e5e(index), var_564950be1e24e158);

      if(var_564950be1e24e158 <= 0) {
        break;
      }
    }
  }
}

function private function_80fa84c1d72876b6(params) {
  function_1c9fba8797fcebf2(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthregendelaydamage);
}

function function_139e22b466a29d89() {
  self.var_510d5113ce72318e = 1;
}

function function_3b5d2318de689d26() {
  self.var_510d5113ce72318e = 0;
}

function function_f62083cb138aaa55() {
  self.var_252b0c4cd5c7c66d = 0;
}

function function_1c9fba8797fcebf2(delay_s) {
  if(delay_s > 0) {
    curr_time = gettime();
    var_80d608c27f9b21d0 = 0;

    if(self.var_af767c2d38a1b7ad > curr_time) {
      var_80d608c27f9b21d0 = (self.var_af767c2d38a1b7ad - curr_time) / 1000;
    }

    if(delay_s > var_80d608c27f9b21d0) {
      self.var_af767c2d38a1b7ad = curr_time + delay_s * 1000;
    }
  }
}

function function_6c44b6a1eefa52ea(curr_time = gettime()) {
  return curr_time < self.var_252b0c4cd5c7c66d && self.var_9767f3df71ac6508 > 0 && (!isDefined(self.var_3230a3474933ee8) || self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9fda561432b51680 < 0 || self.var_3230a3474933ee8 < self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9fda561432b51680);
}

function function_a254372ad2b4129f(var_4439cab483dc1549) {
  var_252b0c4cd5c7c66d = gettime();

  if(var_4439cab483dc1549) {
    var_252b0c4cd5c7c66d += self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_eba72c96c055305a * 1000;
  } else {
    var_252b0c4cd5c7c66d += self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_66f8d7fa83aca561 * 1000;
  }

  var_48322128559d0045 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthregendelayabsorption;
  var_252b0c4cd5c7c66d += var_48322128559d0045 * 1000;

  if(!isDefined(self.var_252b0c4cd5c7c66d) || self.var_252b0c4cd5c7c66d < var_252b0c4cd5c7c66d) {
    self.var_252b0c4cd5c7c66d = var_252b0c4cd5c7c66d;
  }

  thread function_1b890692cb82d22(var_48322128559d0045);

  if(self.var_d6894f01a36b4ff3.knockdowndata_list.size > 0 && !self.var_d6894f01a36b4ff3.var_cf239a32f7448dd1) {
    thread zombie_knockdown::function_a0c03faf3694150c(&function_41bc93ab79676430);
  }
}

function private function_41bc93ab79676430() {
  curr_time = gettime();
  return self.var_252b0c4cd5c7c66d > curr_time || self.var_fa5af4b8fd716cf5 > curr_time;
}

function private function_1b890692cb82d22(var_48322128559d0045) {
  self notify(#"hash_6035f0d7837a63d1");
  self endon(#"hash_6035f0d7837a63d1");
  self endon(#"death");
  utility::function_32b24db3127bff40("regen", "regen_on_absorbed");

  if(getdvarint(@ "hash_2bcd167469d32a8e", 0)) {
    print3d(self.origin + (0, 0, 40), "<dev string:x24>", (1, 1, 1), 1, 0.5, 30, 1);
  }

  thread function_67a9fffac0afa076();

  if(var_48322128559d0045 > 0) {
    wait var_48322128559d0045;

    thread function_b3bfcbe44ef713b3(var_48322128559d0045);
  }

  namespace_ef593377fdc8b4e0::function_748f95a1b04f7eb();

  while(function_6c44b6a1eefa52ea()) {
    if(!self.var_510d5113ce72318e && (!isDefined(self.var_af767c2d38a1b7ad) || self.var_af767c2d38a1b7ad < gettime())) {
      var_abd0e9e671ff084a = self.maxhealth - self.health;

      if(var_abd0e9e671ff084a > 0) {
        var_10ee02e8426c31ac = self.maxhealth * self.var_9767f3df71ac6508;
        var_564950be1e24e158 = int(min(var_10ee02e8426c31ac, var_abd0e9e671ff084a));

        if(var_564950be1e24e158 > 0) {
          self.health += var_564950be1e24e158;
          function_b75a34c6bdcdc561(var_564950be1e24e158);
          self.var_9767f3df71ac6508 -= self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_1a4ee6b73f5bfc96 * 0.01;
          utility::function_32b24db3127bff40("regen", "regen_pulse");
        }

        if(getdvarint(@ "hash_2bcd167469d32a8e", 0)) {
          print3d(self.origin + (0, 0, 30), "<dev string:x39>" + var_564950be1e24e158 + "<dev string:x45>" + self.var_9767f3df71ac6508 * 100 + "<dev string:x52>" + self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthregeninterval, (1, 1, 1), 1, 0.5, 30, 1);
        }
      }
    }

    wait self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.healthregeninterval;
  }
}

function private function_1dbe28112fa43b5e() {
  devgui::function_9082edeb5db93280("<dev string:x5d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x76>", "<dev string:x89>", &function_12072b1a5dcdba6f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x9c>", "<dev string:xaf>", &function_3ae4d926377f3d8a);
  devgui::function_77df7fe7dd273e10();
}

function private function_12072b1a5dcdba6f() {
  devgui::function_3f8a26ec96988e80("<dev string:xc2>", @ "hash_2bcd167469d32a8e");
}

function private function_3ae4d926377f3d8a() {
  Amalgam = zombie_amalgam::function_2eeb2cd015e8ab9b();

  if(isDefined(Amalgam)) {
    Amalgam function_a254372ad2b4129f();
  }
}

function private function_67a9fffac0afa076() {
  self notify(#"hash_67455c1edf981388");
  self endon(#"hash_67455c1edf981388");
  self endon(#"death");

  while(function_6c44b6a1eefa52ea()) {
    if(getdvarint(@ "hash_2bcd167469d32a8e", 0)) {
      debug_str = "<dev string:xd6>" + self.health + "<dev string:xdf>" + self.maxhealth + "<dev string:x45>" + self.var_9767f3df71ac6508 * 100;

      if(self.var_510d5113ce72318e) {
        debug_str = "<dev string:xe1>" + debug_str;
      }

      print3d(self.origin, debug_str, (1, 1, 1), 1, 0.5, 1, 1);
    }

    waitframe();
  }
}

function private function_b3bfcbe44ef713b3(delay_s) {
  self notify(#"hash_168b2fb452e477a8");
  self endon(#"hash_168b2fb452e477a8");
  self endon(#"death");
  end_time = gettime() + delay_s * 1000;

  while(true) {
    if(gettime() > end_time) {
      break;
    }

    if(getdvarint(@ "hash_2bcd167469d32a8e", 0)) {
      print3d(self.origin + (0, 0, 50), "<dev string:xeb>" + end_time - gettime(), (1, 1, 1), 1, 0.5, 1, 1);
    }

    waitframe();
  }
}

# /