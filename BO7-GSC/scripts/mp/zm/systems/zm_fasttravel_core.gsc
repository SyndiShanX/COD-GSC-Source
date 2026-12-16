/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_fasttravel_core.gsc
********************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\zm_player.gsc;
#using script_376710f138a3aae7;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_56e2519a4d33f9a2;
#using script_636b34758a0fb434;
#using scripts\mp\anim_scene.gsc;
#using script_71028291285363d;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\compass;
#using scripts\mp\laststand;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;

#namespace namespace_152f7b00a4d40a84;

function private autoexec __init__system__() {
  system::register(#"hash_5eda22caa75f53cb", undefined, &pre_init, &post_init);
}

function pre_init() {
  level._effect["vfx_player_screen_distortion"] = loadfxasset("vfx_jup_ob_gameplay_zm_screen_elec_shock_bot");
  level._effect["wormhole_vfx"] = loadfxasset("vfx_t10_gameplay_zm_aether_tear_portal_tunnel_1p");
  setdvarifuninitialized(@ "hash_f6d3570dc7b0b026", 0);

  if(!isDefined(level.var_8fd0b4006c453b44)) {
    level.var_8fd0b4006c453b44 = spawnStruct();
  }

  var_44f969436b2b81ed = getscriptbundlenames("fasttravelsettings");

  foreach(bundle in var_44f969436b2b81ed) {
    var_901a10c228bd971f = getscriptbundle(bundle);
    function_ba5d24026e364b24(var_901a10c228bd971f);
  }
}

function function_ba5d24026e364b24(var_901a10c228bd971f) {
  level.var_8fd0b4006c453b44.var_c791990671337c74 = var_901a10c228bd971f.var_c791990671337c74 ?? "zm_t10_teleport_vortex";
  level.var_8fd0b4006c453b44.var_47f8d98ac9667b45 = var_901a10c228bd971f.var_47f8d98ac9667b45;

  if(!isDefined(level.var_8fd0b4006c453b44.var_747103a5509e874c)) {
    level.var_8fd0b4006c453b44.var_747103a5509e874c = [];
  }

  foreach(data in var_901a10c228bd971f.fasttraveldata) {
    if(isDefined(data.var_c49c4bfc1121c983)) {
      if(!isDefined(level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983])) {
        level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983] = spawnStruct();
      }

      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_1fce01ccc07be12f = data.var_1fce01ccc07be12f ?? "teleport_portal_zm";
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_41e055c4d98dd1d4 = data.var_41e055c4d98dd1d4;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_ece53a0a154aa1c0 = data.var_ece53a0a154aa1c0;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_7bf634d8bbd49ba4 = data.var_7bf634d8bbd49ba4;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_b7568d275536ca27 = data.var_b7568d275536ca27;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_9f44ae350ab4d0cf = data.var_9f44ae350ab4d0cf;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_89e6bfcfcd52824b = data.var_89e6bfcfcd52824b;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].fasttravelcost = data.fasttravelcost;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_59e9b2b8ad6d622 = data.var_59e9b2b8ad6d622;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_c0ffafd2c238ef34 = data.var_c0ffafd2c238ef34;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_bd653cb01ecd139b = data.var_bd653cb01ecd139b;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].movementtype = data.movementtype;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_640e35bf8be5b49a = data.var_640e35bf8be5b49a;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_d9b1e3cf08b49316 = data.var_d9b1e3cf08b49316;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_bccf8165f6807498 = data.var_bccf8165f6807498;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_3f6b7fdf376d0525 = data.var_3f6b7fdf376d0525;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_f649b85b3c82c2b4 = data.var_f649b85b3c82c2b4;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_c9e0266e3e37dd50 = data.var_c9e0266e3e37dd50;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_b452528a75fd2760 = data.var_b452528a75fd2760;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_4d5acd79acb24ee7 = data.var_4d5acd79acb24ee7;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_18ff8610dff995be = data.var_18ff8610dff995be;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_f3daaa968410ca37 = data.var_f3daaa968410ca37;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_7356d0194dc2471 = data.var_7356d0194dc2471;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_15654c6de710f0ff = data.var_15654c6de710f0ff;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_e1384f95bb621eee = data.var_e1384f95bb621eee;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_95238e4bbec40d59 = data.var_95238e4bbec40d59;
      level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_d77bf4f1b12dba66 = data.var_d77bf4f1b12dba66;

      if(isDefined(data.var_1afb147aa86f0464)) {
        level._effect["fasttravel_player_appear_vfx_" + data.var_c49c4bfc1121c983] = loadfxasset(data.var_1afb147aa86f0464);
        level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_1afb147aa86f0464 = "fasttravel_player_appear_vfx_" + data.var_c49c4bfc1121c983;
      }

      if(isDefined(data.var_5aec7d4e4108ebf6)) {
        level._effect["fasttravel_player_disappear_vfx_" + data.var_c49c4bfc1121c983] = loadfxasset(data.var_5aec7d4e4108ebf6);
        level.var_8fd0b4006c453b44.var_747103a5509e874c[data.var_c49c4bfc1121c983].var_5aec7d4e4108ebf6 = "fasttravel_player_disappear_vfx_" + data.var_c49c4bfc1121c983;
      }
    }
  }
}

function function_c76292b98034f1dd(data) {
  self.var_1fce01ccc07be12f = data.var_1fce01ccc07be12f;
  self.var_ece53a0a154aa1c0 = data.var_ece53a0a154aa1c0;
  self.var_41e055c4d98dd1d4 = data.var_41e055c4d98dd1d4;
  self.var_7bf634d8bbd49ba4 = data.var_7bf634d8bbd49ba4;
  self.var_b7568d275536ca27 = data.var_b7568d275536ca27;
  self.var_9f44ae350ab4d0cf = data.var_9f44ae350ab4d0cf;
  self.var_89e6bfcfcd52824b = data.var_89e6bfcfcd52824b;
  self.fasttravelcost = data.fasttravelcost;
  self.var_59e9b2b8ad6d622 = data.var_59e9b2b8ad6d622;
  self.var_c0ffafd2c238ef34 = data.var_c0ffafd2c238ef34;
  self.var_bd653cb01ecd139b = data.var_bd653cb01ecd139b;
  self.movementtype = data.movementtype;
  self.var_640e35bf8be5b49a = data.var_640e35bf8be5b49a;
  self.var_d9b1e3cf08b49316 = data.var_d9b1e3cf08b49316;
  self.var_bccf8165f6807498 = data.var_bccf8165f6807498;
  self.var_3f6b7fdf376d0525 = data.var_3f6b7fdf376d0525;
  self.var_f649b85b3c82c2b4 = data.var_f649b85b3c82c2b4;
  self.var_c9e0266e3e37dd50 = data.var_c9e0266e3e37dd50;
  self.var_b452528a75fd2760 = data.var_b452528a75fd2760;
  self.var_4d5acd79acb24ee7 = data.var_4d5acd79acb24ee7;
  self.var_18ff8610dff995be = data.var_18ff8610dff995be;
  self.var_f3daaa968410ca37 = data.var_f3daaa968410ca37;
  self.var_7356d0194dc2471 = data.var_7356d0194dc2471;
  self.var_15654c6de710f0ff = data.var_15654c6de710f0ff;
  self.var_e1384f95bb621eee = data.var_e1384f95bb621eee;
  self.var_95238e4bbec40d59 = data.var_95238e4bbec40d59;
  self.var_d77bf4f1b12dba66 = data.var_d77bf4f1b12dba66;

  if(isDefined(data.var_1afb147aa86f0464)) {
    self.var_1afb147aa86f0464 = data.var_1afb147aa86f0464;
  }

  if(isDefined(data.var_5aec7d4e4108ebf6)) {
    self.var_5aec7d4e4108ebf6 = data.var_5aec7d4e4108ebf6;
  }

  if(isDefined(self.var_3f6b7fdf376d0525)) {
    self.var_bd654eb2035d4834 = self.var_3f6b7fdf376d0525;
  } else {
    switch (self.var_f649b85b3c82c2b4) {
      case #"hash_ac88f2abecd948cb":
        self.var_bd654eb2035d4834 = "ui_icon_zm_ping_fast_travel_teleportation_and_portals";
        break;
      case #"hash_1fbc3e994f05f643":
        self.var_bd654eb2035d4834 = "ui_icon_zm_ping_all_other_fast_travel";
        break;
    }
  }

  if(isDefined(self.var_b452528a75fd2760)) {
    self.var_2b1078d862c102ae = self.var_b452528a75fd2760;
    return;
  }

  switch (self.var_c9e0266e3e37dd50) {
    case #"hash_ffb946c98b551ab":
      self.var_2b1078d862c102ae = &"shared_hintstrings/hint_buy";
      break;
    case #"hash_51d0616cbaf8c934":
      self.var_2b1078d862c102ae = &"shared_hintstrings/fasttravel_button_callout_aether_elevator";
      break;
  }
}

function post_init() {
  level utility::flag_wait("scriptables_ready");

  if(!level.gametypebundle.var_809dd58f8a112f22) {
    return;
  }

  val::group_register("anti_grav_launcher_flying", ["usability", "weapon_switch", "supers", "gesture", "killstreaks", "offhand_weapons", "offhand_primary_weapons", "offhand_secondary_weapons", "allow_movement", "allow_jump", "crouch", "prone", "damage", "fire", "show_hud", "melee"]);
  var_75ef6540d6776b8a = utility::getStructArray("zm_fasttravel", "targetname");

  if(var_75ef6540d6776b8a.size == 0) {
    return;
  }

  level.var_576445c1b2f1d271["override_player_can_use_fasttravel"] = &function_3c27029e9fc45033;
  utility::array_thread(var_75ef6540d6776b8a, &function_acb8c0719ddcc3d0);

  function_9f63596ac7649abb();
}

