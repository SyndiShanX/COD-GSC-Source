/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ninja_kite.gsc
*************************************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\common\weapons\ww_shared.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\maps\zm_sat_hornet\zm_sat_hornet_ninja_kite_create_script.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\create_script_utility;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\juggernaut;
#using scripts\mp\loot\common_item;

#namespace namespace_a59b92312f43a9bc;

function private autoexec __init__system__() {
  system::register(#"ninja_kite", undefined, &function_7cf8dacb278a2665, &function_b6be002ded91274c);
}

function private function_7cf8dacb278a2665() {
  level thread function_bb258343f92ece50();
}

function private function_b6be002ded91274c() {
  if(level.gametype == "zm_rb_survival" || level.gametype == "zm_rb_r_mod_survival" || level.gametype == "zm_rb_startroom" || level.gametype == "zm_rb_echo") {
    return;
  }

  create_script_utility::register_cs_offsets("zm_sat_hornet_ninja_kite_create_script", (0, -24576, 0), (0, 0, 0));
  zm_sat_hornet_ninja_kite_create_script::main();
  level._effect["ninja_kite_trail"] = loadfxasset("vfx_sat_levels_zm_hornet_ninja_kite_trail01");
  level._effect["ninja_kite_1p_trail"] = loadfxasset("vfx_sat_levels_zm_hornet_ninja_air_trail_1p");
  level._effect["ninja_kite_spawn"] = loadfxasset("vfx_sat_levels_zm_hornet_ninja_kite_spawn");
  level.var_afedf5e7005a3f75 = spawnStruct();
  function_30a3347798cc0c5();
  function_63066943e5004e60();
  level.var_40828a20dc9b660a = [];
  function_ab21ce490b8d4493();

  if(!level callback::exists("disable_ninja_kite_vials", &function_b2417d5ff4e88f68)) {
    level callback::add("disable_ninja_kite_vials", &function_b2417d5ff4e88f68);
  }

  if(!level callback::exists("enable_ninja_kite_vials", &function_ccd59a7d05eb6cc0)) {
    level callback::add("enable_ninja_kite_vials", &function_ccd59a7d05eb6cc0);
  }

  level thread function_8c73b3699af5d45e();
  function_3b500c010031e699();

  function_bf5e58a1601a8929();
}

function private function_3b500c010031e699() {
  var_7877726dd10c7946 = [];
  var_7877726dd10c7946[var_7877726dd10c7946.size] = utility::getStruct("koinobori_high_model", "targetname");
  var_7877726dd10c7946[var_7877726dd10c7946.size] = utility::getStruct("koinobori_low_model", "targetname");

  foreach(s in var_7877726dd10c7946) {
    if(!isDefined(s)) {
      continue;
    }

    var_896aa7efb042951f = spawnscriptable("sat_zm_carp_streamer_fxsim", s.origin, s.angles);
    var_896aa7efb042951f setscriptablepartstate("icon", "active");
  }
}

function private function_30a3347798cc0c5() {
  var_d1bbf10d64223f14 = utility::getStructArray("ft_high_path_common", "script_noteworthy");
  var_d1bbf10d64223f14 = function_738c243d635d39c2(var_d1bbf10d64223f14);
  var_e0f98fb9715f7c18 = utility::getStruct("ft_high_path_common_end", "targetname");
  var_13603f907c695add = utility::getStructArray("ft_high_path_a", "script_noteworthy");
  var_13603f907c695add = function_738c243d635d39c2(var_13603f907c695add, var_e0f98fb9715f7c18);
  var_13603c907c695444 = utility::getStructArray("ft_high_path_b", "script_noteworthy");
  var_13603c907c695444 = function_738c243d635d39c2(var_13603c907c695444, var_e0f98fb9715f7c18);
  var_13603d907c695677 = utility::getStructArray("ft_high_path_c", "script_noteworthy");
  var_13603d907c695677 = function_738c243d635d39c2(var_13603d907c695677, var_e0f98fb9715f7c18);
  var_5e9ff15dde230e7a = utility::getStructArray("ft_low_path_common", "script_noteworthy");
  var_5e9ff15dde230e7a = function_738c243d635d39c2(var_5e9ff15dde230e7a);
  var_69032170f070ead6 = utility::getStruct("ft_low_path_common_end", "targetname");
  var_13603a907c694fde = utility::getStructArray("ft_low_path_d", "script_noteworthy");
  var_13603a907c694fde = function_738c243d635d39c2(var_13603a907c694fde, var_69032170f070ead6);
  level.var_afedf5e7005a3f75.var_d1bbf10d64223f14 = var_d1bbf10d64223f14;
  level.var_afedf5e7005a3f75.var_5e9ff15dde230e7a = var_5e9ff15dde230e7a;
  level.var_afedf5e7005a3f75.var_13603f907c695add = var_13603f907c695add;
  level.var_afedf5e7005a3f75.var_13603c907c695444 = var_13603c907c695444;
  level.var_afedf5e7005a3f75.var_13603d907c695677 = var_13603d907c695677;
  level.var_afedf5e7005a3f75.var_13603a907c694fde = var_13603a907c694fde;
  level.var_afedf5e7005a3f75.var_4ecda724581bd1b9 = utility::function_30dbabe3200518b("ft_ground_impact_a", "targetname");
  level.var_afedf5e7005a3f75.var_47b0c4ba4e959a6a = utility::function_30dbabe3200518b("ft_ground_impact_b", "targetname");
  level.var_afedf5e7005a3f75.var_b9754a638a4e97eb = utility::function_30dbabe3200518b("ft_ground_impact_c", "targetname");
  level.var_afedf5e7005a3f75.var_199499acda873074 = utility::function_30dbabe3200518b("ft_ground_impact_d", "targetname");
  level.var_afedf5e7005a3f75.var_f830a7fcff88ef9b = utility::getStruct("ft_interact_high", "targetname");
  level.var_afedf5e7005a3f75.var_5af255538baf5fc5 = utility::getStruct("ft_interact_low", "targetname");
  level.var_afedf5e7005a3f75.var_fc7080a3cd79f98f = utility::function_30dbabe3200518b("skr_big_amb", "targetname");
  level waittill(#"scriptables_ready");
  level.var_afedf5e7005a3f75.var_fc7080a3cd79f98f setscriptablepartstate("fx", "active");
}

function private function_738c243d635d39c2(var_b1df0346ae5182aa, var_20c69431e5986c79) {
  var_723bb626838d885f = arraycopy(var_b1df0346ae5182aa);

  foreach(struct in var_b1df0346ae5182aa) {
    index = int(struct.script_label);
    var_723bb626838d885f[index] = struct.origin;
  }

  if(isDefined(var_20c69431e5986c79)) {
    var_723bb626838d885f = arraycombine([var_20c69431e5986c79.origin], var_723bb626838d885f);
  }

  return var_723bb626838d885f;
}

function private function_bb258343f92ece50() {
  level endon(#"game_ended");
  level utility::flag_wait("zm_init_done");
  level utility::flag_wait("begin_round_logic");
  var_7fb2d43468de3e9d = getEntArray("streamer_col", #targetname);

  if(!isDefined(var_7fb2d43468de3e9d)) {
    return;
  }

  foreach(col in var_7fb2d43468de3e9d) {
    col disconnectPaths();
    col solid();
  }
}

function private function_8c73b3699af5d45e() {
  level.var_6f6001f767666a7e = [];
  level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3 = [];
  level.var_afedf5e7005a3f75.var_54c5be97b8f358d8 = 0;
  var_4b236c72ec0bb29a = [1, 2, 3];

  for(i = 0; i < var_4b236c72ec0bb29a.size; i++) {
    var_aa92b9858362797b = var_4b236c72ec0bb29a[i];
    var_ffa772dff551c717 = utility::getStructArray("s_path_fx_" + var_aa92b9858362797b, "targetname");
    var_ffa772dff551c717 = arraysort(var_ffa772dff551c717, undefined, &function_bdb8effb5902f6d9);
    level.var_6f6001f767666a7e[level.var_6f6001f767666a7e.size] = var_ffa772dff551c717;
  }
}

function private function_bdb8effb5902f6d9(item1, item2) {
  return int(item1.script_noteworthy) < int(item2.script_noteworthy);
}

function private function_edce8d80c8ca1f5f() {
  level.var_afedf5e7005a3f75.var_54c5be97b8f358d8--;

  if(level.var_afedf5e7005a3f75.var_54c5be97b8f358d8 <= 0) {
    level.var_afedf5e7005a3f75.var_54c5be97b8f358d8 = 0;
    function_2c831537eadd85cb();
  }
}

function private function_2c831537eadd85cb() {
  level notify(#"hash_b2bb89ced4d91f3");

  foreach(var_ab38dc643c716f7e in level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3) {
    if(isDefined(var_ab38dc643c716f7e)) {
      var_ab38dc643c716f7e.var_e8b59e256b73afcf setscriptablepartstate("fx", "none");
      var_ab38dc643c716f7e.var_e8b59e256b73afcf utility::delaycall(0.25, &freescriptable);
      var_ab38dc643c716f7e delete();
    }
  }

  level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3 = [];
}

function private function_4eef0bdd8c09cbd3(player) {
  foreach(var_feebe39fcb53b08 in level.var_6f6001f767666a7e) {
    var_feebe39fcb53b08 thread function_701bd00dc30d474d(player);
  }
}

function private function_701bd00dc30d474d(player) {
  level endon(#"game_ended");
  level endon(#"hash_b2bb89ced4d91f3");

  while(true) {
    thread function_e0fd9283b16b265c(player);
    wait 1;
  }
}

function private function_e0fd9283b16b265c(player) {
  level endon(#"game_ended");
  level endon(#"hash_b2bb89ced4d91f3");
  var_ab38dc643c716f7e = utility::spawn_model("tag_origin_ptl_path", self[0].origin);
  var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
  var_ab38dc643c716f7e.var_e8b59e256b73afcf = spawnscriptable(%"hash_6af381ceb3e00830", var_ab38dc643c716f7e.origin, var_ab38dc643c716f7e.angles, undefined, var_7c170ceae0649b57);
  var_ab38dc643c716f7e.var_e8b59e256b73afcf utility::scriptable_setparententity(var_ab38dc643c716f7e);
  level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3[level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3.size] = var_ab38dc643c716f7e;
  var_ab38dc643c716f7e.var_e8b59e256b73afcf setscriptablepartstate("fx", "path_2");

  foreach(Wire in self) {
    var_ab38dc643c716f7e moveTo(Wire.origin, 0.05);
    wait 0.05;
  }

  level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3 = arrayremove(level.var_afedf5e7005a3f75.var_ec46abe87d2ff1e3, var_ab38dc643c716f7e);

  if(isDefined(var_ab38dc643c716f7e)) {
    var_ab38dc643c716f7e.var_e8b59e256b73afcf setscriptablepartstate("fx", "none");
    var_ab38dc643c716f7e.var_e8b59e256b73afcf utility::delaycall(0.25, &freescriptable);
    var_ab38dc643c716f7e delete();
  }
}

function private function_ab21ce490b8d4493() {
  level utility::flag_wait("scriptables_ready");
  level utility::flag_wait("zm_quest_initialized");
  zm_save::function_1f44a48caae2acbf();
  var_e3bdda1f3fb0a6a7 = utility::getStructArray("nk_v_loc");

  foreach(struct in var_e3bdda1f3fb0a6a7) {
    if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a")) && zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a") == 3) {
      level utility::flag_set("kite_left_path_taken");
      level utility::flag_set("kite_right_path_taken");
      continue;
    } else if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a")) && zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a") == 1 && struct.script_noteworthy == "left") {
      level utility::flag_set("kite_left_path_taken");
      continue;
    } else if(isDefined(zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a")) && zm_quest::function_73720cdf21c3cfd7(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a") == 2 && struct.script_noteworthy == "right") {
      level utility::flag_set("kite_right_path_taken");
      continue;
    }

    spawn_options = common_item::function_bc5ff2958b71a708(struct.origin, struct.angles);
    spawn_options.critical = 1;
    spawn_options.var_fd47e835523b473f = 1;
    Essence = common_item::function_61c2c0251e742ffd(%"itemspawnentry:zm_t10_item_essence_large", 500, spawn_options);
    Essence.mover = utility::spawn_model("tag_origin", Essence.origin, Essence.angles);
    Essence utility::scriptable_setparententity(Essence.mover);
    Essence.mover thread function_c63807c50d0b7a24();

    if(struct.script_noteworthy == "left") {
      Essence.loc = "breadcrumb_left";
    } else if(struct.script_noteworthy == "right") {
      Essence.loc = "breadcrumb_right";
    }

    Essence thread function_f2f9140588290c32();
    level.var_40828a20dc9b660a[level.var_40828a20dc9b660a.size] = Essence;
  }
}

function private function_c63807c50d0b7a24() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"picked_up");
  var_c4f6d2940d2fa0a5 = randomfloatrange(18, 25);
  var_73730018a0c19fd1 = randomfloatrange(1, 1.5);

  while(true) {
    if(isDefined(self)) {
      self moveTo(self.origin + (0, 0, var_c4f6d2940d2fa0a5), var_73730018a0c19fd1);
      self waittill(#"movedone");
      self moveTo(self.origin - (0, 0, var_c4f6d2940d2fa0a5), var_73730018a0c19fd1);
      self waittill(#"movedone");
    }
  }
}

function private function_f2f9140588290c32() {
  level endon(#"game_ended");
  level endon(#"hash_4035548c958e42d6");
  trigger_radius = 128;
  trigger_height = 512;
  var_3b6722972c36b0b4 = spawn("noent_volume_trigger_rotatable_radius", self.origin, 0, trigger_radius, trigger_height);
  var_3b6722972c36b0b4 endon(#"death");

  while(true) {
    var_3b6722972c36b0b4 waittill(#"trigger", ent);

    if(namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(ent)) {
      if(ent common_item::function_96119bed8ab4c5d9(self, 1, 0, 0)) {
        if(self.loc == "breadcrumb_left") {
          if(!level utility::flag("kite_left_path_taken")) {
            zm_quest::function_4eefe6de31f5ddab(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a", 1);
            level utility::flag_set("kite_left_path_taken");
          }
        } else if(self.loc == "breadcrumb_right") {
          if(!level utility::flag("kite_right_path_taken")) {
            zm_quest::function_4eefe6de31f5ddab(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a", 2);
            level utility::flag_set("kite_right_path_taken");
          }
        }

        if(level utility::flag("kite_left_path_taken") && level utility::flag("kite_right_path_taken")) {
          zm_quest::function_4eefe6de31f5ddab(#"hash_5d06d71de9a9208e", #"hash_854339d41c281d4a", 3);
        }

        self.mover notify(#"picked_up");
        self.mover delete();
        var_3b6722972c36b0b4 delete();
        return;
      }
    }
  }
}

function function_b2417d5ff4e88f68(params) {
  level notify(#"hash_4035548c958e42d6");

  foreach(var_164bf47fa01a31b2 in level.var_40828a20dc9b660a) {
    if(isDefined(var_164bf47fa01a31b2)) {
      var_164bf47fa01a31b2 freescriptable();

      if(isDefined(var_164bf47fa01a31b2.mover)) {
        var_164bf47fa01a31b2.mover delete();
      }
    }
  }

  level.var_40828a20dc9b660a = undefined;
  level.var_40828a20dc9b660a = [];
}

function function_ccd59a7d05eb6cc0(params) {
  level thread function_ab21ce490b8d4493();

  if(!level callback::exists("enable_ninja_kite_vials", &function_ccd59a7d05eb6cc0)) {
    level callback::remove("enable_ninja_kite_vials", &function_ccd59a7d05eb6cc0);
  }
}

function private function_63066943e5004e60() {
  offset = (0, 0, 48);
  level.var_afedf5e7005a3f75.var_173caf677f100889 = interaction::register_interact(level.var_afedf5e7005a3f75.var_f830a7fcff88ef9b.origin + offset, 64, &function_487c3545f13cbcb9, &function_e1ec6b5d7f12e812);
  level.var_afedf5e7005a3f75.var_173caf677f100889.var_2f0881ba1597c70d = 1;
  level.var_afedf5e7005a3f75.var_643d160f767e24fb = interaction::register_interact(level.var_afedf5e7005a3f75.var_5af255538baf5fc5.origin + offset, 64, &function_ad95cabc4d2f3dd7, &function_e1ec6b5d7f12e812);
  level.var_afedf5e7005a3f75.var_643d160f767e24fb.var_2f0881ba1597c70d = 0;
}

function private function_487c3545f13cbcb9(player) {
  var_929a3ff666a99dac = function_8fff8e593ec49870(player);

  if(var_929a3ff666a99dac) {
    player.var_4f119123458087b5 = 1;
    level.var_afedf5e7005a3f75.var_54c5be97b8f358d8++;

    if(level.var_afedf5e7005a3f75.var_54c5be97b8f358d8 == 1) {
      function_4eef0bdd8c09cbd3(player);
    }

    var_3b45147e7f19934e = {
      #var_bce93d4f2ae719c0: 1
    };
    player thread function_bfcbb2ea1cdfec0b(undefined, var_3b45147e7f19934e);
    player callback::callback(#"hash_285de7f1c47ba90d", var_3b45147e7f19934e);
  }

  if(isDefined(level.var_afedf5e7005a3f75.var_fc7080a3cd79f98f)) {
    level.var_afedf5e7005a3f75.var_fc7080a3cd79f98f setscriptablepartstate("fx", "active");
    wait 5;
    level.var_afedf5e7005a3f75.var_fc7080a3cd79f98f setscriptablepartstate("fx", "none");
  }
}

function private function_ad95cabc4d2f3dd7(player) {
  var_929a3ff666a99dac = function_8fff8e593ec49870(player);

  if(var_929a3ff666a99dac) {
    var_3b45147e7f19934e = {
      #var_bce93d4f2ae719c0: 0
    };
    player thread function_bfcbb2ea1cdfec0b(level.var_afedf5e7005a3f75.var_13603a907c694fde, var_3b45147e7f19934e);
    player callback::callback(#"hash_285de7f1c47ba90d", var_3b45147e7f19934e);
  }
}

function private function_8fff8e593ec49870(player) {
  if(player.interactions_disabled || player.var_c51fe993f3dc78d9 || level.var_6f7c74f0631d7019 || player.var_d1c4c78b9fb7d153) {
    return false;
  }

  if(!player currency::attempt_purchase(#"essence", 500, 1, 0, #"fast_travel")) {
    return false;
  }

  return true;
}

function private function_e1ec6b5d7f12e812(usable, player) {
  if(player.interactions_disabled || player.var_c51fe993f3dc78d9 || level.var_6f7c74f0631d7019 || player.var_d1c4c78b9fb7d153) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  var_973a47b954904876 = usable.var_2f0881ba1597c70d ? &"ZM_SAT_HORNET/FASTTRAVEL_NK_DESC_DOWN" : &"ZM_SAT_HORNET/FASTTRAVEL_NK_DESC_UP";
  hint = {
    #interactable: 1, #buttoncallout: &"shared_hintstrings/hint_buy", #var_d3e5c3e8160e26e1: 500, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "ui_icon_zm_ping_all_other_fast_travel", #description: var_973a47b954904876, #title: &"ZM_SAT_HORNET/FASTTRAVEL_NK_TITLE", #string: &"shared_hintstrings/fasttravel_free", #type: "HINT_BUTTON"};

  if(!player currency::function_a1686337d9f29f1f(#"essence", 500)) {
    hint.aux_text = &"shared_hintstrings/not_enough_essence";
    hint.interactable = 0;
  }

  return hint;
}

function function_bfcbb2ea1cdfec0b(var_bef0cb2ec0070cee, var_3b45147e7f19934e) {
  self notify(#"hash_85220c4ba315da44");
  self endon(#"hash_85220c4ba315da44");
  self endon(#"death_or_disconnect");
  self notify(#"fasttravel_start");
  self.var_d1c4c78b9fb7d153 = 1;
  function_72ccdf366087c1d6();

  if(isDefined(self) && isDefined(self.var_c11c7ce4d025aa7e)) {
    function_3c86770d0b356fa7();
  }

  if(isDefined(self) && isDefined(self.ninja_kite)) {
    function_e4c22066b80342b0();
  }

  var_bce93d4f2ae719c0 = var_3b45147e7f19934e.var_bce93d4f2ae719c0;
  var_df39b98102600184 = var_3b45147e7f19934e.var_df39b98102600184;
  var_44ca0d555c134b98 = var_3b45147e7f19934e.var_44ca0d555c134b98;
  val::set("ninja_kite", "hide_stowed_weapon", 1);

  if(self getcamerathirdperson()) {
    self.var_263f25fdeff20c31 = 0;
  } else {
    self.var_263f25fdeff20c31 = 1;
    self setcamerathirdperson(1);
  }

  var_196d60be4c843f1c = anglesToForward(self getplayerangles());

  if(var_bce93d4f2ae719c0) {
    var_e8b0fbdb191de92 = utility::getStruct("takeoff_high", "targetname");
    mover = utility::spawn_tag_origin(var_e8b0fbdb191de92.origin, var_e8b0fbdb191de92.angles);
    var_58025503f510fb96 = utility::spawn_model("tag_origin", var_e8b0fbdb191de92.origin + (10, 90, 130), var_e8b0fbdb191de92.angles + (10, 0, 0));
  } else if(var_bce93d4f2ae719c0 == 0) {
    var_948537b22c9f8930 = utility::getStruct("takeoff_low", "targetname");
    mover = utility::spawn_tag_origin(var_948537b22c9f8930.origin, var_948537b22c9f8930.angles);
    var_58025503f510fb96 = utility::spawn_model("tag_origin", var_948537b22c9f8930.origin + (-32, -140, 70), var_948537b22c9f8930.angles + (15, 0, 0));
  } else {
    spawn_loc = spawnStruct();
    spawn_loc.origin = var_bef0cb2ec0070cee[0];
    spawn_loc.angles = (45, 0, 0);
    mover = utility::spawn_tag_origin(spawn_loc.origin, spawn_loc.angles);
    var_58025503f510fb96 = utility::spawn_model("tag_origin", spawn_loc.origin + (-90, 0, 200), spawn_loc.angles);
  }

  self.var_c11c7ce4d025aa7e = mover;
  self playerlinktodelta(mover, "tag_origin", 1, 0, 0, 0, 0, 1, 1);
  self startcameratween(0.3, 0);
  self cameralinkTo(var_58025503f510fb96, "tag_origin", 1, 1);
  waitframe();
  var_58025503f510fb96 linkTo(self.var_c11c7ce4d025aa7e);
  thread function_1fb297036d033292();
  self playsoundonmovingent("evt_zm_ninja_kite_open_plr");
  utility::delaythread(0, &function_4624129b43ed0bf4);
  thread function_8c73919bdab67be3();

  if(var_bce93d4f2ae719c0 && zm_quest::function_b0a5181ebe7bb905() && (!self.var_477ccddc619b5fe || utility::ent_flag("hornet_mq_guided_taking_high_path"))) {
    val::reset("fasttravel", "show_hud");
    self.var_477ccddc619b5fe = 1;
    thread ww_shared::show_hud_tutorial_message(&"ZM_SAT_HORNET/NK_TUTORIAL_MESSAGE", 3.75);
    utility::delaythread(4, &val::set, "fasttravel", "show_hud", 0);
  }

  if(!var_df39b98102600184) {
    var_bc40cff39a20ffd7 = level.var_afedf5e7005a3f75.var_5e9ff15dde230e7a;
    var_1f10b7bd068dd1c8 = 2;

    if(var_bce93d4f2ae719c0) {
      var_bc40cff39a20ffd7 = level.var_afedf5e7005a3f75.var_d1bbf10d64223f14;
      var_1f10b7bd068dd1c8 = 4;
      mover utility::function_2159dd4196ff4b81(level.var_afedf5e7005a3f75.var_d1bbf10d64223f14, 4, 1, 1, 1, 1, 1, 1);
    } else {
      mover utility::function_2159dd4196ff4b81(level.var_afedf5e7005a3f75.var_5e9ff15dde230e7a, 2, 1, 1, 1, 1, 1, 1);
    }
  }

  path = var_bef0cb2ec0070cee ?? function_4a6dbec0d5125f38();
  var_a5303ca165ef0ba2 = var_44ca0d555c134b98 ?? var_1f10b7bd068dd1c8;
  thread function_2263f6c21370774f(path, var_a5303ca165ef0ba2);
  full_path = path;
  var_a5303ca165ef0ba2 = !var_df39b98102600184 ? 6 + var_1f10b7bd068dd1c8 : var_a5303ca165ef0ba2;
  mover utility::function_2159dd4196ff4b81(full_path, var_a5303ca165ef0ba2, 1, 1, 1, 1, 1, 1);
  self notify(#"fasttravel_over");
  self.var_d1c4c78b9fb7d153 = undefined;

  if(self.var_4f119123458087b5) {
    self.var_4f119123458087b5 = undefined;
    function_edce8d80c8ca1f5f();
  }

  function_5ad37ff76ea3894d();
  function_5b18bcabf85a0380();
  function_b175b13a35b94d74(path);
  val::set("ninja_kite", "hide_stowed_weapon", 0);
  var_f365e39c91f11fb0 = self getcamerathirdpersonorigin();
  var_a6df25cc3f5df46a = self getplayerangles();
  var_58025503f510fb96 moveTo(var_f365e39c91f11fb0, 0.2, 0.2, 0);
  var_58025503f510fb96 rotateTo(var_a6df25cc3f5df46a, 0.2, 0.2, 0);
  wait 0.2;
  self cameraunlink();
  var_58025503f510fb96 delete();

  if(self.var_263f25fdeff20c31) {
    self setcamerathirdperson(0);
    self.var_263f25fdeff20c31 = undefined;
  }

  wait 1;
  utility::callsharedfunc(#"intel", #"collect_intel", "zmintel_sat_hornet_artifact_1");
}

function private function_4a6dbec0d5125f38() {
  var_c0b25cc16b19d746 = self getnormalizedmovement()[1];
  var_ef51181cf11dc153 = function_215a1f8a5989e55f("zone_west_bailey_a");
  var_81428548ea55b858 = function_215a1f8a5989e55f("zone_lava_garden_a");

  if(var_ef51181cf11dc153 && var_c0b25cc16b19d746 > 0) {
    return level.var_afedf5e7005a3f75.var_13603f907c695add;
  } else if(var_81428548ea55b858 && var_c0b25cc16b19d746 < 0) {
    return level.var_afedf5e7005a3f75.var_13603d907c695677;
  }

  return level.var_afedf5e7005a3f75.var_13603c907c695444;
}

function private function_215a1f8a5989e55f(zone_name) {
  var_8c4fe62d01999d1e = zone_manager::function_14488b22d0abde53(zone_name);
  return var_8c4fe62d01999d1e.is_enabled;
}

function private function_2263f6c21370774f(path, var_1f10b7bd068dd1c8) {
  self endon(#"death_or_disconnect");

  if(arraycompare(path, level.var_afedf5e7005a3f75.var_13603f907c695add)) {
    function_8737f24cb0da4fd9("right");
    return;
  }

  if(arraycompare(path, level.var_afedf5e7005a3f75.var_13603d907c695677)) {
    function_8737f24cb0da4fd9("left");
  }
}

function private function_7af217b0d31bf987(path) {
  if(arraycompare(path, level.var_afedf5e7005a3f75.var_13603f907c695add)) {
    return level.var_afedf5e7005a3f75.var_4ecda724581bd1b9;
  } else if(arraycompare(path, level.var_afedf5e7005a3f75.var_13603c907c695444)) {
    return level.var_afedf5e7005a3f75.var_47b0c4ba4e959a6a;
  } else if(arraycompare(path, level.var_afedf5e7005a3f75.var_13603d907c695677)) {
    return level.var_afedf5e7005a3f75.var_b9754a638a4e97eb;
  }

  return level.var_afedf5e7005a3f75.var_199499acda873074;
}

function private function_b175b13a35b94d74(path) {
  var_61d57c792ec35a8c = function_7af217b0d31bf987(path);
  var_28be6ec3d8562810 = path.size - 2;

  if(var_28be6ec3d8562810 >= 0) {
    var_2fbfe8a2ace73afe = path[var_28be6ec3d8562810];
    self function_ec230bd50bdba27c(1);
    v_dir = self.origin - var_2fbfe8a2ace73afe;
    v_dir = vectorNormalize(v_dir);
    v_dir = (v_dir[0], v_dir[1], -1);
    self knockback(v_dir, 700);
  }

  self playRumbleOnEntity("ground_pound_land");
  self earthquakeforplayer(0.35, 1.5, self.origin, 64);
  var_61d57c792ec35a8c setscriptablepartstate("body", "impact_ground");
  function_874f6853e1b01ebe();
}

function private function_874f6853e1b01ebe() {
  var_737118d1ef4fb575 = getaiarrayinradius(self.origin, 175);
  var_771534fa286377ce = getaiarrayinradius(self.origin, 50);

  foreach(ent in var_737118d1ef4fb575) {
    if(ent.team == "team_two_hundred") {
      if(arraycontains(var_771534fa286377ce, ent) && ent.aicategory == "normal") {
        ent.forceannihilate = 1;
        ent kill();
        continue;
      }

      if(!ent zombie_knockdown::function_19d6107cb6bdff5c()) {
        ent zombie_knockdown::function_6fc167d4a3590991(self.origin);
      }
    }
  }
}

function function_72ccdf366087c1d6() {
  if(self.isjuggernaut) {
    damagedata = spawnStruct();
    damagedata.attacker = self;
    damagedata.instantdeath = 1;
    juggernaut::jugg_removejuggernaut(damagedata);
  }

  if(self.var_946d3fe38a85ecfb) {
    thread utility::callsharedfunc(#"mutant_injection", #"hash_a5f95a84b4e1bbaf", 1);
  }

  waitframe();
  self notify(#"cancel_all_killstreak_deployments");
  waitframe();
}

function private function_4624129b43ed0bf4() {
  self endon(#"death_or_disconnect");
  struct = spawnStruct();
  struct.origin = self.origin;
  self.var_c11c7ce4d025aa7e thread scene::play(self, ["wing_in", "wing_loop"], "zm_sat_hornet_fasttravel_anims");
  utility::delaythread(0.25, &function_ce8667e5caf44b19);
}

function private function_5ad37ff76ea3894d() {
  self.var_c11c7ce4d025aa7e scene::stop();
  self playsoundonmovingent("evt_zm_ninja_kite_close_plr");
  function_3c86770d0b356fa7();
  function_e4c22066b80342b0();
}

function function_8737f24cb0da4fd9(direction) {
  if(isDefined(self.var_c11c7ce4d025aa7e)) {
    self.var_c11c7ce4d025aa7e scene::stop();
    self.var_c11c7ce4d025aa7e thread scene::play(self, ["wing_" + direction, "wing_loop"], "zm_sat_hornet_fasttravel_anims");
    self playsoundonmovingent("evt_zm_ninja_kite_flip");
  }
}

function private function_1fb297036d033292() {
  self endon(#"game_ended");
  self endon(#"fasttravel_over");
  self waittill(#"death_or_disconnect");

  if(self.var_4f119123458087b5) {
    self.var_4f119123458087b5 = undefined;
    function_edce8d80c8ca1f5f();
  }

  function_3c86770d0b356fa7();
  function_e4c22066b80342b0();
}

function private function_3c86770d0b356fa7() {
  if(isDefined(self) && isDefined(self.var_c11c7ce4d025aa7e)) {
    self unlink();
    self.var_c11c7ce4d025aa7e delete();
  }
}

function private function_ce8667e5caf44b19() {
  var_ac1ae3472a88d55 = utility::spawn_model(%"sat_zm_ninja_kite_fxanim", self.origin, self.angles, undefined, 1);
  var_ac1ae3472a88d55 utility::function_7c10ea82c1e305b8("model", "on");
  offset_x = getdvarfloat(@ "hash_8a33b56d43f126", -36);
  offset_y = getdvarfloat(@ "hash_8a34b56d43f359", 10);
  offset_z = getdvarfloat(@ "hash_8a31b56d43ecc0", 0);
  var_64c9bd028d723d6d = getdvarfloat(@ "hash_73e0feff4c6b9f25", 180);
  var_64cda1028d75f5b0 = getdvarfloat(@ "hash_73e522ff4c6fe428", 90);
  var_64c0b1028d68045b = getdvarfloat(@ "hash_73d7f2ff4c616613", 90);
  var_ac1ae3472a88d55 linkTo(self, "j_spinelower", (offset_x, offset_y, offset_z), (var_64c9bd028d723d6d, var_64cda1028d75f5b0, var_64c0b1028d68045b));
  self.ninja_kite = var_ac1ae3472a88d55;
  playFXOnTag(utility::getfx("ninja_kite_spawn"), self.ninja_kite, "tag_origin");
  playFXOnTag(utility::getfx("ninja_kite_trail"), self.ninja_kite, "tag_fx_up_ri");
  playFXOnTag(utility::getfx("ninja_kite_trail"), self.ninja_kite, "tag_fx_up_le");
}

function private function_e4c22066b80342b0() {
  if(isDefined(self.ninja_kite)) {
    self.ninja_kite unlink();
    self.ninja_kite delete();
  }

  if(isDefined(self.var_b6adadd83a7c8f94)) {
    self.var_b6adadd83a7c8f94 unlink();
    self.var_b6adadd83a7c8f94 delete();
  }
}

function private function_8c73919bdab67be3() {
  self setscriptablepartstate("wingsuit_fx", "deployed");
  pbgpostfxbundlestart(self, "cer_zm_speed_blur");
  self setshowcontrail(1);
  self playrumblelooponentity("low_highfreq");
  zm_fasttravel::function_4f89a22055949335(1);
  self setclientomnvar("ui_show_quest_ui_nohud", 1);
}

function private function_5b18bcabf85a0380() {
  pbgpostfxbundleend(self, "cer_zm_speed_blur");
  self setshowcontrail(0);
  self stoprumble("low_highfreq");
  utility::delaythread(0.75, &zm_fasttravel::function_4f89a22055949335, 0);
  self setscriptablepartstate("wingsuit_fx", "off");
}

function private function_bf5e58a1601a8929() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x42>", "<dev string:x51>", &function_c30cc04295a9b3c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x5f>", "<dev string:x6a>", &function_c30cc04295a9b3c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x74>", "<dev string:x7f>", &function_c30cc04295a9b3c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x89>", "<dev string:x94>", &function_c30cc04295a9b3c5, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x9e>", "<dev string:xa9>", &function_c30cc04295a9b3c5, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb3>", "<dev string:xc5>", &function_f80490136c160434, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xcf>", "<dev string:xe9>", &function_c9a45c11a9cf53d0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xf4>", "<dev string:x10b>", &function_9a9582d9d69b4e8f, 1);
  devgui::function_77df7fe7dd273e10();
}

function private function_c30cc04295a9b3c5(params) {
  if(!isDefined(params[0])) {
    return;
  }

  player = level.players[0];
  path = undefined;
  var_bce93d4f2ae719c0 = 1;

  switch (params[0]) {
    case #"hash_31103cbc01bd7f53":
      path = level.var_afedf5e7005a3f75.var_13603a907c694fde;
      var_bce93d4f2ae719c0 = 0;
      break;
    case #"hash_311041bc01bd8732":
      path = level.var_afedf5e7005a3f75.var_13603d907c695677;
      break;
    case #"hash_311042bc01bd88c5":
      path = level.var_afedf5e7005a3f75.var_13603c907c695444;
      break;
    case #"hash_31103fbc01bd840c":
      path = level.var_afedf5e7005a3f75.var_13603f907c695add;
      break;
    case #"hash_de2753955b23505b":
    default:
      break;
  }

  player dontinterpolate();

  if(var_bce93d4f2ae719c0) {
    player setOrigin(level.var_afedf5e7005a3f75.var_f830a7fcff88ef9b.origin);
    player setplayerangles(level.var_afedf5e7005a3f75.var_f830a7fcff88ef9b.angles);
  } else {
    player setOrigin(level.var_afedf5e7005a3f75.var_5af255538baf5fc5.origin);
    player setplayerangles(level.var_afedf5e7005a3f75.var_5af255538baf5fc5.angles);
  }

  var_3b45147e7f19934e = {
    #var_bce93d4f2ae719c0: 1
  };
  player thread function_bfcbb2ea1cdfec0b(path, var_3b45147e7f19934e);
}

function private function_f80490136c160434() {
  player = level.players[0];

  if(!isDefined(player.ninja_kite)) {
    player function_ce8667e5caf44b19();
    return;
  }

  player function_e4c22066b80342b0();
}

function private function_c9a45c11a9cf53d0() {
  if(!level.var_afedf5e7005a3f75.var_7ed69d813f40bc9) {
    function_4eef0bdd8c09cbd3(level.players[0]);
    level.var_afedf5e7005a3f75.var_7ed69d813f40bc9 = 1;
    return;
  }

  function_2c831537eadd85cb();
  level.var_afedf5e7005a3f75.var_7ed69d813f40bc9 = undefined;
}

function private function_9a9582d9d69b4e8f() {
  var_2b1b74ebaefdb14a = getentitylessscriptablearray(%"hash_6a4269257609d106");

  foreach(Streamer in var_2b1b74ebaefdb14a) {
    Streamer setscriptablepartstate("<dev string:x121>", "<dev string:x127>");
  }
}

# /