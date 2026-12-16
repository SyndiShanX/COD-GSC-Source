/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc
*********************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_659599414270bd0a;

function autoexec function_9e81d2da2137eb02() {
  utility::registersharedfunc(#"zombie", #"hash_5140dd0eed11854c", &function_a6f77ab5aeefaa75);
}

function function_dd3e4457e6a208f1(var_65031210c3b1299b) {
  if(isDefined(var_65031210c3b1299b.var_3da28da78ef10740) && !level.var_9bcd22d6c999aec3) {
    self.var_c08bad902c1d1dfd = 1;
    namespace_9d8e359c3b1041e5::function_ba64ecf971fcc9ba(zombie_utils::function_4bf8f8029470b1a());
  }

  if(var_65031210c3b1299b.var_d7922471e61ba16) {
    thread function_cb2c94e45a4dde76(var_65031210c3b1299b);
  }

  if(var_65031210c3b1299b.var_8d07b1181350233d) {
    function_6d88bb886591529d(var_65031210c3b1299b);
  }

  if(function_6a07eec097405176()) {
    self._blackboard.var_436257e172a228a7 = var_65031210c3b1299b.var_9ccc3e7024e45d60;

    if(!self.var_c08bad902c1d1dfd) {
      self._blackboard.var_5d7a0203e35cff2f = utility::function_4b74c15943231980(var_65031210c3b1299b.var_aa99c9f15fe4087c);
    }

    self.var_813122b42467de81 = [];
    function_172f1f946e9646e9(var_65031210c3b1299b.var_a16139bdc289b58b);
    callback::add("killed_body_cloned", &function_1477bf949abebc1b);
    utility::ent_flag_set("emergence_spawning_mapping_created");
  }
}

function function_5b6b730e9f21cb98(roundnumber) {
  assert(utility::ent_flag_exist("<dev string:x24>"), "<dev string:x3d>");

  if(!self._blackboard.var_a7ac06c0829177ee && !self._blackboard.var_7ee6e625fa8c93d3) {
    return false;
  }

  utility::ent_flag_wait_or_timeout("pre_init_enable_emergence_spawning_through_death_bypass_round_restrictions", 1);
  var_809e989a604b00e8 = self function_f398d739dc0cd5c3();

  if(isDefined(var_809e989a604b00e8)) {
    var_36e9f84587feb5fe = getdvarint(@ "hash_6b3d400b9525fc5f", 0) > 0 || level.var_2ac5b8bd5935b217 || self.var_2ac5b8bd5935b217;

    foreach(aisubclass in var_809e989a604b00e8) {
      if(level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] <= roundnumber) {
        return true;
      }

      if(var_36e9f84587feb5fe) {
        if(isDefined(aisubclass)) {
          aitype = function_b3988325430ce242(aisubclass);

          if(isDefined(aitype)) {
            if(isaitypenamevalid(aitype)) {
              return true;
            }
          }
        }
      }
    }
  }

  return false;
}

function function_748dd662235c0bf() {
  if(self._blackboard.var_a7ac06c0829177ee) {
    self.var_2ac5b8bd5935b217 = 1;
  }

  if(!utility::ent_flag_exist("register_emergence_spawning_settings_through_death_completed")) {
    utility::ent_flag_set("pre_init_enable_emergence_spawning_through_death_bypass_round_restrictions");
  }
}

function function_341313cbbc642e59(var_f6c06c22a8f759eb) {
  if(self._blackboard.var_a7ac06c0829177ee && !self._blackboard.var_1499c965638cbfd7) {
    if(!utility::ent_flag_exist("post_host_spawn_enable_emergence_spawning_through_death_finished")) {
      utility::ent_flag_set("post_host_spawn_enable_emergence_spawning_through_death_finished");
    }

    if(var_f6c06c22a8f759eb) {
      self._blackboard.var_1499c965638cbfd7 = 1;
    } else {
      thread function_c6734cfadc759cd7();
    }
  }

  if(self._blackboard.var_7ee6e625fa8c93d3) {
    thread function_d353673637b4a0e9();
  }
}

