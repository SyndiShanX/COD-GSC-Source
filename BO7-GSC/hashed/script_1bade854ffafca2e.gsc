/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1bade854ffafca2e.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\killstreaks\dawg_mp.gsc;
#using script_3e54bde0664cdff4;
#using script_60cd1c57e94be8d7;
#using script_7671571f1806ec9f;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\mp\utility;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\emp_debuff;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\trigger;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_interactions_util;

#namespace namespace_d5131abab55b2798;

function private autoexec __init__system__() {
  system::register(#"hash_a5dd93cb256e25bf", #"activity_common", &function_4e4b327878ad6528, undefined);
}

function private autoexec function_4e4b327878ad6528() {
  activity_common::registeractivitytype("REV_OB_DAWG_HACK", &function_384091684b6960ba);
}

function function_384091684b6960ba() {
  activity_common::function_944074f3079c1d4e("REV_OB_DAWG_HACK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_DAWG_HACK", 1, &function_477932e3884ea1fd);
  activity_common::function_944074f3079c1d4e("REV_OB_DAWG_HACK", 2, &function_e41c4c348649ca8d);
  activity_common::function_944074f3079c1d4e("REV_OB_DAWG_HACK", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("REV_OB_DAWG_HACK", 4, &function_5073eefc1d4b4099);
  utility::add_fx("vfx_sat_dawg_emp", "vfx_t10_gameplay_zm_ai_mimic_emp_pulse");
}

function activity_setup() {
  self.variant = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_ce1aa882793c950f = 0;
  self.goal = self.variant.var_c99b75cee188e73e;
  self.var_b326c39d7321829e = 0;
  self.var_2c0535a0082aa74d = 0;
  self.var_69bff4658fa9bf62 = 0;
  self.var_b76623459d0def10 = 0;
  self.var_20e97be274f621c8 = 0;
  self.mission_index = 0;
  self.var_cad285ce35273e40 = [];
  self.var_246539b146a42ca8 = [];
  self.var_b18d50e659199b84 = [];
  self.var_c37a11599d5265a7 = [];
  self.var_8793ddac265c9e71 = [];
  self.var_9e1e9bcaea24f99e = [];
  self.patrols = [];
  self.var_d80428de7c573307 = [];
  self.var_ea456cfb7b491d9 = [];
  self.var_ea456cfb7b491d9[0] = undefined;
  self.var_ea456cfb7b491d9[1] = "dawg_hack_damage_1";
  self.var_ea456cfb7b491d9[2] = "dawg_hack_damage_2";
  function_d4ca7e9a4f3ec006();
  function_cf1fe36233d92fe8();
  function_ccc7d9dd60a8590d();

  if(getdvarint(@ "hash_70b1ef9d49764f8e", 0) > 0) {
    if(getdvarint(@ "hash_eb94d307e0246500", -1) >= 0) {
      setDvar(@ "hash_eb94d307e0246500", -1);
    }

    if(getdvarint(@ "hash_c79294179635a533", 0) > 0) {
      setDvar(@ "hash_c79294179635a533", 0);
    }

    if(getdvarint(@ "hash_2d6a9784c688de52", 0) > 0) {
      setDvar(@ "hash_2d6a9784c688de52", 0);
    }
  }

  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_477932e3884ea1fd() {
  thread function_89c92c35d5500864();
  function_d6ee4f395cdcd885();
  function_922bfd7f37cc46f2();
  thread function_603fa40fe206a12a();
  thread function_dd267b6f6faf1702();
  function_88611dc7d60f30(self.var_c37a11599d5265a7, self.variant.initialencounters);
  ob_activity_vo_utility::function_3a48100939e009e9(self, "dawg_hack_brief");

  debug_print_text("<dev string:x24>", 5, (1, 1, 1));
}

function function_e41c4c348649ca8d() {
  if(self.var_72d193cfeff2ac72) {
    namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_72d193cfeff2ac72);
  }

  foreach(bot in self.var_8793ddac265c9e71) {
    if(bot.unittype == "dog") {
      bot dawg::function_f98e1e6151761c09();
      continue;
    }

    bot dodamage(bot.health, bot.origin, undefined, undefined, "MOD_CRUSH");
  }

  debug_print_text("<dev string:x41>", 5, (1, 1, 1));
}

function function_d4acef179eb9f9b2() {}

function function_5073eefc1d4b4099() {
  return self.var_b971e01f5c163ea.origin;
}

function private function_c31f62a19c233ef(success) {
  if(success) {
    ob_activity_vo_utility::function_3a48100939e009e9(self, "dawg_hack_success");
  } else {
    ob_activity_vo_utility::function_3a48100939e009e9(self, "dawg_hack_fail");
  }

  activity_instance_common::endactivity(self, success);
}

function private function_f4fe78a06165e413(var_16720869620e7282) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"game_ended");
  self notify(#"hash_3732ff8b625b26c2");
  thread function_2f8fdf56db492909();
  function_a982cfe9274179c3(var_16720869620e7282);
  function_139c6fd9daa9342d(self);
}

function private function_2f8fdf56db492909() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"game_ended");
  self.score = 0;
  self.var_ecd780626df8090f = 0;
  namespace_261e6593c1f614bf::function_1ee77ed07dcad9b7(0, self.playerparticipants);

  while(function_dc5c15964de6f1d6()) {
    self.score += function_8744f715b9876aa(self.var_2c0535a0082aa74d);
    function_fd86dd88fb432f9d();

    if(!self.var_ecd780626df8090f) {
      function_b1f7e083daa29d6f();
    }

    var_62e46f7d044c1a4f = function_7657669123104e8f();
    namespace_261e6593c1f614bf::function_759924b87215156b(var_62e46f7d044c1a4f, 100, self.playerparticipants);

    if(getdvarint(@ "hash_70b1ef9d49764f8e") == 2) {
      debug_print_text("<dev string:x53>" + self.score + "<dev string:x65>" + self.variant.scorerequired, 1);
    }

    wait 1;
  }

  function_c31f62a19c233ef(function_2688e8eb7d24c38b());
}

