/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54ccd3cce98d2385.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\equipment;
#using scripts\mp\supers;
#using scripts\mp\utility\points;

#namespace aether_blade;

function private autoexec main() {
  level callback::add(#"register_super", &register);
}

function private register(params) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_aether_blade");
  assert(bundle, "<dev string:x24>" + "<dev string:x3a>" + "<dev string:x4d>");
  supers_mp::function_48aaa60b2ce7b8a1("super_aether_blade", &set, &unset);
}

function private set() {
  assert(!callback::exists(#"hash_b5501fde792e8950", &function_9b760e313672fb32));
  callback::add(#"hash_b5501fde792e8950", &function_9b760e313672fb32);
  self.var_721fbec2380df83b = function_de62e7138314247c();
}

function private unset() {
  self.var_721fbec2380df83b = undefined;
  callback::remove(#"hash_b5501fde792e8950", &function_9b760e313672fb32);
}

function private function_d9d38c58cccb89c5() {
  var_7d093ebf1bfe6a3e = function_1ebccdda7fd1058f();
  thread function_c2a3af33f5e2f86d(var_7d093ebf1bfe6a3e);
  callback::remove(#"hash_f3f0984b507a9abf", &function_3f3594d8f159bf5c);
}

function private function_de62e7138314247c() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_aether_blade");
  self.var_721fbec2380df83b = {
    #var_7869b8f19eae1bd8: bundle.var_57e49bbebaeb654e, #var_2a276bbca0f7329a: bundle.var_bb167bc0d329d871 ?? 0, #var_d532e397ecea6843: bundle.pointsneeded, #var_52e0f7882f700cce: bundle.var_606d18368c1a1476, #var_513a22e3367743cf: [], #var_931c06311b7c1257: utility::function_b720276ae54a4d70(bundle.var_657096c9e7ac7f54, "Restore Points Amount not defined for Aether Blade Ability") ?? 0, #var_906537541843b659: utility::function_b720276ae54a4d70(bundle.var_d00ebb55379c5bf9, "Hits To Restore Points not defined for Aether Blade Ability"), #var_eceb3bc6e72d8ee: utility::function_b720276ae54a4d70(bundle.var_c332c74765167f78, "Combo Score Event Delay not defined for Aether Blade Ability"), #var_b32bf8295bb25f6c: utility::function_b720276ae54a4d70(bundle.var_1f861a192a071ec6, "Combo Score Event Name not defined for Aether Blade Ability"), #var_a3ecd2e8e9747aa9: utility::function_b720276ae54a4d70(bundle.var_9c1e814cc32b048a, "Hits To Combo not defined for Aether Blade Ability"), #var_d48610a038230eb4: 0
  };
  return self.var_721fbec2380df83b;
}

function private function_1ebccdda7fd1058f() {
  var_237c75ec8ea64069 = {
    #delay: self.var_721fbec2380df83b.var_eceb3bc6e72d8ee, #name: self.var_721fbec2380df83b.var_b32bf8295bb25f6c, #var_d48610a038230eb4: self.var_721fbec2380df83b.var_d48610a038230eb4
  };
  return var_237c75ec8ea64069;
}

function private function_466742dcc8b37406(var_425eb565f5fdf9c4) {
  assert(var_425eb565f5fdf9c4, "<dev string:x8d>");

  if(!isDefined(self.var_721fbec2380df83b.var_513a22e3367743cf)) {
    self.var_721fbec2380df83b.var_513a22e3367743cf = [];
  }

  self.var_721fbec2380df83b.var_513a22e3367743cf[self.var_721fbec2380df83b.var_513a22e3367743cf.size] = var_425eb565f5fdf9c4;
}

function private function_9e35702d496499aa(var_425eb565f5fdf9c4) {
  foreach(var_7e05c050825c51a5 in self.var_721fbec2380df83b.var_513a22e3367743cf) {
    if(var_7e05c050825c51a5 == var_425eb565f5fdf9c4) {
      return var_7e05c050825c51a5;
    }
  }

  assertmsg("<dev string:xa9>");
}

function private function_d7c64bb345d1904d() {
  return self.var_721fbec2380df83b.var_513a22e3367743cf.size ?? 0;
}

function private function_cbb4a9bd8c209979() {
  return function_d7c64bb345d1904d() > 0;
}

function private function_e4b06fe73fc6f8e1(config) {
  assert(config && self.var_721fbec2380df83b);

  if(self.var_721fbec2380df83b.var_7869b8f19eae1bd8) {
    config.var_6786de64b82133b6 = &function_a6060b03d607bc56;
  }
}

function private function_9b760e313672fb32(params) {
  if(!params.issuper) {
    return;
  }

  if(!function_cbb4a9bd8c209979()) {
    callback::add(#"hash_f3f0984b507a9abf", &function_3f3594d8f159bf5c);
  }

  function_466742dcc8b37406(params.var_425eb565f5fdf9c4);
  function_e4b06fe73fc6f8e1(params.config);
  self notify(#"hash_6b58b33fc24a9933");
}

function private function_3f3594d8f159bf5c(params) {
  if(!params.issuper) {
    return;
  }

  var_44b4384c1f405a91 = function_9e35702d496499aa(params.var_425eb565f5fdf9c4);
  function_af41027c208a6098(var_44b4384c1f405a91);
  function_83547c9eea0c5e14(params, var_44b4384c1f405a91);
  function_522f95852b0af53(var_44b4384c1f405a91);
}

function private function_83547c9eea0c5e14(params, var_44b4384c1f405a91 = undefined) {
  var_44b4384c1f405a91 = var_44b4384c1f405a91 ?? function_9e35702d496499aa(params.var_425eb565f5fdf9c4);
  function_8e3313062fd34530(var_44b4384c1f405a91);
  self.var_721fbec2380df83b.var_513a22e3367743cf = arrayremove(self.var_721fbec2380df83b.var_513a22e3367743cf, var_44b4384c1f405a91);

  if(!function_cbb4a9bd8c209979()) {
    function_d9d38c58cccb89c5();
  }
}

function private function_8e3313062fd34530(var_44b4384c1f405a91) {
  var_a3ecd2e8e9747aa9 = self.var_721fbec2380df83b.var_a3ecd2e8e9747aa9;

  if(var_44b4384c1f405a91.hit_count >= var_a3ecd2e8e9747aa9) {
    self.var_721fbec2380df83b.var_d48610a038230eb4++;
  }
}

function private function_af41027c208a6098(var_44b4384c1f405a91) {
  var_906537541843b659 = self.var_721fbec2380df83b.var_906537541843b659;

  if(var_44b4384c1f405a91.hit_count >= var_906537541843b659) {
    var_1edd6e746347b91a = self.var_721fbec2380df83b.var_931c06311b7c1257;
    var_1a4fb98d936f6e17 = supers_mp::getcurrentsuperbasepoints(#"tactical");
    supers_mp::setsuperbasepoints(var_1a4fb98d936f6e17 + var_1edd6e746347b91a, 0, #"tactical");
  }
}

function private function_522f95852b0af53(var_44b4384c1f405a91) {
  if(!self.var_721fbec2380df83b.var_52e0f7882f700cce || var_44b4384c1f405a91.hit_count != 0) {
    return;
  }

  var_9dc2382f5c5742e = supers_mp::getcurrentsuper(#"tactical");
  var_1a4fb98d936f6e17 = var_9dc2382f5c5742e.basepoints;
  var_d532e397ecea6843 = self.var_721fbec2380df83b.var_d532e397ecea6843;
  var_2652485db78d9407 = var_d532e397ecea6843 * self.var_721fbec2380df83b.var_2a276bbca0f7329a;
  var_2aa9f11aef068dda = var_1a4fb98d936f6e17 + var_2652485db78d9407;
  ref = equipment_mp::getcurrentequipment("secondary");
  max_ammo = equipment_mp::getequipmentmaxammo(ref);

  for(var_5628c0480959cfd5 = equipment_mp::getequipmentammo(ref); var_5628c0480959cfd5 != max_ammo && var_2aa9f11aef068dda > 0; var_5628c0480959cfd5 = equipment_mp::getequipmentammo(ref)) {
    points = clamp(var_2aa9f11aef068dda, 0, var_d532e397ecea6843);
    supers_mp::setsuperbasepoints(points, 0, #"tactical");
    var_2aa9f11aef068dda -= points;
  }
}

function private function_c2a3af33f5e2f86d(var_237c75ec8ea64069) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_6b58b33fc24a9933");

  if(!var_237c75ec8ea64069.name) {
    return;
  }

  if(var_237c75ec8ea64069.delay) {
    wait var_237c75ec8ea64069.delay;
  }

  for(i = 0; i < var_237c75ec8ea64069.var_d48610a038230eb4; i++) {
    points::doscoreevent(var_237c75ec8ea64069.name);
  }

  self.var_721fbec2380df83b.var_d48610a038230eb4 = 0;
}

function private function_a6060b03d607bc56(var_c5dd5652d7a53758) {
  assert(self.var_721fbec2380df83b);
  var_12e2707d89474d8a = supers_mp::function_d46fc482bb0d0edd("super_aether_blade");
  var_53b44cbc4f37a9 = supers_mp::getcurrentsuperpoints(var_12e2707d89474d8a) + self.var_721fbec2380df83b.var_931c06311b7c1257;
  return var_c5dd5652d7a53758 == 0 || var_53b44cbc4f37a9 >= supers_mp::getsuperpointsneeded(undefined, var_12e2707d89474d8a);
}