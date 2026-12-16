/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b4d6e13aa956aac.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_1dab28ecd5f88443;

function function_55532305c3a5adc4() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ce4de4d3f52db05f", &function_b686f0d241124e7d);
}

function hibernation_start() {
  self.var_fa202e3c1b788e39 = 1;
  val::set("triton_hibernation", "ignoreall", 1);
  val::set("triton_hibernation", "collide_with_ai_allies", 0);
  val::set("triton_hibernation", "script_pushable_by_ai", 0);
  val::set("triton_hibernation", "script_pushable", 0);
  val::set("triton_hibernation", "ignore_ai_collision", 0);
  asm::function_7256f5ba459c840b("hibernation_in");
  thread function_51fc4725441d847a();
}

function function_fe583a3009a67df7() {
  asm::asm_fireevent(self.asmname, "end_triton_hibernation");
  thread function_ef3523217261826d();
}

function function_2745916b4fe4d67d() {
  self function_786bb6aa1b76c7ee("in_hibernation_phase", 1);
}

function function_a158e8b272958836() {
  self function_786bb6aa1b76c7ee("in_hibernation_phase", 0);
}

function private function_51fc4725441d847a() {
  self endon(#"death");
  var_7486bdf07908344a = getdvarfloat(@ "hash_6905a5c5c42dcdf", 4);

  if(var_7486bdf07908344a > 0) {
    utility::waittill_any_timeout(var_7486bdf07908344a, "triton_hibernation_impact");
  } else {
    self waittill(#"triton_hibernation_impact");
  }

  utility::function_32b24db3127bff40("hibernation_blast", "on");
  var_6f70eb4b838ef81c = 55;
  utility::function_7c10ea82c1e305b8("hibernation", "hard_lava");
  function_af467bccca92a304();
  function_6668bf61dee47924();
}

function private function_af467bccca92a304() {
  utility::function_32b24db3127bff40("base", "hibernation");

  if(metabone::function_81906360882441d4("armored_chest") == "destroyed" || metabone::function_81906360882441d4("armored_chest") == "weakspot") {
    utility::function_32b24db3127bff40("armored_chest", "hibernation_destroyed_in");
  }

  if(metabone::function_81906360882441d4("armored_shoulder_left") == "destroyed") {
    utility::function_32b24db3127bff40("armored_shoulder_left", "hibernation_destroyed_in");
  }

  if(metabone::function_81906360882441d4("armored_shoulder_right") == "destroyed") {
    utility::function_32b24db3127bff40("armored_shoulder_right", "hibernation_destroyed_in");
  }

  if(metabone::function_81906360882441d4("armored_gauntlet_left") == "destroyed") {
    utility::function_32b24db3127bff40("armored_gauntlet_left", "hibernation_destroyed_in");
  }

  if(metabone::function_81906360882441d4("armored_gauntlet_right") == "destroyed") {
    utility::function_32b24db3127bff40("armored_gauntlet_right", "hibernation_destroyed_in");
  }

  if(metabone::function_81906360882441d4("armored_leg_left") == "destroyed") {
    utility::function_32b24db3127bff40("armored_leg_left", "hibernation_destroyed_in");
  }

  if(metabone::function_81906360882441d4("armored_leg_right") == "destroyed") {
    utility::function_32b24db3127bff40("armored_leg_right", "hibernation_destroyed_in");
  }
}

function private function_6668bf61dee47924() {
  self.var_96aeab02b8f57848 = [];
  var_f5b36fc50a58a5bf = getarraykeys(self.var_d609e53af6fe370f);

  foreach(var_1b23e8e2cb45ba36 in var_f5b36fc50a58a5bf) {
    var_96aeab02b8f57848 = spawnStruct();
    var_96aeab02b8f57848.tagname = self.var_d609e53af6fe370f[var_1b23e8e2cb45ba36].tagname;
    var_96aeab02b8f57848.metabonename = var_1b23e8e2cb45ba36;
    var_dc5aaea635094b9c = self.var_d609e53af6fe370f[var_1b23e8e2cb45ba36] getscriptablepartstate("armor");

    switch (var_dc5aaea635094b9c) {
      case #"hash_a13dca2f9f010825":
        var_96aeab02b8f57848.var_90942f5fd23756ad = "armored";
        break;
      case #"hash_f2b431c975ba652c":
        var_96aeab02b8f57848.var_90942f5fd23756ad = "destroyed";
        break;
    }

    self.var_96aeab02b8f57848[self.var_96aeab02b8f57848.size] = var_96aeab02b8f57848;
    self.var_d609e53af6fe370f[var_1b23e8e2cb45ba36] delete();
  }

  self.var_d609e53af6fe370f = undefined;
}

function private function_ef3523217261826d() {
  self endon(#"death");
  self waittill(#"hash_38b8ee2c5591bcd5");
  utility::function_32b24db3127bff40("hibernation_blast", "off");
  self.var_fa202e3c1b788e39 = 0;
  val::reset_all("triton_hibernation");
  utility::function_7c10ea82c1e305b8("hibernation", "off");
  function_e55a54d932890b98();
  function_fe0848d5171d596d();
}

function private function_e55a54d932890b98() {
  var_35e27aaa3934f43c = [];

  var_865421e311a1b382 = getdvarint(@ "hash_76ca568d9a385772", 0);

  if(isDefined(self.var_96aeab02b8f57848)) {
    foreach(var_23bd31c3a335ef2b in self.var_96aeab02b8f57848) {
      tagorigin = self gettagorigin(var_23bd31c3a335ef2b.tagname);
      var_a118202a384529bb = utility::spawn_model("c_t10_triton_armor_piece_ping", tagorigin, self.angles);
      var_a118202a384529bb linkTo(self, var_23bd31c3a335ef2b.tagname, (0, 0, 0), (0, 0, 0));
      var_a118202a384529bb.tagname = var_23bd31c3a335ef2b.tagname;
      var_a118202a384529bb enableaimassist();

      if(var_23bd31c3a335ef2b.var_90942f5fd23756ad == "armored") {
        var_a118202a384529bb setscriptablepartstate("armor", "armored");
      } else if(var_23bd31c3a335ef2b.var_90942f5fd23756ad == "destroyed") {
        var_a118202a384529bb setscriptablepartstate("armor", "destroyed");
      }

      var_35e27aaa3934f43c[var_23bd31c3a335ef2b.metabonename] = var_a118202a384529bb;

      if(var_865421e311a1b382) {
        thread function_543e4811689c99e6(var_a118202a384529bb);
      }
    }

    self.var_d609e53af6fe370f = var_35e27aaa3934f43c;
    self.var_96aeab02b8f57848 = undefined;
  }
}

function private function_fe0848d5171d596d() {
  utility::function_32b24db3127bff40("base", "base_on");
  utility::function_32b24db3127bff40("hibernation_blast", "off");

  if(metabone::function_81906360882441d4("armored_chest") == "destroyed") {
    utility::function_32b24db3127bff40("armored_chest", "hibernation_destroyed_out");
  } else if(metabone::function_81906360882441d4("armored_chest") == "weakspot") {
    utility::function_32b24db3127bff40("armored_chest", "weakspot");
  }

  if(metabone::function_81906360882441d4("armored_shoulder_left") == "destroyed") {
    utility::function_32b24db3127bff40("armored_shoulder_left", "hibernation_destroyed_out");
  }

  if(metabone::function_81906360882441d4("armored_shoulder_right") == "destroyed") {
    utility::function_32b24db3127bff40("armored_shoulder_right", "hibernation_destroyed_out");
  }

  if(metabone::function_81906360882441d4("armored_gauntlet_left") == "destroyed") {
    utility::function_32b24db3127bff40("armored_gauntlet_left", "hibernation_destroyed_out");
  }

  if(metabone::function_81906360882441d4("armored_gauntlet_right") == "destroyed") {
    utility::function_32b24db3127bff40("armored_gauntlet_right", "hibernation_destroyed_out");
  }

  if(metabone::function_81906360882441d4("armored_leg_left") == "destroyed") {
    utility::function_32b24db3127bff40("armored_leg_left", "hibernation_destroyed_out");
  }

  if(metabone::function_81906360882441d4("armored_leg_right") == "destroyed") {
    utility::function_32b24db3127bff40("armored_leg_right", "hibernation_destroyed_out");
  }
}

function function_b686f0d241124e7d(params) {
  Triton = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x24>");

  if(isDefined(Triton)) {
    Triton hibernation_start();
    wait 10;

    if(isalive(Triton)) {
      Triton function_fe583a3009a67df7();
    }
  }
}

function private function_543e4811689c99e6(var_d4d6c6567fc1b3c6) {
  self endon(#"death");

  while(true) {
    sphere(var_d4d6c6567fc1b3c6.origin, 5);
    waitframe();
  }
}

# /