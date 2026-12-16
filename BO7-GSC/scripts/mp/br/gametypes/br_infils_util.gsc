/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_infils_util.gsc
******************************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_infils_common.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\br\gametypes\br_spectate.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\mp\operator;
#using scripts\mp\parachute;

#namespace br_infils_util;

function spawn_script_model(modelname, animname, extramodels) {
  model = spawn("script_model", self.origin);
  model setModel(modelname);
  model forcenetfieldhighlod(1);

  if(!isDefined(animname)) {
    animname = modelname;
  }

  model.animname = animname;

  if(isDefined(extramodels)) {
    model.linkedents = [];

    foreach(modeltag in extramodels) {
      extra = spawn("script_model", self.origin);
      extra setModel(modeltag[0]);
      extra forcenetfieldhighlod(1);
      extra linkTo(model, modeltag[1], (0, 0, 0), (0, 0, 0));
      model.linkedents[model.linkedents.size] = extra;
    }
  }

  return model;
}

function function_1c0500c7cf8f9b7(scenename) {
  origin_name = "infil_" + scenename + "_light_origin";
  orgstruct = utility::getStruct(origin_name, "targetname");

  if(!isDefined(level.lighting_rigs)) {
    level.lighting_rigs = [];
  }

  level.lighting_rigs[origin_name] = orgstruct;
}

function function_f172bb5e472be336(scenename) {
  if(!isDefined(level.lighting_rigs)) {
    return;
  }

  origin_name = "infil_" + scenename + "_light_origin";
  return level.lighting_rigs[origin_name];
}

