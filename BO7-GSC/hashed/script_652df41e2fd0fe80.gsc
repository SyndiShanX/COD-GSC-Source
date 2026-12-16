/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_652df41e2fd0fe80.gsc
**********************************************/

#using script_12c13822ade2c7b7;
#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_16ea1b94f0f381b3;
#using script_3233cd241127112b;
#using script_359c9cda9983c8fc;
#using script_3a014b542599e1e;
#using scripts\mp\agents\nearby_player_scaling.gsc;
#using script_3d224bcd5ba96094;
#using script_4f9ce8d249a99f4a;
#using script_670486d63d6d8151;
#using script_675ee9e46245ef85;
#using script_69e82e1f2f6d8101;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_7b4d6e13aa956aac;
#using script_afb92aa9b64cf81;
#using script_afbad667a4b21ca;
#using scripts\asm\asm_bb;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;

#namespace zombie_triton;

function precache(classname, aitypescriptbundle) {
  var_4b4d72d84afd1ebd = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(var_4b4d72d84afd1ebd)) {
    utility::add_fx("zombie_triton_damage_impact_weakspot", var_4b4d72d84afd1ebd.var_2bf4dfb07dd1dd28);
    namespace_d0ea77c6c67ca69e::function_b003b34aadc2c3a0(var_4b4d72d84afd1ebd);
    namespace_3f0963034c4f6bb2::function_5b0ef362924bacb0(var_4b4d72d84afd1ebd);
  }
}

function private function_e7a558259e9b4ef3(params) {
  namespace_83b3fe93c7a4b9b4::function_f50a10314e72caa1();
  namespace_f246282c83115dcf::function_4116d6da87f957b8();
  namespace_3983e8e0079b02ba::function_176cb87a8700ddc9();
  namespace_d0ea77c6c67ca69e::function_199685f339d4c809();
  namespace_ec9a845670ed56e9::function_32e09d850510adf2();
  namespace_3f0963034c4f6bb2::function_8c574e3645d9a0d7();
  namespace_542b7811a2d11014::function_866c3345b46d0129();
  namespace_1dab28ecd5f88443::function_55532305c3a5adc4();
  namespace_7c26053423651152::function_de4b52c5108673f3();
  callback::get_template(self.animsetname) callback::add("killed_body_cloned", &function_7967b606bd03ebf0);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_e3e0353328bd5372", &namespace_af6379f1aba0301c::function_7b1238de9631111a);
}

function function_2d7ed0e5caf24240(taskid) {
  assert(isDefined(self.zombieaisetting));
  zombie_init::function_5d23979c4c7c9a52(self.zombieaisetting);
  assert(isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb));
  callback::add("on_first_ai_init", &function_e7a558259e9b4ef3);
  self function_10006c8216ad87fd("focus_behaviors", "fsm", "no_focus");
  val::set("zombie_triton_init", "high_net_lod", 1);
  self function_43a971093c992365(1);
  self enabletraversals(0);
  self pushplayer(1);
  self disableaimassist();
  zombie_utils::function_dfae6a5bd222c586(&function_de228bb88cf576a3);
  namespace_b58ecb41379ae0b1::function_fa733ec969f8f024();
  self.script_noragdoll = 1;
  self.allowfriendlyfire = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self function_786bb6aa1b76c7ee("in_armor_break", 0);
  self.spawnorigin = self.origin;
  self.spawnangles = self.angles;
  namespace_83b3fe93c7a4b9b4::function_66e81c3fd801351d();
  namespace_af6379f1aba0301c::init_metabones();

  if(getdvarint(@ "hash_1d00233aa37ac01b", 1)) {
    namespace_f246282c83115dcf::function_b6ec690c555a26e();
  }

  namespace_d0ea77c6c67ca69e::function_37072375321cf996();
  namespace_ec9a845670ed56e9::function_53afeb67324798fc();
  namespace_3f0963034c4f6bb2::function_b992691c4ad426f();
  namespace_542b7811a2d11014::function_832c001e69ef9a55();
  namespace_7c26053423651152::function_2f7fc8bfe99a004b();
  namespace_df39084d948b438d::function_6ab0bfb658f11bd8();
  namespace_e6756f0c82737c63::function_a680f6c9f2a4f64c(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_ed3ff13b37e9bb5b);
  thread function_5bb420501eda5158();
  thread initscriptable();
  return anim.success;
}