function private function_dc5c15964de6f1d6() {
  var_c7c8c86bf3206851 = self.var_8793ddac265c9e71.size > 0 && self.score < self.variant.scorerequired;

  var_c7c8c86bf3206851 = var_c7c8c86bf3206851 && getdvarint(@ "hash_eb94d307e0246500", -1) < 0;

  return var_c7c8c86bf3206851;
}

function private function_2688e8eb7d24c38b() {
  complete = self.var_8793ddac265c9e71.size > 0;

  complete = complete || getdvarint(@ "hash_eb94d307e0246500", -1) == 1;

  return complete;
}

function private function_7657669123104e8f() {
  current_percent = self.score / self.variant.scorerequired * 100;
  return int(clamp(current_percent, 0, 100));
}

function private function_8744f715b9876aa(var_2d9b872c8d716c23) {
  var_b05f3fd054de7aa5 = 0;

  for(i = 0; i < var_2d9b872c8d716c23; i++) {
    var_b05f3fd054de7aa5 += 1 / (i + 1);
  }

  return var_b05f3fd054de7aa5;
}

function private function_760f70b73ddf6aae() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"hash_3732ff8b625b26c2");
  var_f296adf0e65a88a7 = 0;

  while(!var_f296adf0e65a88a7) {
    foreach(player in self.playerparticipants) {
      foreach(bot in self.var_8793ddac265c9e71) {
        if(trace::ray_trace_passed(player.origin, bot.origin)) {
          var_f296adf0e65a88a7 = 1;
          ob_activity_vo_utility::function_3a48100939e009e9(self, "dawg_hack_found");
          function_139c6fd9daa9342d(self);
          return;
        }
      }
    }

    wait 1;
  }
}

function private function_139c6fd9daa9342d(activity_instance) {
  activity_instance.mission_index += 1;
  namespace_261e6593c1f614bf::function_a706272b19d49be5(activity_instance.mission_index, activity_instance.playerparticipants);
}

function private function_d4ca7e9a4f3ec006() {
  var_f3200c85acaf2366 = getnoentvolumearray(self.varianttag + "_AO", #targetname);

  if(var_f3200c85acaf2366.size == 0) {
    throw ("There needs to be an area of operations!");
    return;
  }

  self.var_b971e01f5c163ea = var_f3200c85acaf2366[0];
}

function private function_d6ee4f395cdcd885() {
  trigger::makeenterexittrigger(self.var_b971e01f5c163ea, &function_23d4da327dfb688b, undefined, undefined, undefined, undefined, self);
}

function private function_cf1fe36233d92fe8() {
  var_74ab47644604f5d6 = utility::getStructArray(self.varianttag, "target");

  foreach(var_15e05fb26c5838a1 in var_74ab47644604f5d6) {
    switch (var_15e05fb26c5838a1.script_noteworthy) {
      case #"hash_fa18b7f6bd5767d9":
        break;
      case #"hash_f03979332c6b4594":
        self.var_cad285ce35273e40[self.var_cad285ce35273e40.size] = var_15e05fb26c5838a1;
        break;
      case #"hash_bfc43c902286aab6":
        self.var_246539b146a42ca8[self.var_246539b146a42ca8.size] = var_15e05fb26c5838a1;
        break;
      case #"hash_819aac6f5ae2fb78":
        self.var_b18d50e659199b84[self.var_b18d50e659199b84.size] = var_15e05fb26c5838a1;
        break;
      case #"hash_22c85b0fd24fca6b":
        self.var_c37a11599d5265a7[self.var_c37a11599d5265a7.size] = var_15e05fb26c5838a1;
        break;
      default:
        if(var_15e05fb26c5838a1.script_noteworthy != self.varianttag) {
          throw (0, "A struct contains an unknown script noteworthy: " + var_15e05fb26c5838a1.script_noteworthy);
        }

        break;
    }
  }
}

function private function_603fa40fe206a12a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"game_ended");

  foreach(dawg_spawn in self.var_cad285ce35273e40) {
    thread spawn_dawg(dawg_spawn);
  }
}

function private spawn_dawg(spawn_struct) {
  spawn_data = {
    #team: "neutral", #angles: spawn_struct.angles, #origin: spawn_struct.origin
  };
  var_11c0c97e49bf56d8 = mp_agent::spawnnewagentaitype("sat_dawg_sm", spawn_struct.origin, spawn_struct.angles, "neutral");
  owner = utility::spawn_tag_origin(var_11c0c97e49bf56d8.origin, var_11c0c97e49bf56d8.angles);
  owner.team = var_11c0c97e49bf56d8.team;
  var_11c0c97e49bf56d8.var_c940c352da6770aa = owner;
  var_11c0c97e49bf56d8.owner = owner;
  var_11c0c97e49bf56d8.dontattackme = 0;
  var_11c0c97e49bf56d8.var_24954f14e27b448d = 0;
  var_11c0c97e49bf56d8.var_88b7b48fa057ed32 = 0;
  var_11c0c97e49bf56d8.var_f518fb013157bb4b = 0;
  function_72cf5f7ee20bcc04(var_11c0c97e49bf56d8, self, spawn_struct, "dog");
  function_89b163a0fa685f22(var_11c0c97e49bf56d8, self);
  self.var_b326c39d7321829e++;
  waitframe();
  var_11c0c97e49bf56d8 function_863dd91d3ebde2fc();
}