function function_88dc0218d2006993(scenename, linkent) {
  rig = spawnStruct();
  probe_name = "infil_" + scenename + "_probe";
  light_name = "infil_" + scenename + "_light";
  probes = getEntArray(probe_name, #script_noteworthy);
  lights = getEntArray(light_name, #targetname);
  orgstruct = function_f172bb5e472be336(scenename);

  if(!isDefined(probes)) {
    return;
  }

  foreach(probe in probes) {
    if(!isDefined(probe)) {
      return;
    }
  }

  if(!isDefined(lights)) {
    return;
  }

  foreach(light in lights) {
    if(!isDefined(light)) {
      return;
    }
  }

  if(!isDefined(orgstruct)) {
    return;
  }

  orgorigin = orgstruct.origin;
  organgles = orgstruct.angles;

  if(!isDefined(organgles)) {
    organgles = (0, 0, 0);
  }

  foreach(probe in probes) {
    probe forcenetfieldhighlod(1);

    if(!isDefined(probe.origin_offset) && !isDefined(probe.angles_offset)) {
      var_7f074a1254b49ad2 = probe.origin;
      var_25dcf74281eb6cd0 = probe.angles;

      if(!isDefined(var_25dcf74281eb6cd0)) {
        var_25dcf74281eb6cd0 = (0, 0, 0);
      }

      probe.origin_offset = var_7f074a1254b49ad2 - orgorigin;
      probe.angles_offset = var_25dcf74281eb6cd0 - organgles;
    }
  }

  foreach(light in lights) {
    light forcenetfieldhighlod(1);

    if(!isDefined(light.origin_offset) && !isDefined(light.angles_offset)) {
      lightorigin = light.origin;
      lightangles = light.angles;

      if(!isDefined(light.angles)) {
        lightangles = (0, 0, 0);
      }

      light.origin_offset = lightorigin - orgorigin;
      light.angles_offset = lightangles - organgles;
    }
  }

  rig.probes = probes;
  rig.lights = lights;
  rig.linkent = linkent;
  function_8b1bb889b21089(rig, 1);
  return rig;
}

function function_9b8d20089e7175e2(rig, var_3607c945e89be01) {
  rig.linkent = var_3607c945e89be01;

  foreach(probe in rig.probes) {
    origin_offset = probe.origin_offset;
    angles_offset = probe.angles_offset;

    if(!isDefined(angles_offset)) {
      angles_offset = (0, 0, 0);
    }

    probe linkTo(rig.linkent, "tag_origin", origin_offset, angles_offset);
  }

  foreach(light in rig.lights) {
    origin_offset = light.origin_offset;
    angles_offset = light.angles_offset;

    if(!isDefined(angles_offset)) {
      angles_offset = (0, 0, 0);
    }

    light linkTo(rig.linkent, "tag_origin", origin_offset, angles_offset);
  }
}

function private function_8b1bb889b21089(rig, override_og) {
  if(!isDefined(rig)) {
    return;
  }

  foreach(probe in rig.probes) {
    probe hide();
  }

  foreach(light in rig.lights) {
    if(override_og && !isDefined(light.original_intensity)) {
      light.original_intensity = light getlightintensity();
    }

    light setlightintensity(0);
  }
}

function create_animpack(anime, islooping) {
  pack = spawnStruct();
  pack.ents = [];
  pack.staticents = [];
  pack.playerpositions = [];
  pack.var_ebbf2026208f047d = [];
  pack.lightingrigs = [];
  pack.anime = anime;
  pack.islooping = istrue(islooping);
  return pack;
}

function function_5325517b5b4a13a(fov) {
  self.fov = fov;
}

function function_619acbbcf154f2df(fstop, focusdist, focusspeed, aperturespeed, focalpoint) {
  self.fstop = fstop;
  self.focusdist = focusdist;
  self.focusspeed = focusspeed;
  self.aperturespeed = aperturespeed;
  self.focalpoint = focalpoint;
}

function add_pack_startfunc(paramarray, func) {
  self.startfunc = func;
  self.var_d664c1119b3ae972 = paramarray;
}

function function_9597cbd14a6857e3(paramarray, func) {
  self.playerfunc = func;
  self.var_6d8067a88da0e813 = paramarray;
}

function add_pack_modelanim(ent, animation) {
  assert(isDefined(ent.animname));
  assert(isDefined(self.anime));
  level.scr_anim[ent.animname][self.anime] = animation;
  self.ents[self.ents.size] = ent;
}

function function_88f4d49c8d510297(ent) {
  self.staticents[self.staticents.size] = ent;
}

function function_cac49eb1af86a29e(rig) {
  self.lightingrigs[self.lightingrigs.size] = rig;
}

function function_9371dd9b5a3be26e(ent, animation, femaleanimation) {
  index = self.playerpositions.size;
  newstruct = spawnStruct();
  newstruct.ent = ent;
  newstruct.animation = animation;
  newstruct.animname = getanimname(animation);

  if(isDefined(femaleanimation)) {
    newstruct.animationfem = femaleanimation;
    newstruct.animnamefem = getanimname(femaleanimation);
  }

  self.playerpositions[index] = newstruct;
}

function function_23a63ce49ef69d8f(ent, animation) {
  assert(isDefined(ent.animname));
  assert(isDefined(self.anime));
  level.scr_anim[ent.animname][self.anime] = animation;
  self.var_ebbf2026208f047d[self.var_ebbf2026208f047d.size] = ent;
}

function function_4e87e96bc5852dc0(ent, var_a87edda589012079, animation, xcamasset, xcamfunction) {
  assert(!isDefined(self.camerainfo));
  self.camerainfo = spawnStruct();
  self.camerainfo.ent = ent;
  self.camerainfo.var_a87edda589012079 = var_a87edda589012079;

  if(isDefined(xcamasset)) {
    self.camerainfo.xcamasset = xcamasset;
    self.camerainfo.xcamfunction = xcamfunction;

    if(!self.islooping) {
      xcamlength = getxcamlength(xcamasset);
      xcamlength -= 0.033;
      xcamlength -= xcamlength % 0.05;
      self.camerainfo.xcamlength = xcamlength;
    }

    return;
  }

  if(!self.islooping) {
    self.camerainfo.animlength = getanimlength(animation);
  }
}

function add_pack_fx(fxid, origin, angles) {
  self.fx = fxid;
  self.fxorigin = origin;
  self.fxangles = angles;
}

function add_pack_playeranim(player, maleanim, femaleanim) {
  if(!isDefined(player)) {
    return;
  }

  animname = undefined;

  if(!isDefined(player.brexfilanimname)) {
    animname = "player" + player getentitynumber();
    player.animname = animname;
    player.brexfilanimname = animname;
  } else {
    animname = player.brexfilanimname;
  }

  animation = maleanim;

  if(isDefined(femaleanim)) {
    if(player operator::isfemale()) {
      animation = femaleanim;
    }
  }

  level.scr_anim[animname][self.anime] = animation;
  level.scr_eventanim[animname][self.anime] = getanimname(animation);
  self.players[self.players.size] = player;
}

function function_8e44037c2a8b1713(statename, func) {
  assert(!isDefined(level.infilstruct.statecallbacks[statename]));
  level.infilstruct.statecallbacks[statename] = func;
}

function function_976fa613093e4036(var_da03b581959292d1, var_991e456b8e5df650) {
  level.infilstruct.var_74e6b574e5d9fbf3 = var_da03b581959292d1;

  if(isDefined(var_991e456b8e5df650)) {
    level.infilstruct.var_2af14956ebe78ee0 = var_991e456b8e5df650;
    return;
  }

  level.infilstruct.var_2af14956ebe78ee0 = undefined;
}

function function_33bc0165dc649d12() {
  if(isDefined(level.infilstruct.var_2af14956ebe78ee0) && isDefined(self.var_edbda953d7469bd7) && self.var_edbda953d7469bd7 == 1) {
    return level.infilstruct.var_2af14956ebe78ee0;
  }

  if(isarray(level.infilstruct.var_74e6b574e5d9fbf3)) {
    slotnumber = 0;

    if(isDefined(self.infilanimindex)) {
      slotnumber = self.infilanimindex - 1;
    }

    assert(slotnumber < level.infilstruct.var_74e6b574e5d9fbf3.size);
    return level.infilstruct.var_74e6b574e5d9fbf3[slotnumber];
  }

  return level.infilstruct.var_74e6b574e5d9fbf3;
}

function allplayers_setfov(fov) {
  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setclientdvar(@ "cg_fov", fov);
    player setclientdvar(@ "cg_disable_user_fov", 1);
  }
}

function function_4b282a3b31aae42a() {
  if(level.infilstruct.var_ea87d0ead0c54f1c) {
    foreach(player in level.infilstruct.players) {
      if(!isDefined(player)) {
        continue;
      }

      player setclientdvar(@ "cg_fov", 65);
      player setclientdvar(@ "cg_fov_viewmodel", 65);
    }

    return;
  }

  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    player setclientdvar(@ "cg_fov", 65);
    player setclientdvar(@ "cg_fov_viewmodel", 65);
    player setclientdvar(@ "cg_disable_user_fov", 0);
  }
}