function private function_5bb420501eda5158() {
  self endon(#"death");
  var_368a0327c24e0f06 = 3000;
  var_8f3033e1e8426f7f = spawnStruct();
  var_8f3033e1e8426f7f.var_648e381b1cc3faa8 = squared(1255);
  var_8f3033e1e8426f7f.var_84b4702a5f911a03 = 0.225;
  var_8f3033e1e8426f7f.var_507a1f539e74362 = 0.125;
  var_8f3033e1e8426f7f.earthquakeradius = 3000;
  var_7a9084c17d0209d3 = spawnStruct();
  var_7a9084c17d0209d3.var_648e381b1cc3faa8 = squared(900);
  var_7a9084c17d0209d3.var_84b4702a5f911a03 = 0.175;
  var_7a9084c17d0209d3.var_507a1f539e74362 = 0.1;
  var_7a9084c17d0209d3.earthquakeradius = 3000;

  while(true) {
    var_9bc4a5aa1aeb5ad1 = utility::waittill_any_return("rightFootstepLarge", "leftFootstepLarge", "rightfootstepSmall", "leftfootstepSmall");

    if(!isDefined(self.nearbyplayers)) {
      nearbyplayers = namespace_9d8e359c3b1041e5::getplayersinradiussharedfunc(self.origin, var_368a0327c24e0f06);
    } else {
      nearbyplayers = self.nearbyplayers;
    }

    foreach(nearbyplayer in nearbyplayers) {
      if((isalive(nearbyplayer) || player::isinlaststand(nearbyplayer)) && isDefined(nearbyplayer.origin)) {
        var_d1e5bd06007b76c1 = distancesquared(nearbyplayer.origin, self.origin);

        switch (var_9bc4a5aa1aeb5ad1) {
          case #"hash_89ff0e369b777f22":
          case #"hash_919c93f08f32763e":
            var_c82ddb9abfa6a9fa = "j_ball_ri";
            break;
          case #"hash_7b9104fee587c45":
          case #"hash_b06790d14e4c2021":
            var_c82ddb9abfa6a9fa = "j_ball_ri";
            break;
        }

        switch (var_9bc4a5aa1aeb5ad1) {
          case #"hash_919c93f08f32763e":
          case #"hash_b06790d14e4c2021":
            var_a9e6352b74faa839 = math::lerp_fraction(var_8f3033e1e8426f7f.var_648e381b1cc3faa8, 0, var_d1e5bd06007b76c1);
            earthquakescale = math::lerp(var_8f3033e1e8426f7f.var_507a1f539e74362, var_8f3033e1e8426f7f.var_84b4702a5f911a03, var_a9e6352b74faa839);
            earthquakeradius = var_8f3033e1e8426f7f.earthquakeradius;

            if(var_a9e6352b74faa839 < 0.5) {
              var_c93eefa2645b295e = "light_1s";
            } else {
              var_c93eefa2645b295e = "heavy_1s";
            }

            break;
          case #"hash_7b9104fee587c45":
          case #"hash_89ff0e369b777f22":
            var_a9e6352b74faa839 = math::lerp_fraction(var_7a9084c17d0209d3.var_648e381b1cc3faa8, 0, var_d1e5bd06007b76c1);
            earthquakescale = math::lerp(var_7a9084c17d0209d3.var_507a1f539e74362, var_7a9084c17d0209d3.var_84b4702a5f911a03, var_a9e6352b74faa839);
            earthquakeradius = var_7a9084c17d0209d3.earthquakeradius;

            if(var_a9e6352b74faa839 < 0.65) {
              var_c93eefa2645b295e = "light_1s";
            } else {
              var_c93eefa2645b295e = "heavy_1s";
            }

            break;
        }

        if(earthquakescale > 0) {
          nearbyplayer earthquakeforplayer(earthquakescale, 0.1, self gettagorigin(var_c82ddb9abfa6a9fa), earthquakeradius);
        }

        nearbyplayer playRumbleOnEntity(var_c93eefa2645b295e);
      }
    }
  }
}

function private function_de228bb88cf576a3(params) {
  self.killondamage = undefined;

  if(self.var_fa202e3c1b788e39) {
    return 0;
  }

  damage = params.idamage;

  if(issubstr(params.objweapon.modifier, "12g_db_sh_uncle12")) {
    damage *= getdvarfloat(@ "hash_e202fad6d69167ee", 1.45);
  }

  if(self.var_16d41b4722b48383) {
    if(params.metabonename == "armored_chest" && (params.shitloc == "torso_upper" || params.shitloc == "torso_lower" || params.shitloc == "head")) {
      damage *= 0.05;
    }
  }

  var_b7efce88c325c6ee = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Weakspot");
  var_a403464d6a6ce941 = metabone::function_ae1fbe819833ff94(params.metabonename, "Types_Armor");

  if(isDefined(params.objweapon.basename)) {
    var_949a8d6b047676c0 = issubstr(params.objweapon.basename, "raygun");
    var_5075758afdd20d2d = var_949a8d6b047676c0 && !issubstr(params.objweapon.basename, "raygunmark2");
    var_86a3a7773aac14db = issubstr(params.objweapon.basename, "raygunmark2p");
    var_86a3a9773aac1941 = issubstr(params.objweapon.basename, "raygunmark2r");
    var_86a3ac773aac1fda = issubstr(params.objweapon.basename, "raygunmark2w");
    var_2e9685815f9f202e = !var_86a3a7773aac14db && !var_86a3a9773aac1941 && !var_86a3ac773aac1fda;
  }

  if(var_949a8d6b047676c0) {
    if(var_5075758afdd20d2d) {
      if(!isDefined(var_b7efce88c325c6ee)) {
        damage *= 12.5;
      } else {
        damage *= 1.5;
      }
    } else if(var_2e9685815f9f202e) {
      if(isDefined(var_a403464d6a6ce941)) {
        damage *= 1.1;
      }

      if(isDefined(var_b7efce88c325c6ee)) {
        damage *= 1.65;
      } else {
        damage *= 1.65;
      }
    } else if(var_86a3a7773aac14db) {
      if(isDefined(var_b7efce88c325c6ee)) {
        damage *= 0.55;
      } else if(!isDefined(var_a403464d6a6ce941)) {
        damage *= 0.6;
      }
    } else if(var_86a3a9773aac1941) {
      if(isDefined(var_a403464d6a6ce941)) {
        damage *= 0.47;
      }

      if(isDefined(var_b7efce88c325c6ee)) {
        damage *= 0.45;
      } else {
        damage *= 0.65;
      }
    } else if(var_86a3ac773aac1fda) {
      if(isDefined(var_a403464d6a6ce941)) {
        damage *= 0.9;
      }

      if(isDefined(var_b7efce88c325c6ee)) {
        damage *= 0.25;
      } else {
        damage *= 0.26;
      }
    }
  }

  if(issubstr(params.objweapon.basename, "dark_flare")) {
    damage *= 0.5;
  }

  var_db9d3dfa3b12549e = 0.00345;

  if(self._blackboard.var_606bf8ea1f70975d > 0) {
    if(self._blackboard.var_606bf8ea1f70975d > 0 && self._blackboard.var_606bf8ea1f70975d <= 0.34) {
      var_db9d3dfa3b12549e *= 0.75;
    } else if(self._blackboard.var_606bf8ea1f70975d > 0.34 && self._blackboard.var_606bf8ea1f70975d <= 0.67) {
      var_db9d3dfa3b12549e *= 0.5;
    } else {
      var_db9d3dfa3b12549e *= 0.25;
    }
  }

  var_ac2bf8e60df88a4e = issubstr(params.objweapon.basename, "bloodstone") && params.smeansofdeath == "MOD_PROJECTILE";

  if((weapon::iswonderweapon(params.objweapon) || var_ac2bf8e60df88a4e) && !var_949a8d6b047676c0) {
    if(isDefined(var_a403464d6a6ce941)) {
      damage = getdvarfloat(@ "hash_89db3882db5e8f42", 15000);
    } else {
      damage = self.maxhealth * getdvarfloat(@ "hash_291b58c1979a529", var_db9d3dfa3b12549e);
    }
  } else if(params.objweapon.ismelee) {
    if(isDefined(var_a403464d6a6ce941)) {
      damage *= getdvarfloat(@ "hash_7e5db6ed9beca397", 0.1);
    } else if(!isDefined(var_b7efce88c325c6ee)) {
      damage *= getdvarfloat(@ "hash_c229e4935c2dd33b", 0.05);
      damage = min(damage, self.maxhealth * getdvarfloat(@ "hash_291b58c1979a529", var_db9d3dfa3b12549e));
    }
  } else if(params.biscritical) {
    if(isDefined(var_b7efce88c325c6ee)) {
      if(params.metabonename == "armored_chest" && metabone::function_81906360882441d4("armored_chest") == "weakspot") {
        utility::function_32b24db3127bff40("amulet_impact", "weakpoint_impact");
      } else {
        playFX(utility::getfx("zombie_triton_damage_impact_weakspot"), params.vpoint);
      }
    }

    if(params.sweapon.classname == "grenade") {
      damage *= 0.4;
    }

    var_a6d924492f448a74 = getdvarfloat(@ "hash_dde8e94220f78c47", self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_172eab5623e71394) ?? 0.6;
    damage *= var_a6d924492f448a74;
  }

  if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(params.sweapon) && isPlayer(params.eattacker)) {
    paplevel = params.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(params.sweapon);

    if(paplevel >= 2) {
      switch (params.sweapon.classname) {
        case #"hash_690c0d6a821b42e":
          damage *= 0.55;
          break;
        case #"hash_fa24dff6bd60a12d":
          damage *= 0.9;
          break;
        case #"hash_6191aaef9f922f96":
          damage *= 0.6;
          break;
      }

      if(paplevel >= 3) {
        if(self._blackboard.var_606bf8ea1f70975d > 0) {
          damage *= 0.9;
        }
      }
    }
  }

  return damage;
}