function function_acb8c0719ddcc3d0() {
  level endon(#"game_ended");

  if(!isDefined(level.var_8fd0b4006c453b44.var_747103a5509e874c[self.script_noteworthy])) {
    assertmsg("<dev string:x24>" + self.script_noteworthy + "<dev string:x4e>");
    return;
  }

  level.var_8fd0b4006c453b44.var_747103a5509e874c[self.script_noteworthy].script_struct = self;
  function_c76292b98034f1dd(level.var_8fd0b4006c453b44.var_747103a5509e874c[self.script_noteworthy]);

  if(self.var_89e6bfcfcd52824b) {
    return;
  }

  switch (self.movementtype) {
    case #"hash_b6eaac392bc793a6":
      function_4dbe49dd489915f4();
      break;
    case #"hash_5952de3cf0e24426":
      break;
  }

  waitframe();

  if(!isDefined(self.angles)) {
    self.angles = (0, 0, 0);
  }

  if(self.var_9f44ae350ab4d0cf) {
    if(isDefined(self.var_7bf634d8bbd49ba4)) {
      self.var_b50fe595384d7c4f = utility::spawn_model(self.var_7bf634d8bbd49ba4, self.origin, self.angles);
    } else if(isDefined(self.var_1fce01ccc07be12f)) {
      z_offset = self.var_41e055c4d98dd1d4;
      self.var_b50fe595384d7c4f = spawnscriptable(self.var_1fce01ccc07be12f, self.origin + (0, 0, z_offset), self.angles);
    }
  }

  if(!self.var_f3daaa968410ca37 && !level.var_8fd0b4006c453b44.var_747103a5509e874c[self.var_b7568d275536ca27].var_89e6bfcfcd52824b) {
    var_5aee6f8fc7be1ab9 = self.origin + anglesToForward(self.angles) * self.var_18ff8610dff995be;
    self.interact = interaction::register_interact(var_5aee6f8fc7be1ab9, 96, &function_868501bd7c06243d);
    self.interact interaction::function_316e9b54139e4683(&function_a08d0b451453f7b);
    self.interact.var_7899dd4d8ac31d1a = self;
    self.interact.var_7899dd4d8ac31d1a.var_2efb9165f56da06d = 1;
  }

  if(isDefined(self.var_59e9b2b8ad6d622)) {
    level utility::flag_wait(self.var_59e9b2b8ad6d622);
  }

  if(isDefined(self.var_b50fe595384d7c4f)) {
    if(isDefined(self.var_ece53a0a154aa1c0)) {
      self.var_b50fe595384d7c4f setscriptablepartstate("base", self.var_ece53a0a154aa1c0);
    } else {
      self.var_b50fe595384d7c4f setscriptablepartstate("base", "idle");
    }

    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", self.var_b50fe595384d7c4f, "icon");
  }

  if(isDefined(self.interact) || level.var_8fd0b4006c453b44.var_747103a5509e874c[self.var_b7568d275536ca27].var_89e6bfcfcd52824b) {
    return;
  }

  var_5aee6f8fc7be1ab9 = self.origin + anglesToForward(self.angles) * self.var_18ff8610dff995be;
  self.interact = interaction::register_interact(var_5aee6f8fc7be1ab9, 96, &function_868501bd7c06243d);
  self.interact interaction::function_316e9b54139e4683(&function_a08d0b451453f7b);
  self.interact.var_7899dd4d8ac31d1a = self;
  self.interact.var_7899dd4d8ac31d1a.var_2efb9165f56da06d = 1;
}

function function_4dbe49dd489915f4() {
  var_8ff7a48b3fec2539 = utility::getStructArray(self.target, "targetname");

  foreach(sub in var_8ff7a48b3fec2539) {
    if(sub.script_noteworthy == "start") {
      self.var_84e65ae870eb540a = sub;
      continue;
    }

    if(sub.script_noteworthy == "handle") {
      self.var_d884d9d0c491e52c = sub;
      continue;
    }

    if(sub.script_noteworthy == "end") {
      self.var_325dd4aefaddd9bf = sub;
    }
  }
}

function function_a08d0b451453f7b(usable, player) {
  var_f27d205e0820d415 = usable.var_7899dd4d8ac31d1a.var_640e35bf8be5b49a;
  var_405c28b5186a34d = usable.var_7899dd4d8ac31d1a.var_d9b1e3cf08b49316;
  var_bd654eb2035d4834 = usable.var_7899dd4d8ac31d1a.var_bd654eb2035d4834;
  var_16c0f93f23167ecd = usable.var_7899dd4d8ac31d1a.var_2b1078d862c102ae;

  if(isDefined(usable.var_fc756798418d1bb9)) {
    result = [[usable.var_fc756798418d1bb9]](usable, player);

    if(isDefined(result)) {
      return result;
    }
  }

  if(isDefined(player) && player.interactions_disabled || player isemoteactive() || level.var_6f7c74f0631d7019 || player isparachuting() || player.var_c51fe993f3dc78d9 || usable.var_7899dd4d8ac31d1a.var_1658ca9ee53aaffd) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(usable.var_7899dd4d8ac31d1a.fasttravelcost == 0) {
    var_776a268784e089af = &"";
    var_d3e5c3e8160e26e1 = undefined;
  } else {
    var_776a268784e089af = &"shared_hintstrings/cost_essence";
    var_d3e5c3e8160e26e1 = usable.var_7899dd4d8ac31d1a.fasttravelcost;
  }

  if(!usable.var_7899dd4d8ac31d1a.var_2efb9165f56da06d || usable.var_e26932b14b792eb3 || isDefined(usable.var_7899dd4d8ac31d1a.var_59e9b2b8ad6d622) && !utility::flag(usable.var_7899dd4d8ac31d1a.var_59e9b2b8ad6d622)) {
    if(usable.var_e26932b14b792eb3) {
      aux_text = usable.var_7899dd4d8ac31d1a.var_d77bf4f1b12dba66;
    } else if(isDefined(usable.var_7899dd4d8ac31d1a.var_59e9b2b8ad6d622) && !utility::flag(usable.var_7899dd4d8ac31d1a.var_59e9b2b8ad6d622)) {
      aux_text = usable.var_7899dd4d8ac31d1a.var_4d5acd79acb24ee7;
    }

    if(!isDefined(aux_text)) {
      aux_text = usable.var_7899dd4d8ac31d1a.var_7356d0194dc2471;
    }

    return {
      #interactable: 0, #aux_text: aux_text, #buttoncallout: var_16c0f93f23167ecd, #var_d3e5c3e8160e26e1: var_d3e5c3e8160e26e1, #var_776a268784e089af: var_776a268784e089af, #icon: var_bd654eb2035d4834, #description: var_405c28b5186a34d, #title: var_f27d205e0820d415, #string: &"", #type: "HINT_BUTTON"};
  }

  if(isarray(usable.var_b8b1708ca1ae7d42) && usable.var_b8b1708ca1ae7d42.size != 0) {
    foreach(info in usable.var_b8b1708ca1ae7d42) {
      if(info.player == player) {
        find = info;
        break;
      }
    }

    if(find && find.var_d0e69d16571cf483 >= 0 && usable.var_7899dd4d8ac31d1a.var_95238e4bbec40d59) {
      var_776a268784e089af = usable.var_7899dd4d8ac31d1a.var_e1384f95bb621eee;
      var_d3e5c3e8160e26e1 = find.var_d0e69d16571cf483;
    } else {
      var_776a268784e089af = &"shared_hintstrings/cost_essence";
      var_d3e5c3e8160e26e1 = usable.var_7899dd4d8ac31d1a.fasttravelcost;
    }

    return {
      #interactable: 0, #aux_text: usable.var_7899dd4d8ac31d1a.var_15654c6de710f0ff, #buttoncallout: var_16c0f93f23167ecd, #var_d3e5c3e8160e26e1: find.var_d0e69d16571cf483, #var_776a268784e089af: usable.var_7899dd4d8ac31d1a.var_e1384f95bb621eee, #icon: var_bd654eb2035d4834, #description: var_405c28b5186a34d, #title: var_f27d205e0820d415, #string: &"", #type: "HINT_BUTTON"};
  }

  if(usable.var_7899dd4d8ac31d1a.fasttravelcost != 0) {
    aux_text = &"";
    var_4815cf7722667dab = 1;

    if(!player currency::function_a1686337d9f29f1f(#"essence", usable.var_7899dd4d8ac31d1a.fasttravelcost)) {
      aux_text = &"shared_hintstrings/not_enough_essence";
      var_4815cf7722667dab = 0;
    }
  }

  return {
    #interactable: var_4815cf7722667dab, #aux_text: aux_text, #buttoncallout: var_16c0f93f23167ecd, #var_d3e5c3e8160e26e1: var_d3e5c3e8160e26e1, #var_776a268784e089af: var_776a268784e089af, #icon: var_bd654eb2035d4834, #description: var_405c28b5186a34d, #title: var_f27d205e0820d415, #string: &"", #type: "HINT_BUTTON"};
}

function function_3c27029e9fc45033(player, interact) {
  if(player.var_d1c4c78b9fb7d153 || level.var_6f7c74f0631d7019) {
    return false;
  }

  if(isarray(interact.var_b8b1708ca1ae7d42)) {
    foreach(info in interact.var_b8b1708ca1ae7d42) {
      if(info.player == player) {
        return false;
      }
    }
  }

  if(isDefined(interact.var_5434f2cd988956b) && arraycontains(interact.var_5434f2cd988956b, player)) {
    return false;
  }

  if(!interact.var_7899dd4d8ac31d1a.var_2efb9165f56da06d) {
    return false;
  }

  if(player isemoteactive()) {
    return false;
  }

  if(!player utility::callsharedfunc(#"bgb", #"hash_e47d9b7a1bc28040")) {
    return false;
  }

  return true;
}

function private function_868501bd7c06243d(player) {
  level endon(#"game_ended");

  if(isDefined(player) && player.interactions_disabled || player isparachuting()) {
    return;
  }

  if(!self.var_7899dd4d8ac31d1a.var_2efb9165f56da06d) {
    return;
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_59e9b2b8ad6d622)) {
    if(!utility::flag(self.var_7899dd4d8ac31d1a.var_59e9b2b8ad6d622)) {
      return;
    }
  }

  if(isDefined(level.var_576445c1b2f1d271["override_player_can_use_fasttravel"]) && ![[level.var_576445c1b2f1d271["override_player_can_use_fasttravel"]]](player, self)) {
    return;
  }

  if(isDefined(player) && isDefined(self.var_7899dd4d8ac31d1a.script_cost) && self.var_7899dd4d8ac31d1a.script_cost != 0) {
    if(!player currency::attempt_purchase(#"essence", self.var_7899dd4d8ac31d1a.script_cost, 1, 0, #"fast_travel")) {
      iprintlnbold("<dev string:x74>");

      return;
    }
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_bd653cb01ecd139b)) {
    params = spawnStruct();
    params.var_7899dd4d8ac31d1a = self.var_7899dd4d8ac31d1a;
    params.player = player;
    level notify(self.var_7899dd4d8ac31d1a.var_bd653cb01ecd139b, params);
  }

  player.var_d1c4c78b9fb7d153 = 1;
  var_e5ec0b53f065e95f = self.var_7899dd4d8ac31d1a.var_57c31258748ae730;

  if(!isDefined(var_e5ec0b53f065e95f)) {
    var_e5ec0b53f065e95f = self.var_7899dd4d8ac31d1a.var_b7568d275536ca27;
  }

  s_destination = function_cd8e115248d0de9b(var_e5ec0b53f065e95f);
  self.var_7899dd4d8ac31d1a.var_5a5626a7d4b2feb = player;
  player thread function_90d3198189e54294(self.var_7899dd4d8ac31d1a);

  switch (self.var_7899dd4d8ac31d1a.movementtype) {
    case #"hash_1fbc3e994f05f643":
      level thread function_cbb08198e7c84adf(s_destination, player);
      break;
    case #"hash_d7fc0178c265d3dd":
      level thread function_cbb08198e7c84adf(s_destination, player, 1, 0, 1);
      break;
    case #"hash_5952de3cf0e24426":
      level thread function_ff41d5544288a208(player, s_destination);
      break;
    case #"hash_b6eaac392bc793a6":
      function_16444ae45d87d6b8();
      level thread function_86757a559fc064f6(player, self.var_7899dd4d8ac31d1a);
      break;
    case #"hash_962e81eaa0189796":
      level thread function_4f144a5822f6c586(player, s_destination);
      break;
  }

  if(isent(self)) {
    self playsoundevent(%"sndevent_teleportation_begin_3d", player);
  }

  player thread function_3ad68ae46b7b9bce(self);
}

function function_90d3198189e54294(var_7899dd4d8ac31d1a, player) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(var_7899dd4d8ac31d1a.var_5aec7d4e4108ebf6)) {
    playFX(level._effect[var_7899dd4d8ac31d1a.var_5aec7d4e4108ebf6], self.origin);
  }

  self waittill(#"fasttravel_over");
  waitframe();

  if(isDefined(var_7899dd4d8ac31d1a.var_1afb147aa86f0464)) {
    playFX(level._effect[var_7899dd4d8ac31d1a.var_1afb147aa86f0464], self.origin);
  }
}

#using_animtree("script_model");

function private function_16444ae45d87d6b8() {
  level.scr_animtree["player"] = #animtree;
  level.scr_anim["player"]["player_flying_midair"][0] = % t10_mp_cannon_fly;
  level.scr_eventanim["player"]["player_flying_midair"][0] = % "t10_mp_cannon_fly";
  level.scr_viewmodelanim["player"]["player_flying_midair"][0] = "t10_vm_cannon_fly";
}

function private function_86757a559fc064f6(player, start_struct) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");

  if(!player utility::ent_flag("flying_midair")) {
    player canceloffhands();
    player stopanimscriptsceneevent();
    player stopgestureviewmodel();

    if(player isviewmodelanimplaying()) {
      player stopviewmodelanim();
    }

    player utility::ent_flag_set("flying_midair");
    assert(isDefined(start_struct.var_84e65ae870eb540a) && isDefined(start_struct.var_d884d9d0c491e52c) && isDefined(start_struct.var_325dd4aefaddd9bf), "<dev string:x87>");
    start_pos = start_struct.var_84e65ae870eb540a.origin;
    start_angles = start_struct.var_84e65ae870eb540a.angles ?? start_struct.angles;
    player.linktoent = player utility::spawn_tag_origin(player.origin, player getplayerangles(0));
    player playerlinktodelta(player.linktoent, "tag_origin", 1, 0, 0, 30, 30, 1, 1);
    player.linktoent moveTo(start_pos, 0.3, 0.1, 0.1);
    player.linktoent rotateTo(start_angles, 0.3, 0.1, 0.1);
    player.var_68a0b94c11b03d1c = player getcurrentweapon();
    player childthread inventory_utility::givegunlessweapon();
    wait 0.3;

    if(player) {
      player unlink();
      player.linktoent delete();
      player.linktoent = undefined;
      player setOrigin(start_pos);
      player setplayerangles(start_angles);
      waitframe();
    }

    while(player && player inventory_utility::isanymonitoredweaponswitchinprogress()) {
      waitframe();
    }

    if(player) {
      actorplayer = anim_scene::anim_scene_create_actor(player, "player", 1, 0);
      actorplayer.angles = self.angles;
      player create_player_rig(actorplayer);
      player thread function_ae28a0894a359cf2(actorplayer);
      start_struct thread function_4ff4c4e50376d767(player, actorplayer);
      player playsoundtoplayer("evt_zm_fast_travel_launch_plr", player);
      player playsoundtoplayer("evt_zm_fast_travel_fly_wind_plr", player);
    }
  }
}

function private function_ae28a0894a359cf2(actorplayer) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  scene_node = spawnStruct();
  scene_node.origin = self.origin;
  scene_node.angles = self.angles;
  scene_node thread anim_scene::anim_scene_loop([actorplayer], "player_flying_midair", 0, 0);
  utility::function_adae3a467e19ce3("flying_midair");
  scene_node anim_scene::anim_scene_stop();
  self stopanimscriptsceneevent();
  utility::ent_flag_clear("animating");
  val::reset_all("anim_scene");
  actorplayer.player_rig delete();

  while(self isviewmodelanimplaying()) {
    waitframe();
  }

  thread inventory_utility::takegunlessweapon(self.var_68a0b94c11b03d1c);
  self.var_68a0b94c11b03d1c = undefined;
}

function private create_player_rig(actorplayer) {
  self endon(#"death");

  if(!utility::ent_flag_exist("animating")) {
    utility::ent_flag_init("animating");
  }

  utility::ent_flag_set("animating");
  dir = vectorNormalize(anglesToForward(self.angles));
  var_d18e0fe9b1b35071 = dir * -5 + self.origin;
  actorplayer.player_rig = spawn("script_arms", var_d18e0fe9b1b35071 + (0, 0, -5), 0, 0, self);
  actorplayer.player_rig.animname = actorplayer.animname;
  actorplayer.player_rig useanimtree(#animtree);
  actorplayer.player_rig.entity = self;

  if(!isDefined(actorplayer.angles)) {
    actorplayer.angles = (0, 0, 0);
  }

  var_505d6af32dcb35f8 = actorplayer.angles;
  self setplayerangles((0, var_505d6af32dcb35f8[1], var_505d6af32dcb35f8[2]));
  actorplayer.player_rig.angles = actorplayer.angles;
  self playerlinktodelta(actorplayer.player_rig, "tag_player", 0, 25, 25, 20, 20, 1, 1);
  actorplayer.player_rig hide();
  actorplayer.player_rig showonlytoplayer(self);
}

function private function_4ff4c4e50376d767(player, actorplayer) {
  level endon(#"game_ended");
  player endon(#"death");
  var_8569f07b3c72cd06 = self.targetname;
  s_start = self.var_84e65ae870eb540a;
  var_4118aec8470d34de = self.var_d884d9d0c491e52c;
  var_4b4e6b999024cf0d = self.var_325dd4aefaddd9bf;
  player function_6a3e4d2f90c0e427(var_4b4e6b999024cf0d);
  var_bd112cbcc29d0292 = utility::spawn_tag_origin(player.origin, player.angles);
  actorplayer.player_rig linkTo(var_bd112cbcc29d0292);
  thread function_48b006834e47b7ce(player, var_bd112cbcc29d0292, vectorNormalize(var_4b4e6b999024cf0d.origin - s_start.origin));
  var_bd112cbcc29d0292 function_4eb04911ab250a19(s_start.origin, var_4b4e6b999024cf0d.origin, var_4118aec8470d34de.origin, 2, 18);
}

function function_48b006834e47b7ce(player, var_80f0a38c04a5950c, v_dir) {
  level endon(#"game_ended");
  player endon(#"death");
  var_80f0a38c04a5950c waittill(#"hash_f6e798501093ab72");
  player setshowcontrail(1);
  player thread function_5c4e72bad6e4c01d();
  var_80f0a38c04a5950c waittill(#"hash_e661f1eb81919568");
  var_80f0a38c04a5950c delete();
  player notify(#"hash_9cd906c92066876");
  player setshowcontrail(0);
  player utility::ent_flag_clear("flying_midair");
  player val::group_reset("anti_grav_launcher_flying");
  player val::set("anti_grav_launcher_flying", "ignore_playable_area_check", 0);
  player.var_d1c4c78b9fb7d153 = 0;
  self.interact.var_e26932b14b792eb3 = 0;
  var_535801635eea739e = function_b5c1ee3b3d3127b6();

  if(var_535801635eea739e) {
    var_535801635eea739e.var_e26932b14b792eb3 = 0;
  }

  level thread function_82b678a1a54e9e1(player);
  player function_ec230bd50bdba27c(1);
  player knockback((v_dir[0], v_dir[1], -1), 500);
  player stoprumble("damage_light");
  waitframe();

  if(isalive(player)) {
    player thread function_8366bb88e62833de();
    player utility::delaycallendon(1, "death_or_disconnect", &function_ec230bd50bdba27c, 0);
  }
}

function function_b5c1ee3b3d3127b6() {
  return level.var_8fd0b4006c453b44.var_747103a5509e874c[self.var_b7568d275536ca27].script_struct.interact;
}

function private function_4eb04911ab250a19(start_pos, end_pos, control_pos, time, fly_speed) {
  self endon(#"death");
  accel_frac = 0.45;
  decel_frac = 0;
  var_64b5d34a4c778083 = 0;

  if(!isDefined(var_64b5d34a4c778083)) {
    var_64b5d34a4c778083 = 0;
  }

  start_point = start_pos;
  end_point = end_pos;
  control_point = control_pos;
  t = 0;
  move_start = gettime();
  fly_speed /= 100;
  var_7b2343635a7467c0 = 1 - decel_frac;
  self notify(#"hash_f6e798501093ab72");

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    t = (gettime() - move_start) / 1000 / time;

    if(t < accel_frac) {
      var_d73d102f94d38b46 = t / accel_frac;
      var_e22e6b1aba4f620e = easepower(var_d73d102f94d38b46, 2, 1, 1);
      var_e22e6b1aba4f620e = clamp(var_e22e6b1aba4f620e, 0, 1);
    } else if(t > var_7b2343635a7467c0) {
      var_55bef8fc01e847b7 = (t - var_7b2343635a7467c0) / decel_frac;
      var_e22e6b1aba4f620e = 1 - easesine(var_55bef8fc01e847b7, 1, 0);
      var_e22e6b1aba4f620e = clamp(var_e22e6b1aba4f620e, 0, 1);
    } else {
      var_e22e6b1aba4f620e = 1;
    }

    t += var_e22e6b1aba4f620e * fly_speed;

    if(t <= 1) {
      oldpos = self.origin;

      op1 = pow(1 - t, 2);
      op2 = 2 * (1 - t) * t;
      op3 = pow(t, 2);
      xdest = op1 * start_point[0] + op2 * control_point[0] + op3 * end_point[0];
      ydest = op1 * start_point[1] + op2 * control_point[1] + op3 * end_point[1];
      zdest = op1 * start_point[2] + op2 * control_point[2] + op3 * end_point[2];
      self.origin = (xdest, ydest, zdest);

      if(var_64b5d34a4c778083) {
        thread utility::draw_line_for_time(self.origin, oldpos, 1, 1, 1, time * 10);
      }
    } else {
      break;
    }

    waitframe();
  }

  self notify(#"hash_e661f1eb81919568");
}

function private function_5c4e72bad6e4c01d() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_9cd906c92066876");
  start_time = gettime();

  while(gettime() - start_time <= 300) {
    self earthquakeforplayer(0.6, 0.1, self.origin, 600);
    self playRumbleOnEntity("damage_heavy");
    wait 0.1;
  }

  while(true) {
    self earthquakeforplayer(0.15, 0.1, self.origin, 600);
    self playRumbleOnEntity("damage_light");
    wait 0.1;
  }
}

function private function_8366bb88e62833de() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  time = 0.8;

  while(time >= 0) {
    self earthquakeforplayer(0.6, 0.1, self.origin, 64);
    self playRumbleOnEntity("damage_heavy");
    time -= 0.1;
    wait 0.1;
  }
}

function private function_82b678a1a54e9e1(player) {
  a_ai = getaiarrayinradius(player.origin, 128);

  foreach(ai in a_ai) {
    if(isalive(ai)) {
      v_dir = ai.origin - player.origin;
      ai zombie_knockdown::function_6fc167d4a3590991(player.origin, 999);
      waitframe();
    }
  }
}

function private function_4f144a5822f6c586(player, s_destination) {
  level endon(#"game_ended");

  if(player) {
    player endon(#"death_or_disconnect");
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_575e169ccbb207f8)) {
    return;
  }

  player utility::ent_flag_set("fasttravel_start");
  params = {
    #delay: 0, #player: player
  };
  callback::callback("callback_play_ae_vo", params);
  player thread function_3ad68ae46b7b9bce(self);
  player function_12b11b69ea8587b8(1);
  player function_4f89a22055949335(1);
  player val::set("fasttravel", "weapon", 0);
  player val::set("fasttravel", "crouch", 0);
  player val::set("fasttravel", "prone", 0);
  player val::set("aether_elevator_tp", "allow_toggle_third_person", 0);
  player function_6a3e4d2f90c0e427(s_destination);

  if(!isDefined(self.var_7899dd4d8ac31d1a.angles)) {
    self.var_7899dd4d8ac31d1a.angles = (0, 0, 0);
  }

  var_fac7325bf61d7a86 = player getEye();
  var_9b0535a434f74a2c = player getplayerangles();
  player playRumbleOnEntity("damage_heavy");
  playFX(level._effect["aether_orb_spawn"], var_fac7325bf61d7a86, anglesToForward(var_9b0535a434f74a2c));
  var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", player.origin, player.angles);
  var_f5ebaff9b20f26ea = spawnscriptable("aether_elevator_audio", (0, 0, 0), (0, 0, 0), var_2b0c20cebe23ba0b);
  playFXOnTag(level._effect["aether_orb"], var_2b0c20cebe23ba0b, "tag_origin");
  playfxontagforclients(level._effect["aether_orb_cam"], player, "tag_eye", player);
  player playerhide();
  player playerlinkTo(var_2b0c20cebe23ba0b, "tag_origin", 1, 0, 0, 0, 0);
  var_c430e398f22f2648 = 64 * vectorNormalize(self.var_7899dd4d8ac31d1a.origin - s_destination.origin)[2];
  var_4e12d98d02028ed0 = 1;

  if(var_c430e398f22f2648 < 0) {
    var_4e12d98d02028ed0 = -1;
  }

  var_59d2cbb102282176 = self.var_7899dd4d8ac31d1a.angles + (var_c430e398f22f2648, 180, 0);
  var_b2c9720e09f44e38 = self.var_7899dd4d8ac31d1a.origin + (0, 0, 32 * var_4e12d98d02028ed0 * -1);
  var_2b0c20cebe23ba0b moveTo(var_b2c9720e09f44e38, 0.4);
  var_2b0c20cebe23ba0b rotateTo(var_59d2cbb102282176, 0.4);
  wait 0.4;
  v_destination = s_destination.origin + (0, 0, 24 * var_4e12d98d02028ed0);
  var_95800b6502e7d66b = abs(v_destination[2] - var_b2c9720e09f44e38[2]);
  n_move_time = var_95800b6502e7d66b / 1400;
  var_8c735ff7ce792152 = n_move_time * 0.85;
  var_5b5e0a0a98fb702e = angleclamp(var_2b0c20cebe23ba0b.angles[1]);
  var_726007568e783dfa = angleclamp(s_destination.angles[1]);
  var_d952b3943da97ae5 = 180 - abs(abs(var_726007568e783dfa - var_5b5e0a0a98fb702e) - 180);
  var_4700e2ba65fbe042 = mod(var_59d2cbb102282176[1] - var_9b0535a434f74a2c[1] + 180, 360) - 180;

  if(var_4700e2ba65fbe042 <= 0) {
    var_d952b3943da97ae5 *= -1;
  }

  var_2b0c20cebe23ba0b moveTo(v_destination, n_move_time);
  var_2b0c20cebe23ba0b rotateby((0, var_d952b3943da97ae5, 0), var_8c735ff7ce792152 + 0.5);
  var_919ccbfcfa4b4c4e = n_move_time - var_8c735ff7ce792152 + 0.125;
  s_landing = player function_2723774980bb17c4(s_destination);
  var_2b0c20cebe23ba0b utility::delaycall(var_8c735ff7ce792152, &rotateto, s_landing.angles, var_919ccbfcfa4b4c4e, var_919ccbfcfa4b4c4e - 0.1);
  wait n_move_time;
  var_2b0c20cebe23ba0b moveTo(s_landing.origin, 0.5, 0.49, 0.01);
  var_f5ebaff9b20f26ea setscriptablepartstate("audio", "finish_lift");
  wait 0.5;
  player playRumbleOnEntity("damage_heavy");
  killfxontag(level._effect["aether_orb"], var_2b0c20cebe23ba0b, "tag_origin");
  killfxontag(level._effect["aether_orb_cam"], player, "tag_eye");
  var_f5ebaff9b20f26ea setscriptablepartstate("audio", "complete");
  playFX(level._effect["aether_orb_despawn"], var_2b0c20cebe23ba0b.origin, anglesToForward(var_2b0c20cebe23ba0b.angles));
  var_f5ebaff9b20f26ea freescriptable();
  var_2b0c20cebe23ba0b delete();
  player playershow();
  playfxontagforclients(level._effect["scrnfx_aether_elevator_use"], player, "tag_origin", player);
  player thread function_ba4ce85983a03719(0.5);
  player function_4f89a22055949335(0);
  player function_12b11b69ea8587b8(0);
  player val::reset("aether_elevator_tp", "allow_toggle_third_person");
  player.var_d1c4c78b9fb7d153 = 0;
  player thread function_502febb2303a3d2f(2);
  player utility::ent_flag_clear("fasttravel_start");
}

function private function_502febb2303a3d2f(n_delay) {
  self endon(#"death_or_disconnect");
  self.var_c51fe993f3dc78d9 = 1;
  wait n_delay;
  self.var_c51fe993f3dc78d9 = undefined;
}

function private function_ba4ce85983a03719(n_dur) {
  self endon(#"death");
  vision_utility::function_89d3efe42060754c("zm_t10_garnet_vfx_cam_church", level.framedurationseconds);
  wait n_dur;
  vision_utility::function_6cb9d8e0202ee81("zm_t10_garnet_vfx_cam_church");
}

function function_cd8e115248d0de9b(var_93e4a0a8514ca47e) {
  self endon(#"death");

  if(isDefined(level.var_8fd0b4006c453b44.var_747103a5509e874c[var_93e4a0a8514ca47e])) {
    return level.var_8fd0b4006c453b44.var_747103a5509e874c[var_93e4a0a8514ca47e].script_struct;
  }
}

function function_3ad68ae46b7b9bce(portal) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(getdvarint(@ "hash_16b2d2ed36077e93", 0)) {
    return;
  }

  if(isDefined(portal.var_7899dd4d8ac31d1a.var_c0ffafd2c238ef34)) {
    var_590dfece3371b32a = {
      #var_d0e69d16571cf483: portal.var_7899dd4d8ac31d1a.var_c0ffafd2c238ef34, #player: self
    };

    if(!isDefined(portal.var_b8b1708ca1ae7d42)) {
      portal.var_b8b1708ca1ae7d42 = [];
    }

    portal.var_b8b1708ca1ae7d42[portal.var_b8b1708ca1ae7d42.size] = var_590dfece3371b32a;

    if(portal.var_7899dd4d8ac31d1a.var_95238e4bbec40d59) {
      find = undefined;

      foreach(info in portal.var_b8b1708ca1ae7d42) {
        if(info.player == self) {
          find = info;
          break;
        }
      }

      time_remaining = find.var_d0e69d16571cf483;
      var_acb64d15808b4a05 = 1;

      while(time_remaining > 0) {
        find.var_d0e69d16571cf483 = int(time_remaining);
        wait var_acb64d15808b4a05;
        time_remaining -= var_acb64d15808b4a05;
      }
    } else {
      wait portal.var_7899dd4d8ac31d1a.var_c0ffafd2c238ef34;
    }

    if(isDefined(self)) {
      find = undefined;

      foreach(info in portal.var_b8b1708ca1ae7d42) {
        if(info.player == self) {
          find = info;
          break;
        }
      }

      if(find) {
        portal.var_b8b1708ca1ae7d42 = arrayremove(portal.var_b8b1708ca1ae7d42, find);
      }
    }
  }
}

function function_cbb08198e7c84adf(s_destination, player, var_c3c20b69d17492d4, var_7e095e6dcc29d2af, var_88ad307d7779d275, var_adea237f67b03c1d) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!isDefined(s_destination)) {
    return;
  }

  var_4a9091b6877038c3 = utility::getStructArray(s_destination.target, "targetname");

  foreach(pos in var_4a9091b6877038c3) {
    if(pos.script_noteworthy == "player_position") {
      if(!isDefined(s_destination.var_cde175dea7d94dc4)) {
        s_destination.var_cde175dea7d94dc4 = [];
      }

      s_destination.var_cde175dea7d94dc4[s_destination.var_cde175dea7d94dc4.size] = pos;
    }
  }

  assert(isarray(s_destination.var_cde175dea7d94dc4) && s_destination.var_cde175dea7d94dc4.size >= 4, "<dev string:xe0>");

  if(player isonascender()) {
    player dropoffascender();
  }

  if(player isemoteactive()) {
    player stopemote();
  }

  waitframe();
  params = spawnStruct();
  params.player = player;
  params.s_destination = s_destination;
  callback::callback("on_player_warp", params);
  player notify(#"fasttravel_start");
  player function_4f89a22055949335(1);
  player utility::flag_set("is_in_fasttravel");
  wait 0.2;
  player function_6a3e4d2f90c0e427(s_destination);
  var_6787895101874fb4 = 0;

  if(s_destination.var_cde175dea7d94dc4.size > 0) {
    players = level.players;

    for(i = 0; i < players.size; i++) {
      if(isalive(players[i])) {
        spawnindex = i;

        if(spawnindex >= s_destination.var_cde175dea7d94dc4.size) {
          spawnindex = s_destination.var_cde175dea7d94dc4.size - 1;
        }

        players[i] setadditionalstreamposuntilcleared(s_destination.var_cde175dea7d94dc4[spawnindex].origin, 1);
      }

      if(player == players[i]) {
        var_6787895101874fb4 = i;
      }
    }
  }

  if(isalive(player)) {
    player function_b4ebfa0e8a2819fc(undefined, undefined, undefined, "player_do_fasttravel", s_destination.var_cde175dea7d94dc4[var_6787895101874fb4], undefined, undefined, 1, 1, 1, undefined, 1, var_7e095e6dcc29d2af, var_88ad307d7779d275, s_destination.targetname == "fasttravel_trigger", var_adea237f67b03c1d);
  }
}

function function_b4ebfa0e8a2819fc(var_540dd627d48c6795, var_906cd768d627bb71, var_cb789841c580cc57, str_notify, var_1f01174057453f91, var_517e0c9f606fd52f, var_caddf87ffbc2c3b4, var_98420eb1da9a06da, var_2a31a887eedb0f89, var_cefb78e5aba0aa2d, var_25050c377765cf27, var_6261749628b3ece2, var_7e095e6dcc29d2af, var_88ad307d7779d275, var_ef18bc26df951f8a = 0, var_adea237f67b03c1d) {
  level endon(#"end_game");
  self endon(#"disconnect");

  if(!isDefined(var_98420eb1da9a06da)) {
    var_98420eb1da9a06da = 0;
  }

  if(!isDefined(var_2a31a887eedb0f89)) {
    var_2a31a887eedb0f89 = 1;
  }

  if(!isDefined(var_cefb78e5aba0aa2d)) {
    var_cefb78e5aba0aa2d = 1;
  }

  if(!isDefined(var_25050c377765cf27)) {
    var_25050c377765cf27 = 0;
  }

  if(!isDefined(var_6261749628b3ece2)) {
    var_6261749628b3ece2 = 0;
  }

  if(!isDefined(var_88ad307d7779d275)) {
    var_88ad307d7779d275 = 0.3;
  }

  self.var_d1c4c78b9fb7d153 = 1;
  stopfxontagforclients(level._effect["vfx_player_screen_distortion"], self, "j_head", self);
  killfxontag(level._effect["vfx_player_screen_distortion"], self, "j_head");
  game_utility::fadetoblackforplayerkeepui(self, 1, var_88ad307d7779d275);
  function_12b11b69ea8587b8(1);

  if(isDefined(var_517e0c9f606fd52f)) {
    var_caddf87ffbc2c3b4 = var_517e0c9f606fd52f.script_string;
    self.var_caddf87ffbc2c3b4 = var_caddf87ffbc2c3b4;
    var_7cfa6a30ee8ff7ba = var_517e0c9f606fd52f.var_d2e6bd92229b88eb;
  }

  if(!var_98420eb1da9a06da) {
    while(level.var_ab803d030f39c652[var_caddf87ffbc2c3b4] == 1) {
      waitframe();
    }

    level thread function_ceedc64a79eab33a(var_caddf87ffbc2c3b4);
  }

  thread function_82590e8b31179537(var_1f01174057453f91, var_6261749628b3ece2, var_7e095e6dcc29d2af, var_cefb78e5aba0aa2d, var_88ad307d7779d275);

  if(var_adea237f67b03c1d) {
    utility::waittill_notify_and_time("fasttravel_over", var_adea237f67b03c1d);
  } else {
    self waittill(#"fasttravel_over");
  }

  a_ai = getaiarrayinradius(self.origin, 256);

  foreach(zombie in a_ai) {
    if(zombie.aicategory == "normal") {
      zombie zombie_knockdown::function_6fc167d4a3590991(self.origin);
    }
  }

  level thread game_utility::fadetoblackforplayerkeepui(self, 0, var_88ad307d7779d275);
  function_12b11b69ea8587b8(0);
  function_4f89a22055949335(0);
  utility::flag_clear("is_in_fasttravel");
  utility::ent_flag_set("fasttravel_done");

  if(isDefined(str_notify)) {
    level notify(str_notify);
  }

  self.var_caddf87ffbc2c3b4 = undefined;
  self notify(#"fasttravel_finished", var_517e0c9f606fd52f);
  params = spawnStruct();
  params.var_ef18bc26df951f8a = var_ef18bc26df951f8a;
  callback::callback("fasttravel_finished", params);
  utility::ent_flag_clear("fasttravel_done");
  self clearadditionalstreampos();
  compass::function_8de03c44dd7c14e4("zm_fasttravel", 0);
  callback::callback("update_mtx_scriptable");
}

function function_4f89a22055949335(var_94d1ab5da995e573) {
  if(var_94d1ab5da995e573) {
    val::set("fasttravel", "fire", 0);
    val::set("fasttravel", "offhand_weapons", 0);
    val::set("fasttravel", "allow_movement", 0);
    val::set("fasttravel", "ignoreme", 1);
    val::set("fasttravel", "freezecontrols", 1);
    val::set("fasttravel", "show_hud", 0);
    val::set("fasttravel", "killstreaks", 0);
    val::set("fasttravel", "ignore_playable_area_check", 1);
    val::set("fasttravel", "damage", 0);

    if(utility::ent_flag("field_upgrade_in_use")) {
      supers_mp::superusefinished();
    }

    return;
  }

  val::reset_all("fasttravel");
}

function private function_446161f9f459cdc(var_88ad307d7779d275, var_7e095e6dcc29d2af) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_f503f1022e412d15 = player::get_players_watching(1);
  thread function_8256429a0a737647();

  foreach(player in self.var_f503f1022e412d15) {
    if(isDefined(player)) {
      level thread game_utility::fadetoblackforplayerkeepui(player, 1, var_88ad307d7779d275);
    }
  }

  if(var_7e095e6dcc29d2af) {
    foreach(player in self.var_f503f1022e412d15) {
      player thread function_b420b53b27694f7e(1);
    }
  }

  self waittill(#"fasttravel_over");

  if(var_7e095e6dcc29d2af) {
    foreach(player in self.var_f503f1022e412d15) {
      player thread function_3583c74a3e6c1365(1);
    }
  }

  foreach(player in self.var_f503f1022e412d15) {
    if(isDefined(player)) {
      level thread game_utility::fadetoblackforplayerkeepui(player, 0, var_88ad307d7779d275);
    }
  }

  self.var_f503f1022e412d15 = undefined;
}

function private function_8256429a0a737647() {
  level endon(#"end_game");
  self endon(#"disconnect");
  self endon(#"fasttravel_over");

  foreach(player in level.players) {
    if(player == self) {
      continue;
    }

    if(arraycontains(self.var_f503f1022e412d15, player)) {
      continue;
    }

    if(!isDefined(var_1a1e989158adea65)) {
      var_1a1e989158adea65 = [];
    }

    var_1a1e989158adea65[var_1a1e989158adea65.size] = player;
  }

  foreach(other_player in var_1a1e989158adea65) {
    childthread function_5c826f704dab1723(other_player);
  }
}

function private function_5c826f704dab1723(other_player) {
  while(true) {
    other_player waittill(#"spectating_cycle");
    waittillframeend();

    if(!isDefined(other_player)) {
      continue;
    }

    spectated_player = other_player getspectatingplayer();

    if(spectated_player == self) {
      if(isarray(self.var_f503f1022e412d15)) {
        self.var_f503f1022e412d15[self.var_f503f1022e412d15.size] = other_player;
        other_player function_b420b53b27694f7e(1);
      }
    }
  }
}

function function_ceedc64a79eab33a(var_caddf87ffbc2c3b4) {
  level endon(#"end_game");
  level.var_ab803d030f39c652[var_caddf87ffbc2c3b4] = 1;
  wait 0.1;
  level.var_ab803d030f39c652[var_caddf87ffbc2c3b4] = undefined;
}

function function_82590e8b31179537(var_1f01174057453f91, var_6261749628b3ece2, var_7e095e6dcc29d2af, var_cefb78e5aba0aa2d, var_88ad307d7779d275 = 0.3) {
  level endon(#"end_game");
  self endon(#"disconnect");

  if(!isDefined(var_6261749628b3ece2)) {
    var_6261749628b3ece2 = 0;
  }

  if(!isDefined(var_7e095e6dcc29d2af)) {
    var_7e095e6dcc29d2af = 1;
  }

  thread function_446161f9f459cdc(var_88ad307d7779d275, var_7e095e6dcc29d2af);
  var_13b45a7c2f412e19 = self.origin;
  var_ce3a9be1e12996df = utility::getStructArray("teleport_room", "targetname");
  var_6081543fe6b042eb = function_c10a103f92f5a219(self);
  var_fceab85dd87c805f = var_ce3a9be1e12996df[var_6081543fe6b042eb];
  function_8fac9c8dfa0b9af8(var_13b45a7c2f412e19, var_fceab85dd87c805f);

  if(!player::isinlaststand(self) && isalive(self)) {
    self setstance("stand", 1);

    if(var_cefb78e5aba0aa2d && getdvarint(@ "hash_f6d3570dc7b0b026", 0)) {
      wait 1;
    }
  }

  if(var_7e095e6dcc29d2af) {
    function_60628df0e15b562b(undefined);
  } else {
    wait 0.5;
  }

  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(self.var_a75bd4507d7c32bc)) {
    self unlink();
    self.var_a75bd4507d7c32bc delete();
    self.var_a75bd4507d7c32bc = undefined;
  }

  if(isDefined(var_1f01174057453f91)) {
    if(isarray(var_1f01174057453f91)) {
      var_2ae5434096f9d1d9 = function_8447a68108cb9cba(var_1f01174057453f91);
    } else {
      var_2ae5434096f9d1d9 = var_1f01174057453f91;
    }

    function_62fe45c197b99f5e(var_2ae5434096f9d1d9);
  }

  waitframe();
  self notify(#"fasttravel_over", "vortex");
}

function function_60628df0e15b562b(var_7b2c126bc9d94154) {
  self endon(#"disconnect");
  self playrumblelooponentity("damage_heavy");
  var_500ae8391a7a3dd6 = function_b420b53b27694f7e(0);
  wait 5;
  function_3583c74a3e6c1365(0, var_500ae8391a7a3dd6);
  self stoprumble("damage_heavy");
  val::reset_all("fasttravel");
}

function private function_b420b53b27694f7e(var_d9ad04bcc91200cb) {
  if(!isDefined(self)) {
    return;
  }

  if(getdvarint(@ "hash_f6d3570dc7b0b026", 0)) {
    if(var_d9ad04bcc91200cb) {
      self function_912074a2fa665101();
      game_utility::fadetoblackforplayerkeepui(self, 0, 0.1);
    } else {
      forward_angles = anglesToForward(self getplayerangles());
      var_500ae8391a7a3dd6 = utility::spawn_model("tag_origin", self getEye(), vectortoangles(forward_angles));
      var_500ae8391a7a3dd6 thread function_a7a1fb0bc94096b9(self);
      waitframe();
      playfxontagforclients(level._effect["wormhole_vfx"], var_500ae8391a7a3dd6, "tag_origin", self);
      self playsoundevent(%"sndevent_teleportation_player_2d");
      game_utility::fadetoblackforplayerkeepui(self, 0, 0.1);
      return var_500ae8391a7a3dd6;
    }

    return;
  }

  self setclientomnvar("ui_zm_bink_overlay_state", 1);

  if(!isDefined(level.var_8fd0b4006c453b44.var_c791990671337c74)) {
    level.var_8fd0b4006c453b44.var_c791990671337c74 = "Blue";
  }

  switch (level.var_8fd0b4006c453b44.var_c791990671337c74) {
    case #"hash_aaa3b5f44a61520d":
      var_376f12f2f7c5b5e5 = "zm_t10_teleport_vortex";
      break;
    case #"hash_85f42f6cd65b851c":
      var_376f12f2f7c5b5e5 = "zm_t10_teleport_vortex_red";
      break;
  }

  if(isDefined(level.var_8fd0b4006c453b44.var_47f8d98ac9667b45)) {
    var_376f12f2f7c5b5e5 = level.var_8fd0b4006c453b44.var_47f8d98ac9667b45;
  }

  self function_73788e9f76af4fad(var_376f12f2f7c5b5e5);
  self playsoundevent(%"sndevent_teleportation_player_2d");
}

function private function_3583c74a3e6c1365(var_d9ad04bcc91200cb, var_500ae8391a7a3dd6) {
  if(!isDefined(self)) {
    return;
  }

  if(getdvarint(@ "hash_f6d3570dc7b0b026", 0)) {
    if(var_d9ad04bcc91200cb) {
      game_utility::fadetoblackforplayerkeepui(self, 1, 0.1);
      self function_48ee055540a7f69d();
    } else {
      game_utility::fadetoblackforplayerkeepui(self, 1, 0.1);

      if(isDefined(var_500ae8391a7a3dd6)) {
        killfxontag(level._effect["wormhole_vfx"], var_500ae8391a7a3dd6, "tag_origin");
        var_500ae8391a7a3dd6 delete();
      }
    }

    return;
  }

  self stopcinematicforplayer();
  self setclientomnvar("ui_zm_bink_overlay_state", 0);
}

function function_a7a1fb0bc94096b9(player) {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self.origin = player getEye();
    waitframe();
  }
}

function function_8fac9c8dfa0b9af8(var_13b45a7c2f412e19, var_fceab85dd87c805f) {
  if(!namespace_af5a2e4a7277c1d::function_f37cfdf04b932a03(self, 0, 1)) {
    return;
  }

  if(isDefined(self)) {
    val::set("vortex_teleport_player_ignores", "ignore_afk", 1);
    self dontinterpolate();
    self setOrigin(var_fceab85dd87c805f.origin);

    if(!isDefined(var_fceab85dd87c805f.angles)) {
      var_fceab85dd87c805f.angles = (0, 0, 0);
    }

    self setplayerangles(var_fceab85dd87c805f.angles);
    childthread vortex_link_player(var_fceab85dd87c805f);
    self notify(#"afk_tracking_resume");
    utility::delaythreadendon(level.framedurationseconds, "disconnect", &val::reset_all, "vortex_teleport_player_ignores");
    wait 0.1;
  }
}

function vortex_link_player(var_fceab85dd87c805f) {
  waitframe();
  self.var_a75bd4507d7c32bc = spawn("script_origin", var_fceab85dd87c805f.origin);
  self.var_a75bd4507d7c32bc.angles = var_fceab85dd87c805f.angles;
  self.var_a75bd4507d7c32bc.targetname = "vortex_link_player";
  self playerlinktoabsolute(self.var_a75bd4507d7c32bc);
}

function function_ff41d5544288a208(player, s_destination) {
  player endon(#"death");
  player.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", player.origin + (0, 0, -16), player.angles);
  player playerlinkTo(player.var_2b0c20cebe23ba0b, undefined, 0, 45, 45, 45, 15);
  player.s_dest = player function_2723774980bb17c4(s_destination);
  player function_9e1d307af75da65d(1);
  player function_6a3e4d2f90c0e427(s_destination);
  s_start = utility::getStruct("slide_start", "targetname");
  player.var_2b0c20cebe23ba0b moveTo(s_start.origin, 0.5);
  player.var_2b0c20cebe23ba0b waittill(#"movedone");
  var_7b97f011bb3a6659 = utility::getStruct(s_start.target, "targetname");

  while(true) {
    if(var_7b97f011bb3a6659.script_noteworthy == "slow") {
      n_speed = 300;
    } else {
      n_speed = 400;
    }

    var_b6081b1b6ba5e8b5 = distance(player.var_2b0c20cebe23ba0b.origin, var_7b97f011bb3a6659.origin);
    n_time = var_b6081b1b6ba5e8b5 / n_speed;
    player.var_2b0c20cebe23ba0b moveTo(var_7b97f011bb3a6659.origin, n_time);
    player.var_2b0c20cebe23ba0b rotateTo(var_7b97f011bb3a6659.angles, n_time);

    if(n_time > 0.1) {
      wait n_time - 0.05;
    } else {
      wait n_time;
    }

    if(var_7b97f011bb3a6659.script_noteworthy == "stand") {
      player val::reset_all("fasttravel");
      player setstance("stand");
    }

    if(isDefined(var_7b97f011bb3a6659.target)) {
      var_7b97f011bb3a6659 = utility::getStruct(var_7b97f011bb3a6659.target, "targetname");
      continue;
    }

    break;
  }

  level notify(#"hash_5a8cb7abaa8f36fe");
  player function_9e1d307af75da65d(0);
}

function function_9e1d307af75da65d(var_b0e144194be51c26) {
  self endon(#"death");

  if(var_b0e144194be51c26) {
    function_93375cbf6cc2384e(self, 1);
    utility::ent_flag_set("player_on_rail");
    function_12b11b69ea8587b8(1);
    val::set("zm_fasttravel_tp", "allow_toggle_third_person", 0);
    pbgpostfxbundlestart(self, "cer_zm_speed_blur");
    self setscriptablepartstate("fasttravel", "camera_on");
    return;
  }

  self playRumbleOnEntity("damage_heavy");
  var_b6081b1b6ba5e8b5 = distance(self.var_2b0c20cebe23ba0b.origin, self.s_dest.origin);
  n_time = var_b6081b1b6ba5e8b5 / 500;
  self.var_2b0c20cebe23ba0b moveTo(self.s_dest.origin, n_time);
  self.var_2b0c20cebe23ba0b rotateTo(self.s_dest.angles, n_time);
  self.var_2b0c20cebe23ba0b waittill(#"movedone");
  self.var_2b0c20cebe23ba0b delete();
  utility::ent_flag_clear("player_on_rail");
  wait 0.1;
  self setstance("stand", 1);
  self playRumbleOnEntity("damage_heavy");
  self earthquakeforplayer(0.4, 1, self.origin, 64);
  function_93375cbf6cc2384e(self, 0);
  pbgpostfxbundleend(self, "cer_zm_speed_blur");
  self setscriptablepartstate("fasttravel", "camera_out");
  wait 0.5;
  self setscriptablepartstate("fasttravel", "camera_off");
  function_12b11b69ea8587b8(0);
  val::reset("zm_fasttravel_tp", "allow_toggle_third_person");
}

function function_12b11b69ea8587b8(toggle) {
  if(toggle) {
    if(isdvardefined(@ "killswitch_third_person_transitions")) {
      self.var_cd3d60349b92ea3a = getdvarint(@ "killswitch_third_person_transitions");
      setDvar(@ "killswitch_third_person_transitions", 0);
    }

    if(self getcamerathirdperson()) {
      self.var_131004fc95f756a4 = 1;
      self setcamerathirdperson(0);
    }

    return;
  }

  if(isDefined(self.var_cd3d60349b92ea3a)) {
    setDvar(@ "killswitch_third_person_transitions", self.var_cd3d60349b92ea3a);
    self.var_cd3d60349b92ea3a = undefined;
  }

  if(self.var_131004fc95f756a4) {
    self.var_131004fc95f756a4 = undefined;
    self setcamerathirdperson(1);
  }
}

function function_93375cbf6cc2384e(veh_fasttravel, var_94d1ab5da995e573) {
  if(var_94d1ab5da995e573) {
    val::set("fasttravel", "crouch", 0);
    val::set("fasttravel", "stand", 0);
    self setstance("prone");
    val::set("fasttravel", "damage", 0);
    val::set("fasttravel", "killstreaks", 0);
    val::set("fasttravel", "allow_movement", 0);
    val::set("fasttravel", "offhand_weapons", 0);
    val::set("fasttravel", "show_hud", 0);
    val::set("fasttravel", "ignoreme", 1);

    if(player::isinlaststand(self) || self.var_e39ecdb6e8092826) {
      val::set("fasttravel", "fire", 0);
    }

    return;
  }

  self.var_d1c4c78b9fb7d153 = 0;
}

function function_2723774980bb17c4(s_destination) {
  var_ad8b274417815b62 = utility::getStructArray(s_destination.target, "targetname");
  self.n_index = self getentitynumber();

  if(isDefined(var_ad8b274417815b62[self.n_index])) {
    return var_ad8b274417815b62[self.n_index];
  }

  return var_ad8b274417815b62[0];
}

function function_c560ad0dc6d30911() {
  self endon(#"death");
  v_forward = vectorNormalize(anglesToForward(self.s_dest.angles)) * 40;
  self pushplayervector(v_forward);
  self earthquakeforplayer(0.2, 0.5, self.origin, 64);
  self playRumbleOnEntity("damage_heavy");
  wait 1;
  self pushplayervector((0, 0, 0));
  self.s_dest = undefined;
}

function function_8447a68108cb9cba(var_38b7e368cb50f9ba) {
  n_index = function_c10a103f92f5a219(self);
  var_95276aa22b5cd0a4 = level.players;

  if(function_9cb40b4b8e64abde(var_38b7e368cb50f9ba[n_index], var_95276aa22b5cd0a4)) {
    return var_38b7e368cb50f9ba[n_index];
  }

  foreach(var_2ae5434096f9d1d9 in var_38b7e368cb50f9ba) {
    if(var_2ae5434096f9d1d9 == var_38b7e368cb50f9ba[n_index]) {
      continue;
    }

    if(function_9cb40b4b8e64abde(var_2ae5434096f9d1d9, var_95276aa22b5cd0a4)) {
      return var_2ae5434096f9d1d9;
    }
  }

  iprintln("<dev string:x10f>");

  return var_38b7e368cb50f9ba[n_index];
}

function function_c10a103f92f5a219(e_player) {
  for(i = 0; i < level.players.size; i++) {
    if(e_player == level.players[i]) {
      return i;
    }
  }
}

function function_9cb40b4b8e64abde(var_2ae5434096f9d1d9, var_95276aa22b5cd0a4) {
  var_6f067f63eba27848 = 1024;
  var_e7200ea279acc768 = 1;
  assert(isDefined(var_2ae5434096f9d1d9), "<dev string:x140>");

  foreach(e_player in var_95276aa22b5cd0a4) {
    if(e_player.var_d1c4c78b9fb7d153) {
      continue;
    }

    if(abs(var_2ae5434096f9d1d9.origin[2] - e_player.origin[2]) > 60) {
      continue;
    }

    if(distance2dsquared(var_2ae5434096f9d1d9.origin, e_player.origin) > var_6f067f63eba27848) {
      continue;
    }

    var_e7200ea279acc768 = 0;
    break;
  }

  return var_e7200ea279acc768;
}

function function_62fe45c197b99f5e(var_2ae5434096f9d1d9, var_2a31e691c7325a24 = 1) {
  if(!(self.spectating || self isspectatinganyone() || self.team == "spectator" || self.sessionstate == "spectator")) {
    val::set("teleport_player_to_dest_ignores", "ignore_afk", 1);
    self dontinterpolate();
    self setOrigin(var_2ae5434096f9d1d9.origin);
    self setvelocity((0, 0, 0));
    self notify(#"afk_tracking_resume");
    utility::delaythreadendon(level.framedurationseconds, "disconnect", &val::reset_all, "teleport_player_to_dest_ignores");
  }

  if(var_2a31e691c7325a24 && !isDefined(var_2ae5434096f9d1d9.angles)) {}

  if(var_2a31e691c7325a24 && isDefined(var_2ae5434096f9d1d9.angles)) {
    self setplayerangles(var_2ae5434096f9d1d9.angles);
  }

  self playsoundevent(%"sndevent_teleportation_end_3d");
  self.var_d1c4c78b9fb7d153 = 0;
}

function function_8649f9a98d2d9ce3() {
  level endon(#"game_ended");

  foreach(player in level.players) {
    if(player.bgivensentry) {
      player val::group_reset("sentry");
      player val::set("sentry", "interactions", 1);
      player notify(#"equip_deploy_cancel");
    }
  }

  foreach(player in level.players) {
    current_weapon = player getcurrentweapon();

    if(isDefined(current_weapon.basename) && issubstr(current_weapon.basename, "laser_large_ir")) {
      player takeweapon(current_weapon);
      oldweaponobj = player inventory::getlastweapon();

      if(oldweaponobj == level.var_f8ac15ada97a702a) {
        oldweaponobj = player inventory::getfirstprimaryweapon();
      }

      success = player inventory_utility::domonitoredweaponswitch(oldweaponobj, 1);
    }
  }

  while(true) {
    var_e05ba689016d78fb = 0;

    foreach(player in level.players) {
      if(player.isdeploying) {
        var_e05ba689016d78fb = 1;
        break;
      }
    }

    if(var_e05ba689016d78fb) {
      wait 0.5;
      continue;
    }

    break;
  }

  while(true) {
    var_7710a12fe7d5e0f1 = 0;

    foreach(player in level.players) {
      if(player.var_8ff71ee2591d99a9) {
        var_7710a12fe7d5e0f1 = 1;
        break;
      }
    }

    if(var_7710a12fe7d5e0f1) {
      wait 0.5;
      continue;
    }

    break;
  }

  if(isarray(level.rcxds)) {
    foreach(rcxd in level.rcxds) {
      rcxd thread rcxd_shared::rcxd_explode();
    }
  }

  level notify(#"hellstorm_missile_early_quit");

  if(isDefined(level.chopper_gunner)) {
    level.chopper_gunner notify(#"hash_fb44cd088f1f78d7");
    level.chopper_gunner waittill(#"player_exit_vehicle");
  }

  foreach(player in level.players) {
    if(player killstreak_utility::function_a5054fd7c6a8fbf8(1)) {
      player notify(#"hash_cc7c23af0fb7caa2");
      continue;
    }

    if(player vehicle::is_in_vehicle()) {
      vehicle = player vehicle::get_vehicle();
      vehicle_occupancy::exit(vehicle, vehicle_occupancy::function_338f50d73ebf6fe4(vehicle, player), player);
    }

    if(!isalive(player) || player.sessionstate == "spectator") {
      player.var_14955bc056bab547 = 1;
      player thread playerlogic::spawnclient();
    }

    if(player::isinlaststand(player)) {
      player thread laststand::function_75e6bc3d39e1f2bb(player, "last_stand_revived");
    }
  }

  wait 1;
}

function function_6a3e4d2f90c0e427(s_destination) {
  if(!isDefined(s_destination.var_601871979f3bd42)) {
    minimap_floor = compass::function_483843a0193811ed(s_destination.origin, 1);

    if(isDefined(minimap_floor)) {
      s_destination.var_601871979f3bd42 = compass::function_63f039f18edc23e1(minimap_floor);
    }
  }

  compass::function_8de03c44dd7c14e4("zm_fasttravel", s_destination.var_601871979f3bd42);
}

function function_298f7e021b71004(var_fbe2dc5c313a78de, var_94d1ab5da995e573 = 0, var_81a7a23cdba06275 = 0, var_1658ca9ee53aaffd = 0) {
  if(!isDefined(level.var_8fd0b4006c453b44.var_747103a5509e874c[var_fbe2dc5c313a78de])) {
    return;
  }

  var_7899dd4d8ac31d1a = level.var_8fd0b4006c453b44.var_747103a5509e874c[var_fbe2dc5c313a78de].script_struct;

  if(!isDefined(var_7899dd4d8ac31d1a)) {
    return;
  }

  if(isDefined(level.var_8fd0b4006c453b44.var_747103a5509e874c[var_fbe2dc5c313a78de].var_59e9b2b8ad6d622)) {
    var_7899dd4d8ac31d1a.var_2efb9165f56da06d = !var_94d1ab5da995e573;
    var_7899dd4d8ac31d1a.var_1658ca9ee53aaffd = var_1658ca9ee53aaffd;
  }

  if(!isDefined(var_7899dd4d8ac31d1a.var_b50fe595384d7c4f)) {
    return;
  }

  if(var_94d1ab5da995e573) {
    if(var_81a7a23cdba06275) {
      var_7899dd4d8ac31d1a.var_b50fe595384d7c4f setscriptablepartstate("base", "shut_down");
    }

    return;
  }

  if(isDefined(var_7899dd4d8ac31d1a.var_ece53a0a154aa1c0)) {
    var_7899dd4d8ac31d1a.var_b50fe595384d7c4f setscriptablepartstate("base", var_7899dd4d8ac31d1a.var_ece53a0a154aa1c0);
    return;
  }

  var_7899dd4d8ac31d1a.var_b50fe595384d7c4f setscriptablepartstate("base", "idle");
}

function function_9f63596ac7649abb() {
  devgui::function_9082edeb5db93280("<dev string:x172>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x181>", "<dev string:x195>", &function_b41a6c21c3e120d1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a9>", "<dev string:x1a9>", &function_4b2a562284164b70);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1bb>", "<dev string:x1e0>", &function_8649f9a98d2d9ce3);
  var_75ef6540d6776b8a = utility::getStructArray("<dev string:x205>", "<dev string:x213>");

  if(var_75ef6540d6776b8a.size != 0) {
    foreach(var_7899dd4d8ac31d1a in var_75ef6540d6776b8a) {
      devgui::function_cd4e263c1f3018ae("<dev string:x21e>" + var_7899dd4d8ac31d1a.script_noteworthy, "<dev string:x233>" + var_7899dd4d8ac31d1a.script_noteworthy, &function_37b57d78dc992385);
      devgui::function_cd4e263c1f3018ae("<dev string:x267>" + var_7899dd4d8ac31d1a.script_noteworthy, "<dev string:x27b>" + var_7899dd4d8ac31d1a.script_noteworthy, &function_fabf8ad46ecc7d79);
    }
  }

  devgui::function_77df7fe7dd273e10();
}

function function_37b57d78dc992385(params) {
  var_fbe2dc5c313a78de = params[0];
  function_298f7e021b71004(var_fbe2dc5c313a78de, 1, 1, 1);
}

function function_fabf8ad46ecc7d79(params) {
  var_fbe2dc5c313a78de = params[0];
  function_298f7e021b71004(var_fbe2dc5c313a78de);
}

function function_b41a6c21c3e120d1() {
  game_utility::fadetoblackforplayerkeepui(level.players[0], 1, 0.3);
  level.players[0] function_60628df0e15b562b();
  game_utility::fadetoblackforplayerkeepui(level.players[0], 0, 0.3);
}

function function_4b2a562284164b70() {
  var_b78fc84ceb590f1d = utility::getStruct("<dev string:x2ae>", "<dev string:x213>");
  forward_angles = anglesToForward(level.players[0] getplayerangles());
  var_500ae8391a7a3dd6 = utility::spawn_model("<dev string:x2b7>", level.players[0] getEye(), vectortoangles(forward_angles));
  waitframe();
  level.players[0] cameralinkTo(var_500ae8391a7a3dd6, "<dev string:x2b7>");
  playfxontagforclients(level._effect["<dev string:x2c2>"], var_500ae8391a7a3dd6, "<dev string:x2b7>", level.players[0]);
  wait 5;
  level.players[0] cameraunlink();
  var_500ae8391a7a3dd6 delete();
}

# /