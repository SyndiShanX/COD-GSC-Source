/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\dialogue_speaker.gsc
***********************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;

#namespace dialogue_speaker;

function private autoexec __init__system__() {
  system::register(#"dialogue_speaker", undefined, undefined, &_init);
}

function private _init() {
  level.var_747d6ce6443a9142 = [];
  var_bd968d001be80d37 = getscriptbundlenames("dialoguespeaker");
  test = [];

  if(isDefined(var_bd968d001be80d37)) {
    var_ee84e797637772cc = tablesort(var_bd968d001be80d37);

    foreach(index, var_4bc8dfb741abd71c in var_ee84e797637772cc) {
      level.var_747d6ce6443a9142[var_bd968d001be80d37[var_4bc8dfb741abd71c]] = index;
    }
  }
}

function add(asset_name) {
  asset_name = function_d42bb82c3a52f505(asset_name);
  level utility::flag_wait("scripted_widgets_initialized");

  foreach(player in level.players) {
    if(player) {
      player thread function_cae739e6055a5b15(asset_name);
    }
  }
}

function function_b0416685f20159bb(asset_name) {
  self endon(#"disconnect");
  asset_name = function_d42bb82c3a52f505(asset_name);
  level utility::flag_wait("scripted_widgets_initialized");
  thread function_cae739e6055a5b15(asset_name);
}

function remove(var_8f504e21a91cd373) {
  if(level utility::flag("scripted_widgets_initialized")) {
    foreach(player in level.players) {
      if(player) {
        player function_9ae8803cdfe7e69a(var_8f504e21a91cd373);
      }
    }
  }
}

function function_9ae8803cdfe7e69a(var_8f504e21a91cd373) {
  if(level utility::flag("scripted_widgets_initialized")) {
    player = self;

    if(!var_8f504e21a91cd373 || player.var_b44e4220eabfbc5 == function_d42bb82c3a52f505(var_8f504e21a91cd373)) {
      player.var_b44e4220eabfbc5 = undefined;
      player thread function_f89cd2ec3f21c9cb();
    }
  }
}

function function_9ce93e3d909b00fb() {
  if(level utility::flag("scripted_widgets_initialized")) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_5a819ae5d4855fc9();
      }
    }
  }
}

function function_5a819ae5d4855fc9() {
  player = self;
  widget_asset = player scripted_widgets::function_652736891a41e948("scripted_widget_dialogue_speaker");
  player scripted_widgets::function_9ce93e3d909b00fb("dialogue_speaker_streamer_hint", widget_asset);
}

function function_b98f30e715fd13b8() {
  if(level utility::flag("scripted_widgets_initialized")) {
    foreach(player in level.players) {
      if(isDefined(player)) {
        player function_720caf639e5c3038();
      }
    }
  }
}

function function_720caf639e5c3038() {
  player = self;
  widget_asset = player scripted_widgets::function_652736891a41e948("scripted_widget_dialogue_speaker");
  player scripted_widgets::function_b98f30e715fd13b8("dialogue_speaker_streamer_hint", widget_asset);
}

function private function_f89cd2ec3f21c9cb() {
  self notify(#"hash_111214ba64bba79c");
  self endon(#"hash_111214ba64bba79c");
  player = self;
  player endon(#"death_or_disconnect");
  player endon("scripted_widget_destroyed_" + "dialogue_speaker");
  player endon(#"hash_7d29da8e573da804");
  player scripted_widgets::set_state("dialogue_speaker", #"hide");
  wait 5;
  player scripted_widgets::destroy("dialogue_speaker");
}

function private function_cae739e6055a5b15(asset_name) {
  self notify(#"hash_b32ddbb9e5efde76");
  self endon(#"hash_b32ddbb9e5efde76");
  player = self;
  player.var_b44e4220eabfbc5 = asset_name;
  player notify(#"hash_7d29da8e573da804");

  if(!player scripted_widgets::is_active("dialogue_speaker")) {
    widget_asset = player scripted_widgets::function_652736891a41e948("scripted_widget_dialogue_speaker");
    player scripted_widgets::create("dialogue_speaker", widget_asset);

    if(!player scripted_widgets::is_active("dialogue_speaker")) {
      return;
    }

    player notify(#"hash_7d29da8e573da804");
  }

  fields = [];
  fields["dialogue_speaker_asset_index"] = level.var_747d6ce6443a9142[asset_name];
  player scripted_widgets::function_dd7a63eea5bde0dc("dialogue_speaker", fields);
  player scripted_widgets::set_state("dialogue_speaker", #"default");
}

function private function_d42bb82c3a52f505(asset_name) {
  if(!isxhashasset(asset_name)) {
    asset_name = hashcat(%"hash_8c9a1917bb5c4a1", asset_name);
  }

  assert(isDefined(level.var_747d6ce6443a9142[asset_name]), "<dev string:x24>" + getxhashsourcename(asset_name) + "<dev string:x50>");
  return asset_name;
}