function private function_dd267b6f6faf1702() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");

  foreach(var_db282db3782b08cb in self.var_246539b146a42ca8) {
    var_db282db3782b08cb.activity_instance = self;
    var_db282db3782b08cb scene::add_spawn_function(&function_36ff8f03d5e91e85, "Types_Actor");
    var_db282db3782b08cb thread scene::play(undefined, "patrol_idle");
    self.var_b326c39d7321829e++;
  }
}

function private function_36ff8f03d5e91e85() {
  spawn_struct = self.sceneobjectdata.sceneroot;
  self.activity_instance = spawn_struct.activity_instance;
  self.team = "neutral";
  self.var_24954f14e27b448d = 0;
  function_72cf5f7ee20bcc04(self, self.activity_instance, spawn_struct, "bot");
  self.activity_instance function_89b163a0fa685f22(self, self.activity_instance);
  self waittill(#"activate");
  self.team = self.activity_instance.playerparticipants[0].team;
  spawn_struct thread scene::play(undefined, "patrol_to_combat");
  wait 1.6;
  self.var_24954f14e27b448d = 1;
  enemiesarray = [self];
  level notify(#"hash_323ddea58a826636", self.team, [self], 1);
  waitframe();

  if(self.var_f8931eaf4f667061) {
    function_5fcc6f340445fc48(self, self.var_f8931eaf4f667061.origin);
    thread function_5cad9ba75af84c42();
  }
}

function private function_72cf5f7ee20bcc04(agent, activity_instance, spawn_struct, var_540460820755f45c) {
  agent.activity_instance = activity_instance;
  agent.var_65b336c95478dc53 = 0;
  agent.explosion_radius = activity_instance.variant.explosion.explosionradius;
  agent.var_11905fcf347642ba = activity_instance.variant.explosion.var_4a4d2097381a687e;
  agent.var_11b369cf349ca070 = activity_instance.variant.explosion.var_4a7112973842c46c;
  agent.var_540460820755f45c = var_540460820755f45c;

  if(spawn_struct.var_141f38084f128fbe) {
    agent.var_f8931eaf4f667061 = utility::getStruct(spawn_struct.var_141f38084f128fbe, "targetname");

    if(agent.var_f8931eaf4f667061) {
      agent.patrol = agent.var_f8931eaf4f667061.script_label;
    }
  }

  agent.var_dab392a60d9335c2 = [];
  agent.var_dab392a60d9335c2[0] = #"hash_10ca27206a6387ea";
  agent.var_dab392a60d9335c2[2] = #"hash_427fdeff207b2ef5";
  agent callback::add(#"on_ai_killed", &function_fbacd40e906b2db4);
  agent callback::add(#"on_ai_damaged", &function_213c8b3bff977c45);
  agent callback::add(#"hash_10ca27206a6387ea", &function_554d60266cdd7e07);
  agent callback::add(#"hash_427fdeff207b2ef5", &function_255115ec3de45d55);
  agent.var_b260199f7d27d4e9 = 0;
  agent emp_debuff::set_apply_emp_callback(&function_3c17bc0dab06213e);
  emp_debuff::add_emp_ent(agent);
  agent emp_debuff::set_clear_emp_callback(&function_aff00d878ee00fef);
  activity_instance.var_8793ddac265c9e71 = arraycombineunique(activity_instance.var_8793ddac265c9e71, [agent]);
}

function private function_89b163a0fa685f22(agent, activity_instance) {
  agent function_711e54a1c463674e();
  agent function_cb485f632d00d7ed();
  agent.var_ff1a269e47c0ccf8 = -1;
  agent thread function_2c6468548aaebaa3(activity_instance);
}

function private function_922bfd7f37cc46f2() {
  assert(self.variant.ambushes.size > 0, "<dev string:x69>");

  foreach(ambush in self.variant.ambushes) {
    self.var_9e1e9bcaea24f99e[self.var_9e1e9bcaea24f99e.size] = ambush.var_262e594d1e7eff93;
  }

  arraysort(self.var_9e1e9bcaea24f99e);
}

function private function_a982cfe9274179c3(var_fb4498fa178a070) {
  foreach(bot in self.var_8793ddac265c9e71) {
    if(bot != var_fb4498fa178a070) {
      bot function_d2514b3b72172181();
    }
  }
}

function private function_ccc7d9dd60a8590d() {
  var_5f89dab97a8d5376 = self.varianttag + "_" + "patrol";
  nodes = utility::getStructArray(var_5f89dab97a8d5376, "script_noteworthy");

  foreach(node in nodes) {
    if(!node.script_label) {
      continue;
    }

    if(!isDefined(self.patrols[node.script_label])) {
      self.patrols[node.script_label] = [];
    }

    self.patrols[node.script_label][self.patrols[node.script_label].size] = node;
  }
}

function private function_cc03a993b2c8005f(duration) {
  self endon(#"disconnect");
  emp_debuff::play_emp_scramble(1);
  utility::waittill_any_timeout(duration, "emp_removed");
  emp_debuff::stop_emp_scramble(1);
}

function private function_fd88adb3f8e9fb05() {
  assert(isDefined(self), "<dev string:x89>");
  assert(isDefined(self.activity_instance), "<dev string:xc4>");

  if(!self.activity_instance.var_ce1aa882793c950f) {
    self.activity_instance.var_ce1aa882793c950f = 1;
    self.activity_instance thread function_f4fe78a06165e413(self);
  }

  if(self.unittype == "dog") {
    self.team = self.activity_instance.playerparticipants[0].team;
    self.owner.team = self.team;
    thread namespace_c6337df6cf91886::function_a75141665eb9c25d(self.owner);
    thread function_263c4d59ecf50132();
  } else {
    self notify(#"activate");
  }

  self.var_88b7b48fa057ed32 = 1;
  self.activity_instance.var_2c0535a0082aa74d++;
  function_d2514b3b72172181(1);
  self.activity_instance function_c8fe02249013b609();
}

function private function_863dd91d3ebde2fc() {
  if(self.unittype == "dog") {
    dawg_mp::function_4f88815c617846a2(self.origin);
    self.script_pushable_by_ai = 0;
    self.script_pushable = 0;
    self.turret namespace_c6337df6cf91886::function_d9ca94ef39061c53();
    return;
  }

  if(self.var_88b7b48fa057ed32) {
    utility::animscriptmp("sat_guild_bot", "animscripted", "hack_stop", 1, 1, "dawg_reset");
  }
}

function private function_d2514b3b72172181(var_e1277ab57b7807b7) {
  if(!isalive(self)) {
    return;
  }

  self notify(#"dawg_reset");
  function_cf2e81ed837c2cd0();
  emp_debuff::clear_emp(self);
  var_1badf48e6f224356 = randomintrange(self.activity_instance.variant.var_ce2defe0b72b4614, self.activity_instance.variant.var_ce51dde0b7539936 + 1);

  if(var_e1277ab57b7807b7) {
    self.var_65b336c95478dc53 = var_1badf48e6f224356;
  } else {
    self.var_65b336c95478dc53 += var_1badf48e6f224356;
  }

  var_27f9e1ed860652f3 = getdvarint(@ "hash_c79294179635a533", 0);

  if(var_27f9e1ed860652f3 > 0) {
    self.var_65b336c95478dc53 = var_27f9e1ed860652f3;
  }

  thread function_2228c28856e716f7();
}

function private function_2228c28856e716f7() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self.activity_instance endon(#"game_ended");
  self endon(#"death");
  self endon(#"dawg_reset");

  while(self.var_65b336c95478dc53 > 0) {
    var_99f7cae6f8188543 = getdvarint(@ "hash_2d6a9784c688de52", 0);

    if(var_99f7cae6f8188543 > 0) {
      self.var_65b336c95478dc53 += var_99f7cae6f8188543;
      self.activity_instance.var_756dac9e7a51f3a1++;

      if(self.activity_instance.var_756dac9e7a51f3a1 >= self.activity_instance.var_8793ddac265c9e71.size) {
        debug_print_text("<dev string:x104>");
        setDvar(@ "hash_2d6a9784c688de52", 0);
      }
    }

    self.var_65b336c95478dc53 -= 1;
    function_a7b4ed40c6dbe1d0();
    function_b22e9342e286a95f();
    wait 1;
  }

  thread function_58a790809083e3b1();
}

function private function_a7b4ed40c6dbe1d0() {
  if(!isDefined(self.var_21b0983fa7e079fe)) {
    self.var_21b0983fa7e079fe = 0;
  }

  var_74795d34992a573c = function_e3da42ae3fa9d30f(self.activity_instance);

  if(var_74795d34992a573c != self.var_21b0983fa7e079fe) {
    self.var_21b0983fa7e079fe = var_74795d34992a573c;
    var_b19ce51dfc12b7f8 = {
      #var_21b0983fa7e079fe: self.var_21b0983fa7e079fe
    };
    callback::callback(self.var_dab392a60d9335c2[self.var_21b0983fa7e079fe], var_b19ce51dfc12b7f8);
    self notify(#"hash_f00f00f4f5906e07");
  }
}

function private function_e3da42ae3fa9d30f(activity_instance) {
  if(self.var_65b336c95478dc53 <= activity_instance.variant.var_17de2e5a40d78b76) {
    return 2;
  }

  return 0;
}

function private function_58a790809083e3b1() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self.activity_instance endon(#"game_ended");
  self endon(#"death");
  self.var_f8931eaf4f667061 = undefined;

  if(self.unittype == "dog") {
    dawg::function_84351a39df49afaa();
  }

  thread function_59ad70a7e2dec709();
}

function private function_59ad70a7e2dec709() {
  radius = self.explosion_radius;
  var_b39fd266ee8b54ea = self.var_11905fcf347642ba;
  damage_min = self.var_11b369cf349ca070;
  self dodamage(self.health, self.origin, undefined, undefined, "MOD_CRUSH");

  if(self.unittype == "dog") {
    wait 3.5;
  }

  radiusdamage(self.origin, radius, var_b39fd266ee8b54ea, damage_min, self, "MOD_EXPLOSIVE");
}

function private function_213c8b3bff977c45(params) {
  var_eab7a091be776050 = function_3048275e894ed783();

  if(var_eab7a091be776050 == self.var_f518fb013157bb4b || var_eab7a091be776050 == 0) {
    return;
  }

  function_ab8e37c8b8d384f9(self.activity_instance, var_eab7a091be776050);
  self.var_f518fb013157bb4b = var_eab7a091be776050;
}

function private function_fbacd40e906b2db4(params) {
  if(isDefined(self.var_274d0f68b3011e4c)) {
    self.var_274d0f68b3011e4c delete();
  }

  activity_instance = self.activity_instance;

  if(!activity_instance || activity_instance.state == "Ended" || activity_instance.state == "Cleanup") {
    return;
  }

  if(activity_instance.var_8793ddac265c9e71) {
    current_time = gettime();
    var_33edee42bbdbb028 = activity_instance.var_8793ddac265c9e71.size;

    if(var_33edee42bbdbb028 == activity_instance.var_246539b146a42ca8.size) {
      ob_activity_vo_utility::function_3a48100939e009e9(activity_instance, "dawg_hack_bot_dead_1");
      activity_instance.var_20e97be274f621c8 = current_time + 5000;
    } else if(var_33edee42bbdbb028 == 2) {
      ob_activity_vo_utility::function_3a48100939e009e9(activity_instance, "dawg_hack_bot_dead_3");
    } else if(current_time > activity_instance.var_20e97be274f621c8) {
      ob_activity_vo_utility::function_3a48100939e009e9(activity_instance, "dawg_hack_bot_dead_2");
      activity_instance.var_20e97be274f621c8 = current_time + 5000;
    }

    activity_instance.var_8793ddac265c9e71 = arrayremove(activity_instance.var_8793ddac265c9e71, self);
  }

  if(self.var_88b7b48fa057ed32) {
    activity_instance.var_2c0535a0082aa74d = max(activity_instance.var_2c0535a0082aa74d - 1, 0);
  }

  function_e157555cf8954b5f();
  function_cf2e81ed837c2cd0();
  self.activity_instance function_c8fe02249013b609();
}

function private function_263c4d59ecf50132() {
  if(self.var_b566b2d61a12539d) {
    self.var_b566b2d61a12539d delete();
  }

  asmstate = self asmgetcurrentstate(self.asmname);

  if(asmstate == "sentry_mode_in" || asmstate == "sentry_mode") {
    asm::function_7256f5ba459c840b("sentry_mode_out");
  }

  self.script_pushable_by_ai = 1;
  self.script_pushable = 1;
  self.turret namespace_c6337df6cf91886::function_609516267ed6c6b3();
  dawg_mp::function_5fb9cbb29986580b();
}

function private function_5cad9ba75af84c42() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self.activity_instance endon(#"game_ended");
  self endon(#"death");

  while(self.var_f8931eaf4f667061) {
    if(!function_3e3ae30ec19c1167()) {
      wait 0.1;
      continue;
    }

    self.var_f8931eaf4f667061 = utility::getStruct(self.var_f8931eaf4f667061.target, "targetname");

    if(!self.var_f8931eaf4f667061) {
      continue;
    }

    function_5fcc6f340445fc48(self, self.var_f8931eaf4f667061.origin);
  }
}

function private function_5fcc6f340445fc48(agent, destination) {
  if(agent.unittype == "dog") {
    agent dawg::function_8f769ad7e90f97e2(destination);
    return;
  }

  agent setbtgoalpos(0, destination);
}

function private function_3e3ae30ec19c1167() {
  if(!self.var_f8931eaf4f667061 || !self.var_f8931eaf4f667061.origin) {
    return;
  }

  return distancesquared(self.origin, self.var_f8931eaf4f667061.origin) <= 2304;
}

function private function_554d60266cdd7e07(params) {
  function_b0eb4bb255a5a5d(self.var_ff1a269e47c0ccf8, self.activity_instance.variant.var_597a25fc09b70615);
}

function private function_255115ec3de45d55(params) {
  function_6b3746be5a2d37aa();
  function_711e54a1c463674e();
  function_e85baf58bc8c0954();
  function_b0eb4bb255a5a5d(self.var_ff1a269e47c0ccf8, self.activity_instance.variant.var_e30f7283d7b70de7);
  function_a269b731c19e9472(self.activity_instance);
}

function private function_cb485f632d00d7ed() {
  var_546150949e88fabe = spawnscriptable(self.activity_instance.variant.alertcountdown.alertscriptable, self.origin, self.angles);
  var_546150949e88fabe utility::scriptable_setparententity(self);
  self.var_4b6890899645f93f = var_546150949e88fabe;
  var_546150949e88fabe setscriptablepartstate(#"alert", #"off");
}

function private function_6b3746be5a2d37aa() {
  var_72a25bddcd8c5091 = makeweapon("emp_pulse_mp");
  var_20dce1ebec9bbace = emp_debuff::empdebuff_get_emp_ents(self.origin, 256);
  players = getplayersinradius(self.origin, 256);
  var_20dce1ebec9bbace = arraycombineunique(var_20dce1ebec9bbace, players);

  foreach(entity in var_20dce1ebec9bbace) {
    var_d98e0f326812b7b4 = self.activity_instance.variant.emptime;
    data = damage_utility::packdamagedata(self, entity, 1, var_72a25bddcd8c5091);

    if(isPlayer(entity)) {
      entity thread function_cc03a993b2c8005f(var_d98e0f326812b7b4);
      continue;
    }

    entity thread emp_debuff::function_1fdeda386a85c7c7(data, var_d98e0f326812b7b4);
  }

  playFX(utility::getfx("vfx_sat_dawg_emp"), self.origin);
}

function function_3c17bc0dab06213e(data) {
  utility::function_32b24db3127bff40("emp", "on");

  if(self.var_f8931eaf4f667061) {
    if(self.unittype == "dog") {
      dawg::function_84351a39df49afaa();
    }
  }

  function_863dd91d3ebde2fc();
}

function function_aff00d878ee00fef(data) {
  if(self.unittype == "dog") {
    function_263c4d59ecf50132();
    utility::function_32b24db3127bff40("emp", "off");
  }

  if(self.var_f8931eaf4f667061) {
    if(self.unittype == "dog") {
      dawg::function_8f769ad7e90f97e2(self.var_f8931eaf4f667061.origin);
    }
  }
}

function private function_600cf8d3234e47f3(var_d81a0f5bafd7dfc) {
  var_c3628ddae62c1f82 = undefined;
  closest_distance = 0;

  foreach(node in self.activity_instance.patrols[self.patrol]) {
    distance = distancesquared(node.origin, self.origin);

    if(!var_c3628ddae62c1f82 || distance < closest_distance) {
      var_c3628ddae62c1f82 = node;
      closest_distance = distance;
    }
  }

  if(!var_c3628ddae62c1f82) {
    return;
  }

  return utility::getStruct(var_c3628ddae62c1f82.target);
}

function private function_3048275e894ed783() {
  if(self.health > self.maxhealth * 0.667) {
    return 0;
  } else if(self.health > self.maxhealth * 0.333) {
    return 1;
  }

  return 2;
}

function private function_28fb3ce0caa60fc9() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");
  self endon(#"death");

  while(self.health > 0) {
    current_enemy = self.enemy;

    if(current_enemy) {
      self.var_f8931eaf4f667061 = undefined;
    } else if(!self.var_f8931eaf4f667061) {
      wait 0.1;

      if(self.enemy) {
        continue;
      }

      self.var_f8931eaf4f667061 = function_600cf8d3234e47f3(self.patrol);
      thread function_5cad9ba75af84c42();
    }

    wait 0.1;
  }
}

function private function_711e54a1c463674e() {
  if(!isalive(self) || self.var_274d0f68b3011e4c && self.var_274d0f68b3011e4c isusable()) {
    return;
  }

  if(self.var_274d0f68b3011e4c) {
    self.var_274d0f68b3011e4c delete();
    self.var_274d0f68b3011e4c = undefined;
  }

  self.var_274d0f68b3011e4c = spawn("script_model", self.origin);
  self.var_274d0f68b3011e4c.bot = self;
  self.var_274d0f68b3011e4c.activity_instance = self.activity_instance;
  var_a209d55434b2d2d1 = self.var_88b7b48fa057ed32 ? self.activity_instance.variant.var_4f53be2e76b09623 : self.activity_instance.variant.var_3e59a34cdbdd5577;
  interaction::register_interact(self.var_274d0f68b3011e4c, 125, &function_ebc47c03e10022c6, var_a209d55434b2d2d1);
  self.var_274d0f68b3011e4c sethintonobstruction("show");
  self.var_274d0f68b3011e4c thread function_438d9a14a57731f8();
}

function function_ebc47c03e10022c6(player) {
  activity_instance = self.activity_instance;
  bot = self.bot;
  var_571f508c1158fa8c = isPlayer(player) && isalive(player) && !player.inlaststand && !player isreloading() && !player isgestureplaying() && isalive(bot);

  if(!activity_instance || !var_571f508c1158fa8c) {
    return;
  }

  thread function_9dbb639e61cf62fc(player);
}

function function_9dbb639e61cf62fc(player) {
  player endon(#"disconnect");
  self makeunusable();
  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, self.activity_instance.variant.dawghacktime, undefined, 0, 1, 1, -1, "ClinkInteractions");

  if(!player || !self || !self.bot) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    function_8568b33e78cf7c60(undefined, undefined);
    return;
  }

  self makeusable();
}

function function_8568b33e78cf7c60(var_e47a9edb8bd5d971, attacker) {
  if(!isalive(self.bot)) {
    return;
  }

  self makeunusable();

  if(!self.bot.var_88b7b48fa057ed32) {
    self.bot function_fd88adb3f8e9fb05();
    return;
  }

  self.bot function_d2514b3b72172181(0);
}

function private function_4786227a6601414e(usable, player) {
  var_a209d55434b2d2d1 = usable.bot.var_88b7b48fa057ed32 ? usable.bot.activity_instance.variant.var_4f53be2e76b09623 : usable.bot.activity_instance.variant.var_3e59a34cdbdd5577;
  hint = {
    #title: var_a209d55434b2d2d1, #string: var_a209d55434b2d2d1, #type: "HINT_BUTTON"};
  return hint;
}

function private function_438d9a14a57731f8() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self.activity_instance endon(#"game_ended");
  self.bot endon(#"death");
  self.bot endon(#"dawg_reset");

  while(isDefined(self) && self isusable()) {
    self.origin = self.bot.origin;
    wait 0.1;
  }
}

function private function_fd86dd88fb432f9d() {
  var_5c47d1959b4af26 = function_7657669123104e8f();
  var_4a4668d4e50d3f95 = self.var_9e1e9bcaea24f99e[0];

  if(var_5c47d1959b4af26 >= var_4a4668d4e50d3f95) {
    debug_print_text("<dev string:x110>", 2, (1, 1, 0));

    ob_activity_vo_utility::function_3a48100939e009e9(self, "dawg_hack_alive");
    ambush = self.variant.ambushes[self.var_69bff4658fa9bf62];
    self.var_b18d50e659199b84 = function_d3921ac0206ef9fc(self.var_b18d50e659199b84);
    function_88611dc7d60f30(self.var_b18d50e659199b84, [ambush.encounter], 0, ambush.spawncount);
    self.var_9e1e9bcaea24f99e[0] = undefined;
    function_cdc669dbc8ea2101(self.var_9e1e9bcaea24f99e);
    self.var_69bff4658fa9bf62++;
  }
}

function private function_b1f7e083daa29d6f() {
  var_5c47d1959b4af26 = function_7657669123104e8f();

  if(!self.var_ecd780626df8090f && var_5c47d1959b4af26 >= self.variant.floodspawn) {
    function_88611dc7d60f30(self.var_b18d50e659199b84, self.variant.floodencounters, 1, 1);
    self.var_ecd780626df8090f = 1;
  }
}

function private function_88611dc7d60f30(spawn_points, encounters, var_7b6539184d738f69 = 0, var_5629027110b0cad0 = 0) {
  if(encounters.size == 0) {
    return;
  }

  var_83c801951c5cc81b = var_5629027110b0cad0 > 0 ? var_5629027110b0cad0 : spawn_points.size;

  for(i = 0; i < spawn_points.size; i++) {
    var_3aab4b84de977e09 = max(int(var_83c801951c5cc81b / spawn_points.size), 1);
    thread function_679ec1d9671e6463(spawn_points[i], encounters, var_3aab4b84de977e09, var_7b6539184d738f69);
    var_83c801951c5cc81b -= var_3aab4b84de977e09;

    if(var_83c801951c5cc81b <= 0) {
      break;
    }
  }
}

function private function_679ec1d9671e6463(spawn_point, encounters, var_5629027110b0cad0, var_7b6539184d738f69 = 0) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"game_ended");

  for(i = 0; i < var_5629027110b0cad0; i++) {
    var_cfcef9a3aae87379 = utility::array_random(encounters).encounter;
    request_id = namespace_76de21d55cf80789::function_eb8506829193f5eb(var_cfcef9a3aae87379, spawn_point.origin, 120, 1, 0, 1, 2);
    namespace_76de21d55cf80789::function_52d1342183200a8f(request_id, &on_agent_spawned, self);

    if(var_7b6539184d738f69) {
      namespace_76de21d55cf80789::function_dcf6bdb6ee9d1ca0(request_id, &function_776e5326ef9b48fe, self);
      namespace_76de21d55cf80789::function_d33de057e760c97b(request_id, &function_27ad0cd7dca4cdcf, self);
    }

    wait 5;
  }
}

function function_776e5326ef9b48fe(requestid, userdata) {
  return true;
}

function function_27ad0cd7dca4cdcf(requestid, userdata) {
  return userdata.goal <= 0;
}

function on_agent_spawned(requestid, userdata, agent, data) {
  agent endon(#"death");
  userdata endon(#"activity_ended");
  userdata endon(#"instance_destroyed");
  level endon(#"game_ended");

  if(agent.type != "zombie" && userdata.var_ce1aa882793c950f) {
    agent.activity_instance = userdata;
    agent setstealthstate("combat");
    agent function_b0754fafc5a39768();
  }
}

function private function_b0754fafc5a39768() {
  if(isDefined(self.activity_instance)) {
    new_target = self.activity_instance function_e9c52b09468b2c6d(self);
  }

  if(new_target) {
    self setgoalpos(new_target.origin, 120);
    self.favoriteenemy = new_target;
    thread function_7ff873b7e8886c31();
  }
}

function private function_e9c52b09468b2c6d(agent) {
  if(self.var_8793ddac265c9e71.size == 0) {
    return;
  } else if(self.var_8793ddac265c9e71.size == 1) {
    return self.var_8793ddac265c9e71[0];
  }

  var_7f569f7a5706863c = function_628bac9faa9d1e86(self.var_8793ddac265c9e71, agent.origin);
  return var_7f569f7a5706863c[0];
}

function private function_7ff873b7e8886c31() {
  self.favoriteenemy.activity_instance endon(#"activity_ended");
  self.favoriteenemy.activity_instance endon(#"instance_destroyed");
  self.favoriteenemy.activity_instance endon(#"game_ended");
  self endon(#"death");

  if(!self.favoriteenemy) {
    return;
  }

  self.favoriteenemy waittill(#"death");
  function_b0754fafc5a39768();
}

function private function_d3921ac0206ef9fc(spawn_points) {
  for(i = spawn_points.size - 1; i > 0; i--) {
    var_a6b6b3f3b3bb53d4 = randomint(i + 1);
    temp = spawn_points[i];
    spawn_points[i] = spawn_points[var_a6b6b3f3b3bb53d4];
    spawn_points[var_a6b6b3f3b3bb53d4] = temp;
  }

  return spawn_points;
}

function function_23d4da327dfb688b(enteringentity, trigger, payload) {
  if(!payload.var_72d193cfeff2ac72 || !arraycontains(payload.playerparticipants, enteringentity)) {
    return;
  }

  payload namespace_d7fa4530141146a5::function_501e44ea1cb9219d(payload.var_72d193cfeff2ac72);
  payload.var_72d193cfeff2ac72 = undefined;
  payload ob_activity_vo_utility::function_3a48100939e009e9(payload, "dawg_hack_enter_ao");

  debug_print_text("<dev string:x121>", 5, (1, 1, 1));

  function_139c6fd9daa9342d(payload);
  payload thread function_760f70b73ddf6aae();
}

function function_89c92c35d5500864() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self endon(#"game_ended");
  self.var_72d193cfeff2ac72 = namespace_d7fa4530141146a5::function_f94c04cdce542f08(self.variant.aomarker);
  waitframe();

  if(!self.var_72d193cfeff2ac72) {
    throw ("Could not spawn AO Marker!");
    return;
  }

  objidpoolmanager::update_objective_state(self.var_72d193cfeff2ac72, "current");
  objidpoolmanager::update_objective_position(self.var_72d193cfeff2ac72, self.var_b971e01f5c163ea.origin);
  objidpoolmanager::objective_playermask_showtoall(self.var_72d193cfeff2ac72);
  namespace_d7fa4530141146a5::function_e27cc6376feeb35c(self.var_72d193cfeff2ac72, 0, 1);
  self waittill(#"activity_ended");
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_72d193cfeff2ac72);
}

function private function_2c6468548aaebaa3(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"game_ended");
  self endon(#"death");
  var_1348ae8d95a313d0 = activity_instance namespace_d7fa4530141146a5::function_f94c04cdce542f08(activity_instance.variant.dawgmarker);

  if(var_1348ae8d95a313d0) {
    self.var_ff1a269e47c0ccf8 = var_1348ae8d95a313d0;
  }

  waitframe();
  objidpoolmanager::update_objective_state(self.var_ff1a269e47c0ccf8, "active");
  objidpoolmanager::update_objective_position(self.var_ff1a269e47c0ccf8, self.origin);
  objidpoolmanager::objective_playermask_showtoall(self.var_ff1a269e47c0ccf8);
  function_b0eb4bb255a5a5d(self.var_ff1a269e47c0ccf8, activity_instance.variant.var_597a25fc09b70615);
  thread function_26cd05d86a1fe4a4();
}

function private function_b0eb4bb255a5a5d(var_1348ae8d95a313d0, new_color) {
  r = 255;
  g = 255;
  b = 255;

  if(new_color) {
    color = strtok(new_color, " ");

    if(color.size == 4) {
      r = int(float(color[0]) * 255);
      g = int(float(color[1]) * 255);
      b = int(float(color[2]) * 255);
    }
  }

  objidpoolmanager::function_373aaf492aabde6f(var_1348ae8d95a313d0, r, g, b, 1);
}

function private function_26cd05d86a1fe4a4() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  self.activity_instance endon(#"game_ended");
  self endon(#"death");

  while(self.var_ff1a269e47c0ccf8 && self.var_ff1a269e47c0ccf8 > 0) {
    objidpoolmanager::update_objective_position(self.var_ff1a269e47c0ccf8, self.origin);
    wait 0.1;
  }
}

function private function_e157555cf8954b5f() {
  if(self.var_ff1a269e47c0ccf8) {
    self.activity_instance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(self.var_ff1a269e47c0ccf8);
    self.var_ff1a269e47c0ccf8 = undefined;
  }
}

function private function_c8fe02249013b609() {
  if(self.mission_index != 3) {
    return;
  }

  namespace_261e6593c1f614bf::function_d84701041f6f95c2(1, int(self.var_2c0535a0082aa74d), self.var_8793ddac265c9e71.size, self.playerparticipants);
}

function private function_b22e9342e286a95f() {
  function_7c141a2c548fbfa9();
}

function private function_7c141a2c548fbfa9() {
  var_21b0983fa7e079fe = self.var_21b0983fa7e079fe;

  if(getdvarint(@ "hash_70b1ef9d49764f8e") == 2) {
    debugcolor = var_21b0983fa7e079fe == 2 ? (1, 0, 0) : (1, 1, 1);
    function_5db1682c690750e1(self.origin, self.var_65b336c95478dc53, 1, debugcolor);
  }
}

function private function_1a396c7db9c5e6b6() {
  if(!isDefined(self.var_2b9ec0398a47275c)) {
    self.var_2b9ec0398a47275c = 0;
  }

  var_21b0983fa7e079fe = self.var_21b0983fa7e079fe;

  if(function_ee3b8506be1f8436(var_21b0983fa7e079fe)) {
    self.var_2b9ec0398a47275c = gettime() + 4000;
    self playSound("uin_veh_warning_low_fuel_heli");
  }

  wait 1;
}

function private function_e85baf58bc8c0954() {
  var_753db64022227c94 = self.activity_instance.variant.var_17de2e5a40d78b76;
  var_6ff89abc52ef92e2 = self.activity_instance.variant.alertcountdown.var_c3193942aa25f78;
  var_396aa994b0db9989 = self.activity_instance.variant.alertcountdown.var_28e5801bce7f4815;
  var_39c61fe3598e4c1e = self.activity_instance.variant.alertcountdown.var_b84c3eae995cb030;
  var_7ba86f1684c058f6 = self.activity_instance.variant.alertcountdown.var_ed6c729701a7f3ed;
  end_time = utility::function_4b74c15943231980(gettime() + var_753db64022227c94);
  self.var_4b6890899645f93f thread killstreak_shared::function_585fb909f40d8659(end_time, var_753db64022227c94, var_6ff89abc52ef92e2, var_396aa994b0db9989, var_39c61fe3598e4c1e, var_7ba86f1684c058f6);
}

function private function_cf2e81ed837c2cd0() {
  self.var_4b6890899645f93f killstreak_shared::function_852e7d8d403629e3(utility::function_4b74c15943231980(gettime()));
}

function private function_ee3b8506be1f8436(var_21b0983fa7e079fe) {
  return soundexists("uin_veh_warning_low_fuel_heli") && var_21b0983fa7e079fe == 2 && gettime() > self.var_2b9ec0398a47275c && self.var_65b336c95478dc53 % 4 == 0 && self.var_65b336c95478dc53 > 0;
}

function private function_ab8e37c8b8d384f9(activity_instance, var_eab7a091be776050) {
  if(activity_instance function_297f306e49bb94b9(var_eab7a091be776050)) {
    var_ced119afe3fcf098 = activity_instance.var_ea456cfb7b491d9[var_eab7a091be776050];

    if(var_ced119afe3fcf098) {
      activity_instance ob_activity_vo_utility::function_3a48100939e009e9(activity_instance, var_ced119afe3fcf098);
      activity_instance.var_d80428de7c573307[var_eab7a091be776050] = gettime() + 5000;
    }
  }
}

function private function_297f306e49bb94b9(var_eab7a091be776050) {
  if(!isDefined(self.var_d80428de7c573307[var_eab7a091be776050])) {
    self.var_d80428de7c573307[var_eab7a091be776050] = 0;
  }

  return gettime() > self.var_d80428de7c573307[var_eab7a091be776050];
}

function private function_a269b731c19e9472(activity_instance) {
  if(function_30c03b1a05dd1432(activity_instance)) {
    activity_instance ob_activity_vo_utility::function_3a48100939e009e9(self.activity_instance, "dawg_hack_destruct");
    activity_instance.var_b76623459d0def10 = gettime() + 5000;
  }

  debug_print_text("<dev string:x148>", 2, (1, 0, 0));
}

function private function_30c03b1a05dd1432(activity_instance) {
  return gettime() > activity_instance.var_b76623459d0def10;
}

function private debug_print_text(text, duration, var_5b59f2953bf1ffc2) {
  if(!isDefined(duration)) {
    duration = 2;
  }

  if(!isDefined(var_5b59f2953bf1ffc2)) {
    var_5b59f2953bf1ffc2 = (1, 1, 1);
  }

  if(getdvarint(@ "hash_70b1ef9d49764f8e", 0) <= 0) {
    return;
  }

  debug::function_9d6fee9cf5908ddc(text, var_5b59f2953bf1ffc2, duration, 850, 350);
}

function private function_5db1682c690750e1(origin, text, duration, color) {
  if(!isDefined(duration)) {
    duration = 1;
  }

  if(!isDefined(color)) {
    color = (1, 1, 1);
  }

  if(getdvarint(@ "hash_70b1ef9d49764f8e", 0) <= 0) {
    return;
  }

  debug::print3d(origin, text, color, duration, undefined, undefined, 1, 1, 36);
}

# /