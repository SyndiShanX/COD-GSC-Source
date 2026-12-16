/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_bc583bbfb8daf6b.gsc
*********************************************/

#using script_1fc69d7d13b84ced;
#using script_21f6168ac622f17e;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_636bd827a012af12;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\mp\vehicles\damage;
#using scripts\mp\weapons;

#namespace namespace_5c47254d680f05a;

function spawn_vtol(origin, angles, var_b30fa919188d331a) {
  vtol = function_1e30b76863f9a15d(origin, angles);
  vtol.activityinstance = self;
  function_41a0d1115e86b4ab();

  if(isDefined(var_b30fa919188d331a)) {
    vtol thread[[var_b30fa919188d331a]]();
  } else {
    vtol thread function_edb779e7900b04ed();
  }

  weapons::function_ef0cb557b1a93af9(vtol);
  vtol.flaresreservecount = 1;
  vtol.flareslive = [];

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    vtol thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_c0285cde66c160af);
  }

  return vtol;
}

function private function_1e30b76863f9a15d(origin, angles) {
  spawnnode = spawnStruct();
  spawnnode.origin = origin;
  spawnnode.angles = angles;
  var_6434572d2f2dc708 = % "vehiclebundle:veh_sat_mil_vtol_ob_gunship";
  spawnnode.vehicletype = var_6434572d2f2dc708;
  spawnnode.targetname = "sat_ob_gemini_vtol";
  spawnnode.team = "team_hundred_ninety_four";
  spawnnode vehicle_spawn::set_flag(10);
  faildata = spawnStruct();
  vtol = vehicle::spawn(var_6434572d2f2dc708, spawnnode, faildata);
  var_65a3ced0d39ea0bd = 3000;
  var_8a91c0f41f940c16 = ob_story_mission_utils::function_5d03384bb6625b2e();

  if(var_8a91c0f41f940c16.size > 2 || !level.is_squad_size_small) {
    var_65a3ced0d39ea0bd = 6000;
  }

  if(!isDefined(level.var_122bf6634835c678)) {
    level.var_122bf6634835c678 = 0;
  } else if(level.var_122bf6634835c678 > 3000) {
    level.var_122bf6634835c678 = 1500;
  }

  if(getdvarint(@ "hash_b7b6943ec6830165", 0)) {
    var_65a3ced0d39ea0bd = 100;
  }

  vtol.maxhealth = var_65a3ced0d39ea0bd;
  vtol.health = var_65a3ced0d39ea0bd - level.var_122bf6634835c678;
  vtol.team = "team_hundred_ninety_four";
  vtol setvehicleteam(vtol.team);
  vtol vehicle_damage::set_can_damage(1);
  vtol.var_300686ebe3a78e39 = 1;
  vtol function_d2b8ee2e1275daaf(1);
  vtol.missileweapon = makeweapon("sat_vtol_warship_proj_ob");
  vtol.damagestate = 0;
  vtol.var_19a36b17776e8e85 = 1;
  vtol sethoverparams(35, 15, 15);
  vtol setyawspeed(20, 45, 45, 0.05);
  vtol setmaxpitchroll(10, 10);
  vtol forcenetfieldhighlod(1);
  vtol thread function_a071100741971776(1);
  vehicleref = vtol vehicle::get_ref();
  vtol damage::set_pre_mod_damage_callback(vehicleref, &function_f71676731e45c6a6);
  vtol damage::set_post_mod_damage_callback(vehicleref, &function_49f3b0d251ebaeef);
  vtol damage::set_death_callback(vehicleref, &function_b68424a3a74c409d);
  function_e70db9994ed1a9b6(vehicleref, "light");
  function_e70db9994ed1a9b6(vehicleref, "medium");
  function_e70db9994ed1a9b6(vehicleref, "heavy");
  vtol vehicle_damage::set_vehicle_hit_damage_data(var_6434572d2f2dc708, 20);
  return vtol;
}

function private function_41a0d1115e86b4ab() {
  level.var_7e683b9fc358d2f = loadfxasset("vfx_sat_mp_ob_gem_vtol_exp_1");
  level.var_5ab7e059968e071c = loadfxasset("vfx_sat_mp_ob_gem_vtol_exp_3");
  level.var_dc8f9a27142c4ed6 = loadfxasset("vfx_sat_mp_ob_gem_fire_column_lrg_1");
}

function private function_e70db9994ed1a9b6(vehicleref, stateref) {
  leveldatafordamagestate = vehicle_damage::function_9a9c7f377e631a4d(vehicleref, stateref, 1);
  leveldatafordamagestate.onentercallback = &function_ee5b785cbdc4da5e;
  leveldatafordamagestate.onexitcallback = &function_ee5b785cbdc4da5e;
}