function function_80623a2279a4d888(params) {
  if(self._blackboard.var_a7ac06c0829177ee) {
    thread function_6d1cec596dab9468();
  }

  if(self._blackboard.var_7ee6e625fa8c93d3) {
    self notify(#"hash_a9144161bdf77055");

    if(utility::ent_flag_exist("emergence_spawning_through_evolution_starting")) {
      utility::ent_flag_clear("emergence_spawning_through_evolution_starting");
    }

    utility::function_32b24db3127bff40("transform", "transform_off");
    self.var_37c2843f53972526 = undefined;
  }
}

function function_be219a31cf6b00e1(value, var_c2046153af2b2d64, var_9415ad73db383876 = 0) {
  if(!self._blackboard.var_a7ac06c0829177ee && !self._blackboard.var_7ee6e625fa8c93d3) {
    return;
  }

  if(!var_9415ad73db383876) {
    var_809e989a604b00e8 = self function_f398d739dc0cd5c3();

    foreach(aisubclass in var_809e989a604b00e8) {
      if(!isDefined(level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass])) {
        return;
      }
    }
  }

  if(isDefined(self._blackboard.var_a7ac06c0829177ee)) {
    self._blackboard.var_48a1f339d41c8986 = value;

    if(var_c2046153af2b2d64) {
      if(self._blackboard.onTheWall) {
        thread function_2849c1fb1cefdd14();
      } else {
        self.var_a13bed1ac47e1b2c = 1;
        self.noragdoll = 1;
        self kill();
      }
    }
  }

  if(self._blackboard.var_7ee6e625fa8c93d3 && value) {
    thread function_c7731ce0bfcc88cd(var_c2046153af2b2d64);
  }
}

function function_efc0cf237cec322b(dist) {
  if(function_6a07eec097405176()) {
    self._blackboard.var_436257e172a228a7 = dist;
  }
}

function function_cc83d10b65f73ee(seconds) {
  if(function_6a07eec097405176()) {
    self._blackboard.var_5d7a0203e35cff2f = utility::function_4b74c15943231980(seconds);
  }
}

function function_6a07eec097405176() {
  return self._blackboard.var_a7ac06c0829177ee || self._blackboard.var_c5cb1817f727c385;
}

function function_2cc7b958a83d151b(id, var_dc455978ffd98d95) {
  self.var_813122b42467de81[id] = var_dc455978ffd98d95;
}

function function_6ced86fc637eb406(id, var_dc455978ffd98d95) {
  if(isDefined(self.var_813122b42467de81[id])) {
    var_dc455978ffd98d95 = undefined;
  }
}

function function_61c4aec85295529b(var_f26173e0c54a01dc) {
  self.var_added0a92cafdb88[self.var_added0a92cafdb88.size] = var_f26173e0c54a01dc;
}

function function_98df4a8d9e655438(var_56538651e1c1b3dd) {
  foreach(var_f26173e0c54a01dc in var_56538651e1c1b3dd) {
    self.var_added0a92cafdb88[self.var_added0a92cafdb88.size] = var_f26173e0c54a01dc;
  }
}

function function_a746a1dd617df204(value) {
  if(isDefined(self._blackboard.var_a7ac06c0829177ee)) {
    self.var_5383a40cc937dbd1 = value;
  }

  if(!utility::ent_flag_exist("register_emergence_spawning_settings_through_death_completed")) {
    utility::ent_flag_set("pre_init_enable_emergence_spawning_through_death_percentage_changed");
  }
}

function function_6a0536e5611ef9e4(value) {
  if(isDefined(self._blackboard.var_a7ac06c0829177ee)) {
    self.var_5383a40cc937dbd1 = value ?? self.var_5383a40cc937dbd1;
    thread function_2f0f2cbcbdc33995();
  }
}

function function_98a2fef10c7a270d() {
  return istrue(self._blackboard.var_a7ac06c0829177ee);
}

function function_7922b2bb1359d329() {
  return self._blackboard.var_a7ac06c0829177ee && self._blackboard.var_1499c965638cbfd7;
}