function allplayers_setphysicaldof(fstop, focusdist, focusspeed = 100, aperturespeed = 100, focalpoint) {
  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(!isDefined(player.var_5d1d2a9db3eeaa3f)) {
      player.var_5d1d2a9db3eeaa3f = 1;
      player enablephysicaldepthoffieldscripting();
    }

    if(isDefined(focalpoint)) {
      player setphysicaldepthoffield(fstop, focusdist, focusspeed, aperturespeed, focalpoint);
      continue;
    }

    if(isDefined(aperturespeed)) {
      player setphysicaldepthoffield(fstop, focusdist, focusspeed, aperturespeed);
      continue;
    }

    if(isDefined(focusspeed)) {
      player setphysicaldepthoffield(fstop, focusdist, focusspeed);
      continue;
    }

    player setphysicaldepthoffield(fstop, focusdist);
  }
}

function allplayers_clearphysicaldof() {
  foreach(player in level.infilstruct.players) {
    if(!isDefined(player)) {
      continue;
    }

    if(isDefined(player.var_5d1d2a9db3eeaa3f)) {
      player.var_5d1d2a9db3eeaa3f = undefined;
      player disablephysicaldepthoffieldscripting();
    }
  }
}

function function_83a34c13962084d2(fadedowntime) {
  assert(!isDefined(level.infilblackoverlay));
  overlay = newhudelem();
  overlay.x = 0;
  overlay.y = 0;
  overlay setshader("black", 640, 480);
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.sort = -1;
  overlay setshowinrealism(1);
  level.infilblackoverlay = overlay;

  if(fadedowntime > 0) {
    level.infilblackoverlay.alpha = 0;
    level.infilblackoverlay fadeovertime(fadedowntime);
    level.infilblackoverlay.alpha = 1;
    return;
  }

  level.infilblackoverlay.alpha = 1;
}

