/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\trophy_system.gsc
*********************************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using scripts\mp\chaff_debuff.gsc;
#using script_194f8050b4a6d3a1;
#using script_2d110487966779fc;
#using script_2d7afcaab397c334;
#using script_3c8ea7f78632414c;
#using scripts\mp\common\equipment\snapshot_grenade.gsc;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_6995a3eb7d571a9f;
#using script_727f5065e5780977;
#using script_734dce84c468439b;
#using script_762e73cd6088bff;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\elevators;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\analyticslog;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\gamelogic;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace trophy_system;

function autoexec trophy_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_trophy", &function_8a1d1c011c16f9e3, &function_43f9e8e225d3e8fa, undefined, undefined, undefined, undefined, undefined, &function_ed92f9f83aafd92c, &supers_mp::function_484ca0a545e40e20);
  levelstruct = spawnStruct();
  levelstruct.var_ddcb329ad5d07aec = [];
  trophybundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");

  if(!isDefined(trophybundle)) {
    trophybundle = equipment_mp::function_c90a9aa89b223dd7("equip_trophy");
  }

  if(!isDefined(trophybundle)) {
    trophybundle = spawnStruct();
  }

  if(isDefined(trophybundle.var_59c22b5157d531c0) && trophybundle.var_59c22b5157d531c0.size > 0) {
    foreach(idx, barrel in trophybundle.var_59c22b5157d531c0) {
      levelstruct.var_ddcb329ad5d07aec[idx] = barrel;
    }
  } else {
    var_dd743f506e4c6b83 = trophybundle.var_99cc5940518e2f11 ?? 3;

    for(idx = 0; idx < var_dd743f506e4c6b83; idx++) {
      barrel = spawnStruct();
      barrel.tag = "tag_barrel_" + idx + 1;
      barrel.part = "barrel" + idx + 1;
      levelstruct.var_ddcb329ad5d07aec[idx] = barrel;
    }
  }

  if(trophybundle.var_84b7ee21b17a096b) {
    levelstruct.timeout = undefined;
  } else {
    levelstruct.timeout = trophybundle.maxlifetime ?? getdvarfloat(@ "hash_d9b119233df13ac1", 45);
  }

  levelstruct.explosionxmodel = trophybundle.var_3c9a830d796718cc ?? "trophy_system_mp_explode";
  levelstruct.var_9690f44a158ece83 = trophybundle.var_6fb8a643800928c5;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");

  if(!isDefined(bundle)) {
    bundle = equipment_mp::function_c90a9aa89b223dd7("equip_trophy");
  }

  ignorearr = [];

  if(isDefined(bundle.var_8a2bd4ed971a5f36)) {
    foreach(var_21ed91b0e05adbf0 in bundle.var_8a2bd4ed971a5f36) {
      ignorearr[ignorearr.size] = var_21ed91b0e05adbf0;
    }
  }

  levelstruct.ignorelist = ignorearr;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");

  if(!isDefined(bundle)) {
    bundle = equipment_mp::function_c90a9aa89b223dd7("equip_trophy");
  }

  var_216a6c482fe3f15f = bundle.var_3f8a866a1caccbfc ?? 0;

  if(var_216a6c482fe3f15f) {
    var_dead555e3f448c3f = bundle.var_6bdba820ede0987f;
    assert(isDefined(var_dead555e3f448c3f), "<dev string:x24>");
    utility::add_fx("trophy_laser_beam", var_dead555e3f448c3f);
  }

  level.trophy = levelstruct;
  weapons::registerusedcallback("trophy", &trophy_used);
  weapons::function_1d6e543fafed66c9("trophy", &trophy_pickup);
  equipment_mp::registercallback("equip_trophy", "onGive", &trophy_set);
  equipment_mp::registercallback("equip_trophy", "onTake", &trophy_unset);
  equipment_mp::registercallback("equip_trophy", "onOwnerChanged", &function_3a6fd2a57c26f7d5);
  equipment_mp::registercallback("equip_trophy", "onDestroyedByTrophy", &trophy_delete);
  utility::registersharedfunc(#"trophy_system", #"hack", &hack);
  utility::registersharedfunc(#"trophy", #"modifydamage", &trophy_modifieddamage);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"train"][#"hash_2edafff898b3de81"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]](#"trophy_system", &sweeptrophy);
  }

  if(!isDefined(level.var_1a371ac7284992a5)) {
    level.var_1a371ac7284992a5 = [];
  }

  level.var_5b962e1e56ced11 = 1;
  level thread function_5e7d5f8dc4d07454();
  level thread function_bb14c165d2c90cab();
}

function function_8a1d1c011c16f9e3() {
  if(!isDefined(self.var_6a2d9548aeda69ae)) {
    self.var_6a2d9548aeda69ae = [];
  }

  bundle = level.superglobals.staticsuperdata["super_trophy"].bundle;

  if(bundle.var_c7709714d768097c && supers_mp::function_d45945781d29204a("super_trophy", bundle.var_c7709714d768097c)) {
    self.var_6a2d9548aeda69ae["super_trophy"] = 1;
    assert(bundle.var_4f00f10b13fd5fb7, "<dev string:x6b>");
    multiplier = bundle.var_4f00f10b13fd5fb7 ?? 2;
    perk::giveperk("specialty_faster_field_upgrade");
    val::set("super_trophy", "field_upgrade_recharge_mult", multiplier);
    return;
  }

  self.var_6a2d9548aeda69ae["super_trophy"] = 0;
}

function function_43f9e8e225d3e8fa() {
  if(self.var_6a2d9548aeda69ae["super_trophy"]) {
    val::reset("super_trophy", "field_upgrade_recharge_mult");
    perk::removeperk("specialty_faster_field_upgrade");
  }

  self.var_6a2d9548aeda69ae["super_trophy"] = undefined;
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  equipment_interact::function_2e1b95de8d0440b9();
  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);

  if(self.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = self.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = self.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = self.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, self.team);
  }

  thread trophy_watchtimeoutorgameended();
}