function function_a6f77ab5aeefaa75(params) {
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 3);

  if(function_7922b2bb1359d329()) {
    function_80623a2279a4d888();
  }
}

function private function_cb2c94e45a4dde76(var_65031210c3b1299b) {
  self endon(#"death");
  self.var_added0a92cafdb88 = [];
  self._blackboard.var_a7ac06c0829177ee = 1;
  self._blackboard.var_48a1f339d41c8986 = 0;

  if(!self.var_c08bad902c1d1dfd) {
    self.var_5383a40cc937dbd1 = getdvarfloat(@ "hash_dbba9a86b67e3e41", var_65031210c3b1299b.var_5383a40cc937dbd1);
  }

  thread function_6e92378b2375876d();
  callback::add("on_zombie_ai_killed", &function_c7c1afbb929b8c9e);
  utility::function_c8aa9ca39ac53bd0(["zombie_asm_init_finished", "emergence_spawning_mapping_created", "post_host_spawn_enable_emergence_spawning_through_death_finished"]);
  utility::ent_flag_wait_or_timeout("pre_init_enable_emergence_spawning_through_death_percentage_changed", 2);

  if(function_5b6b730e9f21cb98(namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin))) {
    var_543bd011b15f2b0d = randomfloat(100);

    if(var_543bd011b15f2b0d <= self.var_5383a40cc937dbd1) {
      self._blackboard.var_1499c965638cbfd7 = 1;
    } else {
      self._blackboard.var_1499c965638cbfd7 = 0;
      utility::ent_flag_set("roll_for_emergence_spawning_through_death_failed");
    }
  } else {
    self._blackboard.var_1499c965638cbfd7 = 0;
  }

  utility::ent_flag_set("register_emergence_spawning_settings_through_death_completed");
}

