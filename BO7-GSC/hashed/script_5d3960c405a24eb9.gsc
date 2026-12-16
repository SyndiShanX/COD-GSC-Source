/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d3960c405a24eb9.gsc
**********************************************/

#using script_640b69521097c6a5;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;

#namespace namespace_140942239b05f315;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_weyward";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function function_420e30d2247d2ef4() {
  function_4984df10f0449e9a();
}

function function_1aee698c69c4412a() {
  self.var_eec80a0a9fa2bef8 = ["stinger", "head", "left", "right"];
  self.var_12fc5301e1f11d2a = [];
  self.var_12fc5301e1f11d2a["stinger"] = "destroyed";
  self.var_12fc5301e1f11d2a["head"] = "armored";
  self.var_12fc5301e1f11d2a["left"] = "armored";
  self.var_12fc5301e1f11d2a["right"] = "armored";
  self.var_927c74e26c77a6bc = 1;
  self.var_f7621c9f0e486f18 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_9c7b0f91f07c2ac9 ?? 3;
  self.var_fefc4616d4cd2b95 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8d4056e8b61614b ?? 0.05;
  thread function_a071100741971776();
  thread function_3452864698cb778a();
  thread function_615b9549d81eec2d();
}

function private function_3452864698cb778a() {
  self endon(#"death");
  self waittill(#"zombie_asm_init_finished");
  var_e06f9edcfd923b78 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5773644b7fca465e;
  var_542ee8522b070ac6 = [];
  metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);

  foreach(metabone in metabones_def.metabones) {
    if(isDefined(metabone.tags)) {
      foreach(tag in metabone.tags) {
        if(var_542ee8522b070ac6[metabone.name]) {
          assertmsg("<dev string:x24>" + metabone.name + "<dev string:x51>" + tag.tagname);
          continue;
        }

        var_56368d27bfaed418 = utility::spawn_model(var_e06f9edcfd923b78, self gettagorigin(tag.tagname), self.angles);
        var_56368d27bfaed418.tagname = tag.tagname;
        var_56368d27bfaed418.owner = self;
        var_56368d27bfaed418 linkTo(self, tag.tagname);
        var_56368d27bfaed418 enableaimassist();
        var_56368d27bfaed418 callback::add(#"on_ping", &function_e4676d351689b93e);
        var_542ee8522b070ac6[metabone.name] = var_56368d27bfaed418;
      }
    }
  }

  self.var_31cc348bfe5f5c31 = var_542ee8522b070ac6;
  thread function_dbbd0bddc5e79e74(var_542ee8522b070ac6);

  foreach(var_bb7b391c8078cee1, var_f64f7345ad1a5fd4 in self.var_12fc5301e1f11d2a) {
    var_56368d27bfaed418 = self.var_31cc348bfe5f5c31[var_bb7b391c8078cee1];

    if(isDefined(var_56368d27bfaed418)) {
      part_name = var_56368d27bfaed418 getscriptablehaspart(var_bb7b391c8078cee1) ? var_bb7b391c8078cee1 : "icon";
      var_56368d27bfaed418 utility::function_7c10ea82c1e305b8(part_name, var_f64f7345ad1a5fd4);
    }
  }
}

function private function_e4676d351689b93e(params) {
  thread calloutmarkerping::function_3c501da3379eca0a(params.player, params.pingindex, undefined, ["metabone_destroyed"]);
}

function private function_dbbd0bddc5e79e74(var_31cc348bfe5f5c31) {
  self waittill(#"death");

  foreach(ent in var_31cc348bfe5f5c31) {
    if(isDefined(ent)) {
      ent delete();
    }
  }
}

function private function_a071100741971776() {
  self endon(#"death");
  waitframe();
  utility::function_7c10ea82c1e305b8("head", "armored");
  utility::function_7c10ea82c1e305b8("left", "armored");
  utility::function_7c10ea82c1e305b8("right", "armored");
}

function function_82487bddb09162ca() {
  foreach(metabone_name in self.var_eec80a0a9fa2bef8) {
    if(self.var_12fc5301e1f11d2a[metabone_name] == "armored") {
      self.var_12fc5301e1f11d2a[metabone_name] = "destroyed";
      metabone::set_metabone_state(metabone_name, "destroyed");
      metabone::function_169ab69956ed127(metabone_name, 0);
      utility::function_7c10ea82c1e305b8(metabone_name, "destroyed");

      if(isDefined(self.var_31cc348bfe5f5c31[metabone_name])) {
        self.var_31cc348bfe5f5c31[metabone_name] delete();
      }
    }
  }
}

function function_c1f79bb828132f65(metabone_name) {
  return self.var_12fc5301e1f11d2a[metabone_name] == "armored";
}

function function_146f91fa6764a233(metabone_name) {
  return self.var_12fc5301e1f11d2a[metabone_name] == "exposed";
}

function function_ceb65b1ff1bcb3ea(metabone_name) {
  return self.var_12fc5301e1f11d2a[metabone_name] == "destroyed";
}

function function_c8784590f0ea9a92(metabone_name) {
  return self.var_12fc5301e1f11d2a[metabone_name];
}

function function_995b6dfb3ab95f0c() {
  if(self.var_1516298348ea0b2b) {
    return;
  }

  thread function_854ad0a6027aeb6c();
}

function private function_854ad0a6027aeb6c() {
  self notify(#"hash_f6b1f73aa49022aa");
  self endon(#"hash_f6b1f73aa49022aa");
  self endon(#"death");
  var_63d23eff68488542 = getdvarfloat(@ "hash_aaf29af6014053ac", self.var_f7621c9f0e486f18);
  var_82549296868b9c93 = self.var_31cc348bfe5f5c31["stinger"];
  self.var_12fc5301e1f11d2a["stinger"] = "exposed";
  metabone::function_169ab69956ed127("stinger", 1);
  utility::function_7c10ea82c1e305b8("stinger", "exposed");

  if(isDefined(var_82549296868b9c93)) {
    var_82549296868b9c93 utility::function_7c10ea82c1e305b8("icon", "exposed");
    var_82549296868b9c93 enableaimassist();
  }

  wait var_63d23eff68488542;
  self.var_12fc5301e1f11d2a["stinger"] = "destroyed";
  metabone::function_169ab69956ed127("stinger", 0);
  utility::function_7c10ea82c1e305b8("stinger", "destroyed");

  if(isDefined(var_82549296868b9c93)) {
    var_82549296868b9c93 notify(#"metabone_destroyed");
    var_82549296868b9c93 utility::function_7c10ea82c1e305b8("icon", "destroyed");
    var_82549296868b9c93 disableaimassist();
  }
}

function function_65447987c103f1c0(var_e6691189e2b9db57, metabone_name) {
  if(var_e6691189e2b9db57.var_12fc5301e1f11d2a[metabone_name] != "armored") {
    return;
  }

  var_e6691189e2b9db57.var_12fc5301e1f11d2a[metabone_name] = "exposed";
  var_e6691189e2b9db57 metabone::set_metabone_state(metabone_name, "exposed");
  var_e6691189e2b9db57 metabone::function_169ab69956ed127(metabone_name, 1);
  var_e6691189e2b9db57 utility::function_7c10ea82c1e305b8(metabone_name, "exposed");
}

function function_338980c88cc9e425(var_e6691189e2b9db57) {
  return var_e6691189e2b9db57.var_eec80a0a9fa2bef8;
}

function function_1462dcd4772c561c(var_e6691189e2b9db57) {
  armored = [];

  foreach(bone in var_e6691189e2b9db57.var_eec80a0a9fa2bef8) {
    if(var_e6691189e2b9db57.var_12fc5301e1f11d2a[bone] == "armored") {
      armored[armored.size] = bone;
    }
  }

  return armored;
}

function function_a27316b596d556d2(var_e6691189e2b9db57) {
  Exposed = [];

  foreach(bone in var_e6691189e2b9db57.var_eec80a0a9fa2bef8) {
    if(var_e6691189e2b9db57.var_12fc5301e1f11d2a[bone] == "exposed") {
      Exposed[Exposed.size] = bone;
    }
  }

  return Exposed;
}

function function_17688d64b77cd307(var_e6691189e2b9db57) {
  alive = [];

  foreach(bone in var_e6691189e2b9db57.var_eec80a0a9fa2bef8) {
    if(var_e6691189e2b9db57.var_12fc5301e1f11d2a[bone] != "destroyed") {
      alive[alive.size] = bone;
    }
  }

  return alive;
}

function function_d59c74543d02814f(enabled) {
  foreach(bone in self.var_eec80a0a9fa2bef8) {
    if(self.var_12fc5301e1f11d2a[bone] != "destroyed") {
      if(enabled) {
        utility::function_7c10ea82c1e305b8(bone, self.var_12fc5301e1f11d2a[bone]);
        continue;
      }

      utility::function_7c10ea82c1e305b8(bone, "off");
    }
  }
}

function private function_615b9549d81eec2d() {
  self endon(#"death");
  var_feeafb4788d8cc78 = 0;

  while(true) {
    var_f088898497492f16 = self.var_1516298348ea0b2b;

    if(var_f088898497492f16 != var_feeafb4788d8cc78) {
      var_feeafb4788d8cc78 = var_f088898497492f16;

      if(var_f088898497492f16) {
        function_95bdfacb85d7166c(0);
      } else {
        function_7c0cef29f8e7d178();
      }
    }

    waitframe();
  }
}

function private function_95bdfacb85d7166c(active) {
  foreach(bone in self.var_eec80a0a9fa2bef8) {
    metabone::function_169ab69956ed127(bone, active);
  }
}

function private function_7c0cef29f8e7d178() {
  foreach(bone in self.var_eec80a0a9fa2bef8) {
    state = self.var_12fc5301e1f11d2a[bone];
    var_6ce00bee3e5f9c02 = state == "exposed" || state == "armored";
    metabone::function_169ab69956ed127(bone, var_6ce00bee3e5f9c02);
  }
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;
  var_e1f1cc87f4eab26f = arraycontains(self.var_eec80a0a9fa2bef8, metabone_name);

  if(!var_e1f1cc87f4eab26f) {
    return;
  }

  current_state = self.var_12fc5301e1f11d2a[metabone_name];

  if(current_state == "armored") {
    var_79f7d8e8159eba95 = "destroyed";
    self.var_12fc5301e1f11d2a[metabone_name] = var_79f7d8e8159eba95;
    metabone::set_metabone_state(metabone_name, var_79f7d8e8159eba95);
    namespace_fc8170c245b5da82::function_69ff524cca32dbff(self, params.vpoint);
    thread function_d9d884ad7268f0ba(params);
    utility::function_7c10ea82c1e305b8(metabone_name, var_79f7d8e8159eba95);

    if(isDefined(self.var_31cc348bfe5f5c31[metabone_name])) {
      self.var_31cc348bfe5f5c31[metabone_name] delete();
    }

    self notify(#"hash_180efc83665701fe", metabone_name);
    return;
  }

  if(current_state == "exposed") {
    self.var_12fc5301e1f11d2a[metabone_name] = "destroyed";
    utility::function_7c10ea82c1e305b8(metabone_name, "destroyed");
    namespace_fc8170c245b5da82::function_69ff524cca32dbff(self, params.vpoint);
    self notify(#"metabone_destroyed", metabone_name);

    if(isDefined(self.var_31cc348bfe5f5c31[metabone_name])) {
      self.var_31cc348bfe5f5c31[metabone_name] delete();
    }

    if(function_20aeac1edd046d10()) {
      println("<dev string:x54>" + metabone_name + "<dev string:x6a>");
    }
  }
}

function private function_d9d884ad7268f0ba(params) {
  self endon(#"death");
  waitframe();
  var_fb7e591a89282ea7 = int(self.maxhealth * self.var_fefc4616d4cd2b95);

  if(var_fb7e591a89282ea7 <= 0) {
    return;
  }

  var_28755b2381cf7597 = int(self.var_aebba24aed9f1efd[self.var_96eb4eec60875abc] * self.maxhealth);

  if(var_28755b2381cf7597 != 0 && self.health > var_28755b2381cf7597 && self.health - var_fb7e591a89282ea7 < var_28755b2381cf7597) {
    var_fb7e591a89282ea7 = self.health - var_28755b2381cf7597 + 1;
  }

  self.var_7037157e68c4992b = var_fb7e591a89282ea7;
  self dodamage(var_fb7e591a89282ea7, self.origin, params.eattacker ?? self, params.einflictor ?? self, "MOD_UNKNOWN", "<explicitweaponnone>", "none", undefined, 536936448);
}

function private function_20aeac1edd046d10() {
  return getdvarint(@ "hash_2a528638a38df040", 0) > 0;
}

function private function_4984df10f0449e9a() {
  devgui::function_9082edeb5db93280("<dev string:x75>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x98>", "<dev string:xa8>", &function_3a4b57ae26f996a5, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc0>", "<dev string:xdb>", &function_e591c5d4787d69f3);
  devgui::function_77df7fe7dd273e10();
}

function private function_3a4b57ae26f996a5(params) {
  devgui::function_3f8a26ec96988e80("<dev string:xf6>", @ "hash_2a528638a38df040");
}

function private function_e591c5d4787d69f3(params) {
  var_e6691189e2b9db57 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x10e>");

  if(!isDefined(var_e6691189e2b9db57)) {
    return;
  }

  var_e6691189e2b9db57 function_995b6dfb3ab95f0c();
}

# /