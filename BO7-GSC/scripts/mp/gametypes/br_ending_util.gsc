/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_ending_util.gsc
***************************************************/

#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\gametypes\br_infils_util;
#using scripts\mp\operator;
#using scripts\mp\utility\infilexfil;

#namespace br_ending_util;

function create_animpack(anime) {
  pack = spawnStruct();
  pack.ents = [];
  pack.players = [];
  pack.cam = undefined;
  pack.lightingrigs = [];
  pack.anime = anime;
  pack.packs = [];
  return pack;
}

function function_fa41a73cf4c5bb7b() {
  if(!getdvarint(@ "hash_88262f900b40e276", 0)) {
    return;
  }

  self.var_c9ef7dbce2d4764e = 1;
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

function add_pack_modelanim(ent, animation) {
  level.scr_anim[ent.animname][self.anime] = animation;
  self.ents[self.ents.size] = ent;
}

function add_pack_startfunc(paramarray, func) {
  self.startfunc = func;
  self.paramarray = paramarray;
}

function function_97184132912f1dc3(paramarray, func) {
  self.endfunc = func;
  self.var_3d181e279a220c81 = paramarray;
}

function function_9597cbd14a6857e3(paramarray, func) {
  self.playerfunc = func;
  self.var_6d8067a88da0e813 = paramarray;
}

function function_19d9726ab575306d(fadeinlength) {
  self.fadeinlength = fadeinlength;
}

function function_6bebfdad268ca836(fadeoutlength) {
  self.fadeoutlength = fadeoutlength;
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

  self.players[self.players.size] = player;
  animation = maleanim;

  if(isDefined(femaleanim)) {
    if(player operator::isfemale()) {
      animation = femaleanim;
    }
  }

  level.scr_anim[animname][self.anime] = animation;
  level.scr_eventanim[animname][self.anime] = getanimname(animation);
}

function add_pack_camanim(animation, xcamasset) {
  self.cam = 1;
  level.scr_anim["endingCam"][self.anime] = animation;
  self.xcamasset = xcamasset;
}

function add_pack_fx(fxid, origin, angles) {
  self.fx = fxid;
  self.fxorigin = origin;
  self.fxangles = angles;
}

function function_cac49eb1af86a29e(rig) {
  self.lightingrigs[self.lightingrigs.size] = rig;
}

#using_animtree("script_model");

function spawn_script_model(modelname, animname, extramodels) {
  model = spawn("script_model", self.origin);
  model setModel(modelname);
  model forcenetfieldhighlod(1);

  if(!isDefined(animname)) {
    animname = modelname;
  }

  model.animname = animname;
  model useanimtree(#animtree);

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

function function_7142ded48d484762(modelname, animname = modelname, vehicletype) {
  vehicle = spawnVehicle(modelname, animname, vehicletype, self.origin, self.angles);
  vehicle.animname = animname;
  vehicle.endingvehicle = 1;
  vehicle.vehiclename = vehicletype;
  vehicle setCanDamage(0);

  if(vehicle vehicle_isphysveh()) {
    vehicle function_d2b8ee2e1275daaf(1);
    vehicle vehphys_forcekeyframedmotion();
  } else {
    vehicle notsolid();
  }

  vehicle vehicle_turnengineoff();
  vehicle function_3a1419fc14471ab(1);
  return vehicle;
}

function function_1c0500c7cf8f9b7(scenename) {
  origin_name = "exfil_" + scenename + "_light_origin";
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

  origin_name = "exfil_" + scenename + "_light_origin";
  return level.lighting_rigs[origin_name];
}

function function_88dc0218d2006993(scenename, linkent, originscenename) {
  rig = spawnStruct();
  probe_name = "exfil_" + scenename + "_probe";
  light_name = "exfil_" + scenename + "_light";
  probes = getEntArray(probe_name, #script_noteworthy);
  lights = getEntArray(light_name, #targetname);
  orgstruct = undefined;

  if(isDefined(originscenename)) {
    orgstruct = function_f172bb5e472be336(originscenename);
  } else {
    orgstruct = function_f172bb5e472be336(scenename);
  }

  if(!isDefined(probes) || !probes.size) {
    return;
  }

  foreach(p in probes) {
    if(!isDefined(p)) {
      return;
    }
  }

  if(!isDefined(lights) || !lights.size) {
    return;
  }

  foreach(l in lights) {
    if(!isDefined(l)) {
      return;
    }
  }

  orgorigin = orgstruct.origin ?? (0, 0, 0);
  organgles = orgstruct.angles ?? (0, 0, 0);

  foreach(probe in probes) {
    if(!isDefined(probe.origin_offset) && !isDefined(probe.angles_offset)) {
      var_7f074a1254b49ad2 = probe.origin ?? (0, 0, 0);
      var_25dcf74281eb6cd0 = probe.angles ?? (0, 0, 0);
      probe.origin_offset = var_7f074a1254b49ad2 - orgorigin;
      probe.angles_offset = var_25dcf74281eb6cd0 - organgles;
    }
  }

  foreach(light in lights) {
    if(!isDefined(light.origin_offset) && !isDefined(light.angles_offset)) {
      lightorigin = light.origin ?? (0, 0, 0);
      lightangles = light.angles ?? (0, 0, 0);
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

function function_8b1bb889b21089(rig, override_og) {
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

function function_4db4aba34fab2da9(var_2d143296b473e75d, linkent) {
  if(isDefined(var_2d143296b473e75d)) {
    linkedtag = level.var_2c3d783630787a16 ?? "tag_origin";

    foreach(probe in var_2d143296b473e75d.probes) {
      if(!isDefined(probe)) {
        continue;
      }

      probe forcenetfieldhighlod(1);
      probe function_589df9c1869fcee4(1);
      origin_offset = probe.origin_offset ?? (0, 0, 0);
      angles_offset = probe.angles_offset ?? (0, 0, 0);
      probe show();
      probe linkTo(linkent, linkedtag, origin_offset, angles_offset);
    }

    foreach(light in var_2d143296b473e75d.lights) {
      if(!isDefined(light)) {
        continue;
      }

      light forcenetfieldhighlod(1);
      light function_589df9c1869fcee4(1);

      if(isDefined(light.override_intensity)) {
        light setlightintensity(light.override_intensity);
      } else if(isDefined(light.original_intensity)) {
        light setlightintensity(light.original_intensity);
      }

      origin_offset = light.origin_offset ?? (0, 0, 0);
      angles_offset = light.angles_offset ?? (0, 0, 0);
      light linkTo(linkent, linkedtag, origin_offset, angles_offset);
    }
  }
}

function add_pack_characteranim(modelname, extramodels, animation, animstr, animnameoverride) {
  model = spawn("script_model", self.origin);
  model setModel(modelname);
  model forcenetfieldhighlod(1);
  model useanimtree(#animtree);

  if(isDefined(animnameoverride)) {
    animname = animnameoverride;
  } else {
    animname = modelname;
  }

  model.animname = animname;
  level.scr_anim[model.animname]["br_ending"] = animation;

  if(isDefined(animstr)) {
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
  }

  self.pack.models[self.pack.models.size] = model;
  return model;
}

function allplayers_setphysicaldof(fstop, focusdist, focusspeed = 100, aperturespeed = 100, focalpoint) {
  foreach(player in level.players) {
    if(!isDefined(player.scriptedphysicaldofenabled)) {
      player.scriptedphysicaldofenabled = 1;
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

function allplayers_setfov(fov) {
  foreach(player in level.players) {
    player setclientdvar(@ "cg_fov", fov);
    player setclientdvar(@ "cg_disable_user_fov", 1);
  }
}

function function_4b282a3b31aae42a() {
  foreach(player in level.players) {
    player setclientdvar(@ "cg_fov", 65);
    player setclientdvar(@ "cg_fov_viewmodel", 65);
    player setclientdvar(@ "cg_disable_user_fov", 0);
  }
}

function allplayers_clearphysicaldof() {
  foreach(player in level.players) {
    if(isDefined(player.scriptedphysicaldofenabled)) {
      player.scriptedphysicaldofenabled = undefined;
      player disablephysicaldepthoffieldscripting();
    }
  }
}

function chopperexfil_set_brcircle() {
  if(!isDefined(level.br_circle)) {
    return;
  }

  if(!isDefined(level.br_circle.dangercircleent)) {
    return;
  }

  level.br_circle.dangercircleent brcirclemoveTo(self.origin[0], self.origin[1], 9000, 0.05);
}

function create_disconnectplayer(animstruct) {
  tempplayer = spawn("script_model", self.origin);
  tempplayer setModel("tag_origin");
  tempplayer forcenetfieldhighlod(1);
  tempplayer.isdisconnectplayer = 1;
  tempplayer.brexfilanimname = "player0";
  tempplayer.origin = animstruct.origin;
  tempplayer.angles = animstruct.angles;
  tempplayer create_player_rig(tempplayer.brexfilanimname, "viewhands_base_iw8", animstruct);

  if(getdvarint(@ "hash_bc95d8892007ebfd", 1)) {
    tempplayer create_player_rig_avatar(tempplayer.brexfilanimname, animstruct.origin);
  }

  tempplayer linkTo(tempplayer.player_rig, "tag_player", (0, 0, 0), (0, 0, 0));
  level thread ending_player_disconnect_thread(tempplayer, 1);
  animstruct.winners[0] = tempplayer;
}

function ending_player_disconnect_thread(player, skipwaittill) {
  rig = player.player_rig;

  if(!isDefined(skipwaittill)) {
    player waittill(#"disconnect");
  } else {
    wait 0.1;
  }

  if(!isDefined(rig)) {
    return;
  }

  if(getdvarint(@ "hash_bc95d8892007ebfd", 1) && isDefined(rig.avatar)) {
    rig.avatar.playerexists = undefined;
    rig notify(#"hash_d92a6f432f33d5ed");
    return;
  }

  playFXOnTag(utility::getfx("player_disconnect"), rig, "tag_player");
}

function create_cam() {
  model = spawn("script_model", self.origin);
  model setModel("tag_origin");
  model forcenetfieldhighlod(1);
  model useanimtree(#animtree);
  model.animname = "endingCam";
  return model;
}

function create_player_rig(animname, rig_model, animstruct, var_98d540325f0c1376) {
  self.animname = animname;
  origin = animstruct.origin;

  if(!isDefined(origin)) {
    origin = (0, 0, 0);
  }

  player_rig = spawn("script_model", origin);
  player_rig.player = self;
  self.player_rig = player_rig;
  self.player_rig setModel(rig_model);
  self.player_rig hide();
  self.player_rig.animname = animname;
  self.player_rig useanimtree(#animtree);
  self.player_rig.winindex = self.winindex;
  self.player_rig forcenetfieldhighlod(1);
  self.player_rig.cinematic_motion_override = &infilexfil::handlecinematicmotionnotetrack;
  self.player_rig.dof_func = &infilexfil::handledofnotetrack;

  if(!isDefined(animstruct.player_rigs)) {
    animstruct.player_rigs = [];
  }

  if(isPlayer(self)) {
    self playerlinktodelta(self.player_rig, "tag_player", 1, 0, 0, 0, 0, 1);
    println("<dev string:x24>" + self.name + "<dev string:x4e>" + animname + "<dev string:x5b>" + isDefined(self.player_rig));
    animstruct.player_rigs[animstruct.player_rigs.size] = self.player_rig;
    self.player_rig.playernum = self getentitynumber();
  } else {
    println("<dev string:x63>" + animname + "<dev string:x5b>" + isDefined(self.player_rig));
    self.player_rig.winindex = 0;
    self.player_rig.playernum = 0;
  }

  self notify(#"rig_created");
}

function create_player_rig_avatar(animname, origin) {
  assert(isDefined(self.player_rig));
  bodymodelname = % "";
  headmodelname = % "";
  gender = "";

  if(isPlayer(self) && isDefined(self.operatorcustomization)) {
    bodymodelname = self.operatorcustomization.body;
    headmodelname = self.operatorcustomization.head;
    gender = self.operatorcustomization.gender;
  } else {
    operatorskin = br_infils_util::function_b331ca02076487e0();
    bodymodelname = operator::function_4e6b11f7340acc24(operatorskin);
    headmodelname = operator::function_115f78fb5f506daa(operatorskin);
    gender = operator::getoperatorgender(operatorskin);
  }

  avatar = spawn("script_model", origin);
  avatar setModel("fullbody_usmc_ar_br_infil");
  avatar function_ce21f4102d5d17f6(bodymodelname, headmodelname, "iw9_avatar_scriptable_mp");
  avatar.operatorcustomization = spawnStruct();
  avatar.operatorcustomization.gender = gender;
  avatar hide();
  avatar.animname = animname;
  avatar.winindex = self.winindex;
  avatar forcenetfieldhighlod(1);
  weaponobj = weapon::buildweapon("iw9_ar_mike4", [], "camo_none", "none");
  weaponent = spawn("script_weapon", origin, 0, 0, weaponobj);
  weaponent hide();
  weaponent forcenetfieldhighlod(1);
  weaponent linkTo(avatar, "j_gun", (0, 0, 0), (0, 0, 0));
  avatar.weaponent = weaponent;
  avatar.playerexists = 1;
  avatar.forcehide = 0;
  self.player_rig.avatar = avatar;
  self.player_rig thread function_df9ee26da92cfc53();
}

function function_df9ee26da92cfc53() {
  avatar = self.avatar;
  player = self.player;

  if(isPlayer(player)) {
    avatar.playerexists = 1;
  }

  avatar.forcehide = 0;
  self endon(#"death");

  while(true) {
    self waittill(#"hash_d92a6f432f33d5ed");

    if(!isDefined(avatar)) {
      return;
    }

    shouldshow = !avatar.playerexists && !avatar.forcehide;

    if(shouldshow) {
      avatar show();

      if(isDefined(avatar.weaponent) && !avatar.forcehideweapons) {
        avatar.weaponent show();
      }

      continue;
    }

    avatar hide();

    if(isDefined(avatar.weaponent)) {
      avatar.weaponent hide();
    }
  }
}

function function_e5548380733078a6(shouldforcehide, var_2a0701d332737835) {
  if(isDefined(self.avatar)) {
    self.avatar.forcehide = shouldforcehide;
    self.avatar.forcehideweapons = var_2a0701d332737835;
    self notify(#"hash_d92a6f432f33d5ed");
  }
}

function remove_player_rig() {
  if(isDefined(self)) {
    println("<dev string:xa3>" + self.name + "<dev string:x4e>" + self.animname + "<dev string:x5b>" + isDefined(self.player_rig));
    self unlink();
  }

  if(isDefined(self.player_rig)) {
    if(isDefined(self.player_rig.avatar)) {
      if(isDefined(self.player_rig.avatar.weaponent)) {
        self.player_rig.avatar.weaponent delete();
      }

      self.player_rig.avatar delete();
    }

    self.player_rig delete();
  }
}

function get_center_of_array(array) {
  center = (0, 0, 0);

  for(i = 0; i < array.size; i++) {
    center = (center[0] + array[i].origin[0], center[1] + array[i].origin[1], center[2] + array[i].origin[2]);
  }

  if(array.size != 0) {
    return (center[0] / array.size, center[1] / array.size, center[2] / array.size);
  }
}

function function_37badcf00027517a(testarray, animref, animpct, originoffset, radius, height, usevehicleanimtree) {
  newstruct = spawnStruct();
  newstruct.animref = animref;
  newstruct.animpct = animpct;
  newstruct.originoffset = originoffset;
  newstruct.cylinderradius = radius;
  newstruct.cylinderheight = height;
  newstruct.usevehicleanimtree = usevehicleanimtree;
  testarray[testarray.size] = newstruct;
  return testarray;
}

function function_382dfe458ab0a2b1(testarray, modelname, animref, animpct, originoffset, radius, usevehicleanimtree) {
  newstruct = spawnStruct();
  newstruct.modelname = modelname;
  newstruct.animref = animref;
  newstruct.animpct = animpct;
  newstruct.originoffset = originoffset;
  newstruct.sphereradius = radius;
  newstruct.usevehicleanimtree = usevehicleanimtree;
  testarray[testarray.size] = newstruct;
  return testarray;
}

function function_4751687f65ee208c(testarray, modelname, animref, animpct, bonename, originoffset, radius, usevehicleanimtree) {
  newstruct = spawnStruct();
  newstruct.modelname = modelname;
  newstruct.animref = animref;
  newstruct.animpct = animpct;
  newstruct.bonename = bonename;
  newstruct.originoffset = originoffset;
  newstruct.sphereradius = radius;
  newstruct.usevehicleanimtree = usevehicleanimtree;
  testarray[testarray.size] = newstruct;
  return testarray;
}

function function_687c5cf6d49f11eb(testarray, modelname, animref, originoffset, radius, numsegments, usevehicleanimtree) {
  newstruct = spawnStruct();
  newstruct.modelname = modelname;
  newstruct.animref = animref;
  newstruct.originoffset = originoffset;
  newstruct.sphereradius = radius;
  newstruct.numsegments = numsegments;
  newstruct.usevehicleanimtree = usevehicleanimtree;
  testarray[testarray.size] = newstruct;
  return testarray;
}

function function_e89c7c78b10aa4a(fadedowntime, fadeholdtime, var_d6b515d704706460) {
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

  if(fadedowntime > 0) {
    overlay.alpha = 0;
    overlay fadeovertime(fadedowntime);
    overlay.alpha = 1;
    wait fadedowntime;
  } else {
    overlay.alpha = 1;
  }

  if(fadeholdtime > 0) {
    wait fadeholdtime;
  }

  if(var_d6b515d704706460 > 0) {
    overlay.alpha = 1;
    overlay fadeovertime(var_d6b515d704706460);
    overlay.alpha = 0;
    wait var_d6b515d704706460;
  } else {
    overlay.alpha = 0;
  }

  overlay destroy();
}

function function_ee3a6a615e19250a(fadedowntime, var_d6b515d704706460, holdnotify) {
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
  logstring("FADE TO BLACK DEBUG:doTransitionFadeWaitNotify fade in");

  if(fadedowntime > 0) {
    overlay.alpha = 0;
    overlay fadeovertime(fadedowntime);
    overlay.alpha = 1;
    wait fadedowntime;
  } else {
    overlay.alpha = 1;
  }

  if(isDefined(holdnotify)) {
    thread function_d0d001ba43033210(holdnotify);
    level waittill(holdnotify);
  }

  if(var_d6b515d704706460 > 0) {
    overlay.alpha = 1;
    overlay fadeovertime(var_d6b515d704706460);
    overlay.alpha = 0;
    wait var_d6b515d704706460;
  } else {
    overlay.alpha = 0;
  }

  logstring("FADE TO BLACK DEBUG:doTransitionFadeWaitNotify fade out");
  overlay destroy();
}

function function_d0d001ba43033210(holdnotify) {
  level endon(holdnotify);

  if(getdvarint(@ "hash_d7e726b893e2a09a", 1)) {
    wait getdvarfloat(@ "hash_2e838809e002cd8e", 12);
    logstring("FADE TO BLACK DEBUG:transitionFailsafe hit");
    level notify(holdnotify);
  }
}

function function_9711748a5c6c12c3(transientname) {
  loadinfiltransient(transientname);
  setomnvarforallclients("ui_br_end_game_splash_type", 18);
  logstring("Exfil Transient Loading - " + transientname);
  var_9c9751620202d0b9 = 0;
  timeout = gettime() + getdvarint(@ "hash_aa82e0f29875efdd", 10500);

  while(!var_9c9751620202d0b9 && gettime() < timeout) {
    waitframe();
    var_9c9751620202d0b9 = function_cb3f113c9a5d56f7(transientname);
  }

  logstring("Exfil Transient Loaded - " + transientname + ", timeout = " + (gettime() >= timeout));
}