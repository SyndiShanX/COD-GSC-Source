/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_fasttravel.gsc
***************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\interaction.gsc;
#using script_2bf5529af94c9a0;
#using scripts\mp\zm\systems\zm_fasttravel_aether_elevator.gsc;
#using scripts\mp\zm\zm_player.gsc;
#using script_376710f138a3aae7;
#using scripts\mp\currency.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\compass;
#using scripts\mp\laststand;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;

#namespace zm_fasttravel;

function pre_init() {
  level._effect["vfx_portal"] = loadfxasset("vfx_t10_levels_zm_garnet_aether_squall_gateway_portal_air");
  level._effect["vfx_player_screen_distortion"] = loadfxasset("vfx_jup_ob_gameplay_zm_screen_elec_shock_bot");
  level._effect["wormhole_vfx"] = loadfxasset("vfx_t10_gameplay_zm_aether_tear_portal_tunnel_1p");
  setdvarifuninitialized(@ "hash_f6d3570dc7b0b026", 0);

  function_9f63596ac7649abb();
}

function post_init() {
  var_75ef6540d6776b8a = utility::getStructArray("fasttravel_trigger", "targetname");

  if(var_75ef6540d6776b8a.size == 0) {
    return;
  }

  if(!isDefined(level.var_de80e4d906c4001)) {
    level.var_de80e4d906c4001 = [];
  }

  level.var_576445c1b2f1d271["override_player_can_use_fasttravel"] = &function_3c27029e9fc45033;
  utility::array_thread(var_75ef6540d6776b8a, &function_acb8c0719ddcc3d0);
}

