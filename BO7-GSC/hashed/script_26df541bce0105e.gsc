/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26df541bce0105e.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_2de83d6261680959;
#using script_69318f8d1ba7f072;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_791e802f0a7cff48;

function function_a1a5fc025f5d7813() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_84027bc8c372020c", &function_b686f0d241124e7d);
}

function hibernation_start() {
  thread function_a779a142e18923b7();
}

function function_fe583a3009a67df7() {
  var_6db6db8384ea061b = utility::array_random(getarraykeys(self.vantagepoints));
  self.vantagepoint = var_6db6db8384ea061b;
  var_ed290e9f43580cf8 = self.vantagepoints[var_6db6db8384ea061b];
  var_515c41c5c6d82d34 = anglesToForward(var_ed290e9f43580cf8.angles) * -2000;
  var_515c41c5c6d82d34 = var_ed290e9f43580cf8.origin + var_515c41c5c6d82d34 + (0, 0, -2000);
  self forceteleport(var_515c41c5c6d82d34, var_ed290e9f43580cf8.angles, 40000);
  function_1e56472b6212eed1(var_ed290e9f43580cf8);
  thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc("intro_finish", "intro_finish", var_515c41c5c6d82d34, var_ed290e9f43580cf8.angles, "returning_to_arena");
  utility::function_32b24db3127bff40("base", "base_on");

  if(self.var_aaa137c3d26e323e == 2) {
    namespace_146a55a1d6991dbf::function_c6fe3062616ddd88(2, 1);
  } else if(self.var_aaa137c3d26e323e >= 3) {
    namespace_146a55a1d6991dbf::function_c6fe3062616ddd88(1, 1);
  }

  self.var_382b3e1f72536e3c = undefined;
  thread zombie_diana::function_9cc2b48802345520();
  thread function_ef3523217261826d();
}

function function_2745916b4fe4d67d() {
  self function_786bb6aa1b76c7ee("in_hibernation_phase", 1);
}

function function_a158e8b272958836() {
  self function_786bb6aa1b76c7ee("in_hibernation_phase", 0);
}

function private function_a779a142e18923b7() {
  self endon(#"death", #"hash_4b2a9ed30446b61b");

  if(self getaiblackboarddynamic("in_idle_waiting_for_action")) {
    self notify(#"hibernation_start");
  }

  if(self getaiblackboarddynamic("in_necrotic_projectile") || self getaiblackboarddynamic("in_move") || self getaiblackboarddynamic("in_summon_agni_zombies") || self getaiblackboarddynamic("in_necrotic_beam") || self getaiblackboarddynamic("in_necrotic_fan") || self getaiblackboarddynamic("in_winged_tornado_attack") || self getaiblackboarddynamic("in_armor_break")) {
    utility::waittill_any_in_array_or_timeout(["diana_move_end", "necrotic_projectile_end", "summon_agnis_end", "necrotic_beam_anim_end", "necrotic_fan_end", "winged_tornado_attack_end", "armor_break_end"], 25);

    if(self.var_ccfda1adf717360) {
      utility::waittill_notify_or_timeout("move_fly_over_complete", 5.5);
    }
  }

  self.var_fbd2b9707b5bd16f = 1;
  self function_786bb6aa1b76c7ee("in_hibernation_phase", 1);
  utility::waittill_notify_or_timeout("idle_loop_end", 2);
  self.var_382b3e1f72536e3c = 1;
  self.var_50718c08923dcdbb = 0;
  thread zombie_diana::function_9cc2b48802345520();

  if(!isDefined(self.var_80521f0adf3a76b9) || utility::time_has_passed(self.var_80521f0adf3a76b9, 12)) {
    asm::function_7256f5ba459c840b("special_pain_in");
    utility::waittill_notify_or_timeout("special_pain_end", 5);
  }

  asm::function_7256f5ba459c840b("phase_intro_in");
  utility::waittill_notify_or_timeout("phase_intro_end", 6);
  utility::function_32b24db3127bff40("base", "hibernation_start");
  function_6668bf61dee47924();
  self notify(#"hash_84685ca0f03a12b7");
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
  utility::waittill_notify_or_timeout("intro_finished", 4.5);
  function_e55a54d932890b98();
  self.var_fbd2b9707b5bd16f = undefined;
}

function private function_e55a54d932890b98() {
  var_35e27aaa3934f43c = [];

  var_865421e311a1b382 = getdvarint(@ "hash_fa5ceebc80902f57", 0);

  if(isDefined(self.var_96aeab02b8f57848)) {
    foreach(var_23bd31c3a335ef2b in self.var_96aeab02b8f57848) {
      tagorigin = self gettagorigin(var_23bd31c3a335ef2b.tagname);
      var_a118202a384529bb = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_35d4d2204f8cf1c4, tagorigin, self.angles);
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

function private function_1e56472b6212eed1(var_ed290e9f43580cf8) {
  traversalattributes = {};
  traversalattributes.startpos = self.origin;
  traversalattributes.endpos = var_ed290e9f43580cf8.origin;
  traversalattributes.angles = var_ed290e9f43580cf8.angles;

  if(traversalattributes.startpos && traversalattributes.endpos && traversalattributes.angles) {
    self settraversalattributes(traversalattributes.startpos, traversalattributes.endpos, traversalattributes.angles, traversalattributes.endpos);
  }
}

function function_b686f0d241124e7d(params) {
  var_50ae732bcc047b35 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x24>");

  if(isDefined(var_50ae732bcc047b35)) {
    var_50ae732bcc047b35 hibernation_start();
    wait 10;

    if(isalive(var_50ae732bcc047b35)) {
      var_50ae732bcc047b35 function_fe583a3009a67df7();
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