function private function_5e7d5f8dc4d07454() {
  self notify(#"hash_e44477faf9f935ad");
  self endon(#"hash_e44477faf9f935ad");
  level endon(#"game_ended");
  level endon(#"trophy_system_deployed");

  while(true) {
    level.var_1a371ac7284992a5 = function_5713d46873b29625(level.var_1a371ac7284992a5);
    wait 10;
  }
}

function trophy_set(equipmentref, slot, variantid, attachments) {
  trophy_clearstored();
  trophy_populatestored();
}

function trophy_unset(equipmentref, slot) {
  trophy_clearstored();
}

function function_678b345fbf9e40c4() {
  if(self.issuper) {
    if(!level.trophy.var_9690f44a158ece83) {
      self.owner thread function_74cb028b35f3e7bf();
    }
  }

  thread trophy_shutdownanddestroy(1);
}

function function_74cb028b35f3e7bf() {
  if(isbrgamemode()) {
    utility::delaythread(2.5, &function_40a71b352757d24f);
    return;
  }

  supers_mp::refundsuper();
}

function function_40a71b352757d24f() {
  fakepickup = spawnStruct();
  fakepickup.scriptablename = "brloot_offhand_trophysystem";
  fakepickup.origin = self.origin;
  fakepickup.count = 1;
  fakepickup.var_b8b2f39fcba6d824 = 1;
  forcebackpack = 0;

  if(isDefined(self.super) && self.var_33129007db246c94) {
    forcebackpack = 1;
  }

  br_pickups::function_5b180b03ffe1dd26(fakepickup, undefined, self, undefined, undefined, undefined, forcebackpack);
}

function function_175ea5ddbb76e74c(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade endon(#"trophy_system_deployed");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");
  relaunchvelocity = getdvarint(@ "hash_d57482b850330a6", 150);
  var_ba51608b6d1e8b62 = istrue(bundle.var_5deeb6b5a6b5a062);
  lastpos = (99999, 99999, 99999);
  grenade childthread equipment_mp::function_81b73085ebfc1bd(&function_678b345fbf9e40c4, "trophy_system_deployed");
  var_7d0ca89c4a583506 = 0;

  while(true) {
    if(var_7d0ca89c4a583506) {
      grenade childthread trophy_watch_flight(self);
    }

    if(var_ba51608b6d1e8b62) {
      grenade waittill(#"missile_bounced");
      var_48c9acfd176d5868 = function_c36c57fb0cc25228(grenade);
    } else {
      grenade thread function_603843832f3d6605();
      grenade waittill(#"missile_stuck", var_48c9acfd176d5868, hitentpart, surfacetype, velocity, position, hitnormal);
    }

    var_7d0ca89c4a583506 = 0;

    if(isDefined(var_48c9acfd176d5868)) {
      if(var_48c9acfd176d5868 vehicle::is_vehicle()) {
        if(isDefined(hitentpart)) {
          hitentpart = vehicle::function_d88b357b027cbaed(hitentpart);
          iswheel = issubstr(hitentpart, "wheel");

          if(iswheel) {
            var_7d0ca89c4a583506 = 1;
          }
        }
      }

      if(var_48c9acfd176d5868 ismovingplatform()) {
        grenade linkTo(var_48c9acfd176d5868);
      }
    }

    if(var_7d0ca89c4a583506) {
      grenade unlink();
      offsetvec = hitnormal + self gettagorigin("j_spineupper") - grenade.origin;
      neworigin = grenade.origin + vectorNormalize(offsetvec) * 10;
      grenade = weapon::_launchgrenade("trophy_mp", neworigin, hitnormal * relaunchvelocity, undefined, 1, grenade);
      continue;
    }

    var_53681a0a80360b28 = bundle.var_3d6ee531339414ec ?? 0;
    grenade.origin += hitnormal * var_53681a0a80360b28;
    break;
  }
}

function function_603843832f3d6605() {
  self endon(#"death", #"trophy_system_deployed");
  wait 3;

  if(isDefined(self)) {
    thread trophy_shutdownanddestroy(0);
  }
}

function function_c36c57fb0cc25228(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade endon(#"trophy_system_deployed");
  lastpos = (99999, 99999, 99999);

  while(true) {
    deltapos = grenade.origin - lastpos;

    if(length(deltapos) < 1) {
      tracestart = grenade.origin;
      ground = tracestart + (0, 0, -1000);
      traceresults = trace::ray_trace(tracestart, ground, self);
      grenade.angles = anglestoup(traceresults["normal"]);
      grenade.origin = traceresults["position"] + anglestoup(traceresults["normal"]);
      return traceresults["entity"];
    }

    lastpos = grenade.origin;
    waitframe();
  }
}

function trophy_used(grenade) {
  grenade endon(#"death");
  self endon(#"disconnect");
  grenade.superref = "super_trophy";

  print::printgameaction("<dev string:xc4>", self);

  grenade.bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");

  if(!grenade.bundle) {
    grenade.bundle = equipment_mp::function_c90a9aa89b223dd7("equip_trophy");
  }

  grenade ent_manager::registerspawn(2, &sweeptrophy);
  grenade.var_30656af96b2ac2a4 = [];
  grenade.add_buff = &add_buff;
  grenade.remove_buff = &remove_buff;
  model_name = undefined;
  superinfo = supers_mp::getcurrentsuper();
  superbundle = superinfo.staticdata.bundle;
  grenade.superinfo = superinfo;
  var_aabaa5ddd68ed2a0 = 0;

  if(var_aabaa5ddd68ed2a0) {
    if(isDefined(superbundle) && level.allowsupers) {
      model_name = function_ae2e4e43e22fef2c(superbundle, superinfo.blueprintindex);
    }

    if(isDefined(model_name)) {
      genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(superbundle, superinfo.blueprintindex);
      grenade setgenericblueprintmodel(genericblueprintname, #"projectilemodel");
    }
  }

  thread weapons::monitordisownedgrenade(self, grenade);
  grenade thread equipment_mp::function_81b73085ebfc1bd(&function_678b345fbf9e40c4, "trophy_system_deployed");
  function_175ea5ddbb76e74c(grenade);

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      supers_mp::refundsuper();
      hud_message::showerrormessage(%"equipment/plant_failed");
      grenade delete();
      return;
    }
  }

  grenade setotherent(self);
  grenade setnodeploy(1);
  grenade.issuper = isDefined(self.super) && self.super.staticdata.ref == "super_trophy" || utility::callsharedfunc(#"game", #"iscommonitemenabled");
  grenade.superid = level.superglobals.staticsuperdata["super_trophy"].id;
  grenade.usedcount = 0;
  grenade.deployingplayer = self;
  grenade.var_736c0b69e68cc5a0 = isDefined(self.perks["specialty_rugged_equipment"]);
  var_780303e63ea9cec8 = isDefined(self.perks["specialty_rugged_eqp"]);

  if(var_780303e63ea9cec8) {
    grenade.hasruggedeqp = 1;
  }

  if(!grenade.issuper) {
    grenade.ammo = trophy_removestored();

    if(!isDefined(grenade.ammo)) {
      grenade.ammo = grenade.bundle.trophy_max_ammo ?? 3;
    }

    if(getdvarint(@ "hash_20d714b15057681f", 0) == 1) {
      grenade.ammo = grenade.bundle.trophy_max_ammo;
    }

    grenade thread weapons::makeexplosiveusabletag("tag_use", 1);
  } else {
    grenade.ammo = grenade.bundle.trophy_max_ammo ?? 3;
  }

  if(grenade.bundle.var_e36b84555e7df1d3 && supers_mp::function_d45945781d29204a("super_trophy", grenade.bundle.var_e36b84555e7df1d3)) {
    assert(grenade.bundle.var_a1f4f4469d591dcb, "<dev string:xd3>");
    grenade.ammo += grenade.bundle.var_a1f4f4469d591dcb ?? 2;
  }

  if(grenade.bundle.var_bead9b1c34058722) {
    var_aacb78da5016573c = grenade.bundle.var_9d83d7a2c4169a01 ?? 0.3;
    destroyrange = grenade.bundle.var_d698fcfe464f1b17 ?? 128;
    hintstring = grenade.bundle.var_dfc5df4b445d78b1 ?? &"super_mp/destroy_super";
    grenade thread equipment_interact::function_226793772d245e96(var_aacb78da5016573c, destroyrange, hintstring, grenade.team);
  }

  weapons::onequipmentplanted(grenade, "equip_trophy", &trophy_shutdownanddestroy);
  thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Tactical_Static", self);
  grenade.explosion = trophy_createexplosion(grenade);
  trophymaxhealth = grenade.bundle.trophy_max_health ?? 100;
  var_2f559c8b6ddfb4a2 = grenade.bundle.var_fff20aa4e15b79c7 ?? 200;
  maxhealth = var_780303e63ea9cec8 ? var_2f559c8b6ddfb4a2 : trophymaxhealth;

  if(isDefined(self.perks["specialty_mod_health_max"])) {
    maxhealth = var_2f559c8b6ddfb4a2;
  }

  damagefeedback = "hitequip";
  grenade thread damage::monitordamage(maxhealth, damagefeedback, &trophy_handlefataldamage, &trophy_handledamage, 0);
  grenade namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(grenade, &trophy_applyempcallback);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &trophy_disable;
  }

  if(level.killstreak_emp_initialized) {
    grenade.ksempclearcallback = &trophy_enable;
  }

  grenade chaff_debuff::function_3860212a5ec36b56(&function_ffeb4e5ec30224ca);
  grenade chaff_debuff::function_324dd42a2703bc25(&function_14e06af96236e673);
  grenade haywire::function_7f69a1eb3d590f76(&function_96c5799246de8829);
  grenade function_a4ebfb83ec0621b9(&trophy_destroy);
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"push_zone"][#"hash_4f146fe3a20624d1"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    grenade[[var_32dbca3143d9c4a5]](&trophy_destroy);
  }

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      if(!isDefined(elevators)) {
        continue;
      }

      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  utility::function_969f9f5596dba07a(grenade, &trophy_destroy);

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_ca0042e3cac99672")) {
    grenade[[utility::getsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672")]](grenade);
  }

  grenade setscriptablepartstate("visibility", "show", 0);
  grenade thread trophy_deploy();
}

function private function_f872fb3ab42412ea(attacker) {
  trophy_givepointsfordeath(attacker);
  thread trophy_destroy(1);
}

function trophy_watch_flight(player) {
  self endon(#"death");
  self endon(#"missile_stuck");
  player endon(#"disconnect");
  msg = utility::waittill_any_timeout(2, "touching_platform");

  if(msg == "timeout") {
    return;
  }

  groundentity = undefined;
  ignoreents = vehicle_getarrayinradius(self.origin, 500, 500);
  ignoreents[ignoreents.size] = self;
  tracecontents = trace::create_contents(0, 1, 1, 1, 0, 1, 1, 0, 1);
  tracestart = self.origin;
  var_fbaf852c9cb6dff8 = -2000;
  traceend = self.origin + (0, 0, var_fbaf852c9cb6dff8);
  traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents);

  if(traceresults["fraction"] < 1) {
    groundentity = traceresults["entity"];

    if(isDefined(groundentity)) {
      if(utility::function_c88d082fda96f51b(groundentity)) {
        self.origin = player.origin;
      }
    }
  }
}

function trophy_passthrough(target) {}

function trophy_deploy() {
  self endon(#"death");
  self notify(#"trophy_system_deployed");
  level notify(#"trophy_system_deployed");
  self setscriptablepartstate("effects", "activeLand");
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");

  if(bundle.var_67296742aaa265f9) {
    thread supers_mp::function_24bd67c384c2e606(level.trophy.timeout);
    thread supers_mp::function_3a21005bdaf91ac2(bundle);
    thread supers_mp::function_e7c245e9675fdabb(level.trophy.timeout, &trophy_shutdownanddestroy);
  }

  wait 0.1;
  thread trophy_deployanimation();
  wait 0.2;
  imageoverride = self.var_30656af96b2ac2a4.size > 0 ? bundle.buffedheadicon : undefined;
  self.headiconid = entityheadicons::setheadicon_equipment(self, imageoverride);
  thread weapons::outlineequipmentforowner(self);

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    self[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](self);
  }

  if(getdvarint(@ "scr_trophy_use_entity_grid", 0) != 0) {
    if(getdvarint(@ "hash_2fb6b2a16c2792d0", 0) != 0) {
      thread function_97100188ddfca70a(45, 325, &function_77f58809e548a0be, &trophy_passthrough, 1);
    }

    thread function_97100188ddfca70a(45, 325, &function_77f58809e548a0be, &function_3db5573072e32ef6, 0);
  } else {
    thread trophy_watchprotection(45, 325, &function_77f58809e548a0be, &function_3db5573072e32ef6, [ &trophy_checkignorelist]);
  }

  thread trophy_watchtimeoutorgameended();
  thread equipment_interact::remoteinteractsetup(&trophy_remote_destroy, 1, 1);
  thread perk_equipmentping::runequipmentping();
  challenges::function_4fd386d590e901d8(self, #"hash_c50cf868c6994df3", #"use");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_trophy", #var_36b1322197cbf723: self, #var_ed563b14e3256429: self.owner
  };
  callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);

  if(getdvarint(@ "hash_3a75090b933ebcae", 0)) {
    function_f453d73a546e6575();
  }
}

function function_ed92f9f83aafd92c(super) {
  superowner = super.owner;
  superowner supers_mp::function_8cb3b4861e05f17(super.superref, super.ammo, super.timeremaining);
  superowner br_pickups::forcegivesuper("super_trophy", 1, 0, 0, 0);
  super supers_mp::function_e2c263f3ee5d2d92(super.damagetaken, level.trophy.timeout, super.ammo);
  level thread common_item::function_e8dfe5e68a7a03b4(superowner, supers_mp::function_5ffd3dfa9cc1e8de("super_trophy"));
  superowner thread supers_mp::function_5c28588f733c7388(super.timeremaining, level.trophy.timeout);
  super thread trophy_delete(0.1, 0);
  return true;
}

function trophy_deployanimation() {
  self endon(#"death");
  self setscriptablepartstate("effects", "activeDeployStart");
  wait trophy_getdeployanimtime();
  self setscriptablepartstate("effects", "activeDeployEnd");
}

function trophy_remote_destroy(player) {
  trophy_destroy(1);
}

function sweeptrophy() {
  thread trophy_delete(0);
  self setscriptablepartstate("effects", "activeDestroyEnd", 0);
}

function trophy_destroy(wasdestroyed) {
  thread trophy_delete(0.1, wasdestroyed);
  self setscriptablepartstate("effects", "activeDestroyEnd", 0);
}

function trophy_shutdownanddestroy(wasdestroyed) {
  level endon(#"game_ended");

  if(wasdestroyed) {
    thread trophy_delete(2.6, wasdestroyed);
    self setscriptablepartstate("effects", "activeDestroyStart", 0);
    wait 2.5;

    if(self) {
      self setscriptablepartstate("effects", "activeDestroyEnd", 0);
    }

    return;
  }

  thread trophy_delete(0.1, wasdestroyed);
}

function trophy_delete(deletiondelay, wasdestroyed) {
  self notify(#"death");

  if(!isDefined(self)) {
    return;
  }

  self setscriptablepartstate("hack_usable", "off");
  self.owner challenges::function_a0936b0e5b4550f3("super_trophy", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
  analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, self.usedcount, istrue(wasdestroyed));

  if(weapon::function_89d2d0588f2def25()) {
    weapon::deregistermine();
  }

  self setCanDamage(0);

  if(!self.issuper) {
    weapons::makeexplosiveunusuabletag();
  } else {
    self makeunusable();
  }

  function_7390a3d68debbc2f();
  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;

  if(wasdestroyed) {
    self.exploding = 1;
  }

  if(isDefined(self.owner)) {
    self.owner notify(#"trophy_update", 0);
    self.owner weapons::removeequip(self);
  }

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_c33ceb91d0ca7a9d")) {
    self[[utility::getsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d")]](self);
  }

  namespace_9d8e359c3b1041e5::emp_debuff_deregister_sharedfunc(self);

  if(isDefined(deletiondelay)) {
    wait deletiondelay;
  }

  ent_manager::deregisterspawn();

  if(isDefined(self)) {
    self delete();
  }

  level thread function_5e7d5f8dc4d07454();
}

function function_c9cfdd5669c6f30(var_e5d7add6dd9a6077) {
  foreach(var_63855cc2ff078cde in var_e5d7add6dd9a6077) {
    if([[var_63855cc2ff078cde]](self)) {
      return 1;
    }
  }
}

function trophy_watchprotection_loop(trophy_castcontents, castorigin, protectiondistsqr, var_b464e409f2bae785, var_e5d7add6dd9a6077) {
  function_7f0b1d6a1474fddc();

  foreach(targetarray in level.var_8c22d980c0eeaf05 utility::function_92fef8fe5211a388(self.origin)) {
    foreach(trophytarget in targetarray) {
      if(!isDefined(trophytarget)) {
        continue;
      }

      if(trophytarget.exploding || trophytarget.destroyed) {
        continue;
      }

      if(trophytarget == self) {
        continue;
      }

      if(self.bundle.var_b977429841d8a2e3) {
        if(!trophytarget.var_b62d290bca467227) {
          continue;
        }
      }

      if(trophytarget function_c9cfdd5669c6f30(var_e5d7add6dd9a6077)) {
        continue;
      }

      if(trophytarget.var_be6e8f5c5d18acc) {
        continue;
      }

      if(trophytarget.var_2805eec786427e6a) {
        continue;
      }

      trophytargetowner = trophytarget.owner;

      if(!isDefined(trophytargetowner) && isDefined(trophytarget.vehicle)) {
        trophytargetowner = trophytarget.vehicle.owner;
      }

      if(!isDefined(trophytargetowner) && isvalidmissile(trophytarget)) {
        trophytargetowner = getmissileowner(trophytarget);
      }

      var_7abb8ea921e296dc = 1;

      if(getdvarint(@ "hash_3c6c485214ca7673", 0) == 1) {
        var_7abb8ea921e296dc = 0;
      }

      if(var_7abb8ea921e296dc) {
        if(isDefined(trophytargetowner) && !player_utility::playersareenemies(self.owner, trophytargetowner)) {
          continue;
        }
      }

      if(distancesquared(trophytarget.origin, self.origin) > trophy_modifiedprotectiondistsqr(trophytarget, protectiondistsqr)) {
        continue;
      }

      if(function_ffacc9c4c14e5f52(trophy_castcontents, castorigin, trophytarget)) {
        continue;
      }

      self[[var_b464e409f2bae785]](trophytarget);
    }
  }
}

function private function_ffacc9c4c14e5f52(trophy_castcontents, castorigin, trophytarget) {
  var_356192d436f24583 = [self, trophytarget];

  if(trophytarget.var_14f08f0fbff8e052) {
    var_356192d436f24583 = arraycombine(var_356192d436f24583, trophytarget.var_14f08f0fbff8e052);
  }

  castresults = physics_raycast(castorigin, trophytarget.origin, trophy_castcontents, var_356192d436f24583, 0, "physicsquery_closest");

  if(isDefined(castresults) && castresults.size > 0) {
    ref = trophytarget.equipmentref ?? trophytarget.streakname;
    var_6350cc14c338e310 = ["equip_grappling_hook": 20];
    var_1f4b690eea7fe720 = var_6350cc14c338e310[ref] ?? 0;

    if(var_1f4b690eea7fe720 == 0) {
      return true;
    }

    var_c699dbe9fc1d88e9 = distance(castorigin, castresults[0]["position"]);
    distancetotarget = distance(castorigin, trophytarget.origin);

    if(distancetotarget > var_c699dbe9fc1d88e9 + var_1f4b690eea7fe720) {
      return true;
    }
  }

  return false;
}

function trophy_watchprotection(protectionoffset, var_2937a2ad657d88ac, var_2049c089ca33e54c, var_b464e409f2bae785, var_e5d7add6dd9a6077) {
  self endon(#"death");
  trophy_castcontents = trophy_castcontents();
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy") ?? level.equipment.table["equip_trophy"].bundle;

  while([[var_2049c089ca33e54c]]()) {
    if(self.isdisabled || self.isjammed || self.chaffstunned) {
      waitframe();
      continue;
    }

    castorigin = trophy_castorigin(protectionoffset);
    protectiondist = var_2937a2ad657d88ac;

    if(isDefined(self.var_30656af96b2ac2a4)) {
      distancebuff = 0;

      foreach(var_84f71a335ec4f6bf in self.var_30656af96b2ac2a4) {
        if(var_84f71a335ec4f6bf.rangebuff) {
          distancebuff = max(distancebuff, var_84f71a335ec4f6bf.rangebuff);
        }
      }

      protectiondist += distancebuff;
    }

    protectiondistsqr = protectiondist * protectiondist;

    if(bundle.var_33a345a7a70a5c31) {
      thread function_71c31dd9b02af046(protectiondist);
    }

    trophy_watchprotection_loop(trophy_castcontents, castorigin, protectiondistsqr, var_b464e409f2bae785, var_e5d7add6dd9a6077);
    waitframe();
  }
}

function function_46dbaf53b23be162(ents, var_c4b56bd1ae5bdd9e) {
  println("<dev string:x10f>");

  foreach(entnum, e in ents) {
    println(entnum);
  }

  println("<dev string:x11a>");

  foreach(entnum, e in var_c4b56bd1ae5bdd9e) {
    println(entnum);
  }

  assertmsg("<dev string:x12a>");
}

function function_1b7962f19ea33a54(ents) {
  var_c4b56bd1ae5bdd9e = [];
  function_7f0b1d6a1474fddc();

  foreach(targetarray in level.var_8c22d980c0eeaf05 utility::function_92fef8fe5211a388(self.origin)) {
    foreach(trophytarget in targetarray) {
      var_c4b56bd1ae5bdd9e[trophytarget getentitynumber()] = trophytarget;
    }
  }

  if(ents.size != var_c4b56bd1ae5bdd9e.size) {
    function_46dbaf53b23be162(ents, var_c4b56bd1ae5bdd9e);
  }

  foreach(e in ents) {
    entnum = e getentitynumber();

    if(!isDefined(var_c4b56bd1ae5bdd9e[entnum])) {
      function_46dbaf53b23be162(ents, var_c4b56bd1ae5bdd9e);
    }
  }
}

function function_b3001e09b8d7c2f4(trophytarget) {
  level.var_723a5bd2b72f9a11[trophytarget getentitynumber()] = 1;
}

function function_3fc4af3c357c7dc1(ents, trophy_castcontents, castorigin, protectiondistsqr) {
  level.var_723a5bd2b72f9a11 = [];
  trophy_watchprotection_loop(trophy_castcontents, castorigin, protectiondistsqr, &function_b3001e09b8d7c2f4);

  if(ents.size != level.var_723a5bd2b72f9a11.size) {
    function_46dbaf53b23be162(ents, level.var_723a5bd2b72f9a11);
  }

  foreach(entnum, e in ents) {
    if(!isDefined(level.var_723a5bd2b72f9a11[entnum])) {
      function_46dbaf53b23be162(ents, level.var_723a5bd2b72f9a11);
    }
  }
}

function function_97100188ddfca70a(protectionoffset, protectiondist, var_2049c089ca33e54c, var_b464e409f2bae785, gridvalidation) {
  self endon(#"death");
  trophy_castcontents = trophy_castcontents();
  typemask = createentitytypemask(["etype_missile", "etype_vehicle"]);

  if(isDefined(self.var_30656af96b2ac2a4)) {
    distancebuff = 0;

    foreach(var_84f71a335ec4f6bf in self.var_30656af96b2ac2a4) {
      if(var_84f71a335ec4f6bf.rangebuff) {
        distancebuff = max(distancebuff, var_84f71a335ec4f6bf.rangebuff);
      }
    }

    protectiondist += distancebuff;
  }

  protectiondistsqr = protectiondist * protectiondist;

  validationents = [];

  while([[var_2049c089ca33e54c]]()) {
    if(self.isdisabled || self.isjammed) {
      waitframe();
      continue;
    }

    if(gridvalidation) {
      validationents = [];
    }

    castorigin = trophy_castorigin(protectionoffset);
    ents = getentitiesinradiusfrompartitiongrid(self.origin, 500, typemask, [self]);

    foreach(trophytarget in ents) {
      if(!isDefined(trophytarget)) {
        continue;
      }

      if(trophytarget.exploding) {
        continue;
      }

      if(trophy_checkignorelist(trophytarget)) {
        continue;
      }

      trophytargetowner = trophytarget.owner;

      if(!isDefined(trophytargetowner) && isDefined(trophytarget.vehicle)) {
        trophytargetowner = trophytarget.vehicle.owner;
      }

      if(!isDefined(trophytargetowner) && isvalidmissile(trophytarget)) {
        trophytargetowner = getmissileowner(trophytarget);
      }

      var_7abb8ea921e296dc = 1;

      if(getdvarint(@ "hash_3c6c485214ca7673", 0) == 1) {
        var_7abb8ea921e296dc = 0;
      }

      if(var_7abb8ea921e296dc) {
        if(isDefined(trophytargetowner) && !player_utility::playersareenemies(self.owner, trophytargetowner)) {
          continue;
        }
      }

      if(distancesquared(trophytarget.origin, self.origin) > trophy_modifiedprotectiondistsqr(trophytarget, protectiondistsqr)) {
        continue;
      }

      var_356192d436f24583 = [self, trophytarget];

      if(trophytarget.var_14f08f0fbff8e052) {
        var_356192d436f24583 = arraycombine(var_356192d436f24583, trophytarget.var_14f08f0fbff8e052);
      }

      castresults = physics_raycast(castorigin, trophytarget.origin, trophy_castcontents, var_356192d436f24583, 0, "physicsquery_closest");

      if(isDefined(castresults) && castresults.size > 0) {
        continue;
      }

      if(gridvalidation) {
        validationents[trophytarget getentitynumber()] = 1;
      }

      self[[var_b464e409f2bae785]](trophytarget);
    }

    if(gridvalidation) {
      function_3fc4af3c357c7dc1(validationents, trophy_castcontents, castorigin, protectiondistsqr);
    }

    waitframe();
  }
}

function function_77f58809e548a0be() {
  return isDefined(self.owner);
}

function function_3db5573072e32ef6(trophytarget) {
  thread function_2dcb6a126e8427ed(trophytarget);
}

function private function_2307e0849e493c48(trophytarget) {
  outnum = 1;

  if(!isDefined(trophytarget)) {
    return outnum;
  }

  if(!isDefined(trophytarget.weapon_name)) {
    return outnum;
  }

  switch (trophytarget.weapon_name) {
    case #"hash_5c272c0617caebf0":
      outnum = 3;
      break;
  }

  return outnum;
}

function private function_2dcb6a126e8427ed(trophytarget) {
  self endon(#"death");
  self.owner endon(#"disconnect");
  level endon(#"game_end");
  self.owner thread gamelogic_mp::threadedsetweaponstatbyname(self.weapon_object, 1, "hits");

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self.owner))) {
    if(isDefined(self.owner.leaderboarddata["trophySystemHits"])) {
      self.owner.leaderboarddata["trophySystemHits"] = self.owner.leaderboarddata["trophySystemHits"] + 1;
    }

    if(isDefined(level.leaderboardfunc["trophySystemHits"])) {
      [[level.leaderboardfunc["trophySystemHits"]]](self.owner, 1);
    }

    assert(isint(1) || isfloat(1), "<dev string:x161>");

    if(isDefined(self.owner.pers["trophySystemHits"])) {
      self.owner.pers["trophySystemHits"] = self.owner.pers["trophySystemHits"] + 1;
    }
  }

  if(!self.bundle.var_b67382bc8bc50356) {
    self.owner supers_mp::combatrecordsupermisc("super_trophy");
  }

  self.usedcount++;
  trophytarget.var_be6e8f5c5d18acc = 1;

  if(false) {
    function_e88a1fe9d0a3d31b(trophytarget);
  }

  var_db7c1d0a31bd8f51 = trophytarget.origin;
  var_1e76d81fef2570ba = trophy_modifiedprotectiondistsqr(trophytarget, 105625);
  numshots = function_2307e0849e493c48(trophytarget);
  var_e4261a6c15f9c8e3 = 0.2;

  if(isDefined(self.var_30656af96b2ac2a4)) {
    foreach(var_84f71a335ec4f6bf in self.var_30656af96b2ac2a4) {
      var_e4261a6c15f9c8e3 = max(0, min(var_e4261a6c15f9c8e3, 0.2 - var_84f71a335ec4f6bf.var_8e69ad7d717da8df));
    }
  }

  if(self.ammo >= numshots) {
    function_3ef7d9b33d884442(trophytarget);
    self.owner killstreaks::givescorefortrophyblocks(self.weapon_object);
    self setscriptablepartstate("target_destroyed", "on", 0);
  }

  for(i = 0; i < numshots; i++) {
    childthread function_1b1128fd01282c79(var_db7c1d0a31bd8f51, i, var_1e76d81fef2570ba);
    wait var_e4261a6c15f9c8e3;
  }
}

function private function_1b1128fd01282c79(trophytargetpos, shotnum, rangesquared) {
  if(self.ammo <= 0) {
    thread trophy_shutdownanddestroy(0);
    return 0;
  }

  self notify(#"trophy_fire_at_projectile");
  explorigin = trophytargetpos;
  var_aff3119a20f47d62 = function_b2dbf740fe70732b(explorigin, rangesquared);

  if(var_aff3119a20f47d62) {
    explorigin = function_8ce4b05784bb6460(explorigin);
  }

  if(shotnum > 1) {
    explorigin = function_bb1db0d2858dce73(explorigin);
  }

  barrel = function_a784f69ae13819e5(explorigin);
  tag = barrel.tag;
  part = barrel.part;
  self setscriptablepartstate(part, "active", 0);
  dirangles = vectortoangles(self gettagorigin(tag) - explorigin);
  explangles = combineangles(dirangles, (-90, 0, 0));
  self.explosion thread trophy_explode(explorigin, explangles);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy") ?? level.equipment.table["equip_trophy"].bundle;
  var_216a6c482fe3f15f = bundle.var_3f8a866a1caccbfc ?? 0;

  if(var_216a6c482fe3f15f) {
    var_21fc014c6bbe1035 = self gettagorigin(barrel.tag);
    function_7ded61d36dae00a6(var_21fc014c6bbe1035, trophytargetpos);
  }

  self setscriptablepartstate("sfx_" + part, "fire", 0);
  self.ammo--;
  self notify(#"trophy_ammo_used");

  if(getdvarint(@ "hash_20d714b15057681f", 0) == 1) {
    self.ammo = bundle.trophy_max_ammo;
  }

  if(self.ammo <= 0) {
    self.owner thread equipment_utility::function_364a1a0e0c018518(self.superref, #"expended");
    thread trophy_shutdownanddestroy(1);
  }
}

function private function_b2dbf740fe70732b(inpoint, rangesquared) {
  return distancesquared(inpoint, self.origin) < rangesquared;
}

function private function_8ce4b05784bb6460(explorigin) {
  var_2e25342648fa0c16 = explorigin;
  lerpfraction = min(1 - 24 / length(self.origin - explorigin), 1);
  var_2e25342648fa0c16 = vectorlerp(self.origin, var_2e25342648fa0c16, lerpfraction);
  return var_2e25342648fa0c16;
}

function private function_bb1db0d2858dce73(var_dfe0e3d330e71d26) {
  var_bf8625ead07389c4 = 0.05;
  x_scatter = randomfloatrange(0.9, 1.1);
  y_scatter = randomfloatrange(0.9, 1.1);
  z_scatter = randomfloatrange(0.8, 1.2);
  x = var_dfe0e3d330e71d26[0];
  y = var_dfe0e3d330e71d26[1];
  z = var_dfe0e3d330e71d26[2];
  x_delta = x * x_scatter;
  y_delta = y * y_scatter;
  z_delta = z * z_scatter;

  if(abs(x - x_delta) < x * var_bf8625ead07389c4) {
    x_delta += x_delta * var_bf8625ead07389c4;
  }

  if(abs(y - y_delta) < y * var_bf8625ead07389c4) {
    y_delta += y_delta * var_bf8625ead07389c4;
  }

  if(abs(z - z_delta) < z * var_bf8625ead07389c4) {
    z_delta += z_delta * var_bf8625ead07389c4;
  }

  return (x_delta, y_delta, z_delta);
}

function function_3ef7d9b33d884442(trophytarget) {
  trophytarget setCanDamage(0);
  trophytarget stopsounds();

  if(!isDefined(self.objectsdestroyed)) {
    self.objectsdestroyed = 1;
  } else {
    self.objectsdestroyed += 1;
  }

  if(self.objectsdestroyed == self.bundle.trophy_max_ammo) {
    self.owner thread points::doscoreevent(#"trophy_multi_intercept", self.weapon_object);
  }

  self.owner thread gamelogic_mp::threadedsetweaponstatbyname(self.weapon_object, 1, "equipment_destructions");
  self.owner telemetry_mp::function_36100e50dccb52fa(self.owner, self getentitynumber(), self.weapon_object);

  if(isDefined(trophytarget.owner)) {
    trophytarget.owner thread gamelogic_mp::threadedsetweaponstatbyname(self.weapon_object, 1, "equipment_destroyed_by");
  }

  trophy_notifytrophytargetowner(trophytarget, "trophy_mp", self.owner);
  trophy_tryreflectsnapshot(trophytarget, trophytarget.owner, self.owner);

  if(isDefined(self.owner) && isDefined(self.owner.perks["specialty_traceback"]) && utility::issharedfuncdefined(#"traceback", #"hash_7140a67203ede013")) {
    self.owner[[utility::getsharedfunc(#"traceback", #"hash_7140a67203ede013")]](trophytarget);
  }

  if(isDefined(trophytarget.equipmentref) && isDefined(trophytarget.owner) && isDefined(trophytarget.bundle) && utility::function_edc4cc03e9e60b3e(hashcat(@ "hash_52c8f6bfe7848652", trophytarget.equipmentref), 0, trophytarget.bundle.var_f6d6bcbd1eaeb681)) {
    trophytarget.owner equipment_mp::incrementequipmentammo(trophytarget.equipmentref, 1);
  }

  var_d688e00f6cfaa9e5 = {
    #modifiers: [], #hitloc: "", #objweapon: self.weapon_object, #meansofdeath: "MOD_EXPLOSION", #damageflags: undefined, #damage: trophytarget.maxhealth, #attacker: self.owner, #inflictor: self, #victim: trophytarget
  };
  callback::callback(#"hash_ae74238a0c02b5d3", var_d688e00f6cfaa9e5);

  if(!trophytarget equipment_mp::ondestroyedbytrophy()) {
    trophytarget delete();
  }
}

function trophy_tryreflectsnapshot(trophytarget, victim, attacker) {
  if(trophytarget.equipmentref != "equip_snapshot_grenade") {
    return;
  }

  if(!(isDefined(trophytarget.owner) && isDefined(self.owner))) {
    return;
  }

  if(!player::isreallyalive(victim)) {
    return;
  }

  owner = attacker;
  position = victim.origin;
  outlinedata = snapshot_grenade::snapshot_grenade_createoutlinedata(owner, position, self.bundle);
  snapshot_grenade::snapshot_grenade_applysnapshot(victim, attacker, outlinedata, undefined, undefined, undefined, self.bundle);
}

function trophy_watchtimeoutorgameended() {
  self notify(#"hash_9a691290ac91bec8");
  self endon(#"hash_9a691290ac91bec8");
  self endon(#"death");
  level endon(#"game_ended");

  if(isDefined(level.trophy.timeout)) {
    hostmigration::waitlongdurationwithhostmigrationpause(level.trophy.timeout);
    thread trophy_shutdownanddestroy(1);
  }
}

function function_438066356dbc7099(objweapon) {
  function_7f0b1d6a1474fddc();

  foreach(targetarray in level.var_8c22d980c0eeaf05 utility::function_92fef8fe5211a388(self.origin)) {
    foreach(trophytarget in targetarray) {
      if(isDefined(trophytarget) && trophytarget.weapon_name == objweapon.basename && !trophy_checkignorelist(trophytarget)) {
        return true;
      }
    }
  }

  return false;
}

function trophy_handledamage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;
  modifieddamage = utility::handlemeleedamage(objweapon, type, modifieddamage);
  modifieddamage = damage::handleapdamage(objweapon, type, modifieddamage, attacker);

  if(function_438066356dbc7099(objweapon)) {
    frameduration = getframeduration();
    msg = utility::waittill_notify_or_timeout_return("trophy_fire_at_projectile", frameduration * 0.001);

    if(msg == "trophy_fire_at_projectile") {
      return 0;
    }
  }

  weapons::equipmenthit(self.owner, attacker, objweapon, type);
  return modifieddamage;
}

function trophy_handlefataldamage(data) {
  self notify(#"hash_59d20f63d8740ef8", data.attacker);
  data.victim trophy_givepointsfordeath(data.attacker, data.objweapon);
  data.victim thread trophy_destroy(1);
}

function trophy_applyempcallback(data) {
  if(data.victim.bundle.var_51e0547e6fe8c62f) {
    data.victim trophy_disable();
    return;
  }

  self notify(#"hash_59d20f63d8740ef8", data.attacker);
  data.victim thread trophy_destroy(1);
}

function function_ffeb4e5ec30224ca(data) {
  self.chaffstunned = 1;
  self setscriptablepartstate("empd", "active", 0);
}

function function_14e06af96236e673(data) {
  self.chaffstunned = 0;

  if(!self.isdisabled) {
    self setscriptablepartstate("empd", "neutral", 0);
  }
}

function function_96c5799246de8829(data) {
  data.victim trophy_givepointsfordeath(data.attacker);
  data.victim thread trophy_destroy(1);
}

function trophy_disable(data) {
  self endon(#"death");
  self.isdisabled = 1;
  self setscriptablepartstate(#"empd", #"active", 0);

  if(!isDefined(data.ksemp)) {
    wait 6;
    trophy_enable(data);
  }
}

function trophy_enable(data) {
  self endon(#"death");
  self.isdisabled = 0;
  self setscriptablepartstate(#"empd", #"neutral", 0);
}

function trophy_pickup() {
  if(self.owner equipment_mp::hasequipment("equip_trophy")) {
    self.owner trophy_addstored(self.ammo);
  }
}

function trophy_createexplosion(trophy) {
  explosion = spawn("script_model", trophy.origin);
  explosion.killcament = trophy;
  explosion.owner = trophy.owner;
  explosion.team = trophy.team;
  explosion.equipmentref = trophy.equipmentref;
  explosion.weapon_name = trophy.weapon_name;
  explosion setotherent(explosion.owner);
  explosion setentityowner(explosion.owner);
  blueprintindex = trophy.weapon_object.variantid;

  if(isDefined(blueprintindex)) {
    genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(trophy.bundle, blueprintindex);
    var_a9017aff9f5c1eec = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"hash_13239327fd97153e");
  }

  explosion setModel(var_a9017aff9f5c1eec ?? level.trophy.explosionxmodel);
  explosion.explode1available = 1;
  explosion thread trophy_cleanuponparentdeath(trophy, 0.1);
  return explosion;
}

function trophy_explode(position, angles) {
  self dontinterpolate();
  self.origin = position;
  self.angles = angles;

  if(self isscriptable()) {
    if(self.explode1available) {
      self setscriptablepartstate(#"explode1", #"activeDirectional", 0);
      self.explode1available = 0;
      return;
    }

    self setscriptablepartstate(#"explode2", #"activeDirectional", 0);
    self.explode1available = 1;
  }
}

function private function_7ded61d36dae00a6(originpos, targetpos) {
  if(!level._effect["trophy_laser_beam"]) {
    return;
  }

  self.var_9042983d5042a19e = function_f5f8abcd7522eee2(level._effect["trophy_laser_beam"], originpos, targetpos);
  thread function_8ecffa5725ed1348();
}

function private function_8ecffa5725ed1348() {
  var_9042983d5042a19e = self.var_9042983d5042a19e;
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");
  var_ea67cf75b4facbab = bundle.var_c4d2895b97a5048b;
  var_bf9ff5ffc3a07847 = var_ea67cf75b4facbab ?? 0.25;
  wait var_bf9ff5ffc3a07847;
  var_9042983d5042a19e delete();

  if(isDefined(self)) {
    self.var_9042983d5042a19e = undefined;
  }
}

function trophy_castorigin(protectionoffset) {
  return self.origin + anglestoup(self.angles) * protectionoffset;
}

function trophy_castcontents() {
  return physics_createcontents(["physicscontents_missileclip", "physicscontents_vehicle", "physicscontents_glass", "physicscontents_water", "physicscontents_item"]);
}

function trophy_modifiedprotectiondistsqr(trophytarget, protectiondistsqr) {
  if(!isDefined(trophytarget)) {
    return protectiondistsqr;
  }

  if(isDefined(trophytarget.weapon_name)) {
    switch (trophytarget.weapon_name) {
      case #"hash_c500a77b6bb7c5d0":
        if(126750 > protectiondistsqr) {
          protectiondistsqr = 126750;
        }

        break;
      case #"hash_aff3ca5fba796fbe":
        protectiondistsqr = max(protectiondistsqr, 237656);
        break;
    }
  }

  if(isDefined(trophytarget.classname)) {
    switch (trophytarget.classname) {
      case #"hash_4af55147c6098215":
        if(211250 > protectiondistsqr) {
          protectiondistsqr = 211250;
        }

        break;
      case #"hash_8b48887639da2db5":
        if(126750 > protectiondistsqr) {
          protectiondistsqr = 126750;
        }

        break;
    }
  }

  return protectiondistsqr;
}

function trophy_checkignorelist(trophytarget) {
  if(trophytarget.var_b50582a8004f118e) {
    return false;
  }

  if(trophytarget.var_3b4d937c732cb3c9) {
    return true;
  }

  bundle = trophytarget.bundle;

  if(isDefined(bundle) && bundle.var_3b4d937c732cb3c9) {
    return true;
  }

  if(isDefined(trophytarget.streakname)) {
    streakbundle = level.streakglobals.streakbundles[trophytarget.streakname];

    if(isDefined(streakbundle) && streakbundle.var_3b4d937c732cb3c9) {
      return true;
    }
  }

  if(isDefined(trophytarget.superref)) {
    superdata = level.superglobals.staticsuperdata[trophytarget.superref];

    if(isDefined(superdata) && isDefined(superdata.bundle) && superdata.bundle.var_3b4d937c732cb3c9) {
      return true;
    }
  }

  weaponname = trophytarget.weapon_name;

  if(!isDefined(weaponname)) {
    weapon_object = trophytarget.weapon_object;

    if(isDefined(weapon_object)) {
      weaponname = weapon_object.basename;
    }
  }

  if(isDefined(trophytarget.streakname)) {
    switch (trophytarget.streakname) {
      case #"hash_6362d6aae3e5a62e":
      case #"hash_7a687f6a4d685110":
        return true;
    }
  } else if(isDefined(trophytarget.streakinfo)) {
    switch (trophytarget.streakinfo.streakname) {
      case #"hash_9e36e3bd3a9dd00d":
        return true;
    }
  }

  if(isDefined(weaponname)) {
    if(trophytarget.weapon_object.underbarrel == weaponname) {
      weaponname = trophytarget.weapon_object.basename;
    }

    if(!utility::function_7f690e0232a045fa(weaponname)) {
      return true;
    }

    if(weapon::function_33e74163843b348e(weaponname)) {
      return true;
    }

    if(weaponname == "sat_la_polis_mp") {
      return true;
    }

    weapon_object = trophytarget.weapon_object;

    if(isDefined(weapon_object) && weapon::iswonderweapon(weapon_object)) {
      return true;
    }

    ignorelist = level.trophy.ignorelist;

    foreach(weaponstruct in ignorelist) {
      if(weaponstruct.var_21ed91b0e05adbf0 == weaponname) {
        return true;
      }
    }
  }

  if(trophytarget vehicle::is_vehicle() && !trophytarget.isprojectilekillstreak) {
    return true;
  }

  return false;
}

function trophy_notifytrophytargetowner(trophytarget, trophyweaponname, trophyowner) {
  if(!isPlayer(trophytarget.owner)) {
    return;
  }

  if(damagefeedback::isusingstackablehitmarker()) {
    trophytarget.owner damagefeedback::updatedamagefeedback("hittrophysystem", undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, 2);
  } else {
    trophytarget.owner damagefeedback::updatedamagefeedback("hittrophysystem");
  }

  if(isDefined(trophytarget.weapon_name)) {
    switch (trophytarget.weapon_name) {
      case #"hash_5b1e7be1304d43db":
      case #"hash_94c7880dca9ccc3f":
      case #"hash_b23a0686850cd666":
        trophytarget.owner notify(#"hash_e48f56f6b662855f", trophyowner, trophyweaponname, trophytarget.weapon_name, trophytarget.origin, trophytarget.angles);
        break;
    }
  }
}

function function_a784f69ae13819e5(position) {
  var_ddcb329ad5d07aec = level.trophy.var_ddcb329ad5d07aec;
  bestdot = undefined;
  bestbarrel = undefined;

  foreach(id, barrel in var_ddcb329ad5d07aec) {
    tag = barrel.tag;

    if(self tagexists(tag)) {
      origin = self gettagorigin(tag);
      angles = self gettagangles(tag);
      forward = anglesToForward(angles);
      dot = vectordot(vectorNormalize(position - origin), forward);

      if(id == 0 || dot > bestdot) {
        bestdot = dot;
        bestbarrel = barrel;
      }

      continue;
    }

    assertmsg("<dev string:x187>" + tag);
  }

  return bestbarrel;
}

function trophy_givepointsfordeath(attacker, weaponobj) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    thread supers_mp::function_579d273895a60bdb(attacker, weaponobj);
  }
}

#using_animtree("scriptables");

function trophy_getdeployanimtime() {
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");
  var_fe130b8ef8213145 = % wm_trophy_system_deploy;

  if(isDefined(bundle.var_50660a2fd279033a)) {
    var_fe130b8ef8213145 = bundle.var_50660a2fd279033a.id;
  }

  return getanimlength(var_fe130b8ef8213145);
}

function trophy_givedamagefeedback(attacker) {
  damagefeedback = "";

  if(self.hasruggedeqp || self.var_736c0b69e68cc5a0) {
    damagefeedback = "hitequip";
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback(damagefeedback);
  }
}

function trophy_addstored(ammo) {
  if(!isDefined(self.trophies)) {
    self.trophies = [];
  }

  if(self.trophies.size < trophy_maxstored()) {
    if(!isDefined(ammo)) {
      bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy");
      ammo = bundle.trophy_max_ammo;
    }

    self.trophies[self.trophies.size] = ammo;
  }
}

function trophy_removestored() {
  if(isDefined(self.trophies) && self.trophies.size > 0) {
    trophy = self.trophies[self.trophies.size - 1];
    self.trophies[self.trophies.size - 1] = undefined;
    return trophy;
  }
}

function trophy_clearstored() {
  self.trophies = undefined;
}

function trophy_populatestored() {
  maxcharges = equipment_mp::getequipmentmaxammo("equip_trophy");

  for(i = 0; i < maxcharges; i++) {
    trophy_addstored();
  }
}

function trophy_maxstored() {
  return equipment_mp::getequipmentmaxammo("equip_trophy");
}

function function_537d82fb30953fb1(sweapon) {
  if(!isDefined(sweapon)) {
    return false;
  }

  if(game_utility::function_ae97372c83da7acc()) {
    switch (sweapon) {
      case #"hash_5e3fa526a48eaaa5":
      case #"hash_6f08e94ea93bfaf9":
      case #"hash_f085b57dce639767":
        return true;
    }
  }

  return false;
}

function trophy_modifieddamage(attacker, victim, damage, damageadd) {
  if(damage == 0) {
    return [damage, damageadd];
  }

  maxhealth = getmatchrulesdata("commonOption", "maxHealth");
  damageclamp = 0.66 * maxhealth;
  modifieddamageadd = damageclamp - damage;
  modifieddamageadd = min(modifieddamageadd, damageadd);
  return [damage, modifieddamageadd];
}

function function_ae2e4e43e22fef2c(bundle, blueprintindex) {
  genericblueprintname = namespace_de7b719e85d98dcc::function_9800c005d17e1d42(bundle, blueprintindex);
  modelname = undefined;

  if(isDefined(genericblueprintname)) {
    modelname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(genericblueprintname, #"xmodel", #"projectilemodel");
  }

  return modelname;
}

function trophy_cleanuponparentdeath(parent, delay) {
  self endon(#"death");
  parent waittill(#"death");
  wait delay;
  self delete();
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function function_2c2206637cf5e977(weaponname) {
  isignored = undefined;

  if(weapon::iskillstreakweapon(weaponname)) {
    isignored = 1;

    switch (weaponname) {
      case #"hash_841e4cad9f0e242e":
      case #"hash_c5c19fe9ae40cd0c":
      case #"hash_f4d2562ef860c1c0":
        isignored = 0;
        break;
    }
  }

  return isignored;
}

function function_3a6fd2a57c26f7d5(oldowner) {
  self setscriptablepartstate(#"hacked", #"active", 0);
  sentientpool = self.sentientpool;
  sentientpoolmanager::unregistersentient(self.sentientpool, self.sentientpoolindex);
  sentientpoolmanager::registersentient(sentientpool, self.owner);
  thread weapons::monitordisownedequipment(self.owner, self);
  thread weapons::outlineequipmentforowner(self);
}

function add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    newbuff = {
      #rangebuff: params.bundle.var_6fc8ba35f66ea05a ?? 500, #var_8e69ad7d717da8df: params.bundle.var_f977d888d1443895 ?? -0.05, #var_244ba9cdacf2ce79: params.combatlink
    };
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = newbuff;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_8b5c7b2d272f8ea8") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_8b5c7b2d272f8ea8", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(!isDefined(self.var_2695e71ddf32816c)) {
        self.var_2695e71ddf32816c = [];
      }

      self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()] = 1;
    }

    if(params.combatlink.owner != self.owner && !self.var_2b2f786d6b12c032) {
      self.owner thread points::doscoreevent(#"hash_5ffd6a7c85f19d10", params.combatlink.weapon_object);
      self.var_2b2f786d6b12c032 = 1;
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      if(isDefined(self.headiconid) && isDefined(self.bundle.buffedheadicon)) {
        setheadiconimage(self.headiconid, self.bundle.buffedheadicon, 1);
      }
    }
  }
}

function remove_buff(params) {
  assert(isDefined(self.var_30656af96b2ac2a4), "<dev string:x1a2>");
  assert(self.var_30656af96b2ac2a4.size >= 1, "<dev string:x1f6>");
  var_45d885c90f4f315 = [];

  foreach(appliedbuff in self.var_30656af96b2ac2a4) {
    if(appliedbuff.var_244ba9cdacf2ce79 == params.combatlink) {
      var_45d885c90f4f315[var_45d885c90f4f315.size] = appliedbuff;
    }
  }

  assert(var_45d885c90f4f315.size <= 1, "<dev string:x248>");
  assert(var_45d885c90f4f315.size >= 1, "<dev string:x27f>");
  self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, var_45d885c90f4f315);

  if(self.var_30656af96b2ac2a4.size <= 0) {
    if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_a43747faa623d1b0)) {
      setheadiconimage(self.headiconid, level.gamemodebundle.var_a43747faa623d1b0, 1);
    }

    self.var_48d6bc4ec1942918 = 1;
  }
}

function function_bb14c165d2c90cab() {
  if(!isDefined(level.projectilekillstreaks)) {
    level.projectilekillstreaks = [];
  }

  if(!isDefined(level.grenades)) {
    level.grenades = [];
  }

  if(!isDefined(level.missiles)) {
    level.missiles = [];
  }

  while(true) {
    level.var_8c22d980c0eeaf05 = undefined;
    waitframe();
  }
}

function function_7f0b1d6a1474fddc() {
  if(level.var_8c22d980c0eeaf05) {
    return;
  }

  function_509d838a6bb92bc();
}

function private function_509d838a6bb92bc() {
  level.var_1a371ac7284992a5 = function_5713d46873b29625(level.var_1a371ac7284992a5);
  entities = function_be0dd53539a68b65(level.grenades, level.missiles, weapon::function_3aafcaf7ff6dea9e(), level.projectilekillstreaks, level.var_1a371ac7284992a5);
  level.var_8c22d980c0eeaf05 = utility::create_partition(entities, 400, 1);
}

function function_71c31dd9b02af046(var_971784b2ca3471f3) {
  if(!isDefined(self.friendlycircle)) {
    self.friendlycircle = {};
  }

  if(!isDefined(self.enemycircle)) {
    self.enemycircle = {};
  }

  if(isDefined(self.circle_radius)) {
    if(self.circle_radius != var_971784b2ca3471f3) {
      function_7390a3d68debbc2f();
      self.circle_radius = var_971784b2ca3471f3;
    } else {
      return;
    }
  } else {
    self.circle_radius = var_971784b2ca3471f3;
  }

  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_trophy") ?? level.equipment.table["equip_trophy"].bundle;
  friendlycircle = bundle.var_d66f469d41606102;
  enemycircle = bundle.var_6b50e84173cf3f7f;
  assert(isDefined(friendlycircle) && isDefined(enemycircle), "<dev string:x2b1>");
  self.friendlycircle game_utility::questcircle_create(friendlycircle, self.origin, var_971784b2ca3471f3);
  self.enemycircle game_utility::questcircle_create(enemycircle, self.origin, var_971784b2ca3471f3);
  var_47d168859f338642 = teams::getteamdata(self.team, "players");

  foreach(player in var_47d168859f338642) {
    self.friendlycircle game_utility::questcircle_showtoplayer(player);
  }

  var_7c0674e159957cbf = teams::getenemyplayers(self.team, 0);

  foreach(player in var_7c0674e159957cbf) {
    self.enemycircle game_utility::questcircle_showtoplayer(player);
  }
}

function function_7390a3d68debbc2f() {
  if(self.friendlycircle) {
    self.friendlycircle game_utility::questcircle_delete();
    self.friendlycircle = undefined;
  }

  if(self.enemycircle) {
    self.enemycircle game_utility::questcircle_delete();
    self.enemycircle = undefined;
  }
}

function function_f453d73a546e6575() {
  thread function_930a202b638f2e65();
  thread function_f802b31ae55e758d();
}

function function_7132775d51cfb5e7() {
  self notify(#"hash_1904dc5d7becad98");
}

function function_930a202b638f2e65() {
  level endon(#"game_end");
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"hash_1904dc5d7becad98");
  baserange = 105625;
  var_b9a7e500b3a86f02 = 126750;
  var_b9a7e400b3a86ccf = 211250;
  baserange = sqrt(baserange);
  var_b9a7e500b3a86f02 = sqrt(var_b9a7e500b3a86f02);
  var_b9a7e400b3a86ccf = sqrt(var_b9a7e400b3a86ccf);
  ranges = [];
  ranges[0] = baserange;
  ranges[1] = var_b9a7e500b3a86f02;
  ranges[2] = var_b9a7e400b3a86ccf;
  spherecolor = (1, 0, 0);

  while(true) {
    foreach(range in ranges) {
      sphere(self.origin, range, spherecolor, 0, 1);
    }

    waitframe();
  }
}

function function_f802b31ae55e758d() {
  level endon(#"game_end");
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"hash_1904dc5d7becad98");
  self.var_20c5ec8e75a719f8 = [];
  spherecolor = (0, 1, 0);

  while(true) {
    foreach(var_1b53f79c2495115d in self.var_20c5ec8e75a719f8) {
      sphere(var_1b53f79c2495115d, 5, spherecolor, 0, 1);
    }

    waitframe();
  }
}

function function_e88a1fe9d0a3d31b(inent) {
  if(isDefined(self.var_20c5ec8e75a719f8)) {
    self.var_20c5ec8e75a719f8[self.var_20c5ec8e75a719f8.size] = inent.origin;
    return;
  }

  self.var_20c5ec8e75a719f8 = [];
  self.var_20c5ec8e75a719f8[self.var_20c5ec8e75a719f8.size] = inent.origin;
}

# /