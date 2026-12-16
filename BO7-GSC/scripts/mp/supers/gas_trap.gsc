/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\gas_trap.gsc
******************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\supers\supers.gsc;
#using script_37a945f9ae16cee7;
#using script_60f3b2e56c70ef11;
#using scripts\mp\killstreaks\white_phosphorus.gsc;
#using scripts\common\callbacks;
#using scripts\common\gasmask;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_mines;
#using scripts\common\weapon;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\hud_message;
#using scripts\mp\movers;
#using scripts\mp\perks\perks;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\spawnlogic;
#using scripts\mp\supers;
#using scripts\mp\telemetry_mp;
#using scripts\mp\utility\damage;
#using scripts\mp\utility\equipment_utility;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\shellshock_utility;
#using scripts\mp\weapons;

#namespace gas_trap;

function gas_trap_init() {
  gasbundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  level.var_546350e543c5146a = spawnStruct();
  level.var_546350e543c5146a.maxtime = 0;
  level.var_546350e543c5146a.dot_damage = 0;
  level.var_546350e543c5146a.dot_interval = 0.1;
  level.var_546350e543c5146a.radar_ping_magnitude = 10;
  level.var_546350e543c5146a.var_8eaac6529c62721a = 6;

  if(isDefined(gasbundle)) {
    level.var_546350e543c5146a.maxtime = gasbundle.gas_hallucination_settings.var_47a7035712dd1d84 ?? 0;
    level.var_546350e543c5146a.dot_damage = gasbundle.var_e4dd9afbf684c9d5 ?? 0;
    level.var_546350e543c5146a.dot_interval = gasbundle.var_fd291012a709f385 ?? 0.1;
    level.var_546350e543c5146a.radar_ping_magnitude = gasbundle.var_1f38a26383adfdec ?? 10;
    level.var_546350e543c5146a.var_b375458270da1d01 = gasbundle.var_64981bd453ce6333 ?? 5;
    level.var_546350e543c5146a.var_b3983782710045ef = gasbundle.var_64bc31d453f70e4d ?? 10;
    level.var_546350e543c5146a.var_9811c005edc23ca4 = gasbundle.var_456ad0873038eb73 ?? 500;
    level.var_546350e543c5146a.var_60977393994277e3 = gasbundle.var_594c3807dc7ffc3a ?? 3000;
    level.var_546350e543c5146a.var_60bb6993996adc9d = gasbundle.var_cef65a7b7db38e54 ?? 4500;

    if(isDefined(gasbundle.gameplaysfx)) {
      var_a433ce9e2a4a09b9 = getscriptbundle(gasbundle.gameplaysfx);

      if(isDefined(var_a433ce9e2a4a09b9)) {
        callback::add(#"hash_2c6900b738081103", &function_92be34d63a10a98b);
      }
    }

    level.var_12f7a3af94c52457 = gasbundle.offhandweapon ?? % "t10_gas_trap_plantable_mp";

    if(!isDefined(level.var_35e19e0af705d62e)) {
      level.var_35e19e0af705d62e = [];
    }

    level.var_35e19e0af705d62e[level.var_35e19e0af705d62e.size] = level.var_12f7a3af94c52457;
  }

  callback::add(#"player_laststand", &onplayerlaststand);
  callback::add(#"player_death", &onplayerdeath);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  utility::registersharedfunc(#"gas_trap", #"hack", &hack);
  weapons::registerusedcallback("equip_gas_trap_plantable", &gas_trap_used);
  weapons::function_2cd25260a11d5e40(#"equip_gas_trap_plantable", &onpullback);
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  self setscriptablepartstate(#"hacked", #"active", 0);
  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
}

function private function_92be34d63a10a98b(params) {
  gasbundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  var_a433ce9e2a4a09b9 = getscriptbundle(gasbundle.gameplaysfx);
  assert(var_a433ce9e2a4a09b9, "<dev string:x24>");
  namespace_26d230c726563961::setgameplaysfx(var_a433ce9e2a4a09b9, 1);
  callback::remove(#"hash_2c6900b738081103", &function_92be34d63a10a98b);
}

function gas_trap_used(grenade) {
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade.var_30656af96b2ac2a4 = [];
  grenade.add_buff = &add_buff;
  grenade.remove_buff = &remove_buff;
  issuper = 1;

  if(utility::issharedfuncdefined(#"equipment", #"getequipmentbundlefromweaponname")) {
    equipmentbundle = [[utility::getsharedfunc(#"equipment", #"getequipmentbundlefromweaponname")]](grenade.weapon_name);
    issuper = !isDefined(equipmentbundle) || equipmentbundle.equipmenttype == "super";
  }

  grenade.bundle = supers_mp::getsuperbundlefromoffhandweaponname(grenade.weapon_name);

  if(issuper) {
    grenade.superref = "super_gas_trap";
    grenade.issuper = 1;
  }

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_ca0042e3cac99672")) {
    grenade[[utility::getsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672")]](grenade);
  }

  grenade.var_736c0b69e68cc5a0 = isDefined(self.perks["specialty_rugged_equipment"]);

  if(isDefined(self.perks["specialty_rugged_eqp"])) {
    grenade.hasruggedeqp = 1;
  }

  grenade ent_manager::registerspawn(2, &function_cf9f8bce8165ccd5);
  thread weapons::monitordisownedgrenade(self, grenade);
  grenade thread function_b3ffed00a92eb5f4();
  data = spawnStruct();
  data.endonstring = "mine_destroyed";
  data.skipdeath = 1;
  grenade thread movers::handle_moving_platform_touch(data);
  results = grenade utility::waittill_any_return_params("missile_stuck", "missile_water_impact");
  message = results["message"];
  stuckto = results["0"];

  if(message == "missile_stuck" && stuckto) {
    if(isent(stuckto) && utility::function_c88d082fda96f51b(stuckto)) {
      grenade.origin += (0, 0, 1.6);
    }

    grenade linkTo(stuckto);
  } else if(message == "missile_water_impact") {
    grenade gas_trap_destroy();
    return;
  } else if(isDefined(results[0])) {
    if(results[0] vehicle::is_vehicle()) {
      hud_message::showerrormessage(%"hash_5de1bfe80c030ae1");
      thread function_c2bd9a81d625a206();
      grenade gas_trap_destroy();
      return 0;
    }
  }

  utility::function_969f9f5596dba07a(grenade, &gas_trap_destroy);
  thread gas_trap_plant(grenade);
}

function gas_trap_plant(grenade) {
  grenade endon(#"mine_destroyed");
  grenade endon(#"death");
  grenade setotherent(self);
  grenade setentityowner(self);
  grenade missilethermal();
  grenade missileoutline();
  grenade setnodeploy(1);
  grenade setscriptablepartstate("plant", "active", 0);
  weapons::onequipmentplanted(grenade, "equip_gas_trap_plantable", &gas_trap_destroy);
  thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Lethal_Static", grenade.owner, 1);
  maxhits = grenade.bundle.var_48444c8dc09b12ba ?? 1;
  grenade thread weapons::minedamagemonitor(maxhits);
  grenade thread function_556b0144d4037a48();
  grenade function_d121d395c8e80c4c();
  grenade thread equipment_interact::remoteinteractsetup(&gas_trap_destroy, 0, 1);
  grenade thread function_62ce723a75ff4579();
  wait 0.75;

  if(grenade.touchedmovingplatform) {
    grenade thread function_eb188e3bb8deb243();
  }

  wait 0.75;
  grenade.allowhack = 1;
  grenade thread function_ab2181506b6acfbc();

  if(getdvarint(@ "hash_656462250876637a", 0)) {
    grenade thread function_3bb5690ea032d794();
  }

  thread weapons::outlineequipmentforowner(grenade);
  imageoverride = grenade.var_30656af96b2ac2a4.size > 0 ? grenade.bundle.buffedheadicon : undefined;
  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade, imageoverride);
}

function private function_d121d395c8e80c4c() {
  emp_debuff::set_start_emp_callback(&empstarted);
  emp_debuff::set_apply_emp_callback(&empapplied);
  emp_debuff::set_clear_emp_callback(&empcleared);
}

function function_c2bd9a81d625a206() {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(self.super.staticdata.ref == "super_gas_trap") {
    thread supers_mp::refundsuper();
    return;
  }

  equipment_mp::incrementequipmentslotammo("secondary");
}

function function_62ce723a75ff4579() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"mine_destroyed");

  while(true) {
    self waittill(#"hash_138b53b405e8ab", hacker);
    thread weapons::monitordisownedequipment(hacker, self);
  }
}

function function_d8a3181bcb41ce5a(vehicle) {
  gas_trap_name = supers_mp::getsuperweapon("super_gas_trap");
  gas_trap_weapon = makeweapon(gas_trap_name);
  vehicle dodamage(25, self.origin, self.owner, self, "MOD_EXPLOSIVE", gas_trap_weapon);
  ignoredamageid = vehicle damage::non_player_add_ignore_damage_signature(self.owner, gas_trap_weapon, self, "MOD_EXPLOSIVE");
  thread function_3650076ac9295256();
  waitframe();

  if(isDefined(vehicle)) {
    vehicle damage::non_player_remove_ignore_damage_signature(ignoredamageid);
  }
}

function function_3650076ac9295256() {
  thread gas_trap_delete(0.2);
  self setentityowner(self.owner);
  self clearscriptabledamageowner();
}

function function_42c82d3896bbc5ae(attacker, objweapon) {
  if(attacker != self.owner) {
    self.owner thread equipment_utility::function_72a91d0610eb601c(self.superref, #"destroyed", #"destroyed_multiple");
  }

  utility::callsharedfunc(#"supers", #"hash_28aeb93023a8a138", attacker, objweapon);
  thread gas_trap_delete(0.2);
  self setentityowner(attacker);
  self clearscriptabledamageowner();
}

function gas_trap_destroy(attacker) {
  thread gas_trap_delete(0.2);
}

function private disable() {
  if(!isDefined(self)) {
    return;
  }

  self.isdisabled = 1;
  self.var_46c8e804135d46af = 0;
  self.gascoughinprogress = 0;
  self setscriptablepartstate("effects", "neutral", 0);
  self setscriptablepartstate("danger-icon", "off", 0);

  if(isDefined(self.trigger)) {
    self.trigger thread function_6e8382ec77924917();
  }
}

function gas_trap_delete(deletiondelay) {
  if(!isDefined(self)) {
    return;
  }

  self notify(#"death");

  if(self.mineid) {
    weapon::deregistermine();
  }

  equipment_interact::function_d5794740325fbfd4();
  disable();
  self setscriptablepartstate("destroy", "active", 0);
  weapons::makeexplosiveunusuabletag();
  entityheadicons::setheadicon_deleteicon(self.headiconid);
  self.headiconid = undefined;
  self.exploding = 1;

  if(isDefined(self.dangerzone)) {
    spawnlogic::removespawninfluencer(self.dangerzone);
    self.dangerzone = undefined;
  }

  if(isDefined(self.owner)) {
    self.owner weapons::removeequip(self);
  }

  if(isDefined(self.launchedmine)) {
    self.launchedmine delete();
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
}

function function_eb188e3bb8deb243() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  self.attachedvelocity = (0, 0, 0);
  update_interval = 0.2;

  while(true) {
    old_origin = self.origin;
    wait update_interval;
    self.attachedvelocity = 1 / update_interval * (self.origin - old_origin);
  }
}

function function_c6543e8a205a32bd(mine) {
  return isDefined(mine) && isDefined(mine.attachedvelocity) && length2dsquared(mine.attachedvelocity) > 0.01;
}

function function_ab2181506b6acfbc() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");
  var_23a82edf24269a34 = isDefined(level.gametypebundle) && level.gametypebundle.var_23a82edf24269a34;

  while(true) {
    self waittill(#"trigger_grenade", entarr);
    assert(isDefined(entarr));

    if(self.isdisabled || self.isjammed) {
      continue;
    }

    foreach(ent in entarr) {
      if(ent.classname == "script_vehicle") {
        if(ent vehicle_mines::function_56d954c642e8acea(self)) {
          continue;
        }

        if(!vehicle_mines::function_60d53a1a3bd504cd(ent, self)) {
          continue;
        }

        self setscriptablepartstate("trigger", "active", 0);
        self.istriggered = 1;
        function_b0e2b4eac81608d3();
        vehicle_mines::trigger_mine(ent, self);
        break;
      }

      if(isagent(ent) || isPlayer(ent)) {
        if(isDefined(ent.vehicle)) {
          continue;
        }

        if(!player::isreallyalive(ent)) {
          continue;
        }

        if(isDefined(ent.perks["specialty_lightfoot"])) {
          continue;
        }

        if(ent.var_ff102e941e8065c) {
          bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
          var_6814ea48363b4e56 = equipment_mp::function_84f2f5566ba29655(ent, ent.var_ff102e941e8065c, bundle.gas_trap_trigger_radius);

          if(var_6814ea48363b4e56) {
            continue;
          }
        }

        if(var_23a82edf24269a34 && ent.spawnprotection) {
          continue;
        }

        headpos = ent utility::function_f02ebab438642e16();

        if(self.origin[2] > headpos[2]) {
          continue;
        }

        self setscriptablepartstate("trigger", "active", 0);
        self.istriggered = 1;
        function_b0e2b4eac81608d3();
        thread function_d51b67da45e7681a(ent);
        break;
      }
    }
  }
}

function function_b0e2b4eac81608d3() {
  if(self.allowhack) {
    self.allowhack = 0;
    self setscriptablepartstate("hack_usable", "off");
  }
}

function function_3bb5690ea032d794() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");

  if(isDefined(self.debug_trig)) {
    self.debug_trig delete();
  }

  self.debug_trig = spawn("<dev string:x91>", self.origin, 0, 48, 48);
  self.debug_trig enablelinkTo();
  self.debug_trig linkTo(self);
  cylinder(self.origin, self.origin + (0, 0, 48), 48, (1, 1, 0), 0, 100);

  while(true) {
    self.debug_trig waittill(#"trigger", ent);
    assert(isDefined(ent));
    self notify(#"trigger_grenade", [ent]);
    print3d(self.origin, "<dev string:xa0>", (1, 1, 0), 1, 0.5, 100, 1);
  }
}

function function_d51b67da45e7681a(ent) {
  self endon(#"mine_destroyed");
  self endon(#"death");
  self notify(#"hash_a849f29c25ca6c9c");
  self.triggeredbyplayer = 1;
  self.var_c3c4d711e69d5ab9 = 1;
  weapons::makeexplosiveunusuabletag();
  bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");

  if(bundle.var_c7709714d768097c && self.owner supers_mp::function_d45945781d29204a("super_gas_trap", bundle.var_c7709714d768097c)) {
    self setscriptablepartstate("effects", "active_prostats", 0);
  } else {
    self setscriptablepartstate("effects", "active", 0);
  }

  self setscriptablepartstate("danger-icon", "on", 0);
  position = self.origin + (0, 0, 10);
  thread function_4be67b47a83bb68f(position, self.owner, self.team);
}

function function_8a896fb8dc0ce277(vehicle, mine) {
  mine endon(#"mine_destroyed");
  mine endon(#"death");
  mine.owner endon(#"disconnect");
  mine notify(#"hash_a849f29c25ca6c9c");
  mine weapons::makeexplosiveunusuabletag();
  wait 0.2;
  mine thread function_d8a3181bcb41ce5a(vehicle);
}

function private empstarted(data) {
  gasbundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");

  if(!isDefined(gasbundle)) {
    return;
  }

  if(!gasbundle.var_8c54bf22c6559274 && self.istriggered) {
    return;
  }

  if(gasbundle.var_2dbcedb5fcf7ebab) {
    return;
  }

  if(isDefined(gasbundle.var_40a67cf36089d4) && isDefined(gasbundle.var_f877600392019faf)) {
    self setscriptablepartstate(gasbundle.var_40a67cf36089d4, gasbundle.var_f877600392019faf, 0);
  }

  disable();
}

function private empapplied(data) {
  gasbundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");

  if(!isDefined(gasbundle)) {
    return;
  }

  if(!gasbundle.var_8c54bf22c6559274 && self.istriggered) {
    return;
  }

  attacker = data.attacker;

  if(gasbundle.var_2dbcedb5fcf7ebab) {
    self notify(#"hash_59d20f63d8740ef8", attacker);

    if(player_utility::playersareenemies(self.owner, attacker)) {
      attacker equipment_mp::function_ada7da3083a6c593(self);
    }

    if(isPlayer(attacker)) {
      attacker damagefeedback::updatedamagefeedback("");
    }

    thread gas_trap_destroy(attacker);
    return;
  }

  attacker thread points::doscoreevent(#"disabled_gas_trap");
}

function private empcleared(isdeath) {
  if(!self.isdisabled) {
    return;
  }

  self.isdisabled = undefined;
  gasbundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");

  if(isDefined(gasbundle.var_40a67cf36089d4) && isDefined(gasbundle.var_e5845dd3e5ade858)) {
    self setscriptablepartstate(gasbundle.var_40a67cf36089d4, gasbundle.var_e5845dd3e5ade858, 0);
  }

  if(!isdeath) {
    function_ab2181506b6acfbc();
  }
}

function function_556b0144d4037a48() {
  self endon(#"death");
  self waittill(#"hash_e3701ace4b44fe80", attacker, objweapon);

  if(isDefined(attacker)) {
    thread function_42c82d3896bbc5ae(attacker, objweapon);
    return;
  }

  if(isDefined(self.owner)) {
    thread function_42c82d3896bbc5ae(self.owner, objweapon);
    return;
  }

  thread gas_trap_destroy();
}

function function_b3ffed00a92eb5f4() {
  self endon(#"mine_destroyed");
  self endon(#"death");
  level utility::waittill_any("game_ended", "bro_shot_start");
  thread gas_trap_destroy();
}

function function_b04fca5901f8ae1b(launchedmine) {
  launchedmine endon(#"death");
  self waittill(#"death");
  launchedmine delete();
}

function function_4be67b47a83bb68f(position, owner, team, duration, scale) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");

  if(!isDefined(duration)) {
    duration = bundle.var_82362e6213448bae ?? 2;
  }

  duration = self.var_48d6bc4ec1942918 ? duration * self.var_48d6bc4ec1942918 : duration;

  if(bundle.var_c7709714d768097c && self.owner supers_mp::function_d45945781d29204a("super_gas_trap", bundle.var_c7709714d768097c)) {
    duration *= bundle.var_fe31fa40e9e0ea4e ?? 1.1;
  }

  if(!isDefined(scale)) {
    scale = 1;
  }

  triggermaxsize = isDefined(bundle.var_8a6a2ae9a67a2620) ? int(bundle.var_8a6a2ae9a67a2620) : int(256 * scale);
  trigger = spawn("trigger_radius", position + (0, 0, int(-57.75 * scale)), 0, triggermaxsize, int(175 * scale));
  trigger ent_manager::registerspawn(1, &sweepgas);
  trigger.navobstacleid = createnavbadplacebyent(trigger);
  trigger.owner = owner;
  trigger.team = team;
  trigger.trap = self;
  trigger.playersintrigger = [];
  trigger thread function_d69b4b781298297e(self);
  trigger thread function_53be03d7472c0ea8(self);

  if(bundle.var_e36b84555e7df1d3 && self.owner supers_mp::function_d45945781d29204a("super_gas_trap", bundle.var_e36b84555e7df1d3)) {
    trigger thread function_ea70b4c7b9e8a9ec(self);
  }

  self.trigger = trigger;
  wait duration;
  thread gas_trap_destroy();

  if(isDefined(self.trigger)) {
    self.trigger thread function_6e8382ec77924917();
  }
}

function sweepgas() {
  thread function_6e8382ec77924917();
}

function function_6e8382ec77924917() {
  foreach(player in self.playersintrigger) {
    if(!isDefined(player)) {
      continue;
    }

    player thread function_94ee670a4bf8b6f8(self getentitynumber());
  }

  if(isDefined(self.navobstacleid)) {
    destroynavobstacle(self.navobstacleid);
    self.navobstacleid = undefined;
  }

  ent_manager::deregisterspawn();
  self delete();
}

function function_714856f0ed636182(trigger, mine) {
  self notify(#"hash_f2d7b5607d4b2bbf");

  if(!isDefined(self.gastriggerstouching)) {
    self.gastriggerstouching = [];
  }

  entnum = trigger getentitynumber();
  self.gastriggerstouching[entnum] = trigger;
  self.lastgastouchtime = gettime();

  if(!isDefined(self.var_3cf892ce051156a4)) {
    thread function_904e879c497ef8ed(trigger, mine);
  } else {
    self.var_3cf892ce051156a4 = level.var_546350e543c5146a.maxtime;
  }

  return entnum;
}

function function_94ee670a4bf8b6f8(triggerid) {
  assert(isDefined(triggerid), "<dev string:xab>");
  self.gastriggerstouching[triggerid] = undefined;
  self.lastgastouchtime = gettime();

  if(isDefined(self) && self function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
    self setclientomnvar("ui_br_player_is_in_gas_from_grenade", 0);
  }
}

function function_d69b4b781298297e(mine) {
  self endon(#"death");
  mine endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(!isPlayer(player)) {
      continue;
    }

    if(player.var_193dad851d6389a4) {
      continue;
    }

    if(player killstreak::isjuggernaut()) {
      continue;
    }

    if(function_8de1f4bd0dc11222(player)) {
      continue;
    }

    if(!player player::isreallyalive()) {
      continue;
    }

    if(isDefined(self.playersintrigger[player getentitynumber()])) {
      continue;
    }

    if(level.teambased) {
      if(isalive(self.owner)) {
        if(player != self.owner && !player_utility::playersareenemies(player, self.owner)) {
          continue;
        }
      } else if(player_utility::isfriendly(self.team, player)) {
        continue;
      }
    }

    headpos = player utility::function_f02ebab438642e16();

    if(mine.origin[2] > headpos[2]) {
      continue;
    }

    self.playersintrigger[player getentitynumber()] = player;
    player thread function_714856f0ed636182(self, mine);
  }
}

function function_ea70b4c7b9e8a9ec(mine) {
  self notify("723ff27bd485b510");
  self endon("723ff27bd485b510");
  level endon(#"game_ended");
  self endon(#"death");
  bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  gasdamage = bundle.var_57267f36d49c55e7 ?? 20;
  var_8330395bbba18546 = bundle.var_eb9ed468bf3d7c1d ?? 5;
  var_c0db39d69d09fc9f = bundle.var_c7f05bd39955a196 ?? 1;
  var_c57316ce07ad6a5e = (bundle.var_9edc50f41fdecf5f ?? 5) * 1000;
  var_5eee3cb7a4f452a4 = mine.weapon_object;

  while(true) {
    currenttime = gettime();

    foreach(player in self.playersintrigger) {
      if(!(isDefined(player) && isDefined(player.origin))) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      if(currenttime - player.lastspawntime < var_c57316ce07ad6a5e) {
        continue;
      }

      if(!isDefined(player.perks["specialty_gas_immunity"])) {
        if(isDefined(player.perks["specialty_gas_grenade_resist"])) {
          player dodamage(var_8330395bbba18546, player.origin, self.owner, mine, "MOD_TRIGGER_HURT", var_5eee3cb7a4f452a4);
          continue;
        }

        player dodamage(gasdamage, player.origin, self.owner, mine, "MOD_TRIGGER_HURT", var_5eee3cb7a4f452a4);
      }
    }

    wait var_c0db39d69d09fc9f;
  }
}

function function_53be03d7472c0ea8(mine) {
  self endon(#"death");

  while(true) {
    foreach(id, player in self.playersintrigger) {
      if(!isDefined(player)) {
        self.playersintrigger[id] = undefined;
        continue;
      }

      if(!player player::isreallyalive()) {
        continue;
      }

      headpos = player utility::function_f02ebab438642e16();
      var_9db3dfae950094 = mine.origin[2] < headpos[2];

      if(player istouching(self) && !function_8de1f4bd0dc11222(player) && var_9db3dfae950094) {
        continue;
      }

      self.playersintrigger[player getentitynumber()] = undefined;
      player thread function_94ee670a4bf8b6f8(self getentitynumber());
    }

    waitframe();
  }
}

function onplayerlaststand(data) {
  attacker = data.attacker;
  victim = data.victim;

  if(!function_a9b941cb90e611a8(victim)) {
    return;
  }

  attackerentnum = attacker getentitynumber();

  if(!isDefined(victim.var_dc025d4b9929cb1f.attackers[attackerentnum])) {
    return;
  }

  if(!isDefined(attacker.var_5d7ed9f2a7fdd8cb)) {
    attacker.var_5d7ed9f2a7fdd8cb = victim;
  }

  var_fe4c2aa5d9ce8829 = {};

  if(!isDefined(data.callbackeventdata)) {
    data.callbackeventdata = [];
  }

  data.callbackeventdata["equip_gas_trap_plantable"] = var_fe4c2aa5d9ce8829;

  if(attacker.var_5d7ed9f2a7fdd8cb != victim) {
    var_fe4c2aa5d9ce8829.var_53dc082f326bc47 = 1;
    attacker.var_5d7ed9f2a7fdd8cb = undefined;
    return;
  }

  attacker thread function_7aa3d6f6363fcdf7();
}

function onplayerdeath(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;

  if(victim.inlaststand) {
    laststanddowneddata = victim.laststanddowneddata;
    var_fe4c2aa5d9ce8829 = laststanddowneddata.callbackeventdata["equip_gas_trap_plantable"];

    if(!isDefined(var_fe4c2aa5d9ce8829)) {
      return;
    }

    if(var_fe4c2aa5d9ce8829.var_53dc082f326bc47) {
      laststanddowneddata.attacker thread points::doscoreevent(#"gas_trap_double");
    }
  } else {
    if(!function_a9b941cb90e611a8(victim)) {
      return;
    }

    attackerentnum = attacker getentitynumber();

    if(!isDefined(victim.var_dc025d4b9929cb1f.attackers[attackerentnum])) {
      return;
    }

    if(!isDefined(attacker.var_5d7ed9f2a7fdd8cb)) {
      attacker.var_5d7ed9f2a7fdd8cb = victim;
    }

    if(attacker.var_5d7ed9f2a7fdd8cb != victim) {
      attacker thread points::doscoreevent(#"gas_trap_double");
      attacker.var_5d7ed9f2a7fdd8cb = undefined;
    } else {
      attacker thread function_7aa3d6f6363fcdf7();
    }
  }

  victim challenges::function_ead174660f144273(attacker, "super_gas_trap");
}

function onplayerdisconnect(data) {
  foreach(player in level.players) {
    player challenges::function_ead174660f144273(self, "super_gas_trap");
  }
}

function private function_a9b941cb90e611a8(victim) {
  return victim.var_dc025d4b9929cb1f.attackers.size > 0;
}

function private function_7aa3d6f6363fcdf7() {
  self notify("e6a923d1aea40cf6");
  self endon("e6a923d1aea40cf6");
  self endon(#"death_or_disconnect");
  wait 2;
  self.var_5d7ed9f2a7fdd8cb = undefined;
}

function function_4cf942381e504df5(owner, mine, shock, attacker, gasbundle, attackerentnum) {
  msg = utility::waittill_any_return("death", "disconnect", "last_stand_enter", "start_hallucination_immunity");
  fromdeath = 1;

  if(msg == "start_hallucination_immunity") {
    shock = undefined;
    fromdeath = 0;
  }

  if(fromdeath) {
    function_4aaca40714e367aa(owner, mine);
  }

  function_1e8c2b46ef66684e(mine, fromdeath, shock, attacker, gasbundle, attackerentnum);
}

function function_4aaca40714e367aa(owner, mine) {
  fromdeath = !player::isreallyalive(self);
  var_ee539a28857f82e = player::isinlaststand(self);

  if(fromdeath) {
    waitframe();
    var_5eee3cb7a4f452a4 = mine.weapon_object;

    if(!(isDefined(self) && isDefined(self.gastriggerstouching) && isDefined(self.gastriggerstouching)) || self.gastriggerstouching.size < 1) {
      return;
    } else if(isDefined(self.attackers)) {
      var_8f12d39b82e09e5d = self.attackers;

      if(var_8f12d39b82e09e5d.size > 1) {
        var_8f12d39b82e09e5d = arrayremove(var_8f12d39b82e09e5d, owner);
      }

      foreach(attacker in var_8f12d39b82e09e5d) {
        if(isDefined(attacker)) {
          function_a54fa5aa35be8bd8(attacker, owner, var_5eee3cb7a4f452a4);
        }
      }
    }

    return;
  }

  if(var_ee539a28857f82e) {
    if(!(isDefined(self) && isDefined(self.gastriggerstouching) && isDefined(self.gastriggerstouching)) || self.gastriggerstouching.size < 1) {
      return;
    }

    thread function_158f8c3c4fd58761(owner, mine);
  }
}

function function_158f8c3c4fd58761(owner, mine) {
  self endon(#"disconnect");
  self endon(#"laststand_revived");
  var_5eee3cb7a4f452a4 = mine.weapon_object;
  self waittill(#"death");
  waitframe();

  if(isDefined(self.attackers)) {
    foreach(attacker in self.attackers) {
      function_a54fa5aa35be8bd8(attacker, owner, var_5eee3cb7a4f452a4);
    }
  }
}

function function_a54fa5aa35be8bd8(attacker, owner, var_5eee3cb7a4f452a4) {
  victim = self;

  if(!isDefined(owner)) {
    return;
  }

  if(!isDefined(damage::_validateattacker(attacker))) {
    return;
  }

  if(!player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(attacker == owner) {
    owner thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"gas_finished", var_5eee3cb7a4f452a4);
    return;
  }

  owner thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_867f6f6254ec9309", var_5eee3cb7a4f452a4);
}

function function_904e879c497ef8ed(trigger, mine) {
  attacker = trigger.owner;

  if(!(isDefined(attacker) && isDefined(mine))) {
    return;
  }

  telemetry_mp::function_594cbdc6a4d8098a(self, attacker, mine.weapon_object, mine getentitynumber());
  attackerentnum = attacker getentitynumber();
  gasbundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  shock = function_e19ac660c03ad8ed();
  thread function_4cf942381e504df5(attacker, mine, shock, attacker, gasbundle, attackerentnum);
  self endon(#"death_or_disconnect");

  if(isDefined(self.perks["specialty_tac_mask"]) && isDefined(self.perks["specialty_gas_immunity"])) {
    if(level.gamemodebundle.var_7aa3d55e72a5c0d1 == #"right") {
      perks::function_142df1226093bce0("specialty_tac_mask");
      return;
    }

    perks::activateperk("specialty_tac_mask");
    return;
  }

  if(isDefined(self.perks["specialty_hallucination_immunity"]) || isDefined(self.perks["specialty_gas_immunity"])) {
    return;
  }

  if(isDefined(self.gasmaskhealth)) {
    if(self.gasmaskhealth > 0) {
      gasmask::processdamage(10);

      if(self function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
        self setclientomnvar("ui_br_player_is_in_gas_from_grenade", 1);
      }

      return;
    }
  }

  self.var_3cf892ce051156a4 = level.var_546350e543c5146a.maxtime;

  if(!isDefined(self.var_dc025d4b9929cb1f)) {
    self.var_dc025d4b9929cb1f = {};
  }

  self.var_dc025d4b9929cb1f.weapon = mine.weapon_object;
  self.var_dc025d4b9929cb1f.attackers[attackerentnum] = attacker;
  challenges::tracksuper(attacker, "super_gas_trap");

  if(!isDefined(gasbundle)) {
    return;
  }

  if(isDefined(gasbundle.var_46d73d13fa470612)) {
    wait gasbundle.var_46d73d13fa470612;
  }

  if(isDefined(mine)) {
    var_e5e3812591216de2 = getdvarint(@ "hash_65b2a1e4bfb18c81", 0) == 0;
    function_dc0f6e5f65b7c0c(shock);

    if(var_e5e3812591216de2) {
      function_d76996499c11948a(shock);
    }
  }

  self.var_955518e3fd692fbd = 1;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_7b49a1b0fa12428c"][#"hash_fafb93cf2eff0b4b"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](gasbundle);
  }

  if(self getscriptablehaspart(#"cradle_gas") && self getscriptablepartstate(#"cradle_gas", 1, 1) != #"hash_66a7c138a22878ef") {
    self setscriptablepartstate(#"cradle_gas", #"hash_66a7c138a22878ef");
  }

  while(self.var_3cf892ce051156a4 > 0 && isDefined(attacker) && !self.var_193dad851d6389a4) {
    if(isDefined(trigger) && isDefined(trigger.playersintrigger[self getentitynumber()])) {
      damage = level.var_546350e543c5146a.dot_damage ?? 0;

      if(isDefined(self.var_9a1a934ae5b99d2)) {
        damage *= self.var_9a1a934ae5b99d2;
        utility::callsharedfunc(#"specialty_gas_trap_resist", #"activate");
      }

      if(damage > 0) {
        self dodamage(damage, trigger.origin, attacker, trigger.trap, "MOD_GRENADE");
      }
    }

    if(!self.var_46c8e804135d46af) {
      function_2eb097e011333750(0);
      childthread function_ecdaac79558cbea0(attacker);
    }

    if(!self.gascoughinprogress) {
      function_b40b196978589f78(0);

      if(gasbundle.gas_trap_cough) {
        childthread function_cb34c58ba3ad40fb(attacker, 0);
        white_phosphorus::enableloopingcoughaudio();
      }
    }

    self.var_3cf892ce051156a4 -= level.var_546350e543c5146a.dot_interval;

    if(self.gastriggerstouching.size >= 1) {
      self.var_3cf892ce051156a4 = max(level.var_546350e543c5146a.maxtime, self.var_3cf892ce051156a4 ?? 0);
      self function_801f1f2c5f789ae1(shock, level.var_546350e543c5146a.dot_interval);
    }

    wait level.var_546350e543c5146a.dot_interval;
  }

  function_1e8c2b46ef66684e(mine, 0, shock, attacker, gasbundle, attackerentnum);
}

function add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_ea84408cd4306f2") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_ea84408cd4306f2", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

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

      self.var_48d6bc4ec1942918 = params.bundle.var_66f14d94900daba3 ?? 2;
    }
  }
}

function remove_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_a43747faa623d1b0)) {
          setheadiconimage(self.headiconid, level.gamemodebundle.var_a43747faa623d1b0, 1);
        }

        self.var_48d6bc4ec1942918 = 1;
      }
    }
  }
}

function function_2eb097e011333750(fromdeath) {
  self notify(#"hash_920b86840a2aae7a");
  self.var_46c8e804135d46af = undefined;
}

function function_e19ac660c03ad8ed() {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  shock = bundle.var_9e8bf7e91341019e ?? % "cer_gas_trap_heavy_mp";

  if(isDefined(self.perks["specialty_gas_trap_resist"])) {
    shock = bundle.gas_trap_light_shock ?? % "cer_gas_trap_light_mp";
  } else if(isDefined(self.gastriggerstouching)) {
    foreach(trigger in self.gastriggerstouching) {
      if(isDefined(trigger) && trigger.owner == self) {
        if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
          break;
        }

        shock = bundle.gas_trap_light_shock ?? % "cer_gas_trap_light_mp";
      }
    }
  }

  return shock;
}

function function_ecdaac79558cbea0(attacker) {
  self notify(#"hash_920b86840a2aae7a");
  self endon(#"hash_920b86840a2aae7a");
  self.var_46c8e804135d46af = 1;
  numberping = randomintrange(level.var_546350e543c5146a.var_b375458270da1d01 ?? 5, level.var_546350e543c5146a.var_b3983782710045ef ?? 10);

  if(isDefined(attacker)) {
    pinglocationenemyteams(self.origin, attacker.team, self, numberping, level.var_546350e543c5146a.radar_ping_magnitude ?? 10, self, level.var_546350e543c5146a.var_9811c005edc23ca4 ?? 500, level.var_546350e543c5146a.var_60977393994277e3 ?? 3000, level.var_546350e543c5146a.var_60bb6993996adc9d ?? 4500);
  }

  gunfirex = randomfloatrange(-1000, 1000);
  gunfirey = randomfloatrange(-1000, 1000);
  var_7c170ceae0649b57 = [#"teamselect", self getentitynumber()];
  var_8dcab3eae564b4bb = spawnscriptable("equip_gas_hallucination_gunfire_sat_mp_noentity", self.origin + (gunfirex, gunfirey, 0), undefined, undefined, var_7c170ceae0649b57);
  var_8dcab3eae564b4bb thread function_f9e50e2e1cd43f9f();
  wait randomfloatrange(0.7, 2.2);
  self.var_46c8e804135d46af = 0;
}

function private function_f9e50e2e1cd43f9f() {
  self endon(#"death");
  wait 2;

  if(self) {
    self freescriptable();
  }
}

function function_dc0f6e5f65b7c0c(shock) {
  shellshock_utility_cpmp::_shellshock(shock, #"stun", 0.75, 0, 100);
}

function function_d76996499c11948a(shock) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
    #postfxbundlename: bundle.gastrappbgpostfxbundle ?? % "cer_hallucination_gas"}, 1, 1);
  shellshock_utility_cpmp::_shellshock(shock, #"gas", level.var_546350e543c5146a.maxtime, 0);
}

function function_27f4d92797d1ac9f(fromdeath) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_gas_trap");
  self notify(#"hash_ef682c53bb35ccd5");
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
    #postfxbundlename: bundle.gastrappbgpostfxbundle ?? % "cer_hallucination_gas"});
}

function function_cb34c58ba3ad40fb(attacker, fromimpact) {
  var_f51647acde95eb6d = isDefined(self.perks["specialty_gas_grenade_resist"]);
  var_b660048a0793257a = self == attacker;

  if(!var_b660048a0793257a && var_f51647acde95eb6d) {
    return;
  }

  isheavy = 0;

  if(fromimpact) {
    isheavy = 1;

    if(var_b660048a0793257a) {
      isheavy = 0;

      if(getdvarint(@ "hash_6c7fd12a611ca1e8", 0) == 1) {
        isheavy = 1;
      }
    }
  }

  if(!self.gascoughinprogress || fromimpact) {
    thread function_1f9161c782c106ce(isheavy);
  }
}

function function_1f9161c782c106ce(isheavy) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_9edb6e07af04c44b");
  self endon(#"hash_d5f0009734c47c84");
  self notify(#"hash_136c1b3942561ec9");
  self endon(#"hash_136c1b3942561ec9");
  var_458c575e2b8c77cf = gettime() + 1000;

  while(function_ebd50160a5376423()) {
    waitframe();
  }

  if(isheavy && gettime() > var_458c575e2b8c77cf) {
    isheavy = 0;
  }

  var_6b728440205d689a = getdvarint(@ "hash_827901421ad0679", 1) == 1;

  if(var_6b728440205d689a) {
    thread function_ef4199d42d78d42c(isheavy);
    return;
  }

  self endon(#"hash_8e6f2c6e87a0f551");
  self.gascoughinprogress = 1;

  if(isheavy) {
    self playgestureviewmodel("iw9_ges_gas_cough_long");
    wait 3.33;
  } else {
    self playgestureviewmodel("iw9_ges_gas_cough");
    wait 1.833;
  }

  self.gascoughinprogress = undefined;
}

function function_ef4199d42d78d42c(isheavy) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_9edb6e07af04c44b");
  self notify(#"hash_8e6f2c6e87a0f551");
  self endon(#"hash_8e6f2c6e87a0f551");
  self.gascoughinprogress = 1;

  if(self hasweapon(makeweapon("gas_cough_light_mp"))) {
    inventory_utility::_takeweapon("gas_cough_light_mp");
  }

  if(self hasweapon(makeweapon("gas_cough_heavy_mp"))) {
    inventory_utility::_takeweapon("gas_cough_heavy_mp");
  }

  weaponobj = isheavy ? makeweapon("gas_cough_heavy_mp") : makeweapon("gas_cough_light_mp");
  duration = isheavy ? 3.33 : 1.833;
  self giveandfireoffhand(weaponobj);
  childthread function_fa6a9c966b6a5ca7(weaponobj);
  childthread function_ac0b8263514032e8(weaponobj);
  childthread function_92058a98c3900c89(duration);
  utility::waittill_any("gas_trap_coughWeaponFired", "gas_trap_coughWeaponTaken", "gas_trap_coughDuration");

  if(self hasweapon(weaponobj)) {
    inventory_utility::_takeweapon(weaponobj);
  }

  self.gascoughinprogress = undefined;
}

function function_696c64600f290435(fromdeath) {
  self notify(#"hash_136c1b3942561ec9");
  self notify(#"hash_8e6f2c6e87a0f551");
  self.gascoughinprogress = undefined;
}

function function_b40b196978589f78(fromdeath) {
  self notify(#"gas_trap");
  self notify(#"hash_8e6f2c6e87a0f551");
  self.gascoughinprogress = undefined;
  white_phosphorus::disableloopingcoughaudio();

  if(!fromdeath) {
    var_6b728440205d689a = getdvarint(@ "hash_827901421ad0679", 1) == 1;

    if(var_6b728440205d689a) {
      if(self hasweapon(makeweapon("gas_cough_light_mp"))) {
        inventory_utility::_takeweapon("gas_cough_light_mp");
      }

      if(self hasweapon(makeweapon("gas_cough_heavy_mp"))) {
        inventory_utility::_takeweapon("gas_cough_heavy_mp");
      }

      return;
    }

    self stopgestureviewmodel("iw9_ges_gas_cough");
    self stopgestureviewmodel("iw9_ges_gas_cough_long");
  }
}

function function_fa6a9c966b6a5ca7(var_2d0bf388453117d1) {
  self endon(#"gas_trap_coughWeaponTaken");
  self endon(#"gas_trap_coughDuration");

  while(true) {
    self waittill(#"offhand_fired", weaponobj);

    if(issameweapon(weaponobj, var_2d0bf388453117d1)) {
      break;
    }
  }

  self notify(#"gas_trap_coughWeaponFired");
}

function function_ac0b8263514032e8(var_2d0bf388453117d1) {
  self endon(#"gas_trap_coughWeaponFired");
  self endon(#"gas_trap_coughDuration");

  while(self hasweapon(var_2d0bf388453117d1)) {
    waitframe();
  }

  self notify(#"gas_trap_coughWeaponTaken");
}

function function_92058a98c3900c89(coughduration) {
  self endon(#"gas_trap_coughWeaponTaken");
  self endon(#"gas_trap_coughWeaponFired");
  wait coughduration;
  self notify(#"gas_trap_coughDuration");
}

function function_ebd50160a5376423() {
  if(!val::get("cough_gesture")) {
    return true;
  }

  if(!val::get("offhand_weapons")) {
    return true;
  }

  return false;
}

function function_1e8c2b46ef66684e(mine, fromdeath, shock, attacker, gasbundle, attackerentnum) {
  if(!isDefined(self)) {
    return;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_7b49a1b0fa12428c"][#"hash_f00f78b8f103a397"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](gasbundle);
  }

  isscriptableinstance = self isscriptableinstance();
  assert(isscriptableinstance, "<dev string:xe8>" + self.name);

  if(isPlayer(self) && isscriptableinstance && self getscriptablehaspart(#"cradle_gas") && self getscriptablepartstate(#"cradle_gas", 1, 1) != #"hash_2768c97b622bf617") {
    self setscriptablepartstate(#"cradle_gas", #"hash_2768c97b622bf617");
  }

  if(isDefined(shock) && !self.var_193dad851d6389a4) {
    function_dc0f6e5f65b7c0c(shock);
  }

  self.var_955518e3fd692fbd = 0;

  if(isDefined(self.var_dc025d4b9929cb1f)) {
    self.var_dc025d4b9929cb1f.attackers[attackerentnum] = undefined;
  }

  if(isDefined(attacker)) {
    challenges::function_ead174660f144273(attacker, "super_gas_trap");
  }

  self.var_3cf892ce051156a4 = undefined;
  function_27f4d92797d1ac9f(fromdeath);
  function_b40b196978589f78(fromdeath);
  function_2eb097e011333750(fromdeath);

  if(isDefined(mine)) {
    telemetry_mp::function_edb43d25c7bd56c6(self, mine.weapon_object, mine getentitynumber());
  }

  if(isDefined(self.gastriggerstouching)) {
    foreach(trigger in self.gastriggerstouching) {
      if(!isDefined(trigger)) {
        continue;
      }

      trigger.playersintrigger[self getentitynumber()] = undefined;
    }
  }

  self.gastriggerstouching = undefined;

  if(isDefined(self) && self function_5c766d1d0140b86("ui_br_player_is_in_gas_from_grenade")) {
    self setclientomnvar("ui_br_player_is_in_gas_from_grenade", 0);
  }
}

function function_8de1f4bd0dc11222(player) {
  if(player function_65267a768ced48a0()) {
    return true;
  }

  if(player ismeatshieldvictim()) {
    return true;
  }

  return false;
}

function function_cf9f8bce8165ccd5() {
  thread gas_trap_delete(0);
}

function private onpullback(params) {
  if(weapon::function_ecbdce6df0e16a2a(#"super_gas_trap")) {
    weapons::denyusage();
  }
}