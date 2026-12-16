/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4512042d85a380ca.gsc
**********************************************/

#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\scripted_widgets;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\supers;

#namespace specialty_special_target_info;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  bundle = level.perkbundles["specialty_engineer_minimap"];

  if(!bundle) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_special_target_info", &function_68cc1328585f74b4, &function_cc417767af658ac3);
  }

  level.var_62461e178f2b4f02 = bundle.var_62461e178f2b4f02 ?? 1;
  level.var_522c3521601d2336 = squared(level.var_62461e178f2b4f02);
  level.var_f29127b7adc37bad = bundle.var_f29127b7adc37bad ?? 1;
  level.var_a22423ba2d528ff1 = squared(level.var_f29127b7adc37bad);
  level.var_5b0c229e72eb2634 = cos(bundle.var_ee28aead8b5d729c ?? 1);
  level.var_60e09e74c8c6384c = (bundle.var_96fae71799931040 ?? 0.5) * 1000;
  level.var_fd017426e0dec098 = ["equip_combataxe", "equip_semtex", "equip_bunkerbuster", "equip_frag", "equip_thermobaric_grenade", "equip_flash", "equip_concussion", "equip_smoke", "equip_gas_grenade", "equip_emp", "equip_cluster_grenade", "equip_chakram"];
  level.var_578877120b871600 = ["drone_formation_swarm", "napalm_strike"];
  level.var_d8e5e13e0a2b3f02 = [];

  foreach(struct in bundle.var_d8e5e13e0a2b3f02) {
    level.var_d8e5e13e0a2b3f02[struct.ref] = struct.value;
  }
}