function private initscriptable() {
  self endon(#"death");
  utility::flag_wait("scriptables_ready");
  utility::waittill_any_timeout(level.framedurationseconds, "post_spawn");
  utility::function_32b24db3127bff40("base", "base_on");
}

function private function_7967b606bd03ebf0(params) {
  var_28e65708aca9bc0e = 7.55;
  var_bf2830e4dbe7e911 = 5;
  params.body forcenetfieldhighlod(1);
  params.body function_dd258a3da9a2b4a1(var_28e65708aca9bc0e);
  var_37ae351672c6ada2 = params.body getcentroid();
  var_9e438df89431f17a = params.body.angles;
  wait var_28e65708aca9bc0e;

  if(isDefined(params.body)) {
    var_8e3f6b62befe7d5c = params.body getcentroid();
    var_b0b2f33c9c77f798 = params.body.angles;

    if(isDefined(var_8e3f6b62befe7d5c) && isDefined(var_b0b2f33c9c77f798)) {
      deathexplosion = spawnscriptable("scriptable_zombie_triton_death_explosion", var_8e3f6b62befe7d5c, var_b0b2f33c9c77f798);
    } else {
      deathexplosion = spawnscriptable("scriptable_zombie_triton_death_explosion", var_37ae351672c6ada2, var_9e438df89431f17a);
    }

    if(isDefined(deathexplosion)) {
      deathexplosion setscriptablepartstate("death", "death");
    }

    params.body delete();
  }

  if(isDefined(deathexplosion)) {
    wait var_bf2830e4dbe7e911;
    deathexplosion setscriptablepartstate("death", "off");
    deathexplosion freescriptable();
  }
}

function function_4f302172b213b4d(taskid, params) {
  if(isDefined(self.spawnorigin) && !self.var_e30ba852102cf5a0) {
    if(self.var_8276841ec402381f == "sprint") {
      var_68728ae7f4c7d185 = 250;
    } else {
      var_68728ae7f4c7d185 = 200;
    }

    if(distancesquared(self.origin, self.spawnorigin) <= squared(var_68728ae7f4c7d185)) {
      if(self.goingToSpawnPoint) {
        self clearbtgoal(2);
        self.goingToSpawnPoint = undefined;
      }

      return anim.success;
    }

    if(!self.goingToSpawnPoint) {
      self setbtgoalpos(2, self.spawnorigin);
      self.goingToSpawnPoint = 1;
      self function_786bb6aa1b76c7ee("goingToSpawnPoint", 1);
      return anim.failure;
    }
  }

  return anim.failure;
}

function function_7fe5ce90cce17e98(taskid, params) {
  if(self getaiblackboarddynamic("triton_disable_move")) {
    return anim.success;
  }

  if(getdvarfloat(@ "hash_86956854eaf68a32", 0) > 0) {
    return anim.success;
  }

  if(!self getaiblackboarddynamic("triton_ran_patrol")) {
    self function_786bb6aa1b76c7ee("triton_ran_patrol", 1);
  }

  var_d4e520db9bfb3a9c = squared(150);
  var_31939aa673b45135 = 500;
  var_803df3ec502db250 = 100;

  if(!isDefined(self.var_d07c2879cd9491fc)) {
    self.var_d07c2879cd9491fc = gettime() + var_31939aa673b45135;
  }

  if(!isDefined(self.var_383f5bf196922b54)) {
    self.var_383f5bf196922b54 = self.origin;
  }

  if(gettime() > self.var_d07c2879cd9491fc) {
    if(distancesquared(self.origin, self.var_383f5bf196922b54) <= var_803df3ec502db250) {
      if(isDefined(self.spawnorigin) && distancesquared(self.origin, self.spawnorigin) > var_d4e520db9bfb3a9c) {
        self setbtgoalpos(2, self.spawnorigin);
        self.var_b37358fd5d7ce07a = self.spawnorigin;
      }
    }

    self.var_d07c2879cd9491fc = gettime() + var_31939aa673b45135;
    self.var_383f5bf196922b54 = self.origin;
    return anim.success;
  }

  if(self.var_c95b69fe681a8af2 && distancesquared(self.origin, self.var_b37358fd5d7ce07a) > var_d4e520db9bfb3a9c) {
    return anim.running;
  } else {
    self.var_c95b69fe681a8af2 = 0;
  }

  self.var_b37358fd5d7ce07a = function_c6861d04ef1fe32c();

  if(!isDefined(self.var_b37358fd5d7ce07a)) {
    if(isDefined(self.spawnorigin) && distancesquared(self.origin, self.spawnorigin) > var_d4e520db9bfb3a9c) {
      self setbtgoalpos(2, self.spawnorigin);
      self.var_b37358fd5d7ce07a = self.spawnorigin;
    }

    return anim.success;
  }

  self setbtgoalpos(2, self.var_b37358fd5d7ce07a);
  self.var_674e8ca4bc7a1981 = 0;
  self.var_c95b69fe681a8af2 = 1;
  return anim.success;
}

function private function_c6861d04ef1fe32c() {
  goal_pos = self getgoalpos();
  var_9681e16ac5bcc83a = asm_bb::bb_movetyperequested("sprint") ? 300 : 600;
  var_9681e16ac5bcc83a = getdvarfloat(@ "hash_8dfc20f9f3e473bd", var_9681e16ac5bcc83a);

  if(isDefined(goal_pos) && self pathdisttogoal() > var_9681e16ac5bcc83a && !self.var_674e8ca4bc7a1981) {
    return;
  }

  goal_pos = function_290f8c14dbc57398(self);

  if(goal_pos == self.origin) {
    self.var_f9a759bcc48cca8f = gettime();
  }

  return goal_pos;
}

function function_290f8c14dbc57398(var_776bac28c7410da, var_cfb5dc6e8df2500f = asm_bb::bb_movetyperequested("sprint") ? 600 : 800) {
  var_cfb5dc6e8df2500f = getdvarfloat(@ "hash_74ca834f822d0b28", var_cfb5dc6e8df2500f);
  var_e1fee39f7ac6f81e = getdvarfloat(@ "hash_8ec367e650f9ed89", 5);
  var_567c8ebab6562c2e = getdvarfloat(@ "hash_a5ed95f4655cfc32", 1);
  var_e6ef1231966449aa = var_776bac28c7410da.origin;
  base_angles = var_776bac28c7410da.angles;
  forward_dir = anglesToForward(base_angles);

  for(b = 0; b < var_567c8ebab6562c2e; b++) {
    trace_results = [];

    for(i = 0; i < 8; i++) {
      if(i == 3 || i == 5) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      test_yaw = base_angles[1] + i * 45;
      var_57a8878354a1a96b = (base_angles[0], test_yaw, base_angles[2]);
      var_b5c649f4f0fa3832 = anglesToForward(var_57a8878354a1a96b);
      check_end = var_e6ef1231966449aa + var_b5c649f4f0fa3832 * var_cfb5dc6e8df2500f;
      var_7e3983c4ec570831 = getclosestpointonnavmesh(check_end, var_776bac28c7410da, 1, 1, 0, 0);

      if(!isDefined(var_7e3983c4ec570831) || distance(var_7e3983c4ec570831, var_e6ef1231966449aa) < 200) {
        trace_results[i] = [var_e6ef1231966449aa, -999999, -999999];
        continue;
      }

      var_59485b1eda8dd255 = distance(var_e6ef1231966449aa, var_7e3983c4ec570831);
      var_f12a7573e8eeca95 = vectordot(forward_dir, var_b5c649f4f0fa3832);
      trace_results[i] = [var_7e3983c4ec570831, var_59485b1eda8dd255, var_f12a7573e8eeca95];
    }

    var_b269b615691928de = arraysort(trace_results, undefined, &function_17d0c9b38758e5a8);
    var_e5eeb207c5f676da = var_e6ef1231966449aa;
    var_6b604a7c81e08b1f = 0;
    var_e989e64ecb1c4f0f = min(var_e1fee39f7ac6f81e, var_b269b615691928de.size);

    while(!var_6b604a7c81e08b1f) {
      var_e3eab751eefd3bd0 = -999999;
      var_77802bd6c1c74983 = -1;

      for(m = 0; m < var_e989e64ecb1c4f0f; m++) {
        var_f12a7573e8eeca95 = var_b269b615691928de[m][2];

        if(var_f12a7573e8eeca95 > var_e3eab751eefd3bd0) {
          var_e3eab751eefd3bd0 = var_f12a7573e8eeca95;
          var_77802bd6c1c74983 = m;
        }
      }

      if(var_77802bd6c1c74983 <= -1) {
        break;
      }

      var_35b8f54c259f8b32 = var_b269b615691928de[var_77802bd6c1c74983][0];
      var_e5eeb207c5f676da = var_35b8f54c259f8b32;
      var_6b604a7c81e08b1f = 1;
    }

    if(!var_6b604a7c81e08b1f || var_e5eeb207c5f676da == var_e6ef1231966449aa) {
      break;
    }

    var_e6ef1231966449aa = var_e5eeb207c5f676da;
  }

  return var_e6ef1231966449aa;
}

function private function_17d0c9b38758e5a8(a, b) {
  return a[1] >= b[1];
}