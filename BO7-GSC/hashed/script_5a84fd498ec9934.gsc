/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a84fd498ec9934.gsc
*********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\zm\systems\time_travel.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\zm\systems\zm_save;

#namespace namespace_24edb5d87524aa7f;

function private autoexec __init__system__() {
  system::register(#"hash_a35eb10c53ae1170", #"hash_35a8a38414b22d5", undefined, &init);
}

function init() {
  var_6fc961f720aab3b2 = getactivemapinfobundle();
  var_76d96954c97cf1c4 = var_6fc961f720aab3b2.timetravel;

  if(!var_6fc961f720aab3b2.var_fcd91061d7e81f90 || !var_76d96954c97cf1c4.var_19409bb72ee5324b || level.timetravel_disabled || level.var_9317e385dbcadec8) {
    return;
  }

  level.var_318f9e2681ca206e = {
    #data: {
      #var_8bceef16680f3e04: 0, #cooldown: getdvarfloat(@ "hash_2cd8051593e6964a", var_76d96954c97cf1c4.var_4a2457f32b757e4), #var_5d54fc0b3c9de492: 0, #cost: getdvarint(@ "hash_a76bba0bd306ca6", var_76d96954c97cf1c4.var_37183af21a64004c), #hint_icon: var_76d96954c97cf1c4.var_efff42918a04a20d, #scriptable: var_76d96954c97cf1c4.var_63eca5a0dfb199ea
    }, #instances: [], #nodes: []
  };
  var_bd6d90f8486eeed1 = getDvar(@ "hash_cae386dc274b4c2e", var_76d96954c97cf1c4.var_69993ef3301b08ec);
  var_3f5c266cffd2d448 = getDvar(@ "hash_68e74fe9832218dd", var_76d96954c97cf1c4.var_f73f9e76f1978e65);
  var_1aae5b52322f3c9d = getDvar(@ "hash_aa5de2f19d89c8a2", var_76d96954c97cf1c4.var_287ae50f83f5952c);
  var_5c3691f35c355bb7 = utility::getStructArray("timewarp", "targetname");

  foreach(node in var_5c3691f35c355bb7) {
    if(!isDefined(level.var_318f9e2681ca206e.nodes[node.script_noteworthy])) {
      level.var_318f9e2681ca206e.nodes[node.script_noteworthy] = [];
    }

    level.var_318f9e2681ca206e.nodes[node.script_noteworthy][level.var_318f9e2681ca206e.nodes[node.script_noteworthy].size] = node;
  }

  function_42cac7ea1bdf87c6();
  utility::registersharedfunc(#"hash_35a8a38414b22d5", #"hash_c7aedc0f4fc1d71e", &function_1648acfd459e6d51);
  utility::registersharedfunc(#"hash_35a8a38414b22d5", #"hash_a33e784c7bb751b3", &function_d8e84003f6104768);
  scriptable::scriptable_addusedcallbackbypart("base", &use);
  scriptable::scriptable_addnotifycallback("timewarp_warping", &function_d1d53444e71693de);

  function_458373c415918e5e();

  if(isDefined(var_bd6d90f8486eeed1)) {
    if(zm_save::function_fcccc3d2a616b1c7()) {
      zm_save::function_1f44a48caae2acbf();

      if(!utility::callsharedfunc(#"zombie", #"hash_ea860b2b89827275")) {
        level waittill(var_bd6d90f8486eeed1);
      }
    } else {
      level waittill(var_bd6d90f8486eeed1);
    }
  }

  level.var_318f9e2681ca206e.initialized = 1;
  activate();
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add("timetravel_enabled", &activate);
  level callback::add("timetravel_disabled", &deactivate);
  level callback::add(var_3f5c266cffd2d448, &activate);
  level callback::add(var_1aae5b52322f3c9d, &deactivate);
}

function private on_player_connect(params) {
  if(isbot(self)) {
    return;
  }

  thread function_6af096b565033640();
}

function activate(params) {
  if(!level.timetravel.enabled || level.var_318f9e2681ca206e.active && level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 > 0) {
    return;
  }

  foreach(timewarp in level.var_318f9e2681ca206e.instances) {
    timewarp.is_active = 1;
    timewarp setscriptablepartstate("effects", "active");
  }

  level.var_318f9e2681ca206e.active = 1;
  level notify(#"hash_36c0c8348117bbf1");
}

function deactivate(params) {
  foreach(timewarp in level.var_318f9e2681ca206e.instances) {
    timewarp.is_active = 0;
    timewarp setscriptablepartstate("effects", "inactive");
  }

  level.var_318f9e2681ca206e.active = 0;
  level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 = 0;
  level notify(#"hash_319623427c9f4bb6");
}

function function_d8e84003f6104768() {
  foreach(timewarp in level.var_318f9e2681ca206e.instances) {
    timewarp setscriptablepartstate("base", "usable");
    timewarp setscriptablepartstate("icon", "active");
    timewarp setscriptablepartstate("effects", timewarp.is_active ? "active" : "inactive");

    if(isDefined(timewarp.clip)) {
      timewarp.clip show();
    }
  }
}

function function_1648acfd459e6d51() {
  deactivate();

  foreach(timewarp in level.var_318f9e2681ca206e.instances) {
    timewarp setscriptablepartstate("base", "hide");
    timewarp setscriptablepartstate("effects", "hide");
    timewarp setscriptablepartstate("icon", "hide");

    if(isDefined(timewarp.clip)) {
      timewarp.clip hide();
    }
  }
}

function function_a2c1c84be2b355cb(style) {
  foreach(timewarp in level.var_318f9e2681ca206e.instances) {
    timewarp setscriptablepartstate("style", style);
  }
}

function private cooldown() {
  level endon(#"game_ended", #"hash_36c0c8348117bbf1", #"hash_319623427c9f4bb6");
  level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 = level.var_318f9e2681ca206e.data.cooldown;

  while(level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 > 0) {
    wait 1;
    level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 -= 1;
  }

  activate();
}

function private function_42cac7ea1bdf87c6() {
  foreach(node_group in level.var_318f9e2681ca206e.nodes) {
    selected_node = node_group[randomint(node_group.size)];
    timewarp = spawnscriptable(level.var_318f9e2681ca206e.data.scriptable, selected_node.origin, selected_node.angles);
    timewarp interaction::function_316e9b54139e4683(&function_7c6c1dcef498b4c);
    timewarp.clip = getentarrayinradius("ttm_clip", #script_noteworthy, timewarp.origin, 50)[0];
    timewarp.var_de0c693700465143 = selected_node;

    if(!isDefined(level.var_318f9e2681ca206e.instances)) {
      level.var_318f9e2681ca206e.instances = [];
    }

    level.var_318f9e2681ca206e.instances[level.var_318f9e2681ca206e.instances.size] = timewarp;
  }
}

function private use(scriptable, part, state, player, bautouse, usestring) {
  if(scriptable.type != "sat_zm_timetravel_timewarp" || !scriptable.is_active || utility::flag("timetravel_ongoing") || !player currency::attempt_purchase(#"essence", function_b1308540bc52c036(), 1, 0, #"timewarp", scriptable)) {
    return;
  }

  thread warp(scriptable, player);
  thread cooldown();
  level.var_318f9e2681ca206e.data.var_5d54fc0b3c9de492 = 0;

  if(!isDefined(level.var_cea2fe0ea477724a)) {
    level.var_cea2fe0ea477724a = 0;
  }

  level.var_cea2fe0ea477724a++;
}

function private warp(scriptable, player) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  foreach(timewarp in level.var_318f9e2681ca206e.instances) {
    timewarp.is_active = 0;
    timewarp setscriptablepartstate("effects", "warping");
  }

  namespace_45988aed0166403c::timetravel(undefined, {
    #activator: player, #var_750a6c3a30b6e553: scriptable
  });
}

function private function_b1308540bc52c036() {
  return level.var_318f9e2681ca206e.data.var_5d54fc0b3c9de492 ? int(level.var_318f9e2681ca206e.data.cost / 2) : level.var_318f9e2681ca206e.data.cost;
}

function private function_6af096b565033640() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    self setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", 0);
    self setclientomnvar("ui_zm_doorbuy_is_doorbuy", 0);
    var_26aa5c63dc34e455 = undefined;

    while(!isDefined(var_26aa5c63dc34e455)) {
      foreach(timewarp in level.var_318f9e2681ca206e.instances) {
        if(function_ab1341636c83ce07(timewarp)) {
          var_26aa5c63dc34e455 = timewarp;
          break;
        }
      }

      wait 0.1;
    }

    childthread function_377605d494cb2473(var_26aa5c63dc34e455);
    function_6d7e5d93a5fb2c9c(var_26aa5c63dc34e455);
  }
}

function private function_ab1341636c83ce07(timewarp) {
  var_a1686337d9f29f1f = currency::function_a1686337d9f29f1f(#"essence", int(level.var_318f9e2681ca206e.data.cost / 2));

  if(!isDefined(timewarp) || !timewarp.is_active || level.var_318f9e2681ca206e.data.var_5d54fc0b3c9de492 || !var_a1686337d9f29f1f) {
    return false;
  }

  return distancesquared(self.origin, timewarp.origin) <= squared(83);
}

function private function_377605d494cb2473(timewarp) {
  self endon(#"hash_1e28488d3a7b3d9e");
  self allowreload(0);
  self notifyonplayercommand("try_partial_timewarp_kbm", "+reload");
  self notifyonplayercommand("try_partial_timewarp_pad", "-usereload");

  while(true) {
    event = utility::waittill_any_in_array_return(["try_partial_timewarp_kbm", "try_partial_timewarp_pad"]);
    var_ecdff349ccf0f574 = event == "try_partial_timewarp_kbm" && !self usinggamepad() || event == "try_partial_timewarp_pad" && self usinggamepad();

    if(var_ecdff349ccf0f574 && timewarp.is_active && !level.var_318f9e2681ca206e.data.var_5d54fc0b3c9de492 && level.var_a93ba697bc9fda85) {
      if(currency::attempt_purchase(#"essence", int(level.var_318f9e2681ca206e.data.cost / 2), 1, 0, #"timewarp")) {
        level.var_318f9e2681ca206e.data.var_5d54fc0b3c9de492 = 1;
      }
    }
  }
}

function private function_6d7e5d93a5fb2c9c(timewarp) {
  self.var_ab1341636c83ce07 = 1;

  while(function_ab1341636c83ce07(timewarp)) {
    wait 0.1;
  }

  self.var_ab1341636c83ce07 = 0;
  self notify(#"hash_1e28488d3a7b3d9e");
  self allowreload(1);
  self notifyonplayercommandremove("try_partial_timewarp_kbm", "+reload");
  self notifyonplayercommandremove("try_partial_timewarp_pad", "-usereload");
}

function private function_7c6c1dcef498b4c(timewarp, player) {
  if(utility::flag("timetravel_ongoing")) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  cost = function_b1308540bc52c036();
  hint_data = {
    #interactable: timewarp.is_active ? 1 : 0, #var_d3e5c3e8160e26e1: timewarp.is_active ? cost > 0 ? cost : undefined : int(level.var_318f9e2681ca206e.data.var_8bceef16680f3e04), #var_776a268784e089af: timewarp.is_active ? cost > 0 ? &"shared_hintstrings/cost_essence" : undefined : level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 > 0 ? &"zm_sat_timetravel/timewarp_cooldown_time" : &"zm_sat_timetravel/timewarp_cooldown", #var_492f94db590aab17: 0, #var_8057007f1447410b: cost > 0 ? &"shared_hintstrings/hint_buy_half" : undefined, #buttoncallout: cost > 0 ? &"shared_hintstrings/hint_buy" : &"shared_hintstrings/use", #icon: "sat_ui_icon_zm_time_travel", #description: &"zm_sat_timetravel/timewarp_desc", #title: &"zm_sat_timetravel/timewarp_name", #type: "HINT_BUTTON"};

  if(isDefined(player) && isDefined(timewarp)) {
    var_a1686337d9f29f1f = 0;
    var_7bb9dd71c375c081 = 0;

    if(timewarp.is_active) {
      var_a1686337d9f29f1f = player currency::function_a1686337d9f29f1f(#"essence", cost);
      var_7bb9dd71c375c081 = level.var_a93ba697bc9fda85 && cost > 1 && !level.var_318f9e2681ca206e.data.var_5d54fc0b3c9de492 && player currency::function_a1686337d9f29f1f(#"essence", cost / 2);

      if(var_7bb9dd71c375c081 && cost > 1) {
        hint_data.var_8057007f1447410b = &"shared_hintstrings/hint_buy_half";
        hint_data.var_492f94db590aab17 = 1;
      }

      if(!var_7bb9dd71c375c081 && !var_a1686337d9f29f1f) {
        hint_data.var_776a268784e089af = &"shared_hintstrings/cost_essence_not_enough";
        hint_data.aux_text = &"shared_hintstrings/not_enough_essence";
        hint_data.interactable = 0;
      }
    }

    if(player.var_ab1341636c83ce07) {
      player setclientomnvar("ui_zm_doorbuy_is_doorbuy", var_7bb9dd71c375c081);
      player setclientomnvar("ui_zm_doorbuy_can_afford_only_half_buy", var_7bb9dd71c375c081 && !var_a1686337d9f29f1f);
    }
  }

  return hint_data;
}

function private function_d1d53444e71693de(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  level notify(#"timewarp_warping");
}

function function_cb7ba3042359d924(origin) {
  return function_47c86977a18df38b(level.var_318f9e2681ca206e.instances, origin);
}

function function_458373c415918e5e() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35>", "<dev string:x45>", &function_74fecf47f06674ca);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x55>", "<dev string:x6a>", &function_44223ef945fb5031);
  devgui::function_77df7fe7dd273e10();
}

function function_44223ef945fb5031() {
  player = level.players[0];
  timewarp = function_cb7ba3042359d924(player.origin);

  if(!level.var_318f9e2681ca206e.initialized) {
    level notify(#"timetravel_done");
    waitframe();
  }

  if(level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 > 0) {
    level.var_318f9e2681ca206e.data.var_8bceef16680f3e04 = 0;
    wait 1;
    waitframe();
  }

  level use(timewarp, "<dev string:x7f>", "<dev string:x84>", player, 1);
}

function function_74fecf47f06674ca() {
  spawn({});
}

# /