function function_1bcc092ff2549bba(var_d6b515d704706460) {
  assert(isDefined(level.infilblackoverlay));

  if(var_d6b515d704706460 > 0) {
    level.infilblackoverlay.alpha = 1;
    level.infilblackoverlay fadeovertime(var_d6b515d704706460);
    level.infilblackoverlay.alpha = 0;

    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      player damage_effects::function_e8cba6f10a4635e9();
      player notify(#"deaths_door_exit");
      player clearsoundsubmix("mp_br_lobby_fade", 0);
    }

    return;
  }

  level.infilblackoverlay.alpha = 0;
}

function function_a434d2e0ad2bfa82() {
  assert(isDefined(level.infilblackoverlay));
  level.infilblackoverlay destroy();
  level.infilblackoverlay = undefined;
}

function function_c050cae6f9bcb77f(fadedowntime, players, fadename, fadecolor) {
  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_d36ff11e6bc121f6(fadedowntime, fadename, fadecolor);
  }
}

function function_d36ff11e6bc121f6(fadedowntime, fadename, fadecolor) {
  function_5d4e18c9de8c44fa(fadedowntime, fadename, fadecolor);
  spectators = br_spectate::function_ff10813f2a7bd19c();

  if(spectators.size > 0) {
    foreach(viewer in spectators) {
      viewer function_5d4e18c9de8c44fa(fadedowntime, fadename, fadecolor);
    }
  }
}

function function_5d4e18c9de8c44fa(fadedowntime, fadename, fadecolor = "black") {
  assert(isDefined(fadename));

  if(!isDefined(self.var_ef85badc92e7af8a)) {
    self.var_ef85badc92e7af8a = [];
  }

  assert(!isDefined(self.var_ef85badc92e7af8a[fadename]));

  if(isDefined(self.var_ef85badc92e7af8a[fadename])) {
    return;
  }

  overlay = newclienthudelem(self);
  overlay.x = 0;
  overlay.y = 0;
  overlay setshader(fadecolor, 640, 480);
  overlay.alignx = "left";
  overlay.aligny = "top";
  overlay.horzalign = "fullscreen";
  overlay.vertalign = "fullscreen";
  overlay.sort = -1;
  overlay.archived = 0;
  overlay setshowinrealism(1);

  if(fadedowntime > 0) {
    overlay.alpha = 0;
    overlay fadeovertime(fadedowntime);
  }

  overlay.alpha = 1;
  self.var_ef85badc92e7af8a[fadename] = overlay;
}

function function_573cdd2bc439ec67(var_d6b515d704706460, players, fadename) {
  level thread function_b9bf0b31c32cf409(var_d6b515d704706460, players, fadename);
}

function private function_b9bf0b31c32cf409(var_d6b515d704706460, players, fadename) {
  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_333c77fc70a9408e(var_d6b515d704706460, fadename);
    spectators = player br_spectate::function_ff10813f2a7bd19c();

    if(spectators.size > 0) {
      foreach(viewer in spectators) {
        viewer function_333c77fc70a9408e(var_d6b515d704706460, fadename);
      }
    }
  }

  wait var_d6b515d704706460;

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player function_bc5d959c1f5ed566(fadename);
    spectators = player br_spectate::function_ff10813f2a7bd19c();

    if(spectators.size > 0) {
      foreach(viewer in spectators) {
        viewer function_bc5d959c1f5ed566(fadename);
      }
    }
  }
}

