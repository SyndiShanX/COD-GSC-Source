/*****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\soldier\melee.gsc
*****************************************/

#using scripts\anim\face;
#using scripts\anim\notetracks;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\asm\soldier\death;
#using scripts\common\utility;
#using scripts\common\values;

#namespace melee;

function ischargetoreadycomplete(asmname, statename, tostatename, params) {
  return self.in_melee && self.var_bd31427a8e773e7;
}

function playmeleeanim_chargetoready_distcheck(statename) {
  self endon(statename + "_finished");

  if(self.isdog) {
    var_95979b010c60d2ef = 40000;
  } else {
    var_95979b010c60d2ef = 4900;
  }

  target = asm_bb::bb_getmeleetarget();

  while(true) {
    if(!isDefined(target)) {
      break;
    }

    distsq = distancesquared(self.origin, target.origin);

    if(distsq <= var_95979b010c60d2ef) {
      if(self.in_melee) {
        self.var_bd31427a8e773e7 = 1;
      }

      break;
    }

    wait 0.05;
  }
}

function donotetracks_vsplayer(asmname, statename, optionalhandler) {
  while(true) {
    self waittill(statename, notes);

    if(!isarray(notes)) {
      notes = [notes];
    }

    foreach(note in notes) {
      breturn = handlenotetrack_vsplayer(asmname, statename, note);

      if(breturn) {
        return;
      }

      if(isDefined(optionalhandler)) {
        self[[optionalhandler]](note, statename);
      }
    }
  }
}

function handlenotetrack_vsplayer(asmname, statename, note) {
  switch (note) {
    case #"hash_da2c994ab2c9478c":
      target = asm_bb::bb_getmeleetarget();

      if(isDefined(target)) {
        self function_caf59404500cec3(target);
      }

      break;
    case #"hash_ed49946bfff8e78a":
      return 1;
    case #"hash_23d3b48a2fabf145":
      target = asm_bb::bb_getmeleetarget();

      if(!isDefined(target)) {
        return 1;
      }

      if(!isalive(target)) {
        return 1;
      }

      if(!isDefined(self.enemy) || self.enemy != target) {
        return 1;
      }

      disttotargetsq = distancesquared(target.origin, self.origin);
      stopattackdistsq = 4096;

      if(isDefined(self.meleestopattackdistsq)) {
        stopattackdistsq = self.meleestopattackdistsq;
      }

      if(disttotargetsq > stopattackdistsq) {
        return 1;
      }

      break;
    case #"hash_ceb098150f024a39":
      target = asm_bb::bb_getmeleetarget();
      function_868803d6a9a2f26d(target, 1, undefined, 0);
      break;
    default:
      return notetracks::handlenotetrack(note, statename);
  }
}

function function_868803d6a9a2f26d(target, var_8e1614f2e8188bad, meleedirection, ismeleeswipe) {
  if(!isDefined(target)) {
    return 1;
  }

  if(isalive(target)) {
    if(isPlayer(target)) {
      if(self.meleeignorefinalzdiff) {
        distsq = distance2dsquared(target.origin, self.origin);
      } else {
        distsq = distancesquared(target.origin, self.origin);
      }

      maxdistsq = 4096;

      if(isDefined(self.meleebashmaxdistsq)) {
        maxdistsq = self.meleebashmaxdistsq;
      }

      if(ismeleeswipe || distsq <= maxdistsq) {
        damageoverride = self.meleedamageoverride;
        width = undefined;
        height = undefined;
        meleepower = 30;
        earthquakepower = 0.45;
        earthquakeduration = 0.35;
        shieldactive = isDefined(target.offhandshield) && target.offhandshield.active;

        if(isnullweapon(self.weapon)) {
          damageoverride = self.unarmedmeleedamageoverride;
        }

        if(shieldactive) {
          meleepower = 10;
          earthquakepower = 0.7;
          earthquakeduration = 0.5;
          setsaveddvar(@ "player_meleedamagemultiplier", 0.05);
        }

        if(isDefined(self.meleepoweroverride)) {
          meleepower = self.meleepoweroverride;
        }

        overrideenemy = undefined;
        dist = sqrt(maxdistsq);

        if(ismeleeswipe) {
          overrideenemy = target;
          dist = self.var_d9508f3fef648a65;
        }

        hitent = self melee(meleedirection, damageoverride, dist, width, height, istrue(ismeleeswipe), overrideenemy);

        if(isDefined(hitent)) {
          if(shieldactive && (self.unittype == "soldier" || self.unittype == "juggernaut")) {
            self playSound("ai_melee_vs_shield");
          }

          if(target val::get("shellshock")) {
            if(!self.var_cee263b2e4682fd5) {
              target player_impulse_from_origin(self.origin, meleepower);
            }

            if(!target.var_35bb592368a44ff6) {
              target earthquakeforplayer(0.45, 0.35, target.origin, 1000);
            }

            target playRumbleOnEntity("damage_heavy");

            if(!shieldactive) {
              isonscreen = 0;
              pointstocheck = [self.origin, self getapproxeyepos(), (self.origin + self getapproxeyepos()) / 2];

              foreach(point in pointstocheck) {
                if(isDefined(target worldpointtoscreenpos(point, 55))) {
                  isonscreen = 1;
                  break;
                }
              }

              kickpower = 127;
              blurpower = 0.5;
              blurduration = 0.25;

              if(isonscreen && isDefined(self.var_f38802177d63ee0f)) {
                kickpower = 30;
                target shellshock(self.var_f38802177d63ee0f, 1.25);
              }

              target thread meleeblur(blurpower, blurduration);
              target viewkick(kickpower, self.origin);
            }
          }
        } else if(var_8e1614f2e8188bad) {
          self.nextmeleechecktime = gettime() + randomintrange(1500, 2500);
          self.lastfailedmeleechargetarget = target;
        }

        if(shieldactive) {
          setsaveddvar(@ "player_meleedamagemultiplier", level.playermeleedamagemultiplier_dvar);
        }
      } else if(var_8e1614f2e8188bad) {
        self.nextmeleechecktime = gettime() + randomintrange(1500, 2500);
        self.lastfailedmeleechargetarget = target;
      }

      return;
    }

    self melee();
  }
}

