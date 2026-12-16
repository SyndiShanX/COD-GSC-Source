/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\shared\sp\utility.gsc
*********************************************/

#using scripts\asm\asm;
#using scripts\asm\shared\utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\sp\art;

#namespace utility;

function loopanimfortime(asmname, statename, params) {
  self endon(statename + "_finished");
  self endon(#"terminate_ai_threads");
  endevent = "loop_end";
  t = 2;

  if(isarray(params)) {
    if(params.size > 0) {
      t = params[0];
    }

    if(params.size > 1) {
      endevent = params[1];
    }
  } else {
    t = params;
  }

  thread asm::function_b7619cbe4e9abaf4(asmname, statename, 1);
  wait t;
  asm::asm_fireevent(asmname, endevent);
}

function loopanimfortime_blendspace(asmname, statename, params) {
  self endon(statename + "_finished");
  endevent = "loop_end";
  t = 2;

  if(isarray(params)) {
    if(params.size > 0) {
      t = params[0];
    }

    if(params.size > 1) {
      endevent = params[1];
    }
  } else {
    t = params;
  }

  blankindex = asm::asm_lookupanimfromalias(statename, "blank");
  self aisetanim(statename, blankindex);
  thread function_7856ebb27be186dc(asmname, statename);
  wait t;
  asm::asm_fireevent(asmname, endevent);
}

function function_7856ebb27be186dc(asmname, statename) {
  self endon(statename + "_finished");

  while(true) {
    asm::asm_donotetracks(asmname, statename);
  }
}

function function_c58ef9d5cf27835e(asmname, statename, params) {
  animid = asm::asm_getanim(asmname, statename, params);
  xanim = asm::asm_getxanim(statename, animid);
  self setflaggedanimknob(statename, xanim, 1, 0.2, 1);
  thread function_7856ebb27be186dc(asmname, statename);
}

function function_76c24566517bcb2f(asmname, statename, params) {
  self endon(statename + "_finished");
  endevent = "loop_end";
  t = 2;

  if(isarray(params)) {
    if(params.size > 0) {
      t = params[0];
    }

    if(params.size > 1) {
      endevent = params[1];
    }
  } else {
    t = params;
  }

  animid = asm::asm_getanim(asmname, statename);
  xanim = asm::asm_getxanim(statename, animid);
  self setanimknob(xanim, 1, 0.2, 1);
  thread function_7856ebb27be186dc(asmname, statename);
  wait t;
  asm::asm_fireevent(asmname, endevent);
}

function handlenotetrack(note, flagname) {
  switch (note) {
    case #"hash_3f80c02caeb2ec99":
      asm::asm_setupaim(undefined, flagname, 0.3);
      break;
  }
}

function asm_powerdown() {
  self.bpowerdown = 1;
}

function asm_powerup() {
  self.bpowerdown = undefined;
}

function wantstocrouch() {
  return self.currentpose == "crouch";
}

function arrivalhack_emptywait() {
  self waittill(self.a.arrivalasmstatename + "_finished");
}

function animscriptedactor(anime, anim_string, org, animangles, anim_flag, dont_clear) {
  if(isstring(anim_flag)) {
    ent_flag_set(anim_flag);
  }

  callback_name = anime + "_animscripted";
  callback::callback(callback_name);
  self animmode("noclip");
  self orientmode("face angle", self.angles[1]);
  asm::asm_clearfacialanim();
  asm::function_48f01027f17c6d8("animscripted", anime);
  self notify(anim_string, "end");

  if(isstring(anim_flag)) {
    ent_flag_clear(anim_flag);
  }
}

function delayslowmotion(delay, start, end, time) {
  level.player endon(#"meleegrab_interupt");
  level.player endon(#"crawlmeleegrab_interrupt");
  wait delay;
  setslowmotion(start, end, time);
}

function delaymodifybasefov(delay, fov, time) {
  level.player endon(#"meleegrab_interupt");
  level.player endon(#"crawlmeleegrab_interrupt");
  wait delay;
  level.player modifybasefov(fov, time);
}

function delayenabledof(delay, nearstart, nearend, nearblur, farstart, farend, farblur, time) {
  level.player endon(#"meleegrab_interupt");
  level.player endon(#"crawlmeleegrab_interrupt");
  wait delay;
  art::dof_enable_script(nearstart, nearend, nearblur, farstart, farend, farblur, time);
}

function delaydisabledof(delay) {
  level.player endon(#"meleegrab_interupt");
  level.player endon(#"crawlmeleegrab_interrupt");
  wait delay;
  art::dof_disable_script(0.5);
}

#using_animtree("player");

function spawnplayerrig() {
  player_rig = spawn("script_model", level.player.origin);
  player_rig.root = % root;
  player_rig setModel("viewmodel_base_viewhands_iw7");
  player_rig useanimtree(#animtree);
  player_rig hide();
  return player_rig;
}

function playergrabbed(type) {
  level.player val::set("PlayerGrabbed", "action_slot_weapon", 0);

  if(!isDefined(type)) {
    level.player disableweapons();
    level.player disableusability();
    level.player allowstand(1);
    level.player allowcrouch(0);
    level.player allowprone(0);
  } else if(type == "seeker") {
    level.player disableweapons();
    level.player allowstand(1);
    level.player allowcrouch(0);
    level.player allowprone(0);
  } else if(type == "crawlmelee") {
    level.player disableusability();
    level.player allowstand(0);
    level.player allowcrouch(1);
    level.player allowprone(0);
  }

  level.player allowoffhandshieldweapons(0);
  level.player enableslowaim(0.2, 0.5);
}

function playerletgo() {
  level.player allowstand(1);
  level.player allowcrouch(1);
  level.player allowprone(1);
  level.player enableweapons();
  level.player allowoffhandshieldweapons(1);
  level.player disableslowaim();
  level.player enableusability();
  level.player val::reset_all("PlayerGrabbed");
}

function playerhealth() {
  self endon(#"death");
  wait 0.2;
  time = 3;
  timer = gettime() + time * 1000;
  self.health_overlay.alpha += (1 - level.player.health_overlay.alpha) * 0.8;
  self.health_overlay fadeovertime(3);
  self.health_overlay.alpha = 0;

  while(gettime() < timer) {
    if(self.health <= 0) {
      return;
    }

    if(isDefined(self.disable_breathing_sound) && self.disable_breathing_sound) {
      continue;
    }

    if(isDefined(level.gameskill_breath_func)) {
      [[level.gameskill_breath_func]]("breathing_hurt");
    } else {
      self playlocalsound("breathing_hurt");
    }

    breathing_time = 0.1;
    wait breathing_time + randomfloat(0.8);
  }
}

function meleegrab_common() {
  self.hackable = 0;
  self.bmeleeinprogress = 1;
  InvalidOpCode(0x97);
}

function meleegrab_counterinput(animtime) {
  level.player endon(#"meleegrab_interupt");
  level.player endon(#"hash_d133506cca2a7dbd");
  countertime = 0.5;
  time = gettime();
  start_delay = animtime - countertime;
  start_time = time + start_delay * 1000;
  end_delay = animtime;
  end_time = time + end_delay * 1000;
  thread meleegrab_slowmo(start_delay, end_delay);
  thread meleegrab_counterhint(start_delay, countertime);

  while(playercounterpress()) {
    wait 0.05;
  }

  for(;;) {
    time = gettime();

    if(time >= end_time) {
      break;
    }

    if(playercounterpress()) {
      if(time > start_time && time < end_time) {
        if(isDefined(self.melee.meleecounterhint)) {
          level.player thread counterhintdestroy(0.1);
        }

        self.melee.countersuccess = 1;
        level.player notify(#"bt_meleegrab_slowmo");
        return;
      }
    }

    wait 0.05;
  }

  level.player notify(#"bt_meleegrab_slowmo");
}

function meleegrab_slowmo(start_delay, end_delay) {
  level.player endon(#"meleegrab_interupt");
  wait start_delay;
  setslowmotion(1, 0.3, 0.1);

  if(!isDefined(self.melee.countersuccess)) {
    level.player waittill(#"bt_meleegrab_slowmo");
  } else {
    wait 0.05;
  }

  setslowmotion(0.2, 1, 0.05);
}

function playercounterpress() {
  return isalive(level.player) && level.player meleeButtonPressed();
}

function meleegrab_counterhint(delay, presstime) {
  level.player endon(#"meleegrab_interupt");
  growtime = 0.2;
  post_growtime = 0.3;
  wait delay - growtime - 0.05;

  if(isDefined(self.melee.meleecounterhint)) {
    self.melee.meleecounterhint destroy();
  }

  self.melee.meleecounterhint = newclienthudelem(level.player);
  self.melee.meleecounterhint.color = (1, 1, 1);
  self.melee.meleecounterhint settext(&"script_platform/hint_melee_counter");
  self.melee.meleecounterhint.x = 0;
  self.melee.meleecounterhint.y = 20;
  self.melee.meleecounterhint.alignx = "center";
  self.melee.meleecounterhint.aligny = "middle";
  self.melee.meleecounterhint.horzalign = "center";
  self.melee.meleecounterhint.vertalign = "middle";
  self.melee.meleecounterhint.foreground = 1;
  self.melee.meleecounterhint.alpha = 0;
  self.melee.meleecounterhint.fontscale = 0.5;
  self.melee.meleecounterhint.hidewhendead = 1;
  self.melee.meleecounterhint.sort = -1;
  self.melee.meleecounterhint endon(#"death");
  self.melee.meleecounterhint fadeovertime(growtime);
  self.melee.meleecounterhint changefontscaleovertime(growtime);
  self.melee.meleecounterhint.fontscale = 1.3;
  self.melee.meleecounterhint.alpha = 1;
  wait growtime;

  if(!isDefined(self.melee.meleecounterhint)) {
    return;
  }

  self.melee.meleecounterhint fadeovertime(post_growtime);
  self.melee.meleecounterhint changefontscaleovertime(post_growtime);
  self.melee.meleecounterhint.fontscale = 1.2;
}

function meleeset(asmname, statename, params) {
  return isDefined(level.player.melee.countersuccess);
}

function meleecountered(asmname, statename, params) {
  return isDefined(level.player.melee.countersuccess) && level.player.melee.countersuccess;
}

function meleecounteredfailed(asmname, statename, params) {
  return isDefined(level.player.melee.countersuccess) && !level.player.melee.countersuccess;
}

function counterhintdestroy(fade) {
  if(isDefined(fade)) {
    level.player.melee.meleecounterhint fadeovertime(fade);
    level.player.melee.meleecounterhint changefontscaleovertime(fade);
    level.player.melee.meleecounterhint.fontscale = 2;
    level.player.melee.meleecounterhint.alpha = 0;
    wait fade;
  }

  if(level.player.in_melee && isDefined(level.player.melee.meleecounterhint)) {
    level.player.melee.meleecounterhint destroy();
  }
}

function function_fabd5e7657d842c7(asmname) {
  wait 1;
  ai_array = getaiarray();
  assert(ai_array.size > 0);
  my_ai = ai_array[0];
  asm = anim.asm[asmname];

  foreach(statename, state in asm.states) {
    if(!isDefined(state.flags) || !(arraycontains(state.flags, "<dev string:x24>") || arraycontains(state.flags, "<dev string:x31>"))) {
      continue;
    }

    println("<dev string:x35>" + statename + "<dev string:x48>");
  }
}

function function_b63ff545e590ee64(asmname, archetypename) {
  var_6a04752d0315cd76 = asmdevgetallnotetrackaimstates(asmname);

  foreach(statename in var_6a04752d0315cd76) {
    if(issubstr(statename, "<dev string:x5e>")) {
      continue;
    }

    aliases = archetypegetaliases(archetypename, statename);
    assert(isDefined(aliases), "<dev string:x66>" + statename + "<dev string:x8b>" + archetypename);

    foreach(alias in aliases) {
      if(issubstr(alias, "<dev string:x31>") || issubstr(alias, "<dev string:x94>") || issubstr(alias, "<dev string:x9c>")) {
        continue;
      }

      anims = asm::asm_getallanimsforalias(archetypename, statename, alias);

      if(!isDefined(anims)) {
        continue;
      }

      foreach(xanim in anims) {
        function_393f7331e6b5ac05(asmname, statename, xanim, "<dev string:xa1>");
      }
    }
  }
}

function function_1928afd33824b5a2(asmname, arcname) {
  allstates = asmdevgetallstates(asmname);
  numstates = allstates.size;

  for(istate = 0; istate < numstates; istate++) {
    if(!isDefined(self asmgetfacialstate(asmname, allstates[istate]))) {
      println(asmname + "<dev string:xab>" + allstates[istate]);
    }
  }
}

function function_452af855f21e6412(asmname, archetypename) {
  wait 1;
  ai_array = getaiarray();
  assert(ai_array.size > 0);
  my_ai = ai_array[0];
  asm = anim.asm[asmname];

  foreach(statename, state in asm.states) {
    if(!issubstr(statename, "<dev string:xbe>")) {
      continue;
    }

    aliases = archetypegetaliases(archetypename, statename);

    if(!isDefined(aliases) || aliases.size == 0) {
      continue;
    }

    foreach(alias in aliases) {
      if(issubstr(alias, "<dev string:x31>") || issubstr(alias, "<dev string:x94>") || issubstr(alias, "<dev string:x9c>")) {
        continue;
      }

      anim_array = undefined;
      animstruct = archetypegetalias(archetypename, statename, alias);

      if(isDefined(animstruct)) {
        if(!isarray(animstruct.anims)) {
          anim_array[0] = animstruct.anims;
        } else {
          anim_array = animstruct.anims;
        }
      }

      animstruct = archetypegetalias(archetypename, statename, alias);

      if(isDefined(animstruct)) {
        if(!isarray(animstruct.anims)) {
          anim_array[anim_array.size] = animstruct.anims;
        } else {
          anim_array = arraycombineunique(anim_array, animstruct.anims);
        }
      }

      if(!isDefined(anim_array) || anim_array.size == 0) {
        println("<dev string:xc4>" + statename + "<dev string:xcb>" + alias + "<dev string:xd3>");
        continue;
      }

      foreach(anime in anim_array) {
        times = getnotetracktimes(anime, "<dev string:xee>");

        if(!isDefined(times) || times.size == 0) {
          println(string(anime) + "<dev string:xfc>");
          continue;
        }

        animlength = getanimlength(anime);
        maxtime = (animlength - 0.1) / animlength;

        if(times[0] > maxtime) {
          println(string(anime) + "<dev string:x127>");
        }
      }
    }
  }
}

function function_fa76b3dbe5acd610(asmname, archetypename) {
  wait 1;
  ai_array = getaiarray();
  assert(ai_array.size > 0);
  my_ai = ai_array[0];
  asm = anim.asm[asmname];

  foreach(statename, state in asm.states) {
    if(issubstr(statename, "<dev string:x168>")) {
      continue;
    }

    var_60c13eed4b258b36 = issubstr(statename, "<dev string:x170>");
    var_94edc6d3737b4556 = issubstr(statename, "<dev string:x175>") && !issubstr(statename, "<dev string:x17d>");
    var_38b9dc358659a409 = issubstr(statename, "<dev string:x184>") && !issubstr(statename, "<dev string:x17d>");

    if(issubstr(statename, "<dev string:x189>") && !var_60c13eed4b258b36) {
      continue;
    }

    if(!var_60c13eed4b258b36 && !var_94edc6d3737b4556 && !var_38b9dc358659a409) {
      continue;
    }

    aliases = archetypegetaliases(archetypename, statename);

    if(!isDefined(aliases) || aliases.size == 0) {
      continue;
    }

    foreach(alias in aliases) {
      if(issubstr(alias, "<dev string:x31>") || issubstr(alias, "<dev string:x94>") || issubstr(alias, "<dev string:x9c>")) {
        continue;
      }

      if((var_94edc6d3737b4556 || var_38b9dc358659a409) && !(issubstr(alias, "<dev string:x191>") || issubstr(alias, "<dev string:x193>") || issubstr(alias, "<dev string:x195>"))) {
        continue;
      }

      if(var_60c13eed4b258b36 && issubstr(alias, "<dev string:x184>")) {
        continue;
      }

      anim_array = undefined;
      animstruct = archetypegetalias(archetypename, statename, alias);

      if(isDefined(animstruct)) {
        if(!isarray(animstruct.anims)) {
          anim_array[0] = animstruct.anims;
        } else {
          anim_array = animstruct.anims;
        }
      }

      animstruct = archetypegetalias(archetypename, statename, alias);

      if(isDefined(animstruct)) {
        if(!isarray(animstruct.anims)) {
          anim_array[anim_array.size] = animstruct.anims;
        } else {
          anim_array = arraycombineunique(anim_array, animstruct.anims);
        }
      }

      if(!isDefined(anim_array) || anim_array.size == 0) {
        println("<dev string:xc4>" + statename + "<dev string:xcb>" + alias + "<dev string:xd3>");
        continue;
      }

      foreach(anime in anim_array) {
        times = getnotetracktimes(anime, "<dev string:x197>");

        if(!isDefined(times) || times.size == 0) {
          if(var_38b9dc358659a409) {
            times = getnotetracktimes(anime, "<dev string:x19e>");

            if(!isDefined(times) || times.size == 0) {
              println(string(anime) + "<dev string:x1a9>");
            } else {
              println(string(anime) + "<dev string:x1cd>");
            }
          } else {
            println(string(anime) + "<dev string:x1a9>");
          }

          continue;
        }

        animlength = getanimlength(anime);
        maxtime = (animlength - 0.1) / animlength;

        if(times[0] > maxtime) {
          println(string(anime) + "<dev string:x20f>");
        }
      }
    }
  }
}

function function_e4a8a805d1c53cd9(asmname, archetypename) {
  wait 1;
  ai_array = getaiarray();
  assert(ai_array.size > 0);
  my_ai = ai_array[0];
  asm = anim.asm[asmname];

  foreach(statename, state in asm.states) {
    if(issubstr(statename, "<dev string:x168>")) {
      continue;
    }

    var_60c13eed4b258b36 = issubstr(statename, "<dev string:x170>");
    var_94edc6d3737b4556 = issubstr(statename, "<dev string:x175>") && !issubstr(statename, "<dev string:x17d>");
    var_38b9dc358659a409 = issubstr(statename, "<dev string:x184>") && !issubstr(statename, "<dev string:x17d>");

    if(issubstr(statename, "<dev string:x189>") && !var_60c13eed4b258b36) {
      continue;
    }

    if(!var_60c13eed4b258b36 && !var_94edc6d3737b4556 && !var_38b9dc358659a409) {
      continue;
    }

    aliases = archetypegetaliases(archetypename, statename);

    if(!isDefined(aliases) || aliases.size == 0) {
      continue;
    }

    foreach(alias in aliases) {
      if(issubstr(alias, "<dev string:x31>") || issubstr(alias, "<dev string:x94>") || issubstr(alias, "<dev string:x9c>")) {
        continue;
      }

      if((var_94edc6d3737b4556 || var_38b9dc358659a409) && !(issubstr(alias, "<dev string:x191>") || issubstr(alias, "<dev string:x193>") || issubstr(alias, "<dev string:x195>"))) {
        continue;
      }

      if(var_60c13eed4b258b36 && issubstr(alias, "<dev string:x184>")) {
        continue;
      }

      anim_array = undefined;
      animstruct = archetypegetalias(archetypename, statename, alias);

      if(isDefined(animstruct)) {
        if(!isarray(animstruct.anims)) {
          anim_array[0] = animstruct.anims;
        } else {
          anim_array = animstruct.anims;
        }
      }

      animstruct = archetypegetalias(archetypename, statename, alias);

      if(isDefined(animstruct)) {
        if(!isarray(animstruct.anims)) {
          anim_array[anim_array.size] = animstruct.anims;
        } else {
          anim_array = arraycombineunique(anim_array, animstruct.anims);
        }
      }

      if(!isDefined(anim_array) || anim_array.size == 0) {
        println("<dev string:xc4>" + statename + "<dev string:xcb>" + alias + "<dev string:xd3>");
        continue;
      }

      foreach(anime in anim_array) {
        times = getnotetracktimes(anime, "<dev string:x197>");

        if(!isDefined(times) || times.size == 0) {
          if(var_38b9dc358659a409) {
            times = getnotetracktimes(anime, "<dev string:x19e>");

            if(!isDefined(times) || times.size == 0) {
              println(string(anime) + "<dev string:x1a9>");
            } else {
              println(string(anime) + "<dev string:x1cd>");
            }
          } else {
            println(string(anime) + "<dev string:x1a9>");
          }

          continue;
        }

        animlength = getanimlength(anime);
        maxtime = (animlength - 0.1) / animlength;

        if(times[0] > maxtime) {
          println(string(anime) + "<dev string:x20f>");
        }
      }
    }
  }
}

# /