function function_81dbecd8213ec38e(newtarget) {
  self endon(#"death");
  self endon(#"crashing");

  if(!newtarget || !newtarget.origin) {
    return;
  }

  if(self.health <= 0) {
    return;
  }

  self.var_77bf23ec3854025d = newtarget;
  self setlookatent(newtarget);
}

function private function_ee5b785cbdc4da5e(oldstateref, data) {}

function function_9f1eaf577694f6db() {
  heli = self;
  heli endon(#"death", #"crashing");
  var_299275e2fd9b5df1 = function_8421491c8572da3d();
  var_8f77e0806d10103d = 3;

  while(true) {
    besttarget = undefined;
    rand = randomint(100);

    if(rand > 33) {
      searchorigin = level.players[0].origin;
      var_6cb9200a36f75518 = getentitiesinradiusfrompartitiongrid(searchorigin, 1600, createentitytypemask(["etype_ai"]), [self], level.players[0].team);

      if(var_6cb9200a36f75518.size > 0) {
        var_5495713e0438cd4f = 0;

        if(var_5495713e0438cd4f) {
          var_6cb9200a36f75518 = function_628bac9faa9d1e86(var_6cb9200a36f75518, searchorigin);
          var_1974c128668ff48b = anglesToForward(heli.angles);

          foreach(target in var_6cb9200a36f75518) {
            if(isDefined(target)) {
              dirtotarget = vectornormalize2(target.origin - heli.origin);
              dot = vectordot(var_1974c128668ff48b, dirtotarget);

              if(dot > 0) {
                besttarget = target;
                break;
              }
            }
          }
        } else {
          besttarget = var_6cb9200a36f75518[0];
        }
      }
    }

    if(!isDefined(besttarget)) {
      players = ob_story_mission_utils::function_5d03384bb6625b2e();
      players = function_628bac9faa9d1e86(players, heli.origin);

      if(players.size > 0) {
        besttarget = players[0];
      }
    }

    if(isDefined(besttarget)) {
      heli function_81dbecd8213ec38e(besttarget);
    }

    wait var_8f77e0806d10103d;
  }
}

function function_43ac45f2bf4fe748(origin) {
  turretangles = self gettagangles("tag_turret");
  forwarddot = vectordot(vectornormalize2(origin - self.origin), anglesToForward((0, turretangles[1], 0)));
  var_a473e0f4926064c6 = self.var_3f43d5bc24913db4 ?? 0.258819;
  return forwarddot > var_a473e0f4926064c6;
}

function function_ae5efa8add232784(origin, var_595ae1b1be26fca = 0.4) {
  forwarddot = vectordot(vectorNormalize(origin - self.origin), anglesToForward(self.angles));
  return forwarddot > var_595ae1b1be26fca;
}

function function_ae76c5946c15d272(origin, range) {
  dist = distance2d(self.origin, origin);
  return dist < range;
}

function function_edb779e7900b04ed(range, var_afb6914bf620a43b, var_ebb310b49ce952d1, spread) {
  self endon(#"death", #"hash_47e5dc8a8bbe7ad0", #"flyaway", #"crashing");
  self notify(#"turret_shoot_think");
  self endon(#"turret_shoot_think");

  if(!isDefined(range)) {
    range = 4500;
  }

  if(!isDefined(var_afb6914bf620a43b)) {
    var_afb6914bf620a43b = 4;
  }

  if(!isDefined(var_ebb310b49ce952d1)) {
    var_ebb310b49ce952d1 = 8;
  }

  if(!isDefined(spread)) {
    spread = 0.15;
  }

  if(self.health <= 0) {
    return;
  }

  self setturretscriptcontrolled(1, 0);
  self setturretaispread(spread);

  while(true) {
    if(self.health <= 0) {
      return;
    }

    target = self.var_77bf23ec3854025d;

    if(utility::ent_flag("flag_vtol_missile_attack")) {
      wait 0.1;
      continue;
    }

    if(target) {
      if(isDefined(self.var_a648afea39238b85)) {
        if(isPlayer(self.current_target)) {
          var_afb6914bf620a43b = 2;
          var_ebb310b49ce952d1 = 4;
        } else {
          var_afb6914bf620a43b = 4;
          var_ebb310b49ce952d1 = 8;
        }
      } else if(!isPlayer(target)) {
        var_afb6914bf620a43b = 2;
        var_ebb310b49ce952d1 = 4;
      } else {
        var_afb6914bf620a43b = 4;
        var_ebb310b49ce952d1 = 8;
      }

      self setturrettargetvec(target.origin);

      if(function_ae76c5946c15d272(target.origin, range) && function_43ac45f2bf4fe748(target.origin)) {
        function_12afeddc73d1dda4(target, randomfloatrange(var_afb6914bf620a43b, var_ebb310b49ce952d1));
      } else {
        waitframe();
      }
    }

    wait randomfloatrange(1.5, 3.5);
  }
}

function private function_64b632f8e46d19e3() {
  var_ea6218042e027cfa = spawnStruct();

  if(!isDefined(var_ea6218042e027cfa.turret_tag)) {
    var_ea6218042e027cfa.turret_tag = "tag_turret";
  }

  if(!isDefined(var_ea6218042e027cfa.var_68b32a8bafee7061)) {
    var_ea6218042e027cfa.var_68b32a8bafee7061 = "flag_prison_finalpush_completed";
  }

  if(!isDefined(var_ea6218042e027cfa.var_667d099396971f65)) {
    var_ea6218042e027cfa.var_667d099396971f65 = 0;
  }

  if(!isDefined(var_ea6218042e027cfa.player_team)) {
    var_ea6218042e027cfa.player_team = level.players[0].team;
  }

  if(!isDefined(var_ea6218042e027cfa.var_3072f14d0661a265)) {
    var_ea6218042e027cfa.var_3072f14d0661a265 = 0.3;
  }

  if(!isDefined(var_ea6218042e027cfa.var_c751931a4041f2b6)) {
    var_ea6218042e027cfa.var_c751931a4041f2b6 = 0.4;
  }

  if(!isDefined(var_ea6218042e027cfa.var_fcbfb01fc8c920ee)) {
    var_ea6218042e027cfa.var_fcbfb01fc8c920ee = 0.5;
  }

  if(!isDefined(var_ea6218042e027cfa.var_71926f64e81b08dd)) {
    var_ea6218042e027cfa.var_71926f64e81b08dd = 0.25;
  }

  if(!isDefined(var_ea6218042e027cfa.var_b8d248c18bd78ba5)) {
    var_ea6218042e027cfa.var_b8d248c18bd78ba5 = utility::function_4b74c15943231980(4);
  }

  if(!isDefined(var_ea6218042e027cfa.var_b8f552c18bfde95b)) {
    var_ea6218042e027cfa.var_b8f552c18bfde95b = utility::function_4b74c15943231980(6);
  }

  if(!isDefined(var_ea6218042e027cfa.var_ffa5661701b948be)) {
    var_ea6218042e027cfa.var_ffa5661701b948be = var_ea6218042e027cfa.var_b8f552c18bfde95b;
  }

  if(!isDefined(var_ea6218042e027cfa.var_61b2171dfe09b772)) {
    var_ea6218042e027cfa.var_61b2171dfe09b772 = utility::function_4b74c15943231980(1);
  }

  if(!isDefined(var_ea6218042e027cfa.var_618f211dfde385b8)) {
    var_ea6218042e027cfa.var_618f211dfde385b8 = utility::function_4b74c15943231980(3);
  }

  if(!isDefined(var_ea6218042e027cfa.var_7f24f21dbe8a7e25)) {
    var_ea6218042e027cfa.var_7f24f21dbe8a7e25 = squared(32);
  }

  return var_ea6218042e027cfa;
}

function private function_335fc8abeb93b31() {
  var_ed92d3edd3eded9 = utility::getStruct("s_finalpush_vtol_entrance_missile_target", "targetname");
  var_a648afea39238b85 = utility::spawn_script_origin(var_ed92d3edd3eded9.origin);
  var_a648afea39238b85.health = 9999;
  var_a648afea39238b85 makeentitysentient("team_hundred_ninety");
  var_a648afea39238b85.ignoreme = 1;
  return var_a648afea39238b85;
}

function private function_2ce0991bfebaea12() {
  var_a648afea39238b85 = self.var_a648afea39238b85;
  self waittill(#"death");
  waitframe();
  var_a648afea39238b85 delete();
}

function function_b33a1bb5cd2fb8ba(var_be25788065f5df8) {
  level endon(#"game_ended");
  self endon(#"death", #"hash_47e5dc8a8bbe7ad0");
  vtol = self;
  level utility::flag_wait_any_array(var_be25788065f5df8);
  assert(isDefined(vtol.var_ea6218042e027cfa), "<dev string:x24>");

  if(!isDefined(vtol.var_ea6218042e027cfa.var_667d099396971f65)) {
    vtol.var_ea6218042e027cfa.var_667d099396971f65 = 1;
  }

  if(!isDefined(vtol.var_ea6218042e027cfa.var_ffa5661701b948be)) {
    vtol.var_ea6218042e027cfa.var_ffa5661701b948be = vtol.var_ea6218042e027cfa.var_b8d248c18bd78ba5;
  }
}

function function_4dc701cb9e6fd618(activity_instance) {
  level endon(#"game_ended");
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  self endon(#"death", #"hash_47e5dc8a8bbe7ad0");
  vtol = self;
  var_ea6218042e027cfa = function_64b632f8e46d19e3();
  vtol.var_ea6218042e027cfa = var_ea6218042e027cfa;
  vtol.var_a648afea39238b85 = function_335fc8abeb93b31();
  vtol thread function_2ce0991bfebaea12();
  current_target = undefined;

  if(getdvarint(@ "hash_c327940db63becae", 0)) {
    vtol thread function_298d20761dd05ab8();
  }

  vtol function_81dbecd8213ec38e(vtol.var_a648afea39238b85);

  while(!utility::flag(var_ea6218042e027cfa.var_68b32a8bafee7061)) {
    var_60ab41322253e19f = 0.1;
    best_target = vtol function_86a763d1dd0976b();

    if(isDefined(best_target)) {
      if(best_target != vtol.current_target) {
        vtol.current_target = undefined;

        if(isPlayer(best_target)) {
          best_target thread function_4fd6dd11ad02d234(var_ea6218042e027cfa.var_68b32a8bafee7061);
          vtol.player_target = best_target;
          vtol notify(#"new_player_target");
        } else {
          vtol.var_7fa368bdb330f23 = undefined;
          vtol.var_46df510634c65870 = undefined;
          vtol.player_target = undefined;
        }

        if(isDefined(vtol.current_target) && (!isDefined(vtol.var_a9690b26964ab57a) || best_target != vtol.var_a9690b26964ab57a)) {
          vtol.var_a9690b26964ab57a = vtol.current_target;
          vtol.var_a9690b26964ab57a.var_b608cdcc4dbe9100 = gettime();
        }

        vtol.current_target = best_target;
      }

      if(var_ea6218042e027cfa.var_667d099396971f65) {
        if(isPlayer(vtol.current_target)) {
          var_60ab41322253e19f = var_ea6218042e027cfa.var_c751931a4041f2b6;
        } else {
          var_60ab41322253e19f = var_ea6218042e027cfa.var_fcbfb01fc8c920ee;
        }
      } else if(isPlayer(vtol.current_target)) {
        var_60ab41322253e19f = var_ea6218042e027cfa.var_3072f14d0661a265;
      } else {
        var_60ab41322253e19f = var_ea6218042e027cfa.var_c751931a4041f2b6;
      }
    } else {
      vtol.current_target = undefined;
      vtol.var_7fa368bdb330f23 = undefined;
      vtol.var_46df510634c65870 = undefined;
      vtol.player_target = undefined;
      var_60ab41322253e19f = var_ea6218042e027cfa.var_3072f14d0661a265;
    }

    if(isDefined(vtol.current_target)) {
      if(isDefined(vtol.var_46df510634c65870) && isDefined(vtol.var_7fa368bdb330f23) && isPlayer(vtol.current_target)) {
        if(isDefined(vtol.var_d084b5a41635d73d) && gettime() - vtol.var_46df510634c65870 > vtol.var_d084b5a41635d73d * 0.5) {
          var_60ab41322253e19f = var_ea6218042e027cfa.var_3072f14d0661a265;
          target_pos = vtol.var_7fa368bdb330f23 + (randomfloatrange(-128, 128), randomfloatrange(-128, 128), 0);
        } else {
          var_60ab41322253e19f = var_ea6218042e027cfa.var_c751931a4041f2b6;
          target_pos = vtol.var_7fa368bdb330f23;
        }

        target_pos = vtol function_a65e34a8d8e41d2d(vtol.var_7fa368bdb330f23, var_60ab41322253e19f);
      } else {
        target_pos = vtol function_a65e34a8d8e41d2d(vtol.current_target, var_60ab41322253e19f);
      }

      if(isDefined(vtol.var_a648afea39238b85)) {
        vtol.var_a648afea39238b85 moveTo(target_pos, var_ea6218042e027cfa.var_71926f64e81b08dd);
      }
    }

    wait var_ea6218042e027cfa.var_71926f64e81b08dd;
  }
}

function private function_86a763d1dd0976b() {
  vtol = self;
  var_ea6218042e027cfa = vtol.var_ea6218042e027cfa;

  if(isPlayer(vtol.current_target) && vtol function_17e3e2738940ce7d(vtol.current_target)) {
    return vtol.current_target;
  } else {
    player_target = vtol function_c4d70e004afaa25d();

    if(isDefined(player_target)) {
      return player_target;
    }
  }

  if(isDefined(vtol.current_target) && !isPlayer(vtol.current_target) && vtol function_17e3e2738940ce7d(vtol.current_target)) {
    return vtol.current_target;
  }

  var_f792509d72a84f58 = vtol function_90305731ba9c75b8();

  if(isDefined(var_f792509d72a84f58)) {
    return var_f792509d72a84f58;
  }
}

function private function_4fd6dd11ad02d234(flag_endon = "game_ended") {
  level endon(flag_endon);

  if(utility::ent_flag("player_vtol_killed_monitor")) {
    return;
  }

  utility::ent_flag_set("player_vtol_killed_monitor");
  self.var_da152e2a1fe57d57 = 0;

  while(true) {
    self waittill(#"death", attacker, meansofdeath, objweapon);

    if(isDefined(objweapon) && getweaponbasename(objweapon) == "vtol_warship_turret_ob") {
      if(!self.var_da152e2a1fe57d57) {
        thread function_cc119fc9a89945d2(flag_endon);
      }
    }

    wait 0.1;
  }
}

function private function_cc119fc9a89945d2(flag_endon = "game_ended", f_time = 3) {
  level endon(flag_endon);
  self.var_da152e2a1fe57d57 = 1;

  while(f_time >= 0) {
    f_time -= 1;
    wait 1;
  }

  self.var_da152e2a1fe57d57 = 0;
}

function private function_a65e34a8d8e41d2d(current_target, var_60ab41322253e19f) {
  vtol = self;
  var_ea6218042e027cfa = vtol.var_ea6218042e027cfa;

  if(!isDefined(vtol) || !isDefined(vtol.var_a648afea39238b85)) {
    return;
  }

  if(isvector(current_target)) {
    origin = current_target;
  } else {
    origin = function_46385876d60d23c5(current_target);
  }

  dist = distancesquared(vtol.var_a648afea39238b85.origin, origin);

  if(dist < var_ea6218042e027cfa.var_7f24f21dbe8a7e25) {
    vtol.var_eb08e5a92abc51ae = 1;
    return origin;
  } else {
    vtol.var_eb08e5a92abc51ae = 0;
  }

  target_pos = (math::lerp(vtol.var_a648afea39238b85.origin[0], origin[0], var_60ab41322253e19f), math::lerp(vtol.var_a648afea39238b85.origin[1], origin[1], var_60ab41322253e19f), math::lerp(vtol.var_a648afea39238b85.origin[2], origin[2], var_60ab41322253e19f));
  return target_pos;
}

function private function_46385876d60d23c5(current_target) {
  if(isvector(current_target)) {
    origin = current_target;
  } else {
    tag = "j_spine4";

    if(current_target.classname == "script_origin") {
      origin = current_target.origin;
    } else if(current_target tagexists(tag)) {
      origin = current_target gettagorigin(tag);
    } else {
      origin = current_target.origin + (0, 0, 32);
    }
  }

  return origin;
}

function private function_c4d70e004afaa25d() {
  vtol = self;
  var_ea6218042e027cfa = vtol.var_ea6218042e027cfa;
  potentialplayertargets = ob_story_mission_utils::function_5d03384bb6625b2e(1);

  if(potentialplayertargets.size > 0) {
    potentialplayertargets = arraysort(potentialplayertargets, vtol, &function_bafe979c03f3b900);

    for(i = 0; i < potentialplayertargets.size; i++) {
      player = potentialplayertargets[i];
      can_shoot = vtol function_cebfecc0d222112c(player);

      if(!can_shoot) {
        continue;
      }

      if(vtol.var_a9690b26964ab57a == player) {
        if(vtol.last_attacker == player) {
          vtol.var_a9690b26964ab57a = undefined;
          besttarget = player;
          besttarget.var_b608cdcc4dbe9100 = gettime();
          break;
        } else if(isDefined(player.var_b608cdcc4dbe9100) && utility::function_6f5d2e1f1ff70482(gettime() - player.var_b608cdcc4dbe9100) < var_ea6218042e027cfa.var_ffa5661701b948be) {
          continue;
        }
      }

      besttarget = player;
      break;
    }
  }

  return besttarget;
}

function private function_90305731ba9c75b8() {
  vtol = self;
  var_ea6218042e027cfa = vtol.var_ea6218042e027cfa;

  if(!isDefined(vtol) || !isDefined(vtol.var_a648afea39238b85)) {
    return;
  }

  var_6cb9200a36f75518 = getentitiesinradiusfrompartitiongrid(vtol.var_a648afea39238b85.origin, 1600, createentitytypemask(["etype_ai"]), [self], level.players[0].team);

  if(var_6cb9200a36f75518.size > 0) {
    var_6cb9200a36f75518 = arraysort(var_6cb9200a36f75518, vtol, &function_bafe979c03f3b900);

    for(i = 0; i < var_6cb9200a36f75518.size; i++) {
      zombie = var_6cb9200a36f75518[i];

      if(zombie utility::ent_flag("scene_active") || zombie utility::ent_flag("spawn_animating") || zombie utility::ent_flag("flag_zombie_barrier_attacker")) {
        continue;
      }

      can_shoot = vtol function_cebfecc0d222112c(zombie);

      if(!can_shoot) {
        continue;
      }

      besttarget = zombie;
      break;
    }
  }

  return besttarget;
}

function private function_bafe979c03f3b900(a, b, vtol) {
  if(isDefined(vtol.last_attacker)) {
    if(vtol.last_attacker == a && vtol function_43ac45f2bf4fe748(a.origin) && vtol function_ae76c5946c15d272(a.origin)) {
      return true;
    }

    if(vtol.last_attacker == b && vtol function_43ac45f2bf4fe748(b.origin) && vtol function_ae76c5946c15d272(b.origin)) {
      return false;
    }
  }

  dista = distance2dsquared(a.origin, vtol.origin);
  distb = distance2dsquared(b.origin, vtol.origin);
  return dista < distb;
}

function private function_17e3e2738940ce7d(target) {
  vtol = self;
  var_ea6218042e027cfa = vtol.var_ea6218042e027cfa;

  if(!isalive(target)) {
    return false;
  }

  if(isPlayer(target)) {
    if(vtol function_cebfecc0d222112c(target)) {
      vtol.var_7fa368bdb330f23 = target.origin;
      vtol.var_46df510634c65870 = undefined;
      return true;
    } else if(!isDefined(vtol.var_46df510634c65870)) {
      vtol.var_46df510634c65870 = gettime();
      vtol.var_d084b5a41635d73d = randomfloatrange(var_ea6218042e027cfa.var_61b2171dfe09b772, var_ea6218042e027cfa.var_618f211dfde385b8);
      return true;
    } else if(gettime() - vtol.var_46df510634c65870 > vtol.var_d084b5a41635d73d) {
      vtol.var_7fa368bdb330f23 = undefined;
      vtol.var_46df510634c65870 = undefined;
      return false;
    } else {
      return true;
    }
  } else if(vtol function_cebfecc0d222112c(target)) {
    return true;
  }

  vtol.var_7fa368bdb330f23 = undefined;
  vtol.var_46df510634c65870 = undefined;
  return false;
}

function private function_cebfecc0d222112c(target) {
  vtol = self;
  var_ea6218042e027cfa = vtol.var_ea6218042e027cfa;

  if(!isDefined(target)) {
    return false;
  }

  if(isPlayer(target) && (player::isinlaststand(target) || target.var_da152e2a1fe57d57)) {
    return false;
  }

  var_a84b8ba7fab958ff = vtol gettagorigin(var_ea6218042e027cfa.turret_tag);
  target_origin = function_46385876d60d23c5(target);

  if(!vtol function_ae76c5946c15d272(target_origin, 4500) || !vtol function_43ac45f2bf4fe748(target_origin)) {
    return false;
  }

  trace = trace::ray_trace(var_a84b8ba7fab958ff, target_origin, [vtol], undefined, 0, 1, 1);

  if(trace["entity"] == target || !isPlayer(trace["entity"]) && trace["entity"].team == level.players[0].team) {
    return true;
  }

  return false;
}

function private function_298d20761dd05ab8() {
  level endon(#"game_ended");
  self endon(#"death", #"hash_47e5dc8a8bbe7ad0");
  vtol = self;

  if(!isDefined(vtol) || !isDefined(vtol.var_a648afea39238b85)) {
    return;
  }

  var_ea6218042e027cfa = self.var_ea6218042e027cfa;

  while(true) {
    color = (0, 1, 0);

    if(isDefined(vtol.current_target)) {
      if(isent(vtol.current_target)) {
        ent_num = vtol.current_target getentitynumber();
      } else {
        ent_num = "<dev string:x44>";
      }

      if(isPlayer(vtol.current_target)) {
        if(isDefined(vtol.var_46df510634c65870)) {
          color = (1, 0.5, 0);
          vtol thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x48>" + ent_num, vtol.origin + (0, 0, -128), color, 1, 2, var_ea6218042e027cfa.var_71926f64e81b08dd);
        } else {
          color = (1, 0, 0);
          vtol thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x62>" + ent_num, vtol.origin + (0, 0, -128), color, 1, 2, var_ea6218042e027cfa.var_71926f64e81b08dd);
        }
      } else {
        color = (1, 1, 0);
        vtol thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x75>" + ent_num, vtol.origin + (0, 0, -128), color, 1, 2, var_ea6218042e027cfa.var_71926f64e81b08dd);
      }
    } else {
      color = (1, 1, 1);
      vtol thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x88>", vtol.origin + (0, 0, -128), color, 1, 2, var_ea6218042e027cfa.var_71926f64e81b08dd);
    }

    if(isDefined(vtol.var_a648afea39238b85)) {
      vtol thread namespace_3e6626bdf8d0fbba::function_927b709d63180a7c(vtol.var_a648afea39238b85.origin, 4, var_ea6218042e027cfa.var_71926f64e81b08dd, color);
      vtol thread namespace_3e6626bdf8d0fbba::function_222891e317a3f843(vtol gettagorigin(var_ea6218042e027cfa.turret_tag), vtol.var_a648afea39238b85.origin, var_ea6218042e027cfa.var_71926f64e81b08dd, color);
    }

    if(!isDefined(vtol.current_target) || !isDefined(vtol.player_target)) {
      color = (0, 0, 1);
      vtol thread namespace_3e6626bdf8d0fbba::function_c00e991359ce19d9("<dev string:x97>", vtol.origin + (0, 0, -128), color, 1, 2, var_ea6218042e027cfa.var_71926f64e81b08dd, "<dev string:xa1>");
      vtol thread namespace_3e6626bdf8d0fbba::function_927b709d63180a7c(vtol gettagorigin(var_ea6218042e027cfa.turret_tag), 8, var_ea6218042e027cfa.var_71926f64e81b08dd, color, "<dev string:xa1>");
      vtol utility::waittill_notify_or_timeout("<dev string:xa1>", var_ea6218042e027cfa.var_71926f64e81b08dd);
    }

    if(isDefined(vtol.last_attacker)) {
      color = (0, 0, 0);
      vtol thread namespace_3e6626bdf8d0fbba::function_927b709d63180a7c(vtol.last_attacker.origin, 64, var_ea6218042e027cfa.var_71926f64e81b08dd, color);
    }

    wait var_ea6218042e027cfa.var_71926f64e81b08dd;
  }
}

function function_6476ef0efa9565c0(var_75c7601ad594df95 = 4, var_ff8597a8a4dd5d0c, z_offset) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  self notify(#"missile_think");
  self endon(#"missile_think");
  var_1b480649c5a015c9 = squared(1536);
  var_14fbe174c494d2dd = 0;

  while(var_14fbe174c494d2dd < var_ff8597a8a4dd5d0c) {
    if(isDefined(var_ff8597a8a4dd5d0c) && var_14fbe174c494d2dd >= var_ff8597a8a4dd5d0c) {
      break;
    }

    target = self.var_77bf23ec3854025d;

    if(target) {
      if(function_b3dd4445a3b4b1c9(target, var_1b480649c5a015c9)) {
        iprintlnbold("<dev string:xb3>");

        function_e6a8b588772b6c63(target, var_75c7601ad594df95, 0, z_offset);
        var_14fbe174c494d2dd++;
        wait randomfloatrange(8, 12);
      }
    }

    wait 0.5;
  }
}

function private function_b3dd4445a3b4b1c9(target, var_1b480649c5a015c9) {
  vtol = self;
  var_14c6520e0341b852 = 0;
  var_b777efc095558b79 = 0;
  color = (0.75, 0.75, 0.75);
  radius = 32;
  time = 0.5;
  missiletags = ["tag_fx_rockets_right", "tag_fx_rockets_left"];

  if(!isDefined(target)) {
    return var_14c6520e0341b852;
  }

  target_origin = function_46385876d60d23c5(target);

  if(!vtol function_ae76c5946c15d272(target_origin, 5000) || !vtol function_ae5efa8add232784(target_origin)) {
    return var_14c6520e0341b852;
  }

  for(i = 0; i < missiletags.size; i++) {
    var_6b0fdea576a73ded = vtol gettagorigin(missiletags[i]);
    trace = trace::sphere_trace(var_6b0fdea576a73ded, target_origin, 32, [vtol], undefined, 0, 1);

    if(isDefined(trace["position"])) {
      var_92b21ca8efb6aef2 = distance2dsquared(trace["position"], vtol.origin);

      if(var_92b21ca8efb6aef2 < var_1b480649c5a015c9) {
        var_14c6520e0341b852 = 0;
        break;
      } else if(isDefined(trace["entity"])) {
        if(isPlayer(trace["entity"])) {
          if(player::isinlaststand(trace["entity"]) || trace["entity"].var_da152e2a1fe57d57) {
            var_14c6520e0341b852 = 0;
            break;
          } else {
            var_14c6520e0341b852 = 1;
          }
        } else if(trace["entity"].team == level.players[0].team) {
          var_14c6520e0341b852 = 1;
          var_b777efc095558b79 = 1;
        }
      }
    }

    waitframe();
  }

  if(var_14c6520e0341b852) {
    if(var_b777efc095558b79) {
      color = (1, 0.75, 0.75);
    } else {
      color = (0.5, 0, 1);
    }

    radius = 64;
    time = 8;
  }

  if(getdvarint(@ "hash_c327940db63becae", 0)) {
    vtol thread namespace_3e6626bdf8d0fbba::function_222891e317a3f843(vtol.origin, trace["<dev string:xc9>"], time, color);
    vtol thread namespace_3e6626bdf8d0fbba::function_927b709d63180a7c(trace["<dev string:xc9>"], radius, time, color);
  }

  return var_14c6520e0341b852;
}

function function_12afeddc73d1dda4(target, time) {
  self endon(#"death");
  self endon(#"crashing");

  if(!target) {
    return;
  }

  thread function_73bffaaee7bf31e0(target);
  wait time;
  self notify(#"stop_shooting");
}

function function_73bffaaee7bf31e0(target) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  self endon(#"stop_shooting");
  attackradius = 50;
  var_2c5451aab99e9240 = 0;
  shotcount = 0;

  if(self.var_b3dff6739efc2294) {
    attackradius = self.var_b3dff6739efc2294;
  }

  while(true) {
    if(!target || target.health <= 0) {
      return;
    }

    if(isDefined(self.var_a648afea39238b85)) {
      centerpoint = target.origin;
    } else {
      centerpoint = target.origin + (0, 0, 50);
    }

    randdist = randomint(attackradius) + var_2c5451aab99e9240;
    randangle = randomint(360);
    x = centerpoint[0] + randdist * cos(randangle);
    y = centerpoint[1] + randdist * sin(randangle);
    z = centerpoint[2];
    point = (x, y, z);
    offset = point - target.origin;
    self setturrettargetEnt(target, offset);

    while(self function_7cc4e445cca9566f(0) != 1) {
      waitframe();
    }

    self requestfireweapon(0);
    shotcount++;
    waitframe();
  }
}

function function_e6a8b588772b6c63(target, missilecount, initialdelay = 1, z_offset) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  missiletags = ["tag_fx_rockets_right", "tag_fx_rockets_left"];
  var_71ffb3b5903d6ac0 = ["fire_missile_4", "fire_missile_1"];
  wait initialdelay;
  self notify(#"hash_254eda5441a7dd0f");
  utility::ent_flag_set("flag_vtol_missile_attack");
  shots = 0;

  while(shots < missilecount) {
    if(!target) {
      break;
    }

    var_ad9e617e3c1fb0aa = self gettagorigin(missiletags[0]);

    if(isvector(target)) {
      targetpos = target;
    } else {
      targetpos = target.origin;
    }

    if(isDefined(z_offset)) {
      targetpos += (0, 0, z_offset);
    }

    var_606d7606836b794 = vectorNormalize(var_ad9e617e3c1fb0aa - targetpos);
    targetpitch = vectortopitch(var_606d7606836b794 * -1);
    var_f0bdade03f04e976 = (targetpitch + 5, self.angles[1], self.angles[2]);
    var_fb87996113bb6bd9 = anglesToForward(var_f0bdade03f04e976);
    var_614260aaf8f69a08 = var_ad9e617e3c1fb0aa + var_fb87996113bb6bd9 * 50;
    var_5d88509d1ece9b99 = var_ad9e617e3c1fb0aa + var_fb87996113bb6bd9 * 500;
    missileright = weapon_utility::_magicbullet(self.missileweapon, var_614260aaf8f69a08, var_5d88509d1ece9b99, self);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[0], "on", 0);
    wait 0.25;
    var_e102635e44e9e649 = self gettagorigin(missiletags[1]);

    if(isvector(target)) {
      targetpos = target;
    } else {
      targetpos = target.origin;
    }

    if(isDefined(z_offset)) {
      targetpos += (0, 0, z_offset);
    }

    var_5bab3eff246dd10b = vectorNormalize(var_e102635e44e9e649 - targetpos);
    targetpitch = vectortopitch(var_5bab3eff246dd10b * -1);
    var_f0bdade03f04e976 = (targetpitch + 5, self.angles[1], self.angles[2]);
    var_fb87996113bb6bd9 = anglesToForward(var_f0bdade03f04e976);
    var_baece2beb8c3f959 = var_e102635e44e9e649 + var_fb87996113bb6bd9 * 50;
    var_8cac471c45ae8448 = var_e102635e44e9e649 + var_fb87996113bb6bd9 * 500;
    var_9fda9c8a137c36fb = weapon_utility::_magicbullet(self.missileweapon, var_baece2beb8c3f959, var_8cac471c45ae8448, self);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[1], "on", 0);
    wait 0.25;
    shots += 2;
  }

  utility::ent_flag_clear("flag_vtol_missile_attack");
  self notify(#"hash_a6595ad3010ea2ba");
}

function function_a25c39c6bcbf71a3(updaterate, followdistance, var_589442cec3d3d9e6, var_30f8e2c396c318a, var_b7036da3c3429cf1, var_a023a88504df091c, var_e6144a9098b3e230, var_4a88447cc8119c69) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");

  if(!isDefined(updaterate)) {
    updaterate = 0.25;
  }

  if(!isDefined(followdistance)) {
    followdistance = 1000;
  }

  if(!isDefined(var_589442cec3d3d9e6)) {
    var_589442cec3d3d9e6 = 500;
  }

  if(!isDefined(var_30f8e2c396c318a)) {
    var_30f8e2c396c318a = 25;
  }

  if(!isDefined(var_b7036da3c3429cf1)) {
    var_b7036da3c3429cf1 = 5;
  }

  if(!isDefined(var_a023a88504df091c)) {
    var_a023a88504df091c = 5;
  }

  if(!isDefined(var_e6144a9098b3e230)) {
    var_e6144a9098b3e230 = 900;
  }

  if(!isDefined(var_4a88447cc8119c69)) {
    var_4a88447cc8119c69 = 1;
  }

  set_speed(var_30f8e2c396c318a, var_b7036da3c3429cf1, var_a023a88504df091c);

  while(true) {
    wait updaterate;
    target = self.var_77bf23ec3854025d;

    if(!target) {
      return;
    }

    self setscriptablepartstate("thrusters", "dynamic", 1);
    self.var_e10299c8e99eca51 = distance2d(target.origin, self.origin) < var_589442cec3d3d9e6;

    if(!self.var_e10299c8e99eca51) {
      var_373df05fb4e5e96f = target.origin - anglesToForward((0, target.angles[1], 0)) * followdistance;

      if(!var_4a88447cc8119c69) {
        var_373df05fb4e5e96f += (0, 0, var_e6144a9098b3e230);
      }

      thread function_37a0dbe2bdc3e74d(var_373df05fb4e5e96f, 1, 50, var_4a88447cc8119c69, var_e6144a9098b3e230);
    }
  }
}

function private function_f71676731e45c6a6(data) {
  attacker = data.attacker;

  if(isDefined(attacker) && isDefined(self.turret)) {
    if(isDefined(attacker.owner)) {
      if(attacker.owner == self) {
        return false;
      }
    }

    return (attacker != self.turret);
  }

  return true;
}

function private function_569538cfc4dc893f(data) {
  if(self.var_13a0597ddc1a09b2 == 1) {
    foreach(player in level.players) {
      player ob_story_mission_utils::function_e231206f1628d4c6(1, 0, 100);
    }

    return 0;
  }

  if(isDefined(data.attacker)) {
    if(data.attacker == self) {
      return 0;
    } else if(data.attacker.owner == self) {
      return 0;
    } else if(isDefined(data.attacker.owner) && !isPlayer(data.attacker.owner)) {
      return 1;
    } else if(!isPlayer(data.attacker)) {
      return 1;
    }
  }

  if(isDefined(data.objweapon)) {
    if(data.objweapon.basename == "sat_ks_sniper_briefcase_ob") {
      return 600;
    } else if(isDefined(data.objweapon.classname)) {
      switch (data.objweapon.classname) {
        case #"hash_8cdaf2e4ecfe5b51":
        case #"hash_fa18d2f6bd57925a":
          return 10;
        case #"hash_900cb96c552c5e8e":
        case #"hash_fa50b9f6bd82f79d":
          return 8;
        case #"hash_690c0d6a821b42e":
          return 6;
        case #"hash_fa24dff6bd60a12d":
          return 16;
        case #"hash_f4b0076c03d93738":
        case #"hash_fa0ed9f6bd4f4e9a":
          return 12;
        case #"hash_e224d0b635d0dadd":
          return 120;
        case #"hash_6191aaef9f922f96":
          return 70;
        case #"hash_719417cb1de832b6":
          return 6;
        case #"hash_61e969dacaaf9881":
        case #"hash_ba39cac9c099d4f1":
        case #"hash_fa27bdf6bd62aa3e":
          return 500;
        case #"hash_d4850e4dfbc48417":
          return 20;
        default:

          iprintln("<dev string:xd2>" + data.objweapon.classname + "<dev string:xe8>");

          return 25;
      }
    } else if(isDefined(data.meansofdeath)) {
      switch (data.meansofdeath) {
        case #"hash_3c20f39c73a1422b":
        case #"hash_571e46e17a3cf2e3":
          return 500;
        case #"hash_66cb246f3e55fbe2":
        case #"hash_a911a1880d996edb":
        case #"hash_c22b13f81bed11f0":
          return 120;
        case #"hash_a86d8c43482948a4":
          return 70;
        case #"hash_966768b3f0c94767":
          return 10;
        case #"hash_5f1054c48d66fd1c":
          return 6;
        default:
          return 25;
      }
    }

    iprintlnbold("<dev string:xf1>" + data.objweapon + "<dev string:xfe>");

    return 25;
  }
}

function private function_49f3b0d251ebaeef(data) {
  data.damage = function_569538cfc4dc893f(data);
  maxhealth = vehicle_damage::get_max_health(self);

  switch (self.damagestate) {
    case 0:
      if(self.health < maxhealth * 0.65) {
        self.damagestate = 1;
        self setscriptablepartstate("body_damage_light", "on", 0);
      }

      break;
    case 1:
      if(self.health < maxhealth * 0.25) {
        self.damagestate = 2;
        self setscriptablepartstate("body_damage_medium", "on", 0);
      }

      break;
    case 2:
      if(self.health < maxhealth * 0.05) {
        self.damagestate = 3;
        self setscriptablepartstate("body_damage_heavy", "on", 0);
      }

      break;
    case 3:
    default:
      break;
  }

  return true;
}

function private function_b68424a3a74c409d(data) {
  thread function_e9bf374dd83f91e3(data);
  return true;
}

function private function_e9bf374dd83f91e3(data) {
  self notify(#"crashing");
  self.var_13a0597ddc1a09b2 = 1;

  foreach(player in level.players) {
    player ob_story_mission_utils::function_e231206f1628d4c6(1, 0, 100);
  }

  thread vtol_crash(35, data.objweapon);
  self waittill(#"ready_to_explode");
  function_157766a53eeb2321(data);
}

function private vtol_crash(speed, weaponkilledby) {
  self clearlookatent();
  self notify(#"hash_47e5dc8a8bbe7ad0");
  self setscriptablepartstate("engine", "off", 0);
  self setscriptablepartstate("blinking_lights", "on", 0);
  playFXOnTag(level.var_7e683b9fc358d2f, self, "tag_origin");
  set_speed(speed, 30, 60);
  self setmaxpitchroll(10, 10);
  glassdamagestate = #"missile_damage";

  if(weaponkilledby && weapon_utility::isbulletweapon(weaponkilledby)) {
    glassdamagestate = #"bullet_damage";
  }

  self setscriptablepartstate(#"glass", glassdamagestate, 0);

  if(isDefined(self.var_563077355ebfb20d)) {
    var_61f902b2dd6fc262 = self.var_563077355ebfb20d.origin;
  } else {
    iprintln("<dev string:x109>");

    var_61f902b2dd6fc262 = chopper_gunner::choppergunner_findcrashposition(2500, 100);
  }

  if(!var_61f902b2dd6fc262) {
    function_157766a53eeb2321();
    return;
  }

  self function_d2b8ee2e1275daaf(0);
  thread function_13a7b7feae537550(180);
  thread function_37a0dbe2bdc3e74d(var_61f902b2dd6fc262, 0, 40, 0);
  thread function_cccd4d46d31f96aa(var_61f902b2dd6fc262);

  if(isDefined(self.var_563077355ebfb20d)) {
    self waittill(#"hash_f0546c34955d2bea");
    var_900930bf04c0c9c6 = function_ecdcfaeef749b2a4(self.var_563077355ebfb20d.origin);
    var_7cb18cd9705d584 = vectorNormalize(self.var_563077355ebfb20d.origin - var_900930bf04c0c9c6);
    playFX(level.var_dc8f9a27142c4ed6, self.var_563077355ebfb20d.origin, var_7cb18cd9705d584);
  }
}

function function_13a7b7feae537550(speed) {
  self endon(#"death");
  level utility::flag_set("flag_finalpush_vtol_spinout");
  self setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(self)) {
    self settargetyaw(self.angles[1] + speed * 0.5);
    wait 0.5;
  }
}

function private function_cccd4d46d31f96aa(var_629e0f44e9254cd) {
  activityinstance = self.activityinstance;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  var_6100f7d0b1061bbd = distance(self.origin, var_629e0f44e9254cd);

  while(true) {
    var_b4b6a32e269bef7e = distancesquared(self.origin, var_629e0f44e9254cd);

    if(var_b4b6a32e269bef7e < 9600) {
      self notify(#"ready_to_explode");
      break;
    }

    wait 0.25;
  }
}

function private function_157766a53eeb2321(data) {
  self notify(#"explode");
  self radiusdamage(self.origin, 1000, 200, 200, level.players[0], "MOD_EXPLOSIVE", "sat_vtol_warship_proj_ob");
  playFXOnTag(level.var_5ab7e059968e071c, self, "tag_origin");
  wait 0.35;
  callback::callback(#"hash_5f04bed91965f0ec", data);
  self notify(#"hash_f0546c34955d2bea");
  level notify(#"hash_c1f1090117120e59");
  function_4b939ee7049a6c6b();
  level utility::flag_set("flag_finalpush_vtol_destroyed");
}

function private function_c0285cde66c160af(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      missiletarget.flaresreservecount--;
      missiletarget thread function_497b8e3a540cbade(fxtagoverride);
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self.var_458d8d6ca334fa52 = 1;
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      level notify(#"flares", player);
      return;
    }

    waitframe();
  }
}

function private function_497b8e3a540cbade(fxtagoverride) {
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
}

function private function_4b939ee7049a6c6b() {
  if(isDefined(self.turret)) {
    self.turret setentityowner(undefined);

    if(isDefined(self.turret.firetarget)) {
      self.turret.firetarget delete();
    }
  }

  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function private function_37a0dbe2bdc3e74d(goalpos = self.origin, stopatgoal = 1, var_5197ba25f206c925 = 50, var_4a88447cc8119c69 = 1, var_95e620bd6ca41487 = 900) {
  self endon(#"death");
  self endon(#"crashing");
  self setneargoalnotifydist(var_5197ba25f206c925);
  goalheight = goalpos[2];

  if(var_4a88447cc8119c69) {
    goalheight = function_cb6673ea89ac3d02(goalpos[0], goalpos[1], var_95e620bd6ca41487, 50);
  }

  var_27ac9934915b21a5 = (goalpos[0], goalpos[1], goalheight);
  self vehicle_helisetai(var_27ac9934915b21a5, undefined, undefined, undefined, 1, 1, 0, 0, 0, stopatgoal, 0, 0, stopatgoal);
}

function private set_speed(speed, acceleration, deceleration) {
  self vehicle_setspeed(speed, acceleration, deceleration);
}

function private function_a266b209b93f56ce(x, y) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  z = -99999;
  currz = self.origin[2] + 2000;
  minz = 0;
  ignorelist = [self];
  trc = trace::sphere_trace((x, y, currz), (x, y, z), 800, ignorelist, undefined, 1);

  if(trc["position"][2] < minz) {
    hightrace = minz;
  } else {
    hightrace = trc["position"][2];
  }

  return hightrace;
}

function function_cb6673ea89ac3d02(x, y, var_95e620bd6ca41487, rand) {
  offgroundheight = var_95e620bd6ca41487;
  groundheight = function_a266b209b93f56ce(x, y);
  trueheight = groundheight + offgroundheight;
  trueheight += randomint(rand);
  return trueheight;
}

function private function_a071100741971776(delay) {
  self endon(#"death");
  self endon(#"crashing");
  wait delay;
  self setscriptablepartstate("engine", "on_all", 1);
  self setscriptablepartstate("blinking_lights", "on", 0);
  self setscriptablepartstate("thrusters", "horizontal", 1);
  wait 1;
  self setscriptablepartstate("thrusters", "dynamic", 1);
}

function function_8421491c8572da3d() {
  defaults = spawnStruct();
  defaults.updaterate = 0.25;
  defaults.var_e6144a9098b3e230 = 900;
  defaults.var_7aabd1a7bd9488cf = 1000;
  defaults.var_478d002461863564 = 500;
  defaults.var_30f8e2c396c318a = 25;
  defaults.var_b7036da3c3429cf1 = 5;
  defaults.var_a023a88504df091c = 5;
  return defaults;
}