function private function_c6734cfadc759cd7() {
  self endon(#"death");
  utility::ent_flag_wait("register_emergence_spawning_settings_through_death_completed");

  if(utility::ent_flag_exist("roll_for_emergence_spawning_through_death_failed")) {
    self._blackboard.var_1499c965638cbfd7 = 0;
    return;
  }

  self._blackboard.var_1499c965638cbfd7 = 1;
}

function private function_2f0f2cbcbdc33995() {
  self endon(#"death");
  utility::ent_flag_wait("register_emergence_spawning_settings_through_death_completed");

  if(function_5b6b730e9f21cb98(namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin))) {
    var_543bd011b15f2b0d = randomfloat(100);

    if(var_543bd011b15f2b0d <= self.var_5383a40cc937dbd1) {
      self._blackboard.var_1499c965638cbfd7 = 1;

      if(utility::ent_flag_exist("roll_for_emergence_spawning_through_death_failed")) {
        utility::ent_flag_clear("roll_for_emergence_spawning_through_death_failed");
      }
    } else {
      self._blackboard.var_1499c965638cbfd7 = 0;

      if(!utility::ent_flag_exist("roll_for_emergence_spawning_through_death_failed")) {
        utility::ent_flag_set("roll_for_emergence_spawning_through_death_failed");
      }
    }

    return;
  }

  self._blackboard.var_1499c965638cbfd7 = 0;
}

function private function_6e92378b2375876d() {
  self endon(#"terminate_death_thread");
  self waittill(#"hash_fd0e58b5ad0abc98");
  self.var_a13bed1ac47e1b2c = 1;
}

function private function_6d1cec596dab9468() {
  self endon(#"death");

  if(self._blackboard.var_a7ac06c0829177ee && self._blackboard.var_1499c965638cbfd7) {
    if(isalive(self)) {
      utility::ent_flag_wait("post_host_spawn_enable_emergence_spawning_through_death_finished");
    }

    self._blackboard.var_1499c965638cbfd7 = 0;
  }
}

function private function_c7c1afbb929b8c9e(params) {
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 3);

  if(function_7922b2bb1359d329()) {
    var_eff46547d44da942 = 0;

    if(self.var_65522105f3bdca37 || isDefined(self.var_bd22ba6c600a23a3) || self.Annihilated || self.forceannihilate || self.var_48960fedb514aedd) {
      var_eff46547d44da942 = 1;
    } else if(ai::should_do_immediate_ragdoll()) {
      var_eff46547d44da942 = 1;
    } else {
      var_f63fbab1d2efe396 = params.eattacker.currentprimaryweapon;

      if(isDefined(var_f63fbab1d2efe396) && function_ec5e321fe43d2fc(var_f63fbab1d2efe396)) {
        var_eff46547d44da942 = 1;
      }
    }

    var_809e989a604b00e8 = self function_f398d739dc0cd5c3();

    foreach(aisubclass in var_809e989a604b00e8) {
      if(!isDefined(level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass])) {
        var_eff46547d44da942 = 1;
        break;
      }
    }

    if(var_eff46547d44da942) {
      function_80623a2279a4d888();
    }

    self function_70fe9fc796b94a64();
  }
}

function private function_2849c1fb1cefdd14() {
  self endon(#"death");
  self._blackboard.var_89af3e0b1e21175 = 1;

  while(self._blackboard.onTheWall) {
    waitframe();
  }

  self.var_a13bed1ac47e1b2c = 1;
  self.noragdoll = 1;
  self kill();
}

function function_446d9dac4b264ff1(value) {
  if(isDefined(self.var_c5cb1817f727c385)) {
    self.var_d2bf06613fb462fa = value;
  }
}

function function_dc1347520c095e22(seconds) {
  if(isDefined(self.var_a2382de1a0db3a3b)) {
    self.var_a2382de1a0db3a3b = seconds;
  }
}

function function_a3caa835e90cae28(seconds) {
  if(isDefined(self.var_93ceea3a043c8451)) {
    self.var_93ceea3a043c8451 = seconds;
  }
}

function private function_6d88bb886591529d(var_65031210c3b1299b) {
  self._blackboard.var_7ee6e625fa8c93d3 = 1;
  self._blackboard.var_5f2c4e295aea3c41 = 0;
  self.var_d2bf06613fb462fa = var_65031210c3b1299b.var_c7cf68fc0d068e86;
  self.var_a2382de1a0db3a3b = var_65031210c3b1299b.var_a2382de1a0db3a3b;
  self.var_93ceea3a043c8451 = var_65031210c3b1299b.var_93ceea3a043c8451;
  callback::add("on_turned", &function_80623a2279a4d888);
}

function private function_d353673637b4a0e9() {
  self endon(#"death");
  self endon(#"hash_a9144161bdf77055");

  while(true) {
    self.var_37c2843f53972526 = gettime();
    wait self.var_a2382de1a0db3a3b;
    thread function_35980a6fa5206c83();
  }
}

function private function_35980a6fa5206c83() {
  self endon(#"death");
  self endon(#"hash_a9144161bdf77055");
  var_8f94892f2f318ecd = randomfloat(100);
  self notify(#"roll_for_evolution", var_8f94892f2f318ecd);
  var_6910e6ddc7c1c955 = getdvarfloat(@ "hash_ca90eab9b5e255f2", self.var_d2bf06613fb462fa);

  if(var_8f94892f2f318ecd <= var_6910e6ddc7c1c955 && !utility::ent_flag_exist("emergence_spawning_through_evolution_starting")) {
    utility::ent_flag_set("emergence_spawning_through_evolution_starting");
    utility::function_32b24db3127bff40("transform", "transform_tell");
    wait self.var_93ceea3a043c8451;
    self._blackboard.var_5f2c4e295aea3c41 = 1;

    if(self._blackboard.onTheWall) {
      self._blackboard.var_89af3e0b1e21175 = 1;
    }

    self waittill(#"hash_bc30cfabddeadb21");
    self.var_a13bed1ac47e1b2c = 1;
    self.noragdoll = 1;
    self function_70fe9fc796b94a64();
    self kill();
  }
}

function private function_c7731ce0bfcc88cd(var_ef0910b696aaaa4a) {
  self endon(#"death");
  self endon(#"hash_a9144161bdf77055");

  if(isDefined(self._blackboard.var_7ee6e625fa8c93d3)) {
    if(!var_ef0910b696aaaa4a) {
      utility::function_32b24db3127bff40("transform", "transform_tell");
      wait self.var_93ceea3a043c8451;
    }

    self._blackboard.var_5f2c4e295aea3c41 = 1;

    if(self._blackboard.onTheWall) {
      self._blackboard.var_89af3e0b1e21175 = 1;
    }

    self waittill(#"hash_bc30cfabddeadb21");
    self.var_a13bed1ac47e1b2c = 1;
    self.noragdoll = 1;
    self function_70fe9fc796b94a64();
    self kill();
  }
}

function private function_172f1f946e9646e9(var_d4e786d76c6edbd7) {
  foreach(var_1173a89a4780b2d1 in var_d4e786d76c6edbd7) {
    self function_9c1822af4beaa820(var_1173a89a4780b2d1.aisubclass);
  }
}

function private function_1477bf949abebc1b(params) {
  if(!isDefined(params.body)) {
    return;
  }

  if(self.var_added0a92cafdb88.size > 0) {
    var_6d0184a7adaeee0c = [];

    foreach(var_8bb8b3aff1945cae in self.var_added0a92cafdb88) {
      var_6d0184a7adaeee0c[var_6d0184a7adaeee0c.size] = var_8bb8b3aff1945cae;
    }
  }

  if(isDefined(self.var_813122b42467de81)) {
    var_813122b42467de81 = self.var_813122b42467de81;
  }

  var_294ccb624bdc0c79 = "";

  if(self._blackboard.var_a7ac06c0829177ee) {
    var_294ccb624bdc0c79 = "spawned_from_emergence_through_death";
  } else if(self._blackboard.var_7ee6e625fa8c93d3) {
    var_294ccb624bdc0c79 = "spawned_from_emergence_through_evolution";
  }

  params.body waittill(#"emergence_spawn", alias, tag, var_69fffd9a7ce5d05d);

  if(!isDefined(var_69fffd9a7ce5d05d)) {
    return;
  }

  aitypes = function_b3988325430ce242(var_69fffd9a7ce5d05d);

  if(!isDefined(aitypes)) {
    return;
  }

  if(isDefined(var_6d0184a7adaeee0c)) {
    foreach(var_8bb8b3aff1945cae in var_6d0184a7adaeee0c) {
      [[var_8bb8b3aff1945cae]](params.body, var_69fffd9a7ce5d05d);
    }
  }

  spawnangles = params.body gettagangles(tag);
  zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitypes, params.body.origin, spawnangles, params.body.team);

  if(isDefined(zombie)) {
    zombie.var_b88c60078c599375 = 1;
    zombie notify(var_294ccb624bdc0c79);
    zombie thread namespace_9d8e359c3b1041e5::animscripted_sharedfunc(alias, alias, params.body.origin, spawnangles, "spawn_animating");
    zombie linkTo(params.body, "tag_origin");
    zombie utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 3);

    if(zombie function_5b6b730e9f21cb98(namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(zombie.origin))) {
      zombie function_341313cbbc642e59();
    }

    params = spawnStruct();

    if(isDefined(var_813122b42467de81)) {
      params.var_dc455978ffd98d95 = var_813122b42467de81;
    }

    zombie callback::callback("spawned_from_emergence", params);
  }
}

function function_ad6239ec867c5cce() {
  devgui::function_502a7d5e4d9dfa5b("<dev string:x98>", "<dev string:xd0>", &function_604d788289249a83, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf8>", "<dev string:x13e>", &function_b7886356c34986e4, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16a>", "<dev string:x1ba>", &function_d4d5afcc5faa230f, 1);
}

function private function_604d788289249a83() {
  zombies = getaispeciesarray("<dev string:x1f0>", "<dev string:x1f4>");
  var_88f817d755d2b49c = utility::get_array_of_closest(level.players[0].origin, zombies)[0];

  if(!isalive(var_88f817d755d2b49c)) {
    return;
  }

  if(!var_88f817d755d2b49c._blackboard.var_a7ac06c0829177ee) {
    return;
  }

  var_88f817d755d2b49c function_be219a31cf6b00e1(!var_88f817d755d2b49c._blackboard.var_48a1f339d41c8986);
}

function private function_b7886356c34986e4() {
  zombies = getaispeciesarray("<dev string:x1f0>", "<dev string:x1f4>");
  var_88f817d755d2b49c = utility::get_array_of_closest(level.players[0].origin, zombies)[0];

  if(!isalive(var_88f817d755d2b49c)) {
    return;
  }

  if(!var_88f817d755d2b49c._blackboard.var_7ee6e625fa8c93d3) {
    return;
  }

  if(var_88f817d755d2b49c getscriptablepartstate("<dev string:x1fb>", 1) == "<dev string:x205>") {
    var_88f817d755d2b49c function_80623a2279a4d888();
    return;
  }

  var_88f817d755d2b49c function_be219a31cf6b00e1(1);
}

function private function_d4d5afcc5faa230f() {
  var_9778e16196eea630 = (1, 0, 0);
  var_7b93b2cd5eaf0c54 = (1, 1, 0);
  var_43cb95fce7cf58ac = (0, 1, 0);
  zombies = getaispeciesarray("<dev string:x1f0>", "<dev string:x1f4>");
  var_88f817d755d2b49c = utility::get_array_of_closest(level.players[0].origin, zombies)[0];

  while(true) {
    if(!(isDefined(var_88f817d755d2b49c) && isDefined(var_88f817d755d2b49c._blackboard.var_7ee6e625fa8c93d3))) {
      return;
    }

    if(var_88f817d755d2b49c getscriptablehaspart("<dev string:x1fb>") && var_88f817d755d2b49c getscriptablepartstate("<dev string:x1fb>", 1) != "<dev string:x205>") {
      level debug::function_298a6c4895b8935d((200, 800, 0));

      if(isDefined(var_88f817d755d2b49c.var_37c2843f53972526)) {
        var_18adf5d8db52dd66 = var_88f817d755d2b49c.var_a2382de1a0db3a3b - utility::function_6f5d2e1f1ff70482(gettime() - var_88f817d755d2b49c.var_37c2843f53972526);

        if(var_18adf5d8db52dd66 <= 0) {
          var_88f817d755d2b49c waittill(#"roll_for_evolution", var_8f94892f2f318ecd);
          level debug::function_9de8db536c079b2d();
          var_d906a13273ba0450 = 0;

          if(var_8f94892f2f318ecd > var_88f817d755d2b49c.var_d2bf06613fb462fa) {
            while(var_d906a13273ba0450 <= 100) {
              level debug::function_298a6c4895b8935d((200, 800, 0));
              level debug::function_ce323c1a383e915("<dev string:x214>" + var_8f94892f2f318ecd + "<dev string:x226>" + var_88f817d755d2b49c.var_d2bf06613fb462fa + "<dev string:x231>", var_7b93b2cd5eaf0c54);
              level debug::function_9de8db536c079b2d();
              waitframe();
              var_d906a13273ba0450++;
            }

            continue;
          } else {
            while(var_d906a13273ba0450 <= 100) {
              level debug::function_298a6c4895b8935d((200, 800, 0));
              level debug::function_ce323c1a383e915("<dev string:x245>", var_43cb95fce7cf58ac);
              level debug::function_9de8db536c079b2d();
              waitframe();
              var_d906a13273ba0450++;
            }

            continue;
          }
        } else {
          level debug::function_ce323c1a383e915("<dev string:x268>" + var_18adf5d8db52dd66, var_9778e16196eea630);
        }
      } else {
        level debug::function_ce323c1a383e915("<dev string:x292>", var_9778e16196eea630);
      }

      level debug::function_9de8db536c079b2d();
    }

    waitframe();
  }
}

# /