function function_acb8c0719ddcc3d0() {
  level endon(#"game_ended");
  self.script_cost = int(self.script_cost ?? 500);
  assert(isDefined(self.script_cost), "<dev string:x24>");
  self.var_2ef127ef5e8d76fc = self.script_power;
  self.var_e5ec0b53f065e95f = self.script_string;
  assert(isDefined(self.var_e5ec0b53f065e95f), "<dev string:x4a>");
  self.var_d112eaf8ac1ee5b = self.script_noteworthy;
  assert(isDefined(self.var_d112eaf8ac1ee5b), "<dev string:x77>");
  self.var_7627c2f13d3345b4 = self.script_timeout;
  self.var_9cccc5f9f7f1786e = self.script_parameters;
  self.var_f0e4330fc19232d3 = self.script_flag_waitopen;
  self.var_de895690737c3241 = self.script_flag_set;

  if(self.script_oneway) {
    return;
  }

  waitframe();

  if(!isDefined(self.angles)) {
    self.angles = (0, 0, 0);
  }

  if(isDefined(self.script_label)) {
    if(self.script_label == "fasttravel_teleport") {
      self.var_b50fe595384d7c4f = spawnscriptable("teleport_portal_zm_t10", self.origin + (0, 0, -50), self.angles);
    } else if(self.script_label == "fasttravel_other") {
      self.var_b50fe595384d7c4f = spawnscriptable("fasttravel_zm_t10", self.origin, self.angles);
    } else if(self.script_label == "fasttravel_teleport_no_z_offset") {
      self.var_b50fe595384d7c4f = spawnscriptable("teleport_portal_zm_t10_nofx", self.origin, self.angles);
    } else if(self.script_label == "fasttravel_teleport_red") {
      self.var_b50fe595384d7c4f = spawnscriptable("teleport_portal_zm_t10_red", self.origin, self.angles);
    } else if(self.script_label == "fasttravel_teleport_red_topaz") {
      self.var_b50fe595384d7c4f = spawnscriptable("teleport_portal_zm_t10_red_topaz", self.origin, self.angles + (90, 90, 0));
    } else if(self.script_label == "fasttravel_slide") {
      self.var_b50fe595384d7c4f = spawnscriptable("t10_zm_fasttravel_slide_switch", self.origin, self.angles);
    } else if(self.script_label == "aether_elevator") {
      if(isDefined(self.script_int)) {
        spawn_pos = self.origin + (0, 0, self.script_int);
      }

      if(!isDefined(spawn_pos)) {
        spawn_pos = self.origin;
      }

      self.var_b50fe595384d7c4f = spawnscriptable("aether_elevator_portal", spawn_pos, self.angles);
      self.var_79d2167bbb401dc5 = &namespace_3e1960d2c9fc04c5::function_4f144a5822f6c586;
      self.var_f27d205e0820d415 = &"shared_hintstrings/fasttravel_title_aether_elevator";
      self.var_f23e8f1f1a679229 = &"shared_hintstrings/fasttravel_button_callout_aether_elevator";
      self.var_bd654eb2035d4834 = "ui_icon_zm_ping_all_other_fast_travel";
      self.var_2c4977ec6a51435e = 1;
    } else if(self.script_label == "fasttravel_jtp") {
      self.var_f27d205e0820d415 = &"shared_hintstrings/fasttravel_teleporter_title";
      self.var_bd654eb2035d4834 = "ui_icon_zm_ping_fast_travel_teleportation_and_portals";
      self.var_2c4977ec6a51435e = 1;
      self.var_b50fe595384d7c4f = spawnscriptable("teleport_portal_zm_t10_jade", self.origin, self.angles ?? (0, 0, 0));
    }
  }

  if(!level.var_d0d269eb33cf821d) {
    if(!self.script_fxstop) {
      self.vfx = spawnscriptable("teleport_portal_zm_t10", self.origin + (0, 0, -50), self.angles);
    }
  }

  if(!isDefined(self.var_b50fe595384d7c4f)) {
    self.var_b50fe595384d7c4f = spawnscriptable("teleport_portal_zm_t10", self.origin + (0, 0, -50), self.angles);
  }

  if(isDefined(self.var_b50fe595384d7c4f)) {
    self.var_b50fe595384d7c4f setscriptablepartstate("base", "idle");
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", self.var_b50fe595384d7c4f, "icon");
  }

  if(isDefined(self.script_flag_wait)) {
    if(self.script_label == "aether_elevator") {
      self.var_b50fe595384d7c4f setscriptablepartstate("base", "shut_down");
    }

    utility::flag_wait(self.script_flag_wait);

    if(self.script_label == "aether_elevator") {
      self.var_b50fe595384d7c4f setscriptablepartstate("base", "idle");
    }
  }

  var_5aee6f8fc7be1ab9 = self.origin;
  var_3d679a07c7fc71e4 = utility::getStruct(self.script_noteworthy, "targetname");

  if(isDefined(var_3d679a07c7fc71e4) && var_3d679a07c7fc71e4.script_noteworthy == "interact_override") {
    var_5aee6f8fc7be1ab9 = var_3d679a07c7fc71e4.origin;
  }

  self.interact = interaction::register_interact(var_5aee6f8fc7be1ab9, 96, &function_868501bd7c06243d);
  self.interact interaction::function_316e9b54139e4683(&function_a08d0b451453f7b);
  self.interact.var_7899dd4d8ac31d1a = self;
  self.interact.var_2efb9165f56da06d = 1;

  if(self.var_f27d205e0820d415) {
    self.interact.var_f27d205e0820d415 = self.var_f27d205e0820d415;
  }

  if(self.var_bd654eb2035d4834) {
    self.interact.var_bd654eb2035d4834 = self.var_bd654eb2035d4834;
  }

  if(isDefined(level.var_296388b5b54fbeda)) {
    self.interact.var_f27d205e0820d415 = level.var_296388b5b54fbeda;
  }

  if(isDefined(self.script_modelname)) {
    self.var_f232f8c336726116 = utility::spawn_model(self.script_modelname, self.origin, self.angles);
  }

  self notify(#"hash_47166466b62f3fc3");
  wait 1;

  if(self.interact isusable()) {
    self.interact sethintonobstruction("show");
  }
}

function function_a08d0b451453f7b(usable, player) {
  var_f27d205e0820d415 = usable.var_f27d205e0820d415 ?? &"shared_hintstrings/fasttravel_title";
  var_bd654eb2035d4834 = usable.var_bd654eb2035d4834 ?? "ui_icon_zm_ping_fast_travel_teleportation_and_portals";

  if(isDefined(usable.var_fc756798418d1bb9)) {
    result = [[usable.var_fc756798418d1bb9]](usable, player);

    if(isDefined(result)) {
      return result;
    }
  }

  if(isDefined(player) && (player.interactions_disabled || player isemoteactive() || level.var_6f7c74f0631d7019) || player isparachuting() || player.var_c51fe993f3dc78d9) {
    var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
    return {
      #interactable: 0, #buttoncallout: var_f23e8f1f1a679229, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: var_bd654eb2035d4834, #description: &"shared_hintstrings/fasttravel_desc", #title: var_f27d205e0820d415, #string: &"", #type: "HINT_NOICON"};
  }

  if(isDefined(usable.var_7899dd4d8ac31d1a.var_575e169ccbb207f8)) {
    var_3f77d5fa92c1edbb = &"shared_hintstrings/fasttravel_desc_free_destination";

    if(isDefined(level.var_dbf4aebec6a6c1d6)) {
      var_3f77d5fa92c1edbb = [[level.var_dbf4aebec6a6c1d6]](usable.var_7899dd4d8ac31d1a);
    }

    display_name = undefined;

    if(isDefined(usable.var_7899dd4d8ac31d1a.var_9cccc5f9f7f1786e)) {
      display_name = level.var_de80e4d906c4001[usable.var_7899dd4d8ac31d1a.var_9cccc5f9f7f1786e];
    }

    var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/fasttravel_desc";
    return {
      #interactable: 0, #aux_text: &"shared_hintstrings/fasttravel_desc_offline", #buttoncallout: var_f23e8f1f1a679229, #icon: var_bd654eb2035d4834, #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #params: [display_name], #string: &"shared_hintstrings/fasttravel_free_destination", #type: "HINT_BUTTON"};
  }

  if(isDefined(usable.var_7899dd4d8ac31d1a.var_2ef127ef5e8d76fc) && !utility::flag(usable.var_7899dd4d8ac31d1a.var_2ef127ef5e8d76fc)) {
    if(isDefined(usable.var_7899dd4d8ac31d1a.var_cf8291d7325504a5)) {
      if(isDefined(usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb)) {
        var_3f77d5fa92c1edbb = usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb;
      }
    } else {
      var_3f77d5fa92c1edbb = &"";
    }

    if(usable.var_7899dd4d8ac31d1a.script_label === "fasttravel_teleport_red") {
      return {
        #var_26bbd300351fde34: 0, #title: &"", #string: &"", #type: "HINT_NOBUTTON"};
    }

    var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
    return {
      #interactable: 0, #aux_text: &"shared_hintstrings/fasttravel_desc_need_power", #buttoncallout: var_f23e8f1f1a679229, #var_d3e5c3e8160e26e1: usable.var_7899dd4d8ac31d1a.script_cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "ui_icon_zm_ping_all_other_fast_travel", #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #params: [usable.var_7899dd4d8ac31d1a.script_cost], #string: &"shared_hintstrings/fasttravel_need_power", #type: "HINT_BUTTON"};
  }

  if(isDefined(usable.var_7899dd4d8ac31d1a.var_f0e4330fc19232d3) && !utility::flag(usable.var_7899dd4d8ac31d1a.var_f0e4330fc19232d3)) {
    return {
      #interactable: 0, #icon: var_bd654eb2035d4834, #aux_text: &"shared_hintstrings/fasttravel_desc_need_activation", #description: usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb ?? &"", #title: var_f27d205e0820d415, #type: "HINT_BUTTON"};
  }

  if(!usable.var_2efb9165f56da06d) {
    var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
    return {
      #interactable: 0, #buttoncallout: var_f23e8f1f1a679229, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: var_bd654eb2035d4834, #description: &"hash_7eb7774b8fee285a", #title: var_f27d205e0820d415, #string: &"hash_5995d0d7f3fb4f04", #type: "HINT_NOBUTTON"};
  }

  if(isarray(usable.var_b8b1708ca1ae7d42)) {
    foreach(info in usable.var_b8b1708ca1ae7d42) {
      if(info.player == player) {
        find = info;
        break;
      }
    }

    if(find) {
      if(isDefined(usable.var_7899dd4d8ac31d1a.var_cf8291d7325504a5)) {
        if(isDefined(usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb)) {
          var_3f77d5fa92c1edbb = usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb;
        }
      } else {
        var_3f77d5fa92c1edbb = &"";
      }

      var_9588ab91fa90af82 = undefined;
      var_7b7340bd917b705c = undefined;

      if(find.var_d0e69d16571cf483 >= 0) {
        var_9588ab91fa90af82 = &"shared_hintstrings/fasttravel_cooldown_time";
        var_7b7340bd917b705c = find.var_d0e69d16571cf483;
      }

      if(isDefined(level.var_296388b5b54fbeda)) {
        var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
        return {
          #interactable: 0, #aux_text: &"shared_hintstrings/gateway_desc_cooling_down", #buttoncallout: var_f23e8f1f1a679229, #var_d3e5c3e8160e26e1: var_7b7340bd917b705c, #var_776a268784e089af: var_9588ab91fa90af82, #icon: var_bd654eb2035d4834, #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #params: [usable.var_7899dd4d8ac31d1a.script_cost], #string: &"shared_hintstrings/gateway_desc_cooling_down", #type: "HINT_BUTTON"};
      } else {
        var_bd654eb2035d4834 = usable.var_bd654eb2035d4834 ?? "ui_icon_zm_ping_all_other_fast_travel";
        var_9588ab91fa90af82 = &"shared_hintstrings/cost_essence";
        var_7b7340bd917b705c = usable.var_7899dd4d8ac31d1a.script_cost;

        if(find.var_d0e69d16571cf483 >= 0) {
          var_9588ab91fa90af82 = &"shared_hintstrings/fasttravel_cooldown_time";
          var_7b7340bd917b705c = find.var_d0e69d16571cf483;
        }

        var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
        return {
          #interactable: 0, #aux_text: &"shared_hintstrings/fasttravel_desc_cooling_down", #buttoncallout: var_f23e8f1f1a679229, #var_d3e5c3e8160e26e1: var_7b7340bd917b705c, #var_776a268784e089af: var_9588ab91fa90af82, #icon: var_bd654eb2035d4834, #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #params: [usable.var_7899dd4d8ac31d1a.script_cost], #string: &"shared_hintstrings/fasttravel_desc_cooling_down", #type: "HINT_BUTTON"};
      }
    }
  }

  display_name = undefined;

  if(isDefined(usable.var_7899dd4d8ac31d1a.var_9cccc5f9f7f1786e)) {
    display_name = level.var_de80e4d906c4001[usable.var_7899dd4d8ac31d1a.var_9cccc5f9f7f1786e];
  }

  if(usable.var_7899dd4d8ac31d1a.script_cost != 0) {
    aux_text = &"";
    var_4815cf7722667dab = 1;

    if(!player currency::function_a1686337d9f29f1f(#"essence", usable.var_7899dd4d8ac31d1a.script_cost)) {
      aux_text = &"shared_hintstrings/not_enough_essence";
      var_4815cf7722667dab = 0;

      if(usable.var_7899dd4d8ac31d1a.var_1429532bd1d01303 && player currency::function_a1686337d9f29f1f(#"essence", int(usable.var_7899dd4d8ac31d1a.script_cost / 2))) {
        aux_text = &"";
        var_4815cf7722667dab = 1;
      }
    }

    if(isDefined(display_name)) {
      var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
      return {
        #interactable: var_4815cf7722667dab, #aux_text: aux_text, #buttoncallout: var_f23e8f1f1a679229, #var_d3e5c3e8160e26e1: usable.var_7899dd4d8ac31d1a.script_cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: var_bd654eb2035d4834, #description: &"shared_hintstrings/fasttravel_desc_destination", #title: var_f27d205e0820d415, #params: [usable.var_7899dd4d8ac31d1a.script_cost, display_name], #string: &"shared_hintstrings/fasttravel_destination", #type: "HINT_BUTTON"};
    }

    if(usable.var_7899dd4d8ac31d1a.script_noteworthy == "fasttravel_oub_start") {
      var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
      return {
        #interactable: var_4815cf7722667dab, #aux_text: aux_text, #buttoncallout: var_f23e8f1f1a679229, #var_d3e5c3e8160e26e1: usable.var_7899dd4d8ac31d1a.script_cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: "ui_icon_zm_ping_all_other_fast_travel", #description: &"shared_hintstrings/fasttravel_desc_slide", #title: var_f27d205e0820d415, #params: [usable.var_7899dd4d8ac31d1a.script_cost], #string: &"shared_hintstrings/fasttravel_slide", #type: "HINT_BUTTON"};
    }

    if(usable.var_7899dd4d8ac31d1a.script_noteworthy == "fasttravel_cannon_interact") {
      var_bd654eb2035d4834 = "ui_icon_zm_ping_all_other_fast_travel";
      var_3f77d5fa92c1edbb = usable.var_7899dd4d8ac31d1a.var_5762c8f8669569b9 ?? &"shared_hintstrings/fasttravel_desc_launch";
    } else if(isDefined(usable.var_7899dd4d8ac31d1a.var_cf8291d7325504a5)) {
      if(isDefined(usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb)) {
        var_3f77d5fa92c1edbb = usable.var_7899dd4d8ac31d1a.var_3f77d5fa92c1edbb;
      }
    } else {
      var_3f77d5fa92c1edbb = &"";
    }

    var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/hint_buy";
    return {
      #interactable: var_4815cf7722667dab, #aux_text: aux_text, #buttoncallout: var_f23e8f1f1a679229, #var_d3e5c3e8160e26e1: usable.var_7899dd4d8ac31d1a.script_cost, #var_776a268784e089af: &"shared_hintstrings/cost_essence", #icon: var_bd654eb2035d4834, #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #params: [usable.var_7899dd4d8ac31d1a.script_cost], #string: &"shared_hintstrings/fasttravel", #type: "HINT_BUTTON"};
  }

  var_f23e8f1f1a679229 = usable.var_7899dd4d8ac31d1a.var_f23e8f1f1a679229 ?? &"shared_hintstrings/fasttravel_desc";

  if(isDefined(display_name)) {
    var_3f77d5fa92c1edbb = &"shared_hintstrings/fasttravel_desc_free_destination";

    if(isDefined(level.var_dbf4aebec6a6c1d6)) {
      var_3f77d5fa92c1edbb = [[level.var_dbf4aebec6a6c1d6]](usable.var_7899dd4d8ac31d1a);
    }

    return {
      #interactable: 1, #buttoncallout: var_f23e8f1f1a679229, #icon: var_bd654eb2035d4834, #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #params: [display_name], #string: &"shared_hintstrings/fasttravel_free_destination", #type: "HINT_BUTTON"};
  }

  if(usable.var_7899dd4d8ac31d1a.script_noteworthy == "fasttravel_jumppad_interact") {
    var_3f77d5fa92c1edbb = &"shared_hintstrings/fasttravel_desc_jump_pad";

    if(isDefined(level.var_dbf4aebec6a6c1d6)) {
      var_3f77d5fa92c1edbb = [[level.var_dbf4aebec6a6c1d6]](usable.var_7899dd4d8ac31d1a);
    }

    return {
      #interactable: 1, #buttoncallout: var_f23e8f1f1a679229, #icon: "ui_icon_zm_ping_all_other_fast_travel", #description: var_3f77d5fa92c1edbb, #title: var_f27d205e0820d415, #string: &"shared_hintstrings/fasttravel_jump_pad", #type: "HINT_BUTTON"};
  }

  return {
    #interactable: 1, #buttoncallout: var_f23e8f1f1a679229, #icon: var_bd654eb2035d4834, #description: &"shared_hintstrings/fasttravel_desc", #title: var_f27d205e0820d415, #string: &"shared_hintstrings/fasttravel_free", #type: "HINT_BUTTON"};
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

  if(!interact.var_2efb9165f56da06d) {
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

  if(isDefined(self.var_7899dd4d8ac31d1a.var_575e169ccbb207f8)) {
    return;
  }

  if(isDefined(player) && player.interactions_disabled || player isparachuting()) {
    return;
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_2ef127ef5e8d76fc)) {
    if(!utility::flag(self.var_7899dd4d8ac31d1a.var_2ef127ef5e8d76fc)) {
      return;
    }
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.var_f0e4330fc19232d3)) {
    if(!utility::flag(self.var_7899dd4d8ac31d1a.var_f0e4330fc19232d3)) {
      return;
    }
  }

  if(isDefined(level.var_576445c1b2f1d271["override_player_can_use_fasttravel"]) && ![[level.var_576445c1b2f1d271["override_player_can_use_fasttravel"]]](player, self)) {
    return;
  }

  if(isDefined(player) && isDefined(self.var_7899dd4d8ac31d1a.script_cost) && self.var_7899dd4d8ac31d1a.script_cost != 0) {
    if(!player currency::attempt_purchase(#"essence", self.var_7899dd4d8ac31d1a.script_cost, 1, 0, #"fast_travel")) {
      iprintlnbold("<dev string:xa7>");

      return;
    }
  }

  player.var_d1c4c78b9fb7d153 = 1;

  if(isDefined(self.var_7899dd4d8ac31d1a.var_de895690737c3241)) {
    utility::flag_set(self.var_7899dd4d8ac31d1a.var_de895690737c3241);
  }

  var_e5ec0b53f065e95f = self.var_7899dd4d8ac31d1a.var_57c31258748ae730;

  if(!isDefined(var_e5ec0b53f065e95f)) {
    var_e5ec0b53f065e95f = self.var_7899dd4d8ac31d1a.var_e5ec0b53f065e95f;
  }

  s_destination = player function_cd8e115248d0de9b(var_e5ec0b53f065e95f);
  self.var_7899dd4d8ac31d1a.var_5a5626a7d4b2feb = player;

  if(isDefined(self.var_7899dd4d8ac31d1a.var_79d2167bbb401dc5)) {
    self thread[[self.var_7899dd4d8ac31d1a.var_79d2167bbb401dc5]](player, s_destination);
    return;
  }

  if(isDefined(self.var_7899dd4d8ac31d1a.target2)) {
    thread function_fc12700673f8db0a();
    player thread function_3ad68ae46b7b9bce(self);
    level notify(self.var_7899dd4d8ac31d1a.script_noteworthy);
    level thread function_ff41d5544288a208(player, s_destination);
    return;
  }

  if(isent(self)) {
    self playsoundevent(%"sndevent_teleportation_begin_3d", player);
  }

  level thread function_cbb08198e7c84adf(s_destination, player);
  player thread function_3ad68ae46b7b9bce(self);
}

function function_fc12700673f8db0a() {
  level endon(#"game_ended");
  self.var_2efb9165f56da06d = 0;
  wait self.var_7899dd4d8ac31d1a.var_7627c2f13d3345b4;
  self.var_2efb9165f56da06d = 1;
}

function function_cd8e115248d0de9b(var_93e4a0a8514ca47e) {
  self endon(#"death");
  var_75ef6540d6776b8a = utility::getStructArray("fasttravel_trigger", "targetname");

  foreach(struct in var_75ef6540d6776b8a) {
    if(struct.var_d112eaf8ac1ee5b == var_93e4a0a8514ca47e) {
      return struct;
    }
  }

  s_destination = utility::getStruct(var_93e4a0a8514ca47e, "script_noteworthy");

  if(isDefined(s_destination)) {
    var_d7345f637ef42e1 = utility::getStructArray(s_destination.target, "targetname");
    n_index = self getentitynumber();

    if(isDefined(var_d7345f637ef42e1[n_index])) {
      return s_destination;
    }
  }
}

function function_3ad68ae46b7b9bce(portal) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(getdvarint(@ "hash_16b2d2ed36077e93", 0)) {
    return;
  }

  if(isDefined(portal.var_7899dd4d8ac31d1a.var_7627c2f13d3345b4)) {
    var_590dfece3371b32a = {
      #var_d0e69d16571cf483: portal.var_7899dd4d8ac31d1a.var_7627c2f13d3345b4, #player: self
    };

    if(!isDefined(portal.var_b8b1708ca1ae7d42)) {
      portal.var_b8b1708ca1ae7d42 = [];
    }

    portal.var_b8b1708ca1ae7d42[portal.var_b8b1708ca1ae7d42.size] = var_590dfece3371b32a;

    if(portal.var_7899dd4d8ac31d1a.var_2c4977ec6a51435e) {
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
      wait portal.var_7899dd4d8ac31d1a.var_7627c2f13d3345b4;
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

  s_destination.var_cde175dea7d94dc4 = utility::getStructArray(s_destination.target, "targetname");
  assert(isarray(s_destination.var_cde175dea7d94dc4) && s_destination.var_cde175dea7d94dc4.size >= 4, "<dev string:xba>");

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

function function_6a3e4d2f90c0e427(s_destination) {
  if(!isDefined(s_destination.var_601871979f3bd42)) {
    minimap_floor = compass::function_483843a0193811ed(s_destination.origin, 1);

    if(isDefined(minimap_floor)) {
      s_destination.var_601871979f3bd42 = compass::function_63f039f18edc23e1(minimap_floor);
    }
  }

  compass::function_8de03c44dd7c14e4("zm_fasttravel", s_destination.var_601871979f3bd42);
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

function private function_446161f9f459cdc(var_88ad307d7779d275, var_18527eb9fb068ef7 = 0) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_f503f1022e412d15 = player::get_players_watching(1);
  thread function_8256429a0a737647();

  foreach(player in self.var_f503f1022e412d15) {
    if(isDefined(player)) {
      if(var_88ad307d7779d275 > 0) {
        game_utility::fadetoblackforplayerkeepui(player, 1, var_88ad307d7779d275);
      }
    }
  }

  foreach(player in self.var_f503f1022e412d15) {
    player function_b420b53b27694f7e(1, var_18527eb9fb068ef7, !(var_88ad307d7779d275 === 0));
  }

  self waittill(#"fasttravel_over");

  foreach(player in self.var_f503f1022e412d15) {
    player function_3583c74a3e6c1365(1);
  }

  if(var_88ad307d7779d275 > 0) {
    foreach(player in self.var_f503f1022e412d15) {
      if(isDefined(player)) {
        level thread game_utility::fadetoblackforplayerkeepui(player, 0, var_88ad307d7779d275);
      }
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

function function_82590e8b31179537(var_1f01174057453f91, var_6261749628b3ece2, var_7e095e6dcc29d2af, var_cefb78e5aba0aa2d, var_88ad307d7779d275 = 0.3, var_18527eb9fb068ef7 = 0) {
  level endon(#"end_game");
  self endon(#"disconnect");
  thread function_446161f9f459cdc(var_88ad307d7779d275, var_18527eb9fb068ef7);

  if(!isDefined(var_6261749628b3ece2)) {
    var_6261749628b3ece2 = 0;
  }

  if(!isDefined(var_7e095e6dcc29d2af)) {
    var_7e095e6dcc29d2af = 1;
  }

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
    function_60628df0e15b562b(undefined, var_18527eb9fb068ef7, !(var_88ad307d7779d275 === 0));
  } else {
    wait 0.5;
  }

  if(!isPlayer(self)) {
    return;
  }

  if(isDefined(self.var_a75bd4507d7c32bc)) {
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

  self notify(#"fasttravel_over", "vortex");
}

function function_60628df0e15b562b(var_7b2c126bc9d94154, var_18527eb9fb068ef7 = 0, var_683694f275c0f624) {
  self endon(#"disconnect");
  self playrumblelooponentity("damage_heavy");
  var_500ae8391a7a3dd6 = function_b420b53b27694f7e(0, var_18527eb9fb068ef7, var_683694f275c0f624);
  wait 5;
  function_3583c74a3e6c1365(0, var_500ae8391a7a3dd6);
  self stoprumble("damage_heavy");
  val::reset_all("fasttravel");
}

function private function_b420b53b27694f7e(var_d9ad04bcc91200cb, var_18527eb9fb068ef7 = 0, var_683694f275c0f624 = 1) {
  if(!isDefined(self)) {
    return;
  }

  if(getdvarint(@ "hash_f6d3570dc7b0b026", 0)) {
    if(var_d9ad04bcc91200cb) {
      self function_912074a2fa665101();

      if(var_683694f275c0f624) {
        game_utility::fadetoblackforplayerkeepui(self, 0, 0.1);
      }
    } else {
      forward_angles = anglesToForward(self getplayerangles());
      var_500ae8391a7a3dd6 = utility::spawn_model("tag_origin", self getEye(), vectortoangles(forward_angles));
      var_500ae8391a7a3dd6 thread function_a7a1fb0bc94096b9(self);
      waitframe();
      playfxontagforclients(level._effect["wormhole_vfx"], var_500ae8391a7a3dd6, "tag_origin", self);
      self playsoundevent(%"sndevent_teleportation_player_2d");

      if(var_683694f275c0f624) {
        game_utility::fadetoblackforplayerkeepui(self, 0, 0.1);
      }

      return var_500ae8391a7a3dd6;
    }

    return;
  }

  self setclientomnvar("ui_zm_bink_overlay_state", 1);

  if(isDefined(level.var_7e6171d8827ba694) && !var_18527eb9fb068ef7) {
    self function_73788e9f76af4fad(level.var_7e6171d8827ba694);
  } else {
    self function_73788e9f76af4fad("zm_t10_teleport_vortex");
  }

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
  self playerlinkTo(self.var_a75bd4507d7c32bc);
}

function function_ff41d5544288a208(player, s_destination) {
  player endon(#"death");
  player.var_2b0c20cebe23ba0b = utility::spawn_model("tag_origin", player.origin + (0, 0, -16), player.angles);
  player playerlinkTo(player.var_2b0c20cebe23ba0b, undefined, 0, 45, 45, 45, 15);
  player.s_dest = player function_2723774980bb17c4(s_destination);
  player function_9e1d307af75da65d(1);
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

  iprintln("<dev string:xe9>");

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
  assert(isDefined(var_2ae5434096f9d1d9), "<dev string:x11a>");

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
    if(isweapon("t10_laser_large_ir_mp") && player hasweapon("t10_laser_large_ir_mp")) {
      player takeweapon("t10_laser_large_ir_mp");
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
      var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak_rcxd"][#"explode"];

      if(isDefined(var_32dbca3143d9c4a5)) {
        rcxd[[var_32dbca3143d9c4a5]]();
      }
    }
  }

  level notify(#"hellstorm_missile_early_quit");

  if(isDefined(level.chopper_gunner)) {
    level.chopper_gunner notify(#"hash_fb44cd088f1f78d7");
    level.chopper_gunner waittill(#"player_exit_vehicle");
  }

  foreach(player in level.players) {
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

function function_9f63596ac7649abb() {
  devgui::function_9082edeb5db93280("<dev string:x14c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15b>", "<dev string:x16f>", &function_b41a6c21c3e120d1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x183>", "<dev string:x183>", &function_4b2a562284164b70);
  devgui::function_77df7fe7dd273e10();
}

function function_b41a6c21c3e120d1() {
  game_utility::fadetoblackforplayerkeepui(level.players[0], 1, 0.3);
  level.players[0] function_60628df0e15b562b();
  game_utility::fadetoblackforplayerkeepui(level.players[0], 0, 0.3);
}

function function_4b2a562284164b70() {
  var_b78fc84ceb590f1d = utility::getStruct("<dev string:x195>", "<dev string:x19e>");
  forward_angles = anglesToForward(level.players[0] getplayerangles());
  var_500ae8391a7a3dd6 = utility::spawn_model("<dev string:x1a9>", level.players[0] getEye(), vectortoangles(forward_angles));
  waitframe();
  level.players[0] cameralinkTo(var_500ae8391a7a3dd6, "<dev string:x1a9>");
  playfxontagforclients(level._effect["<dev string:x1b4>"], var_500ae8391a7a3dd6, "<dev string:x1a9>", level.players[0]);
  wait 5;
  level.players[0] cameraunlink();
  var_500ae8391a7a3dd6 delete();
}

# /