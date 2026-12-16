/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f767a89ef6cf5d2.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\utility\perk;

#namespace specialty_berserker_kill_buff;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_d6dab95bb79eb659);
  level callback::add(#"player_death", &onplayerdeath);
  level._effect["perk_berserker_rage"] = loadfxasset("vfx_saw_gameplay_perk_berserker_camera_overlay");
}

function private function_d6dab95bb79eb659(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_berserker_kill_buff", undefined, undefined, []);
  }
}

function private onplayerdeath(params) {
  attacker = params.attacker;
  victim = params.victim;

  if(!isPlayer(attacker) || !isDefined(victim) || attacker == victim) {
    return;
  }

  if(isDefined(attacker.perks["specialty_berserker_kill_buff"])) {
    attacker thread function_3ba25057c5e7514c();
  }
}

function private function_3ba25057c5e7514c() {
  attacker = self;
  bundle = self.var_9842326056fd7207;
  attacker endon(#"disconnect");
  level endon(#"game_ended");

  if(!attacker.var_6c302df3253ce2c8) {
    attacker.var_6c302df3253ce2c8 = 1;
    attacker perk::giveperk("specialty_faster_reload_speed");
    attacker perk::giveperk("specialty_faster_tactical_lethal_deploy");
    attacker perk::giveperk("specialty_faster_weapon_swap");
    attacker perk::giveperk("specialty_faster_plating");

    if(getdvarint(@ "hash_407b8351e6d3282a", 1)) {
      attacker function_9c7f75a1abc7b65e();
    }

    wait bundle.var_e589bb763ef042ae ?? 7;

    if(getdvarint(@ "hash_407b8351e6d3282a", 1)) {
      attacker function_559472a1ebb00e6();
    }

    attacker perk::removeperk("specialty_faster_reload_speed");
    attacker perk::removeperk("specialty_faster_tactical_lethal_deploy");
    attacker perk::removeperk("specialty_faster_weapon_swap");
    attacker perk::removeperk("specialty_faster_plating");
    attacker.var_6c302df3253ce2c8 = undefined;
  }
}

function private function_9c7f75a1abc7b65e() {
  attacker = self;
  attacker[[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
    #postfxbundlename: % "saw_perk_berserker"}, 1, 1);
  playfxontagforclients(utility::getfx("perk_berserker_rage"), attacker, "tag_eye", attacker);
  attacker playsoundtoplayer("chr_saw_perk_berserker_activate", attacker);
  attacker setsoundsubmix("chr_saw_perk_berserker_active", 0.5);
  attacker namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_bomb_squad");
}

function private function_559472a1ebb00e6() {
  attacker = self;
  attacker[[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
    #postfxbundlename: % "saw_perk_berserker"});
  stopfxontagforclients(utility::getfx("perk_berserker_rage"), attacker, "tag_eye", attacker);
  attacker playsoundtoplayer("chr_saw_perk_berserker_deactivate", attacker);
  attacker clearsoundsubmix("chr_saw_perk_berserker_active", 2);
}