function meleeblur(blurpower, blurduration) {
  self endon(#"death_or_disconnect");
  self notify(#"hash_334280d559d64f26");
  self endon(#"hash_334280d559d64f26");
  self setblurforplayer(blurpower, blurduration);
  wait blurduration;
  self setblurforplayer(0, blurduration);
}

function player_impulse_from_origin(origin, magnitude) {
  if(!self isonground()) {
    magnitude *= 0.1;
  }

  dir = vectorNormalize(self.origin + (0, 0, 45) - origin);
  vel = dir * magnitude * 10;
  self setvelocity(vel);
}

function melee_shouldabortcharge(asmname, statename, tostatename, params) {
  if(!self.in_melee) {
    return true;
  }

  if(self.var_56a5b757af5bed42) {
    return true;
  }

  if(!isDefined(self.meleetarget)) {
    return true;
  }

  if(!isalive(self.meleetarget)) {
    return true;
  }

  if(self.meleetarget.dontmelee) {
    return true;
  }

  return false;
}

function melee_shouldabort(asmname, statename, tostatename, params) {
  if(!self.in_melee) {
    return 1;
  }

  if(self.var_56a5b757af5bed42) {
    if(isDefined(self.var_50adce1c7d83b497)) {
      if(self.var_50adce1c7d83b497) {
        bstop = asm::asm_eventfired(asmname, "melee_stop");

        if(bstop) {
          self.var_b6b6da80049a5eb7 = 1;
        }

        return bstop;
      }
    } else if(self.var_983be2122a272bca) {
      beventfired = asm::asm_eventfired(asmname, "melee_stop");

      if(!beventfired) {
        self.var_50adce1c7d83b497 = 1;
        return 0;
      }
    }

    return 1;
  }

  return 0;
}

function candocovermelee_anim(asmname, statename, tostatename, params) {}

function candomeleeflip_angles(asmname, statename, tostatename, params) {}

function candomeleeflip_anim(asmname, statename, tostatename, params) {}

function candomeleewrestle_angles(asmname, statename, tostatename, params) {}

function candomeleewrestle_anim(asmname, statename, tostatename, params) {}

function candomeleebehind_angles(asmname, statename, tostatename, params) {}

function candomeleebehind_anim(asmname, statename, tostatename, params) {}

function candomeleeanim_internal(meleeanim) {
  target = self.meleetarget;
  targetpos = target.origin;
  targettome = self.origin - targetpos;
  targetangles = vectortoangles(targettome);
  startpos = getstartorigin(targetpos, targetangles, meleeanim);
  self.var_5365a812940e65d5 = getstartangles(targetpos, targetangles, meleeanim)[1];
  target.var_5365a812940e65d5 = targetangles[1];
  return true;
}

function candomeleeanim(tostatename) {}

function melee_validatepoints(startpos, targetpos, nodeangles) {}

function melee_shouldlosersurvive(asmname, statename, tostatename, params) {
  return self.var_82ffc7f8cb67f7b6;
}

function melee_shouldstop(asmname, statename, tostatename, params) {
  return self.var_b6b6da80049a5eb7;
}

function playmeleeanim_chargetoready(asmname, statename, params) {
  self endon(statename + "_finished");
  readyanim = asm::asm_getanim(asmname, statename);
  readyxanim = asm::asm_getxanim(statename, readyanim);
  self aisetanim(statename, readyanim);
  asm::asm_playfacialanim(asmname, statename, readyxanim);
  thread playmeleeanim_chargetoready_distcheck(statename);
  asm::asm_donotetracks(asmname, statename);
}

function playmeleeanim_vsplayer(asmname, statename, params) {
  playmeleeattacksound();
  target = asm_bb::bb_getmeleetarget();

  if(!isDefined(target)) {
    self orientmode("face current");
  } else if(target == self.enemy) {
    self orientmode("face enemy");
  } else {
    self orientmode("face point", target.origin);
  }

  if(self.var_9e3d4d9526fb68dc) {
    self orientmode("face current");
  }

  meleeanim = asm::asm_getanim(asmname, statename);
  asm::asm_fireephemeralevent("melee_attack", "begin");

  if(isDefined(params)) {
    self playSound(params);
  }

  rate = 1;

  if(isDefined(self.var_923fe633c846a279)) {
    rate = self.var_923fe633c846a279;
  } else if(self.unittype == "juggernaut") {
    rate = 1.5;
  }

  self aisetanim(statename, meleeanim, rate);
  self endon(statename + "_finished");
  donotetracks_vsplayer(asmname, statename, asm::asm_getnotehandler(asmname, statename));
  asm::asm_fireevent(asmname, "end");
}

function playmeleeattacksound() {
  if(!isDefined(self.a.nextmeleeattacksound)) {
    self.a.nextmeleeattacksound = 0;
  }

  if(isPlayer(self.enemy) || randomint(3) == 0) {
    if(gettime() > self.a.nextmeleeattacksound) {
      face::saygenericdialogue("meleeattack");
      self.a.nextmeleeattacksound = gettime() + 8000;
    }
  }
}

function playmeleechargesound() {
  if(!isDefined(self.a.nextmeleechargesound)) {
    self.a.nextmeleechargesound = 0;
  }

  if(isPlayer(self.enemy) || randomint(3) == 0) {
    if(gettime() > self.a.nextmeleechargesound) {
      face::saygenericdialogue("meleecharge");
      self.a.nextmeleechargesound = gettime() + 8000;
    }
  }
}

function playmeleechargeanim(asmname, statename, params) {
  playmeleechargesound();
  self.var_4ff0a015a19a428e = 1;
  self.var_2d4dd3f57eb8b4ed = 1;
  asm::function_b7619cbe4e9abaf4(asmname, statename, self.moveplaybackrate);
}

function on_execution_begin(asmname, statename, params) {
  if(self.bhasriotshieldattached) {
    death::detachriotshield(1);
  }

  distfromcenter = 40;
  halfheight = 40;
  self function_1e7b05aee4b81c2c(0);
  otherguy = self getexecutionpartner();

  if(isDefined(otherguy)) {
    assert(isPlayer(otherguy), "<dev string:x24>");
    pos = (self.origin + otherguy.origin) * 0.5;
    level thread execution_obstacle(pos, distfromcenter, halfheight);
  }
}

function execution_obstacle(pos, distfromcenter, halfheight) {
  zeroangles = (0, 0, 0);
  obstacleid = createnavbadplacebyshape(pos, zeroangles, 6, distfromcenter, halfheight);
  wait 3;
  destroynavobstacle(obstacleid);
}

function function_67f0be66e0a19b06(note, flagname) {
  if(!isDefined(self.var_d9508f3fef648a65)) {
    self.var_d9508f3fef648a65 = 64;
  }

  if(!isDefined(self.var_65e6ddbb9daa53a3)) {
    self.var_65e6ddbb9daa53a3 = 45;
  }

  players = utility::function_f754506ecfae9afb(self.origin, self.var_d9508f3fef648a65, undefined, 100);
  fwd = anglesToForward(self.angles);

  foreach(player in players) {
    toplayer = player.origin - self.origin;

    if(abs(vectordot2(toplayer, fwd)) > cos(self.var_65e6ddbb9daa53a3)) {
      function_868803d6a9a2f26d(player, 0, undefined, 1);
    }
  }
}