function function_333c77fc70a9408e(var_d6b515d704706460, fadename) {
  if(!isDefined(self)) {
    return;
  }

  assert(isDefined(fadename));

  if(isbot(self) && !(isDefined(self.var_ef85badc92e7af8a) && isDefined(self.var_ef85badc92e7af8a[fadename]))) {
    return;
  }

  assert(isDefined(self.var_ef85badc92e7af8a));
  assert(isDefined(self.var_ef85badc92e7af8a[fadename]));
  overlay = self.var_ef85badc92e7af8a[fadename];

  if(var_d6b515d704706460 > 0) {
    if(isDefined(overlay)) {
      overlay.alpha = 1;
      overlay fadeovertime(var_d6b515d704706460);
      overlay.alpha = 0;
    }

    damage_effects::function_e8cba6f10a4635e9();
    self clearsoundsubmix("mp_br_lobby_fade", 0);
    return;
  }

  if(isDefined(overlay)) {
    overlay.alpha = 0;
  }
}

function function_bc5d959c1f5ed566(fadename) {
  if(!isDefined(self)) {
    return;
  }

  if(isbot(self) && !(isDefined(self.var_ef85badc92e7af8a) && isDefined(self.var_ef85badc92e7af8a[fadename]))) {
    return;
  }

  assert(isDefined(self.var_ef85badc92e7af8a));
  assert(isDefined(self.var_ef85badc92e7af8a[fadename]));

  if(isDefined(self.var_ef85badc92e7af8a[fadename])) {
    self.var_ef85badc92e7af8a[fadename] destroy();
    self.var_ef85badc92e7af8a[fadename] = undefined;
  }

  if(self.var_ef85badc92e7af8a.size == 0) {
    self.var_ef85badc92e7af8a = undefined;
  }
}

