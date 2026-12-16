/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_602b37a842e7df15.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_21a04df18edbd7c9;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\currency.gsc;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_spawnrespawn.gsc;
#using script_d661692006989e6;
#using scripts\common\ae_utility;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\supers;

#namespace reinforcement_flare;

function autoexec main() {
  level thread init_when_ready();
}

function init_when_ready() {
  level endon(#"game_ended");
  level waittill(#"hash_79e93e074b2893dc");
  init();
}

function init() {
  supers_mp::function_48aaa60b2ce7b8a1("super_reinforcement_flare", undefined, &reinforcementflare_unset, &function_cc99ae5a45824246, undefined, undefined, &reinforcementflare_give);
  utility::registersharedfunc(#"reinforcement_flare", #"grenadeused", &function_de9d1416a6338c3d);
  level.var_34c93817c87a1f5c = spawnStruct();
  level.var_34c93817c87a1f5c.type = getdvarint(@ "hash_fe6d7336b7f92218", 3);
  level.var_34c93817c87a1f5c.delay = getdvarint(@ "hash_9791c5e947b42f3f", 1);
  level.var_34c93817c87a1f5c.var_e5d6269816f1251a = getdvarint(@ "hash_b6d7a4020f569c04", 5000);
  level.var_34c93817c87a1f5c.var_8a72fcb4e905bcd = getdvarfloat(@ "hash_578ea151ae11d179", 1);
  level.var_34c93817c87a1f5c.var_34e871b84e55f612 = getdvarint(@ "hash_3c8c43e7f91baee4", 0);
  level.var_34c93817c87a1f5c.var_46473972914e52c3 = getdvarint(@ "hash_58392bda66da5795", 1);
  level.var_34c93817c87a1f5c.var_72740bd502e716f8 = 0;
  level.var_34c93817c87a1f5c.superid = supers_mp::getsuperid("super_reinforcement_flare");
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #equipref: "equip_reinforcement_flare"});
  init_anim();
  init_dev_gui();
}

#using_animtree("script_model");

function init_anim() {
  notes = getnotetracktimes(%misc_vm_flare_gun_fire, "reinforcement_flare_fired");
  total = getanimlength(%misc_vm_flare_gun_fire);

  if(notes.size > 0) {
    level.var_34c93817c87a1f5c.var_72740bd502e716f8 = total * notes[0];
  }
}

function init_dev_gui() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3b>", "<dev string:x4f>");
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x84>");
  devgui::add_devgui_command("<dev string:x3b>", "<dev string:xa9>");
  devgui::function_77df7fe7dd273e10();
}

function reinforcementflare_give() {
  function_e6a1bdf56d5115bc(1);
}

function reinforcementflare_unset() {
  function_e6a1bdf56d5115bc(0);
}

function function_e6a1bdf56d5115bc(on) {
  if(!level.var_34c93817c87a1f5c.var_46473972914e52c3) {
    return;
  }

  superid = on ? level.var_34c93817c87a1f5c.superid : 0;
  supers_mp::function_2ea603a86a682ab0(superid);
}

function function_cc99ae5a45824246() {
  if(getdvarint(@ "hash_138efa1711913cad", 0)) {
    thread function_d2d73671bfebf899();
    wait level.var_34c93817c87a1f5c.var_72740bd502e716f8;
    thread function_27d8434cb476d5cf();
    wait level.var_34c93817c87a1f5c.delay;
    thread hud_message::showsplash("<dev string:xeb>");
    points::doscoreevent(#"reinforcement_flare_field_upgrade_used");
    return 0;
  }

  respawnlist = function_977f2b0ac67b6c64();

  if(!function_338a3347590650df(respawnlist, 1)) {
    return 0;
  }

  self.super.isactive = 1;
  self disableoffhandspecialweapons();
  thread reinforcementflare_use();
  self waittill(#"hash_e1c9d678d0365974", var_b1fc6f15359e32a9);
  return var_b1fc6f15359e32a9;
}

function reinforcementflare_use() {
  thread function_d2d73671bfebf899();
  wait level.var_34c93817c87a1f5c.var_72740bd502e716f8;
  self enableoffhandspecialweapons();
  respawnlist = function_977f2b0ac67b6c64();

  if(!function_338a3347590650df(respawnlist, level.var_34c93817c87a1f5c.var_34e871b84e55f612)) {
    self notify(#"hash_e1c9d678d0365974", 0);
    return;
  }

  self notify(#"hash_e1c9d678d0365974", 1);
  thread utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #owner: self, #equipref: "equip_reinforcement_flare", #ent: self.offhandweapon
  });
  function_e6a1bdf56d5115bc(0);
  thread function_27d8434cb476d5cf();
  reinforcementflare_respawn(respawnlist);
  wait level.var_34c93817c87a1f5c.delay;
  thread hud_message::showsplash("br_squadmate_revived");
  points::doscoreevent(#"reinforcement_flare_field_upgrade_used");
  br_analytics::function_dbab3fcf4e472e0b(1, 0);
  challenges::function_a0936b0e5b4550f3("super_reinforcement_flare", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #owner: self, #equipref: "equip_reinforcement_flare", #ent: self.offhandweapon
  });
}

function function_338a3347590650df(respawnlist, var_bc8b06acae02fb42) {
  if(!player::isaliveandnotinlaststand(self)) {
    return 0;
  }

  if(var_bc8b06acae02fb42) {
    if(self isswimunderwater()) {
      return reinforcementflare_fail("reinforcement_flare_underwater", 1);
    }

    if(function_4a45af3013cc189a()) {
      return reinforcementflare_fail("reinforcement_flare_not_enough_space", 2);
    }
  }

  if(respawnlist.size < 1) {
    return reinforcementflare_fail("reinforcement_flare_nobody_to_respawn", 3);
  }

  return 1;
}

function function_d2d73671bfebf899() {
  weaponname = level.equipment.table["equip_reinforcement_flare"].bundle.useweapon;
  weaponname = weaponname && weaponname != % "super_default_mp" ? weaponname : "reinforcement_flare_mp_br";
  weapon = makeweapon(weaponname);
  weapon_utility::giveandfireoffhandreliable(weapon);
}

function function_4a45af3013cc189a() {
  capsule = self getcollision(self getstance());
  playerradius = capsule.capsule_radius * 0.5;
  playerheight = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius;
  startpos = self getorigin() + (0, 0, playerheight);
  endpos = startpos + (0, 0, level.var_34c93817c87a1f5c.var_e5d6269816f1251a);
  var_9946e6d9f848488a = trace::create_contents(0, 0, 1, 1, 0, 1, 1, 1, 0, 1, 0);
  raycastresult = trace::ray_trace_passed(startpos, endpos, self, var_9946e6d9f848488a);

  if(getdvarint(@ "hash_b57b0de95df4c797", 0)) {
    line(startpos, endpos, raycastresult ? (0, 1, 0) : (1, 0, 0), 1, 0, 1800);
  }

  return !raycastresult;
}

function reinforcementflare_fail(hint, reason) {
  self playlocalsound("fly_pickup_deny");
  lower_message::setlowermessageomnvar(hint, undefined, 5);
  br_analytics::function_dbab3fcf4e472e0b(0, reason);
  return false;
}

function function_977f2b0ac67b6c64() {
  list = [];
  squad = teams::getteamdata(self.team, "players");

  foreach(squadmate in squad) {
    if(!isDefined(squadmate) || squadmate == self) {
      continue;
    }

    if(squadmate reinforcementflare_iseligibleforteamrevive()) {
      list[list.size] = squadmate;
    }
  }

  return list;
}

function reinforcementflare_iseligibleforteamrevive() {
  return br_public::iseligibleforteamrevive() || br_public::isplayerwaitingresurgencerespawn();
}

function function_27d8434cb476d5cf() {
  location = self.origin;

  if(self tagexists("tag_weapon_right")) {
    location = self gettagorigin("tag_weapon_right");
  }

  flareoverride = getDvar(@ "hash_58d8dfa7b8338078", "");

  if(flareoverride != "") {
    level br_contract_manager::utilflare_shootflare(location, flareoverride);
  } else {
    level br_contract_manager::utilflare_shootflare(location, "reinforcement_flare");
  }

  thread function_6d9c797780fb5937();
}

function function_6d9c797780fb5937() {
  player = self;
  player endon(#"death_or_disconnect");
  player setscriptablepartstate("ReinforcementFlare", "on", 0);
  wait level.var_34c93817c87a1f5c.var_8a72fcb4e905bcd;
  player setscriptablepartstate("ReinforcementFlare", "off", 0);
}

function reinforcementflare_respawn(respawnlist) {
  switch (level.var_34c93817c87a1f5c.type) {
    case 3:
      var_d0d2d49010372cae = arrayrandomize(getarraykeys(respawnlist));
      break;
    case 2:
      respawnlist = arraysort(respawnlist, undefined, &function_945bb14f9cec609c);
      var_d0d2d49010372cae = getarraykeys(respawnlist);
      break;
    case 4:
      respawnlist = arraysort(respawnlist, undefined, &function_cfe47ec3cd6ca86a);
      var_d0d2d49010372cae = getarraykeys(respawnlist);
      break;
    default:
      var_d0d2d49010372cae = getarraykeys(respawnlist);
      break;
  }

  if(level.var_34c93817c87a1f5c.type == 1) {
    foreach(key in var_d0d2d49010372cae) {
      squadmate = respawnlist[key];
      br_spawnrespawn::br_kioskrevive(squadmate, self, 0, undefined, undefined, undefined, undefined, "reinforcement_flare");
    }

    return;
  }

  var_cb1c85ed36bbe18a = respawnlist[var_d0d2d49010372cae[0]];

  if(var_cb1c85ed36bbe18a rejoin_utility::function_e421863f0f4de34()) {
    foreach(key in var_d0d2d49010372cae) {
      squadmate = respawnlist[key];

      if(!squadmate rejoin_utility::function_e421863f0f4de34()) {
        var_cb1c85ed36bbe18a = squadmate;
        break;
      }
    }
  }

  br_spawnrespawn::br_kioskrevive(var_cb1c85ed36bbe18a, self, 0, undefined, undefined, undefined, undefined, "reinforcement_flare");

  if(!isDefined(self.endmatchstats["teammatesRedeployed"])) {
    self.endmatchstats["teammatesRedeployed"] = 0;
  }

  self.endmatchstats["teammatesRedeployed"]++;
}

function function_945bb14f9cec609c(player1, player2) {
  var_8acb99b94911c6af = player1.var_1780e260b7a4266 ?? -1;
  var_5066a78c216a3822 = player2.var_1780e260b7a4266 ?? -1;
  return var_8acb99b94911c6af <= var_5066a78c216a3822;
}

function function_cfe47ec3cd6ca86a(player1, player2) {
  var_4ef35428c0b7c6e7 = player1 currency::get_currency_amount("cash") ?? 0;
  var_e28df5cabe24e64e = player2 currency::get_currency_amount("cash") ?? 0;
  return var_4ef35428c0b7c6e7 >= var_e28df5cabe24e64e;
}

function function_de9d1416a6338c3d(grenade) {
  if(isDefined(grenade)) {
    grenade delete();
  }
}