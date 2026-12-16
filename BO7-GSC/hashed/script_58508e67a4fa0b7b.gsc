/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58508e67a4fa0b7b.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_1c7566db0252994e;

function private autoexec __init__system__() {
  system::register("round_off", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("round_off", "event", &event, undefined, &disable, &validation);
}

function event() {
  self endon(#"disconnect");
  self endon(#"hash_5334349341119724");
  level.var_dc81f03d76612023 = 1;
  thread function_fb8d948975268c00();
  thread function_a6e295a59173d637();
  self waittill(#"hash_479a9d058d0f9d3f");
}

function disable() {
  self notify(#"hash_5334349341119724");
  level.var_dc81f03d76612023 = undefined;
}

function validation() {
  if(level.var_dc81f03d76612023) {
    return false;
  }

  foreach(player in level.players) {
    if(player bgb::is_enabled("round_off") || player bgb::is_enabled("time_out")) {
      return false;
    }

    if(player != self && (player.var_44c8fd4fb28eb652 === "round_off" || player.var_44c8fd4fb28eb652 === "time_out")) {
      return false;
    }
  }

  return true;
}

function function_fb8d948975268c00() {
  self endon(#"disconnect");
  self endon(#"hash_5334349341119724");
  var_e97a4f4962bc3f25 = bgb::function_ad853cdb036bfd57("round_off");

  if(!isDefined(var_e97a4f4962bc3f25)) {
    return;
  }

  var_6123eea429d6e467 = bgb::function_bc8c83873f4039ba(var_e97a4f4962bc3f25);
  xuid = function_fffbd405b1911268(self getxuid());

  if(!isDefined(level.var_60ef36d37839ce06[xuid]["round_off"])) {
    level.var_60ef36d37839ce06[xuid]["round_off"] = 0;
  }

  level.var_60ef36d37839ce06[xuid]["round_off"] = level.var_60ef36d37839ce06[xuid]["round_off"] + 1;

  for(x = 0; x < 2; x++) {
    level waittill(#"bgb_round_end");
    bgb::function_dfffb969b73ce4df(var_6123eea429d6e467, x + 0.5);
  }

  self notify(#"hash_479a9d058d0f9d3f");
}

function private on_disconnect(params) {
  level.var_dc81f03d76612023 = undefined;
}

function function_a6e295a59173d637() {
  self endon(#"hash_3ef5c470162991fa");
  self waittill(#"disconnect");
  level.var_dc81f03d76612023 = undefined;
}