function endprematchskydiving() {
  var_5707ab0ca7e46d35 = 5;
  assert(isPlayer(self), "<dev string:x24>");
  player = self;
  player skydive_setdeploymentstatus(0);
  player skydive_setbasejumpingstatus(0);

  if(isDefined(player.ffsm_state)) {
    player.ffsm_state = var_5707ab0ca7e46d35;
  }

  player parachute::parachutecleanup();
  player setshowcontrail(0);
  player setisinfilskydive(0);
  player notify(#"skydive_end");
}

function refreshteamvisibility(players) {
  if(level.var_8f64d94451f73542) {
    return;
  }

  hidetest = 0;

  hidetest = getdvarint(@ "hash_484dde7ceb1b8065", 0) != 0;

  var_501f43e15c24e40 = isDefined(players) && players.size != level.players.size;

  foreach(team in level.teamnamelist) {
    teamplayers = teams::getteamdata(team, "players");

    foreach(player in teamplayers) {
      if(var_501f43e15c24e40 && !arraycontains(players, player)) {
        continue;
      }

      if(!br_infils_common::function_bcca26e6456e3959(player)) {
        continue;
      }

      player player_utility::function_dbe5a52a6654a982();
      player player_utility::function_9d378d725bb4831e("br_infils_util::refreshTeamVisibility()");

      if(!hidetest) {
        foreach(otherplayer in teamplayers) {
          player showtoplayer(otherplayer);
        }
      }
    }
  }
}

function refreshteamvisibilityforteam(team) {
  if(level.var_8f64d94451f73542) {
    return;
  }

  hidetest = 0;

  hidetest = getdvarint(@ "hash_484dde7ceb1b8065", 0) != 0;

  teamplayers = teams::getteamdata(team, "players");

  foreach(player in teamplayers) {
    if(!br_infils_common::function_bcca26e6456e3959(player)) {
      continue;
    }

    player player_utility::function_dbe5a52a6654a982();
    player player_utility::function_9d378d725bb4831e("br_infils_util::refreshTeamVisibilityForTeam()");

    if(!hidetest) {
      foreach(otherplayer in teamplayers) {
        player showtoplayer(otherplayer);
      }
    }
  }
}

function registerbrsquadleaderjumpcommands(brsquadleader) {
  if(!brsquadleader.jumpcomandsregistered) {
    brsquadleader.jumpcomandsregistered = 1;
    brsquadleader br_public::updatebrscoreboardstat("jumpMasterState", 2);
    brsquadleader notifyonplayercommand("halo_jump_c130", "+gostand");
    brsquadleader notifyonplayercommand("br_break_squad", "+breath_sprint");
  }
}

function watchbrsquadleaderdisconnect(team, squadindex) {
  utility::waittill_any("death", "disconnect");
  squadmates = teams::function_d032b36d01bbbab3(team, squadindex);
  brsquadleader = setupbrsquadleader(squadmates);

  if(isDefined(brsquadleader)) {
    registerbrsquadleaderjumpcommands(brsquadleader);
    brsquadleader thread watchbrsquadleaderdisconnect(team, squadindex);
  }
}

function setupbrsquadleader(teamplayers) {
  if(teamplayers.size == 0) {
    return;
  }

  brsquadleader = undefined;

  foreach(player in teamplayers) {
    if(isDefined(player) && player br_public::isplayerbrsquadleader()) {
      return player;
    }
  }

  foreach(player in teamplayers) {
    if(level.onlinegame && player isfireteamleader()) {
      brsquadleader = player;
      break;
    }
  }

  if(!isDefined(brsquadleader)) {
    var_d12106d2a1133307 = 0;

    var_d12106d2a1133307 = getdvarint(@ "hash_e65dc975d6fcfca0", 0) != 0;

    numplayerschecked = 0;

    foreach(player in teamplayers) {
      var_bd73200b8d7663bb = var_d12106d2a1133307 == isbot(player);

      if(var_bd73200b8d7663bb) {
        numplayerschecked++;
        var_f39933a5baba5a30 = 1 / numplayerschecked;

        if(randomfloat(1) < var_f39933a5baba5a30) {
          brsquadleader = player;
        }
      }
    }
  }

  if(!isDefined(brsquadleader)) {
    foreach(player in teamplayers) {
      brsquadleader = player;
      break;
    }
  }

  if(!isDefined(brsquadleader)) {
    return;
  }

  brsquadleader br::setplayerbrsquadleader(1);

  foreach(player in teamplayers) {
    if(player != brsquadleader) {
      player br::setplayerbrsquadleader(0);
    }

    infilstatus = player br_public::isplayerbrsquadleader() ? 2 : 1;
    br_c130::setteammateomnvarsforplayer(player, teamplayers, infilstatus);
  }

  return brsquadleader;
}

function function_8fa0e0e9181d322(player) {
  forceindex = undefined;
  possibleindices = [1, 2, 3, 4];
  teamplayers = teams::function_72b89edf6b47c40a(player).players;
  assert(teamplayers.size <= possibleindices.size);
  player.var_edbda953d7469bd7 = teamplayers.size;

  foreach(teamplayer in teamplayers) {
    if(teamplayer == player) {
      continue;
    }

    if(isDefined(teamplayer.infilanimindex)) {
      possibleindices = arrayremove(possibleindices, teamplayer.infilanimindex);
    }

    if(teamplayer br_public::isplayerbrsquadleader()) {
      possibleindices = arrayremove(possibleindices, 1);
    }
  }

  if(possibleindices.size == 0) {
    possibleindices[0] = 1;
  }

  player.infilanimindex = possibleindices[0];

  forceindex = getdvarint(@ "hash_441165c7b355dd1b", -1);

  if(forceindex > 0) {
    player.infilanimindex = forceindex;
  }
}

function getinfilspawnoffset() {
  return getdvarfloat(@ "scr_br_dropspawnoffsetminz", 11400);
}

function function_6f01e2b77b9b7e5c() {
  return getdvarint(@ "hash_8545857262882e35", 0) != 0;
}

function function_e2a545749781eeb4() {
  return getdvarint(@ "hash_a6a8289d97746380", 0) != 0;
}

function function_4c779466069dbe9e() {
  setDvar(@ "hash_a6a8289d97746380", "<dev string:x55>");
}

function function_ba73477f944b8de(timesec) {
  if(function_6f01e2b77b9b7e5c()) {
    while(timesec > 0) {
      waitframe();

      while(level.var_e9752d5557df31ee) {
        waitframe();
      }

      timesec -= level.framedurationseconds;
    }

    return 1;
  }

  return 0;
}

function function_7d2f9d2a086bd511() {
  movinginfil = 1;

  if(function_6f01e2b77b9b7e5c()) {
    movinginfil = getdvarint(@ "hash_f6b3b7c2e066bf97", 0);
  }

  return movinginfil;
}

function waitandpause(timesec) {
  if(function_ba73477f944b8de(timesec)) {
    return;
  }

  wait timesec;
}

function function_fffda20dc2c2df07(func) {
  assert(isDefined(level.var_21ea52a8dfa4b9eb));
  level.var_21ea52a8dfa4b9eb[level.var_21ea52a8dfa4b9eb.size] = func;
}

function function_b331ca02076487e0() {
  var_d8b9126c02dadaa5 = getdvarint(@ "hash_2a44f025a172a99b", 0);

  if(var_d8b9126c02dadaa5) {
    assert(isDefined(level.var_aea805ad236a525f));
    return utility::array_random(level.var_aea805ad236a525f);
  }

  skins = [%"t10_rus_weaver_rogue_skin", %"t10_usa_pl_marshall_brawn_skin"];
  return utility::array_random(skins);
}

function function_3855f5796f4d2b65(transientname) {
  if(isDefined(level.infilstruct.var_df720711dd79fea7)) {
    return;
  }

  if(utility::issharedfuncdefined(#"br_infils", #"hash_dd6d580483cd15ca")) {
    return utility::callsharedfunc(#"br_infils", #"hash_dd6d580483cd15ca", transientname);
  }

  if(level.mapinfobundle) {
    foreach(var_801430285d3b4c56 in level.mapinfobundle.var_567765e036417050.var_801430285d3b4c56) {
      unloadinfiltransient(var_801430285d3b4c56.transientname);
    }
  }
}

function function_a9c0d3a0c0dbb2f6(lights, lightson) {
  if(lightson) {
    var_37138c1c61090afb = [];
    var_37138c1c61090afb["infil_light_01"] = 0.159109;
    var_37138c1c61090afb["infil_light_02"] = 0.238663;
    var_37138c1c61090afb["infil_light_03"] = 0.00596659;

    foreach(light in lights) {
      light setlightintensity(var_37138c1c61090afb[light.name]);
      light forcenetfieldhighlod(1);
    }

    return;
  }

  foreach(light in lights) {
    light setlightintensity(7.95545e-05);
    light forcenetfieldhighlod(0);
  }
}

function function_d235522ed1c80f20(lights, lightson) {
  if(lightson) {
    var_37138c1c61090afb = [];
    var_37138c1c61090afb["exfil_light_01"] = 0.0397772;
    var_37138c1c61090afb["exfil_light_02"] = 0.0994431;

    foreach(light in lights) {
      light setlightintensity(var_37138c1c61090afb[light.name]);
    }

    return;
  }

  foreach(light in lights) {
    light setlightintensity(7.95545e-05);
  }
}

function function_b16656dc4b1d067c(lights, lightson) {
  if(lightson) {
    var_37138c1c61090afb = [];
    var_37138c1c61090afb["cq_exfil_light_01"] = 0.0795545;
    var_37138c1c61090afb["cq_exfil_light_02"] = 0.0795545;
    var_37138c1c61090afb["cq_exfil_light_03"] = 0.0994431;
    var_37138c1c61090afb["cq_exfil_light_04"] = 0.0397772;
    var_37138c1c61090afb["cq_exfil_light_05"] = 0.0397772;

    foreach(light in lights) {
      light setlightintensity(var_37138c1c61090afb[light.name]);
    }

    return;
  }

  foreach(light in lights) {
    light setlightintensity(7.95545e-05);
  }
}

function function_5a725a111a851964(lights, lightson) {
  if(lightson) {
    var_37138c1c61090afb = [];
    var_37138c1c61090afb["2ndry_light_01"] = 0.0198886;
    var_37138c1c61090afb["2ndry_light_02"] = 0.0795545;
    var_37138c1c61090afb["2ndry_light_03"] = 0.0397772;

    foreach(light in lights) {
      light setlightintensity(var_37138c1c61090afb[light.name]);
    }

    return;
  }

  foreach(light in lights) {
    light setlightintensity(7.95545e-05);
  }
}

function function_696f9cfe95a1ba79(lights, lightson) {
  if(lightson) {
    var_37138c1c61090afb = [];
    var_37138c1c61090afb["accolade_light_01"] = 0.0596659;
    var_37138c1c61090afb["accolade_light_02"] = 0.0795545;
    var_37138c1c61090afb["accolade_light_03"] = 0.0795545;

    foreach(light in lights) {
      light setlightintensity(var_37138c1c61090afb[light.name]);
    }

    return;
  }

  foreach(light in lights) {
    light setlightintensity(7.95545e-05);
  }
}

function function_94c95c81b53e5532(lights) {
  infillights = getEntArray("infil_light", #targetname);
  var_979145e37d512deb = getEntArray("exfil_light", #targetname);
  var_c756375eda94a18b = getEntArray("cq_exfil_light", #targetname);
  var_ef5f49dd9036e12b = getEntArray("2ndry_light", #targetname);
  var_ec0b87873b5d59e9 = getEntArray("accolade_light", #targetname);

  switch (lights) {
    case #"hash_cf4e05b68aeba31a":
      function_a9c0d3a0c0dbb2f6(infillights, 1);
      function_d235522ed1c80f20(var_979145e37d512deb, 0);
      function_b16656dc4b1d067c(var_c756375eda94a18b, 0);
      function_5a725a111a851964(var_ef5f49dd9036e12b, 0);
      function_696f9cfe95a1ba79(var_ec0b87873b5d59e9, 0);
      break;
    case #"hash_8dabe7b0b667b264":
      function_a9c0d3a0c0dbb2f6(infillights, 0);
      function_d235522ed1c80f20(var_979145e37d512deb, 1);
      function_b16656dc4b1d067c(var_c756375eda94a18b, 0);
      function_5a725a111a851964(var_ef5f49dd9036e12b, 0);
      function_696f9cfe95a1ba79(var_ec0b87873b5d59e9, 0);
      break;
    case #"hash_4856b940c7c5b675":
      function_a9c0d3a0c0dbb2f6(infillights, 0);
      function_d235522ed1c80f20(var_979145e37d512deb, 0);
      function_b16656dc4b1d067c(var_c756375eda94a18b, 1);
      function_5a725a111a851964(var_ef5f49dd9036e12b, 0);
      function_696f9cfe95a1ba79(var_ec0b87873b5d59e9, 0);
      break;
    case #"hash_f020299c866e4289":
      function_a9c0d3a0c0dbb2f6(infillights, 0);
      function_d235522ed1c80f20(var_979145e37d512deb, 0);
      function_b16656dc4b1d067c(var_c756375eda94a18b, 0);
      function_5a725a111a851964(var_ef5f49dd9036e12b, 1);
      function_696f9cfe95a1ba79(var_ec0b87873b5d59e9, 0);
      break;
    case #"hash_96702057c0bd388":
      function_a9c0d3a0c0dbb2f6(infillights, 0);
      function_d235522ed1c80f20(var_979145e37d512deb, 0);
      function_b16656dc4b1d067c(var_c756375eda94a18b, 0);
      function_5a725a111a851964(var_ef5f49dd9036e12b, 0);
      function_696f9cfe95a1ba79(var_ec0b87873b5d59e9, 1);
      break;
    default:
      break;
  }
}

function function_8a24432634d2a043() {
  infillights = getEntArray("infil_light", "targetname");
  function_a9c0d3a0c0dbb2f6(infillights, 0);
}

function function_e0a802528c2de787(calloutlist) {
  if(!isDefined(calloutlist) || calloutlist == "") {
    mapinfo = level.mapinfobundle;

    if(!isDefined(mapinfo)) {
      mapinfo = getmapscriptbundle();
    }

    if(!isDefined(mapinfo.var_8d79c46971b97b8e)) {
      assertmsg("<dev string:x57>" + mapinfo.mapname + "<dev string:x7e>");
      calloutlist = "none";
    } else {
      calloutlist = mapinfo.var_8d79c46971b97b8e;
    }
  }

  setomnvarforallclients(o "ui_cinematic_player_callout_list", calloutlist);
}