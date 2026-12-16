/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\potg_events.gsc
**************************************/

#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\molotov.gsc;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\potg;

#namespace potg_events;

function init() {
  if(!level.potgenabled) {
    return;
  }

  level.potgglobals.eventdata = spawnStruct();
  globals = level.potgglobals.eventdata;
  globals.lastkillearner = undefined;
  globals.lastkilltime = undefined;

  if(level.teambased) {
    globals.lastteamkillearners = [];
    globals.lastteamkilltimes = [];
  }

  function_769162adb8b44831();

  setdevdvarifuninitialized(@ "hash_c6cd6bf543f12f2e", 0);
}

function function_769162adb8b44831() {
  callback::add(#"stance_changed", &function_fce88589ea382a4e);
}

function function_580c8afef4c35991() {}

function onpotgrecordingstopped() {
  clearshotgroup();
}

function getentityeventdata() {
  potgdata = potg::getentitypotgdata(self);

  if(!isDefined(potgdata)) {
    return;
  }

  if(!isDefined(potgdata.trackingdata)) {
    potgdata.trackingdata = createentityeventdata();
  }

  return potgdata.trackingdata;
}

function private createentityeventdata() {
  return {
    #shotgrouplastaccuracy: 0, #shotgrouplastcount: 0, #shotgroupaccuracy: 0, #shotgroupcount: 0, #var_9540fbd0a1ff9537: 0, #shotgroupactive: 0
  };
}

function onroundended(winner) {
  handlefinalkill(winner);
}

function multikill(killcount) {
  assert(killcount > 1);
  profilestart();
  award = undefined;

  switch (killcount) {
    case 2:
      award = #"double";
      break;
    case 3:
      award = #"triple";
      break;
    case 4:
      award = #"four";
      break;
    case 5:
      award = #"five";
      break;
    case 6:
      award = #"six";
      break;
    case 7:
      award = #"seven";
      break;
    case 8:
      if(!level.scoreeventglobals.var_824e7a3005f228e9) {
        award = #"eight";
        break;
      }
    default:
      award = #"multi";
      break;
  }

  profilestop();
  eventinfo = spawnStruct();
  eventinfo.ismultikill = 1;
  waitframe();
  potg::processevent(award, gettime(), undefined, undefined, undefined, undefined, eventinfo);
}

function handlefinalkill(winner) {
  if(!isDefined(winner)) {
    return;
  }

  globals = level.potgglobals.eventdata;
  lastkiller = undefined;
  lastkilltime = undefined;

  if(level.teambased) {
    if(isDefined(globals.lastteamkillearners[winner])) {
      lastkiller = globals.lastteamkillearners[winner];
      lastkilltime = globals.lastteamkilltimes[winner];
    } else {
      lastkiller = globals.lastkillearner;
      lastkilltime = globals.lastkilltime;
    }
  } else {
    lastkiller = globals.lastkillearner;
    lastkilltime = globals.lastkilltime;
  }

  if(isDefined(lastkiller) && isDefined(lastkilltime)) {
    lastkiller potg::processevent("final_kill", lastkilltime);
  }
}

function onplayerdamaged(attacker, victim, meansofdeath) {
  if(!level.potgenabled) {
    return;
  }

  if(utility::getdamagetype(meansofdeath) == #"splash" && !victim.var_c19506b543ae5021) {
    victim potg::processevent("hit_by_explosive");
  }
}

function onplayerkilled(attacker, inflictor, victim, meansofdeath, objweapon, psoffsettime) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  globals = level.potgglobals.eventdata;
  curtime = gettime();

  if(!isPlayer(attacker)) {
    return;
  }

  attackereventdata = attacker getentityeventdata();
  victimeventdata = victim getentityeventdata();
  scoremultiplier = attacker calckillmultiplier(attacker);
  equipmentkill = meansofdeath == "MOD_EXPLOSIVE" || meansofdeath == "MOD_GRENADE" || meansofdeath == "MOD_GRENADE_SPLASH" || meansofdeath == "MOD_PROJECTILE";
  contents = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 1);
  castresult = physics_raycast(attacker getEye(), victim getEye(), contents, undefined, 0, "physicsquery_closest", 1);
  var_36c964031367ba32 = castresult.size > 0;
  onscreen = utility::within_fov(attacker getEye(), attacker getplayerangles(), victim.origin, cos(80));
  javelinkill = objweapon.basename == "iw8_la_juliet_mp";
  var_b66e9ceaff73f409 = (javelinkill || equipmentkill) && (!onscreen || var_36c964031367ba32);

  if(!var_b66e9ceaff73f409) {
    attacker potg::processevent("kill", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  if(isDefined(self.prevlastkilltime) && isDefined(attacker.lastspawntime)) {
    if(attacker.lastspawntime < self.prevlastkilltime) {
      timesincelastkill = curtime - self.prevlastkilltime;

      if(timesincelastkill < 1800) {
        var_131d18b5d9290081 = 1 - timesincelastkill / 1800;
        attacker potg::processevent("kill_rate_bonus", self.prevlastkilltime, curtime, psoffsettime, undefined, var_131d18b5d9290081, undefined, objweapon, meansofdeath);
      }
    }
  }

  attacker handlekillmodifiers(attacker, meansofdeath, objweapon, victim, scoremultiplier, psoffsettime);

  if(meansofdeath == "MOD_PROJECTILE_SPLASH" && !javelinkill) {
    attacker potg::processevent("missile_splash_kill", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  if(utility::getdamagetype(meansofdeath) == #"splash") {
    if(game_utility::gettimepassed() <= 12000 && randomintrange(0, 2) == 0) {
      attacker potg::processevent("round_start_grenade", undefined, undefined, undefined, undefined, undefined, undefined, objweapon, meansofdeath);
    }
  }

  if(attacker.modifiers["bullet_damage"] && victim molotov::molotov_is_burning()) {
    attacker potg::processevent("victim_on_fire", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  if(attacker molotov::molotov_is_burning()) {
    attacker potg::processevent("kill_while_on_fire", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  if(attacker.modifiers["airborne"]) {
    attackereventdata.lastinairkilltime = curtime;
    attackereventdata.inairsincelastkill = 1;
    attacker thread watchforpostkilllanding();
  }

  if(isDefined(attacker.lastdooropentime) && curtime - attacker.lastdooropentime < 3500) {
    attacker potg::processevent("open_door_before_kill", attacker.lastdooropentime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  if(attacker.attackerdata.size > 3) {
    attacker potg::processevent("outnumbered", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  if(isDefined(victimeventdata.lastteabagtime) && curtime - victimeventdata.lastteabagtime < 1000 && randomintrange(0, 2) == 0) {
    attacker potg::processevent("kill_teabagger", victimeventdata.lastteabagtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
  }

  attacker handleequipmentkills(attacker, inflictor, victim, meansofdeath, objweapon, scoremultiplier);
  attacker handlemeleekills(attacker, inflictor, victim, meansofdeath, objweapon, scoremultiplier, psoffsettime);

  if(attackereventdata.shotgroupactive) {
    if(attackereventdata.shotgroupaccuracy >= 0.9) {
      attacker potg::processevent("accuracy_good", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
    } else if(attackereventdata.shotgroupaccuracy <= 0.075) {
      attacker potg::processevent("accuracy_very_bad", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
    } else if(attackereventdata.shotgroupaccuracy <= 0.15) {
      attacker potg::processevent("accuracy_bad", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
    }
  }

  if(level.teambased) {
    globals.lastteamkillearners[attacker.team] = attacker;
    globals.lastteamkilltimes[attacker.team] = curtime;
  }

  globals.lastkillearner = attacker;
  globals.lastkilltime = curtime;
}

function calckillmultiplier(attacker) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return 1;
  }

  scoremultiplier = 1;

  if(!attacker.modifiers["victim_in_standard_view"]) {
    scoremultiplier *= 0.15;
  }

  return scoremultiplier;
}

function handlemeleekills(attacker, inflictor, victim, meansofdeath, objweapon, scoremultiplier, psoffsettime) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(meansofdeath == "MOD_MELEE") {
    if(isDefined(attacker.lastspawntime)) {
      var_6ee492702a0e37c3 = attacker.lastshotfiredtime >= attacker.lastspawntime;

      if(!var_6ee492702a0e37c3) {
        attacker potg::processevent("no_shots_fired_kill", undefined, undefined, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
      }
    }
  }
}

function handleequipmentkills(attacker, inflictor, victim, meansofdeath, objweapon, scoremultiplier) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(isDefined(inflictor) && inflictor.isequipment) {
    isthrowingknife = weapon::isthrowingknife(objweapon);

    if(isDefined(inflictor.spawnpos)) {
      throwdistsq = distancesquared(inflictor.spawnpos, inflictor.origin);

      if(isthrowingknife) {
        if(throwdistsq >= 640000) {
          attacker potg::processevent("long_throwing_knife", undefined, undefined, undefined, undefined, undefined, undefined, objweapon, meansofdeath);
        } else {
          attacker potg::processevent("throwing_knife", undefined, undefined, undefined, undefined, undefined, undefined, objweapon, meansofdeath);
        }
      } else if(throwdistsq >= 1440000) {
        attacker potg::processevent("long_grenade_throw", undefined, undefined, undefined, undefined, undefined, undefined, objweapon, meansofdeath);
      }
    }

    if(game_utility::gettimepassed() <= 12000) {
      if(isthrowingknife && level.mapname != "mp_shipment") {
        attacker potg::processevent("round_start_throwing_knife", undefined, undefined, undefined, undefined, undefined, undefined, objweapon, meansofdeath);
      }
    }
  }
}

function handlekillmodifiers(attacker, meansofdeath, objweapon, victim, scoremultiplier, psoffsettime) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  curtime = gettime();
  weapongroup = weapon::getweapongroup(objweapon);

  foreach(modifier, _unused in attacker.modifiers) {
    switch (modifier) {
      case #"hash_b2bbe57b24a8077a":
        if(meansofdeath == "MOD_MELEE") {
          attacker potg::processevent("backstab", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
      case #"hash_e1ae7daca67ccc55":
        if(weapongroup == "weapon_sniper") {
          attacker potg::processevent("pointblank_sniper", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        } else {
          attacker potg::processevent("pointblank", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
      case #"hash_13f87da5f89d7b77":
        if(isDefined(attacker.modifiers["ads"])) {
          if(weapongroup == "weapon_sniper") {
            attacker potg::processevent("airborne_ads_sniper_kill", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
          } else {
            attacker potg::processevent("airborne_ads_kill", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
          }
        }

        break;
      case #"hash_487822d5f9b7daac":
        if(weapongroup == "weapon_sniper") {
          attacker potg::processevent("victim_airborne_sniper", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        } else {
          attacker potg::processevent("victim_airborne", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
      case #"hash_bbddd8225d923d3":
        if(!isDefined(attacker.modifiers["very_longshot"])) {
          attacker potg::processevent("longshot", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
      case #"hash_74f930d98b6f9343":
        if(weapongroup != "weapon_sniper" && weapongroup != "weapon_projectile") {
          attacker potg::processevent("last_bullet_kill", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
      case #"hash_ef0e526485141da2":
        if(weapongroup == "weapon_sniper") {
          attacker potg::processevent("victim_sprinting_sniper", curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
      default:
        if(potg::eventtable_isevent(modifier)) {
          attacker potg::processevent(modifier, curtime, curtime, psoffsettime, undefined, scoremultiplier, undefined, objweapon, meansofdeath);
        }

        break;
    }
  }
}

function collateral(attacker, numkills) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(numkills == 2) {
    attacker potg::processevent("collateral");
    return;
  }

  if(numkills == 3) {
    attacker potg::processevent("triple_collateral");
    return;
  }

  attacker potg::processevent("multi_collateral");
}

function shotguncollateral(attacker, numkills) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(numkills == 2) {
    attacker potg::processevent("shotgun_collateral");
    return;
  }

  attacker potg::processevent("shotgun_multi_collateral");
}

function quadfeed(player, starttime, endtime) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  player potg::processevent("quad_feed", starttime, endtime);
}

function processeventforwitnesses(eventpoint, maxdistsq, eventref, starttime, endtime) {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  var_1ea58e6feae579c1 = utility::playersnear(eventpoint, 1000);

  foreach(player in var_1ea58e6feae579c1) {
    if(!player::isreallyalive(player)) {
      continue;
    }

    var_e36b2a45308d2a5e = eventpoint - player getEye();
    playerforward = anglesToForward(player getplayerangles());

    if(vectordot(var_e36b2a45308d2a5e, playerforward) < 0) {
      continue;
    }

    player potg::processevent(eventref, starttime, endtime);
  }
}

function watchforpostkilllanding() {
  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  eventdata = getentityeventdata();

  while(true) {
    if(self isonground()) {
      eventdata.inairsincelastkill = 0;
      break;
    }

    waitframe();
  }
}

function predatormissileimpact(impactpos) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  processeventforwitnesses(impactpos, 1000000, "witness_predator_impact");
}

function largevehicleexplosion(explosionpos) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  processeventforwitnesses(explosionpos, 640000, "witness_vehicle_explode");
}

function vehiclekilled(damagedata) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(!isPlayer(damagedata.attacker)) {
    return;
  }

  damagedata.attacker potg::processevent("vehicle_destroyed");
}

function missilewhizby(player) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  player potg::processevent("witness_missile_whizby");
}

function bombdefused(defuser, var_58d61e9cefcddd18, enemiesnearby) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(enemiesnearby) {
    defuser potg::processevent("ninja_defuse");
    return;
  }

  if(var_58d61e9cefcddd18) {
    defuser potg::processevent("last_alive_defuse");
    return;
  }

  defuser potg::processevent("defuse");
}

function revivedplayer(reviver, revivee) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  reviver potg::processevent("revived_ally");
}

function playerworlddeath(attacker, meansofdeath) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  eventdata = getentityeventdata();

  if(eventdata.inairsincelastkill) {
    attacker potg::processevent("fall_to_death_kill", eventdata.lastinairkilltime, gettime());
  }
}

function doorused(player, opening) {
  if(!level.potgenabled) {
    return;
  }

  if(level.gametypebundle.var_2e615b9703b5b0be) {
    return;
  }

  if(!opening && isDefined(player.lastkilltime) && gettime() - player.lastkilltime < 2000) {
    player potg::processevent("closed_door_after_kill");
  }
}

function private function_fce88589ea382a4e(params) {
  if(!params.isalive) {
    return;
  }

  switch (params.stance) {
    case #"stand":
      return;
    case #"crouch":
      potg::processevent("recent_crouch");

      if(isDefined(self.lastkillvictimpos)) {
        if(distancesquared(self.lastkillvictimpos, self.origin) < 40000) {
          timesincelastcrouch = params.time - self.var_84f7f2ffadd85173[#"crouch"];

          if(timesincelastcrouch < 750) {
            eventdata = getentityeventdata();

            if(isDefined(eventdata)) {
              var_8721aade97eccb48 = isDefined(self.lastspawntime) && isDefined(eventdata.lastteabagtime) && self.lastspawntime < eventdata.lastteabagtime;

              if(!var_8721aade97eccb48) {
                potg::processevent("teabag");
              }

              eventdata.lastteabagtime = params.time;
            }
          }
        }
      }

      return;
    case #"prone":
      potg::processevent("recent_prone");
      return;
  }
}

function shothit() {
  function_e81d1e106dcd3cc6();
}

function private function_e81d1e106dcd3cc6() {
  eventdata = getentityeventdata();

  if(isDefined(eventdata)) {
    eventdata.var_9540fbd0a1ff9537++;
    eventdata.shotgroupcount++;
    eventdata.shotgroupaccuracy = eventdata.var_9540fbd0a1ff9537 / eventdata.shotgroupcount;
    thread shotgroupendwatcher();

    thread function_3db3807fa99ab1f4();
  }
}

function shotmissed(totalshots, hitshots) {
  if(!level.potgenabled) {
    return;
  }

  function_4f508765c03a5ebd(totalshots, hitshots);
}

function private function_4f508765c03a5ebd(totalshots, hitshots) {
  eventdata = getentityeventdata();
  eventdata.shotgroupcount += totalshots ?? 1;
  eventdata.shotgroupaccuracy = eventdata.var_9540fbd0a1ff9537 / eventdata.shotgroupcount;
  thread shotgroupendwatcher();

  thread function_3db3807fa99ab1f4();
}

function private shotgroupendwatcher() {
  self notify(#"hash_3a5ddcf0dd91e60c");
  self endon(#"hash_3a5ddcf0dd91e60c");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  eventdata = getentityeventdata();
  eventdata.shotgroupactive = 1;
  wait 2;
  clearshotgroup();
}

function clearshotgroup() {
  if(!level.potgenabled) {
    return;
  }

  eventdata = getentityeventdata();
  eventdata.shotgroupactive = 0;
  eventdata.shotgrouplastcount = eventdata.shotgroupcount;
  eventdata.shotgrouplastaccuracy = eventdata.shotgroupaccuracy;
  eventdata.var_9540fbd0a1ff9537 = 0;
  eventdata.shotgroupcount = 0;
  eventdata.shotgroupaccuracy = 0;
}

function grenadethrownevent(islethal) {
  if(!level.potgenabled) {
    return;
  }

  if(islethal) {
    potg::processevent("recent_lethal");
    return;
  }

  potg::processevent("recent_tactical");
}

function crouch() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("recent_crouch");
}

function jump() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("recent_jump");
}

function prone() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("recent_prone");
}

function slide() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("recent_slide");
}

function mantle() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("recent_mantle");
}

function function_ca04242e84fc7092() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("mode_prop_plain_sight");
}

function function_6dc36070710bc4bb() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("mode_prop_plain_sight_further");
}

function prop_damaged() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("mode_prop_damaged");
}

function prop_survived() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("mode_prop_survived");
}

function function_d4ccc5eed912752c() {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("mode_prop_hunter_elim");
}

function function_f44a86b8c5091d57(eventstarttime) {
  if(!level.potgenabled) {
    return;
  }

  potg::processevent("mode_prop_last_survivor", eventstarttime);
}

function function_3db3807fa99ab1f4() {
  if(getdvarint(@ "hash_c6cd6bf543f12f2e", 0) == 0) {
    return;
  }

  if(isai(self)) {
    return;
  }

  level endon(#"game_ended");
  eventdata = getentityeventdata();

  if(eventdata.var_5a5862a440a94f7d) {
    return;
  }

  eventdata.var_5a5862a440a94f7d = 1;

  while(true) {
    printtoscreen2d(100, 400, "<dev string:x24>", (1, 0.5, 0.7), 1.5);
    printtoscreen2d(100, 420, eventdata.shotgroupactive ? "<dev string:x35>" : "<dev string:x3c>", (1, 0.5, 0.7), 1.5);
    printtoscreen2d(100, 440, "<dev string:x40>" + eventdata.shotgroupaccuracy, (1, 0.5, 0.7), 1.5);
    printtoscreen2d(100, 460, "<dev string:x4b>" + eventdata.shotgroupcount, (1, 0.5, 0.7), 1.5);
    printtoscreen2d(100, 480, "<dev string:x53>" + eventdata.shotgrouplastaccuracy, (1, 0.5, 0.7), 1.5);
    printtoscreen2d(100, 500, "<dev string:x63>" + eventdata.shotgrouplastcount, (1, 0.5, 0.7), 1.5);
    waitframe();
  }
}

# /