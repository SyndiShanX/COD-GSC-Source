/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6676d13bfa27d4e.gsc
*********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\mp\zm\systems\zm_ncfdpedestal.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\systems\zm_rabbithole.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\common\equipment\c4.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_phone.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\augments\aether_shroud_augments.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment;

#namespace namespace_b390e22c7dc9296e;

function private autoexec __init__system__() {
  system::register(#"hash_36fb98a159fa110a", undefined, undefined, &init);
}

function private init() {
  if(!getdvarint(@ "hash_4564bbcd614eb648", 0)) {
    return;
  }

  if(level zm_quest::function_b0a5181ebe7bb905()) {
    return;
  }

  level callback::add(#"player_connect", &on_player_connect);

  if(!getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    level utility::flag_wait_or_timeout("rh_validation_set", 120);
  }

  if(!level.var_addeeb62309a41c6 && !getdvarint(@ "hash_7ae1c9d5cf785e78", 0)) {
    return;
  }

  level thread namespace_128f3789a284c822::function_5b9514e060bb4725();
  level._effect[#"toy_trail"] = loadfxasset("vfx_t10_gameplay_zm_loot_trail_rare");
  level._effect[#"hash_5647c740e94c72f2"] = loadfxasset("vfx_sat_zm_scarab_float_platform_spawn");

  function_ec1e97dc4ffbb2e7();

  level utility::flag_wait("zm_quest_initialized");
  level thread function_d98489584fc89a04();
  function_871eb15e0f3709b3();
}

function private on_player_connect(params) {
  if(zm_save::function_1dda3554974a999e()) {
    if(self.var_e8b776e9698cb857) {
      level.var_e8b776e9698cb857 = 1;
    }
  }

  level utility::flag_set("super_ee_save_check");
}

function function_871eb15e0f3709b3() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("super_ee_save_check");

  if(level.var_e8b776e9698cb857) {
    level utility::flag_set("rh_to_pic");
    return;
  }

  level utility::flag_wait("wanna_wingo_eh");
  level callback::add("on_grapple_pulling_start", &function_273d8d28b94453a7);
  level.var_77191c4f288ac207 = utility::getStructArray("ll_rh", "targetname");
  var_4a0385be195cf879 = utility::array_random(level.var_77191c4f288ac207);
  level.var_416256fee7d3eb8a = spawn("script_model", var_4a0385be195cf879.origin);
  level.var_416256fee7d3eb8a.angles = var_4a0385be195cf879.angles;
  level.var_416256fee7d3eb8a setscale(5);
  level.var_416256fee7d3eb8a setModel("t10_debris_rusty_metal_lock_01");
  level.var_416256fee7d3eb8a thread function_82afde8a7b6eba3d(1, 5);
}

function function_82afde8a7b6eba3d(bobspeed, height) {
  self endon(#"death");
  self endon(#"hash_97086f57dd051369");
  level endon(#"game_ended");
  self movez(height, 0.1);
  self waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    self movez(height * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    move_dir *= -1;
  }
}

function function_d98489584fc89a04() {
  level.var_9989f6984bfc467c = [];
  level.var_9989f6984bfc467c = getEntArray("zm_movplat_rh", #targetname);
  level.var_1e72ecfc5f237e3d = getEntArray("zm_vert_movplat_rh", #targetname);

  if(level.var_9989f6984bfc467c.size == 0) {
    return;
  }

  foreach(platform in level.var_9989f6984bfc467c) {
    platform hide();
    platform.starting_origin = platform.origin;

    if(platform.script_noteworthy == "final_plat") {
      level.final_plat = platform;
      platform.var_1b8d7fad0496700d = 1;
      level.final_plat.start_origin = level.final_plat.origin;
    }
  }

  foreach(platform in level.var_1e72ecfc5f237e3d) {
    platform hide();
  }

  level thread function_2b1fa1079f3d3e5d();
  level.var_91bed5636f5f050d = getEntArray("m_pltfm_vlm_rh", "targetname");
  var_bc45d2d32752059 = getEntArray("movplat_rh_clip", "targetname");
  var_850a68fff4bebd40 = getEnt("movplat_rh_slipclip", "targetname");
  var_c4ba279d40141d5b = getEntArray("wb_rh_clip", "targetname");
  var_4d322962cfc6c74d = getEntArray("vertplat_rh_clip", "targetname");

  foreach(v in level.var_91bed5636f5f050d) {
    owner = function_47c86977a18df38b(level.var_9989f6984bfc467c, v.origin, 200);

    if(!owner) {
      owner = function_47c86977a18df38b(level.var_1e72ecfc5f237e3d, v.origin, 200);
    }

    v enablelinkTo();
    v linkTo(owner);
    v.var_9fdd2673a48332d0 = owner;
    owner.var_9a9bc52c5e2db333 = v;
    owner.var_fd1c051943958fd3 = owner.origin + (0, 0, 20);
    owner.var_918464e0d5bece97 = owner.origin - (0, 0, 20);
  }

  foreach(clip in var_bc45d2d32752059) {
    owner = function_b21056d585c710d(level.var_9989f6984bfc467c, clip.origin, 1000);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    owner.var_59f931d3a85c740f = clip;
    clip notsolid();
  }

  foreach(clip in var_c4ba279d40141d5b) {
    owner = function_b21056d585c710d(level.var_1e72ecfc5f237e3d, clip.origin, 1000);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    owner.var_7bde685b17de0685 = clip;
    owner.var_fd1c051943958fd3 = owner.origin + (0, 0, 40);
    owner.var_918464e0d5bece97 = owner.origin - (0, 0, 40);
    clip notsolid();
  }

  foreach(clip in var_4d322962cfc6c74d) {
    owner = function_b21056d585c710d(level.var_1e72ecfc5f237e3d, clip.origin, 1000);
    clip enablelinkTo();
    clip linkTo(owner);
    clip.var_9fdd2673a48332d0 = owner;
    owner.var_fb9875a359640c31 = clip;
    clip notsolid();
  }

  owner = function_b21056d585c710d(level.var_9989f6984bfc467c, var_850a68fff4bebd40.origin, 1000);
  var_850a68fff4bebd40 enablelinkTo();
  var_850a68fff4bebd40 linkTo(owner);
  var_850a68fff4bebd40.var_9fdd2673a48332d0 = owner;
  owner.var_954e28ef2b10ad82 = var_850a68fff4bebd40;
  var_850a68fff4bebd40 notsolid();

  foreach(v in level.var_91bed5636f5f050d) {
    if(v.var_9fdd2673a48332d0.targetname == "zm_vert_movplat_rh") {
      level.var_91bed5636f5f050d = arrayremove(level.var_91bed5636f5f050d, v);
    }
  }
}

function function_7a10f9b8873021e9() {
  level endon(#"game_ended");
  level endon(#"hash_31a3f5416416ca8f");
  self endon(#"hash_f8e5180a7d67070e");

  while(true) {
    foreach(player in level.players) {
      if(player istouching(self)) {
        player.var_b849f592d8c6bc4a = 1;
        player.touching_platform = self;
        break;
      }
    }

    if(self.var_8d4db722d63090b) {
      if(!self.var_9fdd2673a48332d0.var_6f94844477c699f1) {
        function_8d748791ae0942c();
      }
    } else {
      foreach(player in level.players) {
        if(player.touching_platform == self) {
          thread function_9bbe800f4324198d(player);
        }
      }
    }

    waitframe();
  }
}

function function_9bbe800f4324198d(player) {
  level endon(#"game_ended");
  self endon(#"hash_e55adb2ac7971ca9");
  player.var_b849f592d8c6bc4a = 1;
  player.touching_platform = self;
  self.var_8d4db722d63090b = 1;

  if(player.var_b849f592d8c6bc4a && self.var_9fdd2673a48332d0.var_1b8d7fad0496700d && !level utility::flag("final_plat_rotated")) {
    wait 3;
    self.var_9fdd2673a48332d0 notify(#"hash_3c7173c457ea7c0a");
    self.var_9fdd2673a48332d0 thread function_27c8f06d0b7e4d04();
    player.var_b849f592d8c6bc4a = 0;
    player.touching_platform = undefined;
    level utility::flag_set("final_plat_rotated");
    self.var_8d4db722d63090b = 0;
    return;
  }

  if(!self.var_9fdd2673a48332d0.dropping && !self.var_9fdd2673a48332d0.var_1b8d7fad0496700d) {
    wait 5;
    self.var_9fdd2673a48332d0 notify(#"hash_3c7173c457ea7c0a");
    self notify(#"hash_f8e5180a7d67070e");
    self.var_9fdd2673a48332d0 thread function_53118cb3c447d0a1();
    player.var_b849f592d8c6bc4a = 0;
    player.touching_platform = undefined;
    self.var_8d4db722d63090b = 0;
  }
}

function function_53118cb3c447d0a1() {
  level endon(#"game_ended");
  self endon(#"hash_2d6b4b64669d115");
  utility::do_jitter(5, 5, 1, 1, 1);
  self.dropping = 1;
  self movez(-500, 0.5);
  self playSound(#"hash_2c41f1d3ee843cfd");
  self playLoopSound(#"hash_ef0b96815c4acd43");
  self.var_6f94844477c699f1 = 1;
  self waittill(#"movedone");
  self.dropping = 0;
  playFXOnTag(level._effect[#"hash_5647c740e94c72f2"], self, "tag_origin");
  self hide();
  self.var_59f931d3a85c740f notsolid();
  self stoploopsound();
  self playSound(#"hash_2c7f7dcfa6116ec4");
  wait 6;
  thread function_5b94cd1ee31bbffb();
  self playSound(#"hash_2c41f1d3ee843cfd");
  self playLoopSound(#"hash_ef0b96815c4acd43");
  wait 1;
  self stoploopsound();
  self playSound(#"hash_2c7f7dcfa6116ec4");
  self.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
  self.var_6f94844477c699f1 = 0;
  self.var_9a9bc52c5e2db333 thread function_7a10f9b8873021e9();
}

function function_5b94cd1ee31bbffb() {
  level endon(#"game_ended");
  self notify(#"hash_36a0dff7f34000e4");
  self.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
  self movez(-500, 0.5);
  self waittill(#"movedone");

  if(!self.hide) {
    playFXOnTag(level._effect[#"hash_5647c740e94c72f2"], self, "tag_origin");
    self show();
    self.var_59f931d3a85c740f solid();
    thread function_87a166fb93ffbeef();
    self stoploopsound();
    self playSound(#"hash_2c7f7dcfa6116ec4");
  }
}

function function_27c8f06d0b7e4d04() {
  level endon(#"game_ended");
  self endon(#"hash_2d6b4b64669d115");
  wait 2;
  self.starting_angles = self.angles;
  self rotateby((75, 0, 0), 1);
  thread function_25ac9d7a6ea3abe0(1);
  self playSound(#"hash_2c41f1d3ee843cfd");
  self playLoopSound(#"hash_ef0b96815c4acd43");
  wait 0.5;

  if(level.toy_box) {
    level.toy_box unlink();
    level thread function_e155be6fb74f2acd();
  }

  self.var_6f94844477c699f1 = 1;
  self waittill(#"rotatedone");
  self stoploopsound();
  self playSound(#"hash_2c7f7dcfa6116ec4");
  self.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
  self.var_6f94844477c699f1 = 0;
  level waittill(#"hash_2d6b4b64669d115");
  thread function_c493b0d951f55c0a();
}

function function_25ac9d7a6ea3abe0(var_5bd9b6a6a6a5d2a0) {
  level endon(#"game_ended");

  if(var_5bd9b6a6a6a5d2a0) {
    if(self.var_954e28ef2b10ad82) {
      self.var_954e28ef2b10ad82 solid();
    }

    return;
  }

  if(self.var_954e28ef2b10ad82) {
    self.var_954e28ef2b10ad82 notsolid();
  }
}

function function_87a166fb93ffbeef() {
  level endon(#"game_ended");
  self endon(#"hash_3c7173c457ea7c0a");
  wait randomfloat(2);

  while(true) {
    self moveTo(self.var_fd1c051943958fd3, 5, 1, 1);
    self waittill(#"movedone");
    self moveTo(self.var_918464e0d5bece97, 5, 1, 1);
    self waittill(#"movedone");
  }
}

function function_2b1fa1079f3d3e5d() {
  level endon(#"game_ended");

  for(i = 0; i < level.var_9989f6984bfc467c.size; i++) {
    level.var_9989f6984bfc467c[i] rotateYaw(15 * i, 0.05);
    wait 0.1;
    level.var_9989f6984bfc467c[i].start_angles = level.var_9989f6984bfc467c[i].angles;
  }
}

function function_8d748791ae0942c() {
  var_87e43a7971e42fb = 0;

  foreach(player in level.players) {
    if(player istouching(self)) {
      var_87e43a7971e42fb = 1;
      break;
    }

    if(self == player.touching_platform) {
      player.var_b849f592d8c6bc4a = 0;
      player.touching_platform = undefined;
    }
  }

  if(var_87e43a7971e42fb == 0) {
    self.var_8d4db722d63090b = 0;
    self notify(#"hash_e55adb2ac7971ca9");
  }
}

function function_c493b0d951f55c0a() {
  level endon(#"game_ended");
  self notify(#"hash_2d6b4b64669d115");
  self.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
  self rotateTo(self.starting_angles, 1);
  wait 1;
  self hide();
  self moveTo(level.final_plat.start_origin, 0.1);
  self.var_59f931d3a85c740f notsolid();
  thread function_25ac9d7a6ea3abe0(0);
  level utility::flag_clear("final_plat_rotated");
}

function function_8bacd3ca9120538d(bobspeed, height) {
  self endon(#"death");
  level endon(#"game_ended");
  self movez(height, 0.1);
  self waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    self movez(height * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    self waittill(#"movedone");
    move_dir *= -1;
  }
}

function function_273d8d28b94453a7(params) {
  if(level utility::flag("dance_vote_in_progress") || level utility::flag("dance_off_in_progress") || level utility::flag("start_br_vote")) {
    return;
  }

  var_95334d6a5cbafeef = self getgrappletargetentity();

  if(var_95334d6a5cbafeef.model == "t10_debris_rusty_metal_lock_01") {
    level callback::remove("on_grapple_pulling_start", &function_273d8d28b94453a7);
    var_5f420050486809d9 = utility::getStruct("portal_1a", "script_noteworthy");
    function_38ea40802d9e7436();

    foreach(player in level.var_4d2b72d87bc67e03) {
      player playlocalsound(#"hash_f2d861cf39962c61");
      level thread utility::fadetoblackforplayer(player, 1, 3);
      level thread zm_fasttravel::function_cbb08198e7c84adf(var_5f420050486809d9, player, undefined, undefined, 1);
      player val::set("rh_trial_active", "killstreaks", 0);
      level thread zm_sat_scarab_phone::function_e31fd04f8a18de90();
      wait 1;
      level thread utility::fadetoblackforplayer(player, 0);
      ref = player equipment_mp::getcurrentequipment("secondary");

      if(ref == "equip_grappling_hook" || ref == "equip_grappling_hook_upgraded") {
        player equipment_mp::takeequipment("secondary");
      }

      utility::function_32b24db3127bff40("grappling_hook_speed_cam", "off");
      player thread namespace_baeab8c4ae88f2f::function_24702cb9e8d5e4ff();
    }

    level utility::flag_set("rh_trial_active");
    level.toy_box = namespace_128f3789a284c822::function_d902352298809623("tb_roll");
    level.toy_box.aether = 1;
    level.var_5b515ea304ec3599 = spawn("script_model", utility::getStruct("tb_roll", "targetname").origin);
    level.var_5b515ea304ec3599.angles = utility::getStruct("tb_roll", "targetname").angles;
    level.var_5b515ea304ec3599 setModel("reveal::sat_zm_toy_chest_rh_fxanim_at");
    level.var_5b515ea304ec3599 utility::function_7c10ea82c1e305b8("anim", "close_fast");
    level.var_5b515ea304ec3599 utility::function_7c10ea82c1e305b8("fx", "off");
    wait 0.5;
    level.var_416256fee7d3eb8a delete();
    level.var_5b515ea304ec3599 linkTo(level.toy_box, "tag_origin");
    level.toy_box linkTo(level.final_plat, "tag_origin");
    level thread function_f446ba5071541772();
    level waittill(#"player_do_fasttravel");
    level thread defend_timer();
    function_a1d092a894c7db0();
  }
}

function function_38ea40802d9e7436() {
  level.var_4d2b72d87bc67e03 = level.players;

  foreach(player in level.players) {
    if(!isalive(player) || player utility::ent_flag("consume_fruit_scene_in_prog") || player utility::ent_flag("WW_PLAYER_IN_A_P_SPACE") || istrue(player.var_c6d48777fc700ed8) || player utility::ent_flag("black_room_visited")) {
      level.var_4d2b72d87bc67e03 = arrayremove(level.var_4d2b72d87bc67e03, player);
    }
  }
}

function function_e155be6fb74f2acd() {
  var_cba7166ff7bf9646 = utility::getStruct("tb_final", "script_noteworthy");
  level thread function_1bf83dd6a18b22cf(var_cba7166ff7bf9646);
  level.toy_box moveTo(var_cba7166ff7bf9646.origin, 1);
  wait 2;
  level.var_d4df9c17a8097b7c = zm_quest::function_91f9590e98d57ff6(level.toy_box.origin, &function_85ae681c8c083dd0, &function_851c146b4db9eaca, "small");
}

function function_1bf83dd6a18b22cf(struct) {
  level.toy_box rotateTo(struct.angles, 1);
}

function function_f446ba5071541772() {
  foreach(platform in level.var_9989f6984bfc467c) {
    platform.hide = 0;
    platform.var_59f931d3a85c740f solid();
    platform show();
    platform thread function_87a166fb93ffbeef();
  }

  foreach(platform in level.var_1e72ecfc5f237e3d) {
    platform.hide = 0;
    platform.var_7bde685b17de0685 solid();
    platform.var_fb9875a359640c31 solid();
    platform show();
    platform thread function_87a166fb93ffbeef();
  }

  foreach(v in level.var_91bed5636f5f050d) {
    v thread function_7a10f9b8873021e9();
  }
}

function function_a1d092a894c7db0() {
  zm_round_spawning::function_b1aacaee86092345(1, "rh_trial began");
  level thread zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 0, 1, 1, 0, undefined);
  level.var_86f0228ce21488ad = gettime() + function_4ddd86bdf110f1dc() * 1000;

  foreach(player in level.var_4d2b72d87bc67e03) {
    player setclientomnvar("ui_zm_echo_portal_timer_vis", 1);
    player setclientomnvar("ui_zm_echo_portal_time", level.var_86f0228ce21488ad);
    player setclientomnvar("ui_zm_echo_portal_timer_string_index", getlocstringindex(&"ZM_SAT_RH/QUEST_RH_S_TB"));
  }

  wait 3;
  level thread overlord::playconversation(hashcat(#"hash_ac9ee62f96303823", randomintrange(1, 4)));
}

function private defend_timer() {
  level endon(#"rh_trial_complete");
  level endon(#"game_ended");
  var_e97ea6667652ae08 = function_4ddd86bdf110f1dc() * 1000;
  var_427b3d2c2f8fb546 = gettime();

  do {
    time_passed = gettime() - var_427b3d2c2f8fb546;
    wait 1;
  }
  while(time_passed < var_e97ea6667652ae08);

  foreach(player in level.var_4d2b72d87bc67e03) {
    player setclientomnvar("ui_zm_echo_portal_timer_vis", 0);
    player setclientomnvar("ui_zm_echo_portal_time", 0);
  }

  level notify(#"hash_49b38578748fc4a0");

  if(!level utility::flag("rh_trial_complete")) {
    zm_round_spawning::function_b1aacaee86092345(0, "rh_trial began");
    var_5f420050486809d9 = utility::getStruct("portal_1b", "script_noteworthy");

    foreach(player in level.var_4d2b72d87bc67e03) {
      level thread zm_fasttravel::function_cbb08198e7c84adf(var_5f420050486809d9, player);
      player val::set("rh_trial_active", "killstreaks", 1);
    }

    wait 1;

    foreach(platform in level.var_9989f6984bfc467c) {
      platform.hide = 1;
      platform moveTo(platform.starting_origin, 0.1);
      platform hide();
      platform.var_59f931d3a85c740f notsolid();

      if(platform.var_9a9bc52c5e2db333) {
        platform.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
      }

      level notify(#"hash_31a3f5416416ca8f");
      platform notify(#"hash_3c7173c457ea7c0a");
    }

    foreach(platform in level.var_1e72ecfc5f237e3d) {
      platform.hide = 1;
      platform hide();
      platform.var_7bde685b17de0685 notsolid();
      platform.var_fb9875a359640c31 notsolid();

      if(platform.var_9a9bc52c5e2db333) {
        platform.var_9a9bc52c5e2db333.var_8d4db722d63090b = 0;
      }

      level notify(#"hash_31a3f5416416ca8f");
      platform notify(#"hash_3c7173c457ea7c0a");
    }

    if(level.var_d4df9c17a8097b7c) {
      level.var_d4df9c17a8097b7c freescriptable();
    }

    if(level.toy_box.aether) {
      level.toy_box delete();
    }

    if(level.var_5b515ea304ec3599) {
      level.var_5b515ea304ec3599 delete();
    }

    function_c9291f26831e4969();
    level utility::flag_clear("rh_trial_active");
    level notify(#"hash_2d6b4b64669d115");
    level.var_81c1a55ab56b11a4 = zm_round_logic::function_c00961f92fc28240();
    level callback::add("on_round_start", &function_e146fcbb749d71d0);
    level thread overlord::playconversation(hashcat(#"hash_9e1256a3eb9e8b3d", randomintrange(1, 9)));
  }
}

function function_85ae681c8c083dd0(player) {
  level endon(#"game_ended");

  if(!player.var_1136ead1ffb2b240) {
    return;
  }

  if(level utility::flag("rh_trial_complete")) {
    return;
  }

  level utility::flag_set("rh_trial_complete");
  level notify(#"rh_trial_complete");
  level.var_d4df9c17a8097b7c freescriptable();

  foreach(player in level.var_4d2b72d87bc67e03) {
    player setclientomnvar("ui_zm_echo_portal_timer_vis", 0);
  }

  namespace_128f3789a284c822::function_b422525417f4cda2();
  level.toy_box.aether = 0;
  level.var_a901ac4ab2672c87 = utility::getStructArray("pn_rh", "targetname");
  playworldsound(level.toy_box.origin + (0, 0, 25), #"hash_8c71f13bd10a0b48");
  level.toy_box utility::function_7c10ea82c1e305b8("material", "transform");
  level.var_5b515ea304ec3599 utility::function_7c10ea82c1e305b8("material", "transform");
  wait 2;

  if(level.var_5b515ea304ec3599) {
    level.var_5b515ea304ec3599 delete();
  }

  if(level.toy_box) {
    level.toy_box thread namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
  }

  wait 2.5;
  level thread function_f32c4bd14be32c92(level.var_a901ac4ab2672c87[0].origin, utility::getStruct("pin_1_m").origin);
  level thread function_f32c4bd14be32c92(level.var_a901ac4ab2672c87[1].origin, utility::getStruct("pin_2_m").origin);
  level thread function_f32c4bd14be32c92(level.var_a901ac4ab2672c87[2].origin, utility::getStruct("pin_3_m").origin);
  wait 10;
  function_62f1445c48e996ca();
}

function function_f32c4bd14be32c92(start_origin, var_9697ec7420c4e30f) {
  var_19e875b763c4f456 = utility::spawn_model("tag_origin", level.toy_box.origin, level.toy_box.angles);
  playworldsound(level.toy_box.origin + (0, 0, 30), #"hash_ba98b31b21b9adf6");
  playFXOnTag(level._effect[#"toy_trail"], var_19e875b763c4f456, "tag_origin");
  var_19e875b763c4f456 thread utility::function_8001268940441423(level.toy_box.origin, start_origin, var_9697ec7420c4e30f, 3);
}

function function_62f1445c48e996ca() {
  zm_round_spawning::function_b1aacaee86092345(0, "rh_trial began");
  level thread function_c9291f26831e4969();
  level thread function_687cec034b9e75fb();
  s_warp = utility::getStruct("portal_1b", "script_noteworthy");

  foreach(player in level.var_4d2b72d87bc67e03) {
    level thread zm_fasttravel::function_cbb08198e7c84adf(s_warp, player);
    player val::set("rh_trial_active", "killstreaks", 1);
  }

  wait 0.5;
  level notify(#"hash_2d6b4b64669d115");
  level utility::flag_clear("rh_trial_active");

  foreach(platform in level.var_9989f6984bfc467c) {
    platform hide();
    platform.var_59f931d3a85c740f notsolid();
    level notify(#"hash_31a3f5416416ca8f");
  }

  foreach(platform in level.var_1e72ecfc5f237e3d) {
    platform hide();
    platform.var_7bde685b17de0685 notsolid();
    platform.var_fb9875a359640c31 notsolid();
    level notify(#"hash_31a3f5416416ca8f");
  }
}

function function_c9291f26831e4969() {
  foreach(growth in level.var_80ec21e17cb08bce) {
    growth utility::callsharedfunc(#"hash_9c7175ca99712a52", #"hash_5be81aa03d585570");
  }

  foreach(ball in level.var_514a41bbe88f801d) {
    ball utility::callsharedfunc(#"hash_164d868b715756f5", #"hash_74e2166164e298df");
  }

  foreach(player in level.players) {
    if(player.var_11a8ef77fa83ab5c) {
      namespace_c9d6c214057bd83a::function_3d49312028a8aacd();
    }

    player thread c4::c4_detonateall();
  }
}

function function_e146fcbb749d71d0(params) {
  if(utility::percent_chance(50) || level.var_81c1a55ab56b11a4 + 2 < zm_round_logic::function_c00961f92fc28240()) {
    level callback::remove("on_round_start", &function_e146fcbb749d71d0);
    var_4a0385be195cf879 = utility::array_random(level.var_77191c4f288ac207);
    level.var_416256fee7d3eb8a = spawn("script_model", var_4a0385be195cf879.origin);
    level.var_416256fee7d3eb8a.angles = var_4a0385be195cf879.angles;
    level.var_416256fee7d3eb8a setscale(5);
    level.var_416256fee7d3eb8a setModel("t10_debris_rusty_metal_lock_01");
    level.var_416256fee7d3eb8a thread function_82afde8a7b6eba3d(1, 5);

    if(!level callback::exists("on_grapple_pulling_start", &function_273d8d28b94453a7)) {
      level callback::add("on_grapple_pulling_start", &function_273d8d28b94453a7);
    }
  }
}

function function_687cec034b9e75fb() {
  level.var_a901ac4ab2672c87 = utility::getStructArray("pn_rh", "targetname");
  level.var_4652a7ab324705b7 = [];
  level.var_5f51a72b3cef4a88 = 0;

  foreach(var_507f3d3ab802fe43 in level.var_a901ac4ab2672c87) {
    var_f75051bb12fd2e27 = spawnscriptable("sat_zm_pin_rh", var_507f3d3ab802fe43.origin, var_507f3d3ab802fe43.angles);
    var_f75051bb12fd2e27.Landing = var_507f3d3ab802fe43.target;
    var_f75051bb12fd2e27.middle = var_507f3d3ab802fe43.script_noteworthy;
    var_f75051bb12fd2e27.number = int(var_507f3d3ab802fe43.var_e3573983eef3d91);
    var_f75051bb12fd2e27.ent = utility::spawn_model("tag_origin", var_507f3d3ab802fe43.origin, var_507f3d3ab802fe43.angles);
    var_f75051bb12fd2e27 scriptablesetparententity(var_f75051bb12fd2e27.ent);
    var_f75051bb12fd2e27.ent thread function_8bacd3ca9120538d(1, 10);
    level.var_4652a7ab324705b7[level.var_4652a7ab324705b7.size] = var_f75051bb12fd2e27;
  }

  foreach(var_f75051bb12fd2e27 in level.var_4652a7ab324705b7) {
    if(var_f75051bb12fd2e27.number == 0) {
      var_f75051bb12fd2e27 setscriptablepartstate("base", "pristine");
      break;
    }
  }

  scriptable::scriptable_adddamagedcallback(&function_c224e1fab028dd11);
}

function private function_c224e1fab028dd11(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, modelindex, partname) {
  if(instance.type != "sat_zm_pin_rh") {
    return;
  }

  if(smeansofdeath == "MOD_MELEE") {
    instance setscriptablepartstate("base", "dead");
    Landing = utility::getStruct(instance.Landing, "targetname");
    middle = utility::getStruct(instance.middle, "targetname");

    if(instance.number == 0 && !level utility::flag("shoes_spawned")) {
      level utility::flag_set("shoes_spawned");
      object = spawnscriptable("sat_zm_sh_pin", instance.origin, instance.angles);
      object.toy = "shoes";
      level.var_4803875fb29f8031 = 0;
      function_3e0da5c55c92f07b(instance.number);
      level thread overlord::playconversation(hashcat(#"hash_7ef21ab906ef23a0", randomintrange(1, 3)));
      instance thread function_7df89d475877b970(object, Landing, middle);
      return;
    }

    if(instance.number == 1 && !level utility::flag("wheels_spawned")) {
      level utility::flag_set("wheels_spawned");
      object = spawnscriptable("sat_zm_wh_pin", instance.origin, instance.angles);
      object.toy = "wheels";
      level.var_54542f671d87535f = 0;
      function_3e0da5c55c92f07b(instance.number);
      level thread overlord::playconversation(hashcat(#"hash_4480b2d59e32cd95", randomintrange(1, 9)));
      instance thread function_7df89d475877b970(object, Landing, middle);
      return;
    }

    if(instance.number == 2 && !level utility::flag("laces_spawned")) {
      level utility::flag_set("laces_spawned");
      object = spawnscriptable("sat_zm_lc_pin", instance.origin, instance.angles);
      level.var_16bd1b19f2126055 = 0;
      object.toy = "laces";
      instance thread function_7df89d475877b970(object, Landing, middle);
    }
  }
}

function function_7df89d475877b970(object, Landing, middle) {
  if(self.ent) {
    self.ent delete();
    self scriptableclearparententity();
  }

  if(self) {
    carrier = utility::spawn_model("tag_origin", self.origin, self.angles);
    playFXOnTag(level._effect[#"toy_trail"], carrier, "tag_origin");

    if(object && carrier) {
      object scriptablesetparententity(carrier);
      object.parent = carrier;
      carrier utility::function_8001268940441423(self.origin, Landing.origin, middle.origin, 1.5);
      stopFXOnTag(level._effect[#"toy_trail"], carrier, "tag_origin");
      carrier thread function_8bacd3ca9120538d(2, 5);
    }

    self freescriptable();
  }

  struct_params = spawnStruct();
  struct_params.origin = object.origin;
  struct_params.var_a5477de10888cfb8 = object.toy;
  struct_params.toy = object;
  struct_params.var_77fb28a8d2d1b0b8 = {
    #endalias: #"hash_f690b967d7c16a2b", #var_8bee59e397c66fa0: #"evt_generic_soul_lp", #var_deac89db5aa6990a: #"hash_ba98b31b21b9adf6"};
  level.var_8d5ac9d9dfc16679 = function_e09b04e0d437487();
  level callback::add("on_zombie_ai_killed", &function_d7541e3069b36c3c, struct_params);
}

function function_d7541e3069b36c3c(params, struct_params) {
  if(isPlayer(params.eattacker)) {
    if(!struct_params.toy) {
      return;
    }

    switch (struct_params.var_a5477de10888cfb8) {
      case #"hash_1f30833efcc73833":
        if(!level utility::flag("shoes_collected") && distancesquared(self.origin, struct_params.origin) <= 250000 && !params.eattacker isonground()) {
          utility::function_24215250530eaebc(self getcentroid(), struct_params.origin, level._effect[#"toy_trail"], undefined, struct_params.var_77fb28a8d2d1b0b8);
          level.var_4803875fb29f8031++;

          if(level.var_4803875fb29f8031 >= level.var_8d5ac9d9dfc16679) {
            struct_params.toy setscriptablepartstate("material", "base");
            interact = zm_quest::function_91f9590e98d57ff6(struct_params.origin, &function_5b79c559993eed2, &function_851c146b4db9eaca, "small");
            interact.toy = struct_params.toy;
            level utility::flag_set("shoes_collected");
          }
        }

        break;
      case #"hash_3495e6d7e7c8647d":
        if(!level utility::flag("wheels_collected") && distancesquared(self.origin, struct_params.origin) <= 250000 && params.eattacker utility::ent_flag("is_phd_flopping")) {
          utility::function_24215250530eaebc(self getcentroid(), struct_params.origin, level._effect[#"toy_trail"], undefined, struct_params.var_77fb28a8d2d1b0b8);
          level.var_54542f671d87535f++;

          if(level.var_54542f671d87535f >= level.var_8d5ac9d9dfc16679) {
            struct_params.toy setscriptablepartstate("material", "base");
            interact = zm_quest::function_91f9590e98d57ff6(struct_params.origin, &function_5b79c559993eed2, &function_851c146b4db9eaca, "small");
            interact.toy = struct_params.toy;
            level utility::flag_set("wheels_collected");
          }
        }

        break;
      case #"hash_c8b71c599e9aeecf":
        if(!level utility::flag("laces_collected") && distancesquared(self.origin, struct_params.origin) <= 250000 && params.eattacker utility::ent_flag("frenzied_guard_active")) {
          utility::function_24215250530eaebc(self getcentroid(), struct_params.origin, level._effect[#"toy_trail"], undefined, struct_params.var_77fb28a8d2d1b0b8);
          level.var_16bd1b19f2126055++;

          if(level.var_16bd1b19f2126055 >= level.var_8d5ac9d9dfc16679) {
            struct_params.toy setscriptablepartstate("material", "base");
            interact = zm_quest::function_91f9590e98d57ff6(struct_params.origin, &function_5b79c559993eed2, &function_851c146b4db9eaca, "small");
            interact.toy = struct_params.toy;
            level utility::flag_set("laces_collected");
          }
        }

        break;
      default:
        break;
    }
  }
}

function function_3e0da5c55c92f07b(number) {
  var_21b2503d2950f181 = number + 1;

  foreach(var_f75051bb12fd2e27 in level.var_4652a7ab324705b7) {
    if(var_f75051bb12fd2e27.number == var_21b2503d2950f181) {
      var_f75051bb12fd2e27 setscriptablepartstate("base", "pristine");
      break;
    }
  }
}

function function_851c146b4db9eaca(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_5b79c559993eed2(player) {
  self freescriptable();

  if(isDefined(self.toy)) {
    self.toy scriptableclearparententity();
    self.toy.parent delete();
    self.toy freescriptable();
  }

  level.var_5f51a72b3cef4a88++;

  if(level.var_5f51a72b3cef4a88 >= 3) {
    function_ac5ddfc157a0c3fa();
    level thread function_21bb257fb63b59ee();

    if(!level callback::exists("on_zombie_ai_killed", &function_d7541e3069b36c3c)) {
      level callback::remove("on_zombie_ai_killed", &function_d7541e3069b36c3c);
    }

    wait 3;
    level thread overlord::playconversation(hashcat(#"hash_c817c35f1fcde821", randomintrange(1, 4)));
  }
}

function function_21bb257fb63b59ee() {
  level utility::flag_wait("wanna_wingo_eh");
  level utility::flag_set("rh_sees_complete");
}

function function_ac5ddfc157a0c3fa() {
  var_331033bba66c316e = interaction::register_interact(level.toy_box.origin + (0, 0, 25), 120, &function_f684f7339938aee9, &function_14c6ecc66e319a72);
  var_331033bba66c316e.pos = level.toy_box.origin;
}

function function_f684f7339938aee9(player) {
  level.toy_box thread namespace_128f3789a284c822::function_54d74ec10af36679("ee_reveal::zmb_roller_skates_female_02_rh", (0, 20, 0));
  level callback::add("zm_exfil_success", &function_cf25da101db108b3);
  self delete();
  level thread function_af7c0169a8e958dd(player);
}

function function_14c6ecc66e319a72(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_af7c0169a8e958dd(player) {
  level endon(#"game_over");
  level waittill(#"rh_to_pic");
  wait 2;
  level thread overlord::playconversation("scarab_toy");
  wait 20;
  namespace_128f3789a284c822::function_1c6c02f0af873754();
}

function function_cf25da101db108b3(params) {
  if(utility::flag("rh_to_pic")) {
    iprintlnbold("Player extracted with the toy, grant reward!");
    event_str = namespace_128f3789a284c822::function_85eaee7552aadd2e();

    foreach(player in params.var_957e9d25e3f9e03) {
      if(player.var_e8b776e9698cb857) {
        level utility::callsharedfunc(#"zombie_challenges", #"hash_65886d21168e150a", event_str, [player]);
      }
    }
  }
}

function function_e09b04e0d437487() {
  switch (level.players.size) {
    case 1:
      return 25;
    case 2:
      return 30;
    case 3:
      return 35;
    case 4:
      return 40;
  }

  return 25;
}

function function_4ddd86bdf110f1dc() {
  switch (level.players.size) {
    case 1:
    case 2:
      return 121;
    case 3:
    case 4:
      return 91;
  }

  return 121;
}

function function_ec1e97dc4ffbb2e7() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x35>", &function_d13536e949ac2748);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4c>", "<dev string:x5d>", &function_27d7ad789530128b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x69>", "<dev string:x78>", &function_5cf7b9b4f0d17f9a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x87>", "<dev string:x87>", &function_fade3446ab0c044b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x91>", "<dev string:x91>", &function_cf2f24fdc92e31a6);
  devgui::function_77df7fe7dd273e10();
}

function function_d13536e949ac2748() {
  level utility::flag_set("<dev string:x9c>");
}

function function_27d7ad789530128b() {
  level.toy_box = namespace_128f3789a284c822::function_d902352298809623("<dev string:xab>");
  level.var_5b515ea304ec3599 = spawn("<dev string:xb3>", utility::getStruct("<dev string:xab>", "<dev string:xc0>").origin);
  level.var_5b515ea304ec3599.angles = utility::getStruct("<dev string:xab>", "<dev string:xc0>").angles;
  level.var_5b515ea304ec3599 setModel("<dev string:xcb>");
  level.var_5b515ea304ec3599 utility::function_7c10ea82c1e305b8("<dev string:xf1>", "<dev string:xf6>");
  level.var_5b515ea304ec3599 utility::function_7c10ea82c1e305b8("<dev string:x101>", "<dev string:x104>");
  interact = zm_quest::function_91f9590e98d57ff6(level.toy_box.origin, &function_85ae681c8c083dd0, &function_851c146b4db9eaca, "<dev string:x108>");
}

function function_5cf7b9b4f0d17f9a() {
  level.toy_box = namespace_128f3789a284c822::function_d902352298809623("<dev string:x10e>");
  level.toy_box utility::function_7c10ea82c1e305b8("<dev string:x117>", "<dev string:x120>");
  level.toy_box thread namespace_128f3789a284c822::function_7ac6524b2a12bd6c();
  function_ac5ddfc157a0c3fa();
}

function function_fade3446ab0c044b() {
  var_cba7166ff7bf9646 = utility::getStruct("<dev string:x10e>", "<dev string:x12a>");
  utility::spawn_model("<dev string:x13c>", var_cba7166ff7bf9646.origin, var_cba7166ff7bf9646.angles);
}

function function_cf2f24fdc92e31a6() {
  function_21bb257fb63b59ee();
  level utility::flag_set("<dev string:x166>");
}

# /