function private function_68cc1328585f74b4() {
  thread function_b9a94dfeeb77400a();
  callback::add(#"player_death", &onplayerdeath);
}

function private function_cc417767af658ac3() {
  self notify(#"hash_d5b78bdf77190c6c");
  callback::remove(#"player_death", &onplayerdeath);
}

function private function_b9a94dfeeb77400a() {
  self notify(#"hash_3b35f48b9459b675");
  self endon(#"hash_3b35f48b9459b675");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect", #"hash_d5b78bdf77190c6c");
  var_c6518c0a61c66918 = 0;
  var_857f3b6ff789228a = undefined;
  var_fbd29a640549c622 = undefined;
  var_21ab3e1da5d2111e = undefined;
  var_c9633e9e00e66556 = 0;
  prevtarget = undefined;
  besttarget = undefined;
  var_252ae8f58fc536a4 = undefined;
  var_911c5c007c7cf79c = level.perkbundles["specialty_engineer_minimap"].var_b35c27567be4cf99;

  while(true) {
    debug = getdvarint(@ "hash_a810c3fdfc6ab84", 0);

    prevtarget = besttarget;
    besttarget = undefined;
    var_f96432e53b73a5bc = var_911c5c007c7cf79c ? self adsButtonPressed() : 1;

    if(var_f96432e53b73a5bc) {
      potentialtargets = function_601e774b5e836df6();
    } else {
      potentialtargets = undefined;
    }

    if(var_f96432e53b73a5bc && potentialtargets.size) {
      var_4cd6ab94aaff14dc = -1;
      playerangles = self getplayerangles();
      var_d1654597ffc393e1 = anglesToForward(playerangles);
      playereye = self getEye();
      playerorigin = self.origin;

      foreach(target in potentialtargets) {
        if(target.team == self.team) {
          continue;
        }

        if(!target.superref && !target.equipmentref && !target.streakinfo && !target.juggcontext) {
          continue;
        }

        targetorigin = target.origin;
        ref = target.streakinfo.streakname ?? target.juggcontext.streakinfo.streakname ?? target.superref ?? target.equipmentref;

        if(level.var_d8e5e13e0a2b3f02[ref]) {
          verticaloffset = level.var_d8e5e13e0a2b3f02[ref];
          targetorigin += (0, 0, verticaloffset);
        }

        if(getdvarint(@ "hash_4b38882f1e56ced", 0)) {
          sphere(target.origin, 10, (1, 0, 0), 0, 10);

          if(targetorigin != target.origin) {
            sphere(targetorigin, 10, (0, 1, 0), 0, 10);
          }
        }

        if(!withinfov(playereye, playerangles, targetorigin, level.var_5b0c229e72eb2634)) {
          continue;
        }

        totarget = targetorigin - playerorigin;

        if(target.streakinfo) {
          if(target.isairkillstreak) {
            if(lengthsquared(totarget) >= level.var_a22423ba2d528ff1) {
              continue;
            }
          } else if(lengthsquared(totarget) >= level.var_522c3521601d2336) {
            continue;
          }

          if(arraycontains(level.var_578877120b871600, target.streakinfo.streakname ?? "")) {
            continue;
          }
        } else if(target.juggcontext) {
          if(lengthsquared(totarget) >= level.var_522c3521601d2336) {
            continue;
          }
        } else if(target.equipmentref) {
          if(arraycontains(level.var_fd017426e0dec098, target.equipmentref)) {
            continue;
          }
        }

        var_d606f69724b95c4d = vectorNormalize(totarget);
        var_d5ebf497249afbdd = vectordot(var_d1654597ffc393e1, var_d606f69724b95c4d);

        if(debug) {
          switch (debug) {
            case 1:
              print3d(targetorigin, "<dev string:x24>" + var_d5ebf497249afbdd, (1, 0, 0), 1, 1, 1, 1);
              break;
            default:
              break;
          }
        }

        if(var_d5ebf497249afbdd > var_4cd6ab94aaff14dc) {
          besttarget = target;
          var_4cd6ab94aaff14dc = var_d5ebf497249afbdd;
        }
      }
    }

    if(besttarget && var_f96432e53b73a5bc) {
      function_781ee6cab2be5f57(debug, besttarget);

      currtime = gettime();

      if(prevtarget != besttarget || !isDefined(var_252ae8f58fc536a4)) {
        var_252ae8f58fc536a4 = currtime;
        lockedOn = 0;
      } else if(currtime - var_252ae8f58fc536a4 < level.var_60e09e74c8c6384c) {
        lockedOn = 0;
      } else {
        lockedOn = 1;
      }

      if(!lockedOn) {
        if(var_c9633e9e00e66556) {
          if(var_fbd29a640549c622) {
            scripted_widgets::anchored_remove(var_fbd29a640549c622, "specialty_special_target_info");
          }

          var_c9633e9e00e66556 = 0;
        }

        if(self.var_d4c9070e465d2506) {
          outline::outlinedisable(self.var_d4c9070e465d2506, var_fbd29a640549c622);
          self.var_d4c9070e465d2506 = undefined;
        }

        wait 0.1;
        continue;
      }

      var_94de056663f5d48e = besttarget getentitynumber();

      if(var_94de056663f5d48e != var_857f3b6ff789228a) {
        self setclientomnvar(o "ui_special_target_info_entnum", var_94de056663f5d48e);
        var_857f3b6ff789228a = var_94de056663f5d48e;

        if(var_c9633e9e00e66556) {
          if(var_fbd29a640549c622) {
            scripted_widgets::anchored_remove(var_fbd29a640549c622, "specialty_special_target_info");
          }

          var_c9633e9e00e66556 = 0;
        }

        if(self.var_d4c9070e465d2506) {
          outline::outlinedisable(self.var_d4c9070e465d2506, var_fbd29a640549c622);
          self.var_d4c9070e465d2506 = undefined;
        }

        var_fbd29a640549c622 = besttarget;
        self.var_8a07e491476f6970 = var_fbd29a640549c622;
      }

      if(!var_c9633e9e00e66556) {
        scripted_widgets::anchored_add(var_fbd29a640549c622, "specialty_special_target_info", "scripted_widget_special_target_info", "scripted_widget_bounding_box_clamped");
        scripted_widgets::anchored_set_state(var_fbd29a640549c622, "specialty_special_target_info", "Show");
        var_c9633e9e00e66556 = 1;
      }

      var_bc5d7435cc03331 = 1;

      if(!self.var_d4c9070e465d2506) {
        self.var_d4c9070e465d2506 = outline::outlineenableforplayer(besttarget, self, "sat_special_target_info", "perk");
      }

      lifetimeendtime = besttarget.lifetimeendtime ?? besttarget.juggcontext.lifetimeendtime;

      if(lifetimeendtime > 0) {
        if(lifetimeendtime != var_21ab3e1da5d2111e) {
          var_21ab3e1da5d2111e = lifetimeendtime;
        }

        var_bc5d7435cc03331 = 0;
        self setclientomnvar(o "ui_special_target_info_duration_timer", int(max(var_21ab3e1da5d2111e - currtime, 0)));
      } else if(var_21ab3e1da5d2111e != 0) {
        self setclientomnvar(o "ui_special_target_info_duration_timer", 0);
        var_21ab3e1da5d2111e = 0;
      }

      if(besttarget.superref || besttarget.equipmentref) {
        self setclientomnvar(o "ui_special_target_info_health_percentage_toggle", 0);
      } else if((besttarget.damagetaken || besttarget.currenthealth || besttarget.health) && besttarget.maxhealth) {
        if(besttarget.damagetaken) {
          currenthealth = besttarget.maxhealth - besttarget.damagetaken;
        } else {
          currenthealth = besttarget.currenthealth ?? besttarget.health;
        }

        healthratio = currenthealth / besttarget.maxhealth;
        var_c274873eab0b16 = int(clamp(healthratio * 100, 0, 100));
        self setclientomnvar(o "ui_special_target_info_health_percentage", var_c274873eab0b16);
        self setclientomnvar(o "ui_special_target_info_health_percentage_toggle", 1);
        var_bc5d7435cc03331 = 0;
      }

      if(besttarget.superref) {
        if(besttarget.bundle.var_c7709714d768097c && besttarget.owner supers_mp::function_d45945781d29204a(besttarget.superref, besttarget.bundle.var_c7709714d768097c)) {
          self setclientomnvar(o "ui_special_target_info_is_overclocked", 1);
          var_bc5d7435cc03331 = 0;
        } else if(besttarget.bundle.var_e36b84555e7df1d3 && besttarget.owner supers_mp::function_d45945781d29204a(besttarget.superref, besttarget.bundle.var_e36b84555e7df1d3)) {
          self setclientomnvar(o "ui_special_target_info_is_overclocked", 1);
          var_bc5d7435cc03331 = 0;
        } else {
          self setclientomnvar(o "ui_special_target_info_is_overclocked", 0);
        }
      } else if(besttarget.equipmentref) {
        if(besttarget.var_f468780bc04d014a) {
          if(besttarget.bundle.var_c7709714d768097c && besttarget.owner equipment_mp::function_e6b75548c2c3c6cf(besttarget.equipmentref, besttarget.bundle.var_c7709714d768097c)) {
            self setclientomnvar(o "ui_special_target_info_is_overclocked", 1);
            var_bc5d7435cc03331 = 0;
          }

          if(besttarget.bundle.var_e36b84555e7df1d3 && besttarget.owner equipment_mp::function_e6b75548c2c3c6cf(besttarget.equipmentref, besttarget.bundle.var_e36b84555e7df1d3)) {
            self setclientomnvar(o "ui_special_target_info_is_overclocked", 1);
            var_bc5d7435cc03331 = 0;
          }
        }
      } else if(besttarget.streakinfo || besttarget.juggcontext.streakinfo) {
        self setclientomnvar(o "ui_special_target_info_is_overclocked", (besttarget.streakinfo.bundle.var_f088013d20169bf3 ?? #"none") != #"none");
        bundle = besttarget.streakinfo.bundle ?? besttarget.juggcontext.streakinfo.bundle;

        if((bundle.var_f088013d20169bf3 ?? #"none") == #"none") {
          self setclientomnvar(o "ui_special_target_info_is_overclocked", 0);
        } else {
          self setclientomnvar(o "ui_special_target_info_is_overclocked", 1);
          var_bc5d7435cc03331 = 0;
        }
      }

      if(besttarget.var_30656af96b2ac2a4.size > 0) {
        self setclientomnvar(o "ui_special_target_info_is_buffed_by_combat_link", 1);
        var_bc5d7435cc03331 = 0;
      } else {
        self setclientomnvar(o "ui_special_target_info_is_buffed_by_combat_link", 0);
      }

      targetdist = length(besttarget.origin - playerorigin);
      self setclientomnvar(o "ui_special_target_info_dist", targetdist);

      if(var_c6518c0a61c66918) {
        var_c6518c0a61c66918 = 0;
      }

      if(var_c9633e9e00e66556 && var_bc5d7435cc03331) {
        var_c9633e9e00e66556 = 0;
        scripted_widgets::anchored_remove(var_fbd29a640549c622, "specialty_special_target_info");
      }
    } else {
      var_252ae8f58fc536a4 = undefined;

      if(!var_c6518c0a61c66918) {
        self setclientomnvar(o "ui_special_target_info_entnum", 2047);
        var_857f3b6ff789228a = 2047;
        self setclientomnvar(o "ui_special_target_info_is_overclocked", 0);
        self setclientomnvar(o "ui_special_target_info_is_buffed_by_combat_link", 0);
        self setclientomnvar(o "ui_special_target_info_duration_timer", 0);
        var_21ab3e1da5d2111e = 0;
        self setclientomnvar(o "ui_special_target_info_health_percentage", 0);
        self setclientomnvar(o "ui_special_target_info_dist", 0);

        if(var_c9633e9e00e66556) {
          if(var_fbd29a640549c622) {
            scripted_widgets::anchored_remove(var_fbd29a640549c622, "specialty_special_target_info");
          }

          var_c9633e9e00e66556 = 0;
        }

        if(self.var_d4c9070e465d2506) {
          outline::outlinedisable(self.var_d4c9070e465d2506, var_fbd29a640549c622);
          self.var_d4c9070e465d2506 = undefined;
        }

        var_fbd29a640549c622 = undefined;
        self.var_8a07e491476f6970 = undefined;
        var_c6518c0a61c66918 = 1;
      }
    }

    if(debug) {
      waitframe();
      continue;
    }

    wait 0.1;
  }
}

function private function_601e774b5e836df6() {
  partition = function_dd14d136bd635c56();
  var_f379ad68c32ddaa6 = [];
  var_e0804f6f6e8df13e = partition utility::function_92fef8fe5211a388(self.origin);

  foreach(array in var_e0804f6f6e8df13e) {
    var_f379ad68c32ddaa6 = arraycombine(var_f379ad68c32ddaa6, array);
  }

  var_f379ad68c32ddaa6 = arraycombine(var_f379ad68c32ddaa6, level.activekillstreaks);
  return var_f379ad68c32ddaa6;
}

function private function_dd14d136bd635c56() {
  if(level.var_e52ad86d834caebe == gettime()) {
    return level.var_2b8761a2aabfcf2a;
  }

  return function_358c15a49caed11a();
}

function private function_358c15a49caed11a() {
  var_f972b164b6f08612 = function_be0dd53539a68b65(level.grenades, level.missiles, weapon::function_3aafcaf7ff6dea9e());
  level.var_2b8761a2aabfcf2a = utility::create_partition(var_f972b164b6f08612, level.var_62461e178f2b4f02, 1);
  level.var_e52ad86d834caebe = gettime();
  return level.var_2b8761a2aabfcf2a;
}

function private onplayerdeath(params) {
  self setclientomnvar(o "ui_special_target_info_entnum", 2047);
  self setclientomnvar(o "ui_special_target_info_is_overclocked", 0);
  self setclientomnvar(o "ui_special_target_info_is_buffed_by_combat_link", 0);
  self setclientomnvar(o "ui_special_target_info_duration_timer", 0);
  self setclientomnvar(o "ui_special_target_info_health_percentage", 0);
  self setclientomnvar(o "ui_special_target_info_dist", 0);

  if(self.var_8a07e491476f6970) {
    if(self.var_d4c9070e465d2506) {
      outline::outlinedisable(self.var_d4c9070e465d2506, self.var_8a07e491476f6970);
      self.var_d4c9070e465d2506 = undefined;
    }

    scripted_widgets::anchored_remove(self.var_8a07e491476f6970, "specialty_special_target_info");
    self.var_8a07e491476f6970 = undefined;
  }
}

function private function_781ee6cab2be5f57(debug, besttarget) {
  if(debug) {
    sphere(besttarget.origin + (0, 0, 20), 10, (1, 0.5, 0));

    switch (debug) {
      case 2:
        print3d(besttarget.origin, "<dev string:x2a>" + self getclientomnvar("<dev string:x33>"), (1, 0, 0), 1, 1, 1, 1);
        break;
      case 3:
        print3d(besttarget.origin, "<dev string:x51>" + self getclientomnvar("<dev string:x5b>"), (1, 0, 0), 1, 1, 1, 1);
        break;
      case 4:
        print3d(besttarget.origin, "<dev string:x81>" + self getclientomnvar("<dev string:x8a>") + "<dev string:xb3>", (1, 0, 0), 1, 1, 1, 1);
        break;
      case 5:
        print3d(besttarget.origin, self getclientomnvar("<dev string:xb5>") == 0 ? "<dev string:xdb>" : "<dev string:xeb>", (1, 0, 0), 1, 1, 1, 1);
        break;
      case 6:
        print3d(besttarget.origin, self getclientomnvar("<dev string:xf7>") == 0 ? "<dev string:x127>" : "<dev string:x130>", (1, 0, 0), 1, 1, 1, 1);
        break;
      default:
        break;
    }
  }
}

# /