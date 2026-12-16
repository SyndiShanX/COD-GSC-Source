/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ced65faef83c9ce.gsc
**********************************************/

#using script_7b1e082b2533e255;
#using scripts\common\notetrack;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\mp\gamelogic;

#namespace namespace_f45354f07ac64b56;

function _button_pressed(buttonstring) {
  if(getsubstr(buttonstring, 0, 5) == "DPAD_") {
    var_99e6d880c44dce93 = getdvarint(@ "hash_34ba00d2d9fa0c16", 0);

    if(var_99e6d880c44dce93) {
      return 0;
    }
  }

  return self buttonPressed(buttonstring);
}

function create_animpack(anime) {
  pack = spawnStruct();
  pack.ents = [];
  pack.staticents = [];
  pack.anime = anime;
  pack.packs = [];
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

function add_pack_modelanim(ent, animation) {
  level.scr_anim[ent.animname][self.anime] = animation;
  self.ents[self.ents.size] = ent;
}

function function_88f4d49c8d510297(ent) {
  self.staticents[self.staticents.size] = ent;
}

function add_pack_startfunc(paramarray, func) {
  self.startfunc = func;
  self.paramarray = paramarray;
}

function function_97184132912f1dc3(paramarray, func) {
  self.endfunc = func;
  self.var_3d181e279a220c81 = paramarray;
}

function add_pack_fx(fxid, origin, angles) {
  self.fx = fxid;
  self.fxorigin = origin;
  self.fxangles = angles;
}

function function_4e87e96bc5852dc0(ent, tag, animation, xcamasset) {
  assert(!isDefined(self.camerainfo));
  self.camerainfo = spawnStruct();
  self.camerainfo.ent = ent;
  self.camerainfo.tag = tag;

  if(isDefined(xcamasset)) {
    self.camerainfo.xcamasset = xcamasset;
    xcamlength = getxcamlength(xcamasset);
    xcamlength -= 0.033;
    xcamlength -= xcamlength % 0.05;
    self.camerainfo.xcamlength = xcamlength;
    return;
  }

  self.camerainfo.animlength = getanimlength(animation);
}

function private function_dcac11cdf400ec1b(player) {
  assert(isDefined(self.camerainfo));
  cameraent = self.camerainfo.ent;
  cameratag = self.camerainfo.tag;
  return [cameraent, cameratag];
}

function private uses_xcam() {
  assert(isDefined(self.camerainfo));
  return isDefined(self.camerainfo.xcamasset);
}

function private function_46fc105ef7e82157(animstruct, player, var_f72cc7d49b1f3e1e) {
  [cameraent, cameratag] = function_dcac11cdf400ec1b(player);

  if(uses_xcam()) {
    if(!var_f72cc7d49b1f3e1e) {
      player cameraunlink();
      player playxcam(self.camerainfo.xcamasset, 0, animstruct.structorigin, animstruct.structangles);
    }

    return;
  }

  player stopxcam();
  player cameralinkTo(cameraent, cameratag, 1, 1);
}

function private function_56bb7cdda6ec1858(player) {
  [cameraent, cameratag] = function_dcac11cdf400ec1b(player);
  cameraorigin = cameraent gettagorigin(cameratag);
  cameraangles = cameraent gettagangles(cameratag);
  return [cameraorigin, cameraangles];
}

function private function_9a1dc7da19b8863() {
  assert(isDefined(self.camerainfo));

  if(uses_xcam()) {
    return self.camerainfo.xcamlength;
  }

  return self.camerainfo.animlength;
}

function spawn_script_model(modelname, animname, extramodels) {
  model = spawn("script_model", self.structorigin);
  model setModel(modelname);

  if(!isDefined(animname)) {
    animname = modelname;
  }

  model.animname = animname;

  if(isDefined(extramodels)) {
    model.linkedents = [];

    foreach(modeltag in extramodels) {
      extra = spawn("script_model", self.structorigin);
      extra setModel(modeltag[0]);
      extra linkTo(model, modeltag[1], (0, 0, 0), (0, 0, 0));
      model.linkedents[model.linkedents.size] = extra;
    }
  }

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

function function_cd9d5bf5d24f65eb(buildfunc) {
  wait 1;

  while(true) {
    host = gamelogic_mp::gethostplayer();

    if(isDefined(host)) {
      function_c6ee21028df13954(host, buildfunc);
    }

    wait 0.25;
  }
}

function function_541e634b846ac191(scenename) {
  wait 1;

  while(true) {
    host = gamelogic_mp::gethostplayer();

    if(isDefined(host)) {
      function_4414b8e2e0d7d710(host, scenename);
    }

    wait 0.25;
  }
}

function function_4414b8e2e0d7d710(player, scenename) {
  srcstruct = utility::getStruct("bink_scene", "targetname");

  if(!isDefined(srcstruct)) {
    srcstruct = utility::getStruct("bink_origin", "script_noteworthy");

    if(!isDefined(srcstruct)) {
      srcstruct = spawnStruct();
      srcstruct.origin = player.origin;
      srcstruct.angles = player.angles;
    }
  }

  if(!isDefined(srcstruct.angles)) {
    srcstruct.angles = (0, 0, 0);
  }

  while(true) {
    function_279bb000a13d6ee6(player, "DPAD_RIGHT", "J");
    startorigin = player.origin;
    startangles = player getplayerangles();
    setDvar(@ "cg_drawgun", "0");
    setDvar(@ "cg_draw2d", "0");
    srcstruct scene::set_scriptbundle(scenename);

    if(isDefined(level.var_92a798344e6121f6)) {
      scene::add_scene_func(srcstruct, level.var_92a798344e6121f6, "callback_play");
    }

    srcstruct scene::play(undefined, undefined, scenename);
    player setOrigin(startorigin);
    player setplayerangles(startangles);
    setDvar(@ "cg_drawgun", "1");
    setDvar(@ "cg_draw2d", "1");
    wait 0.5;
    srcstruct scene::stop();
    srcstruct scene::cleanup(1);
  }
}

function function_c6ee21028df13954(player, buildfunc) {
  assert(isDefined(buildfunc));
  animstruct = spawnStruct();
  animstruct[[buildfunc]]();

  foreach(pack in animstruct.packs) {
    foreach(ent in pack.ents) {
      ent hide();
    }
  }

  while(true) {
    function_279bb000a13d6ee6(player, "<dev string:x24>", "<dev string:x2f>");
    startorigin = player.origin;
    startangles = player getplayerangles();
    level.var_e9752d5557df31ee = 0;
    thread function_b10a01a9100e6e09(player, animstruct);
    thread pauseanims(player, animstruct);
    thread function_e1fea13d32d736ec(player, animstruct);
    function_279bb000a13d6ee6(player, "<dev string:x31>", "<dev string:x3b>");
    endanimsequence(player, animstruct);
    player setOrigin(startorigin);
    player setplayerangles(startangles);
    wait 0.5;
  }
}

function function_279bb000a13d6ee6(player, buttonstring, keystring) {
  while(player _button_pressed(buttonstring) || player _button_pressed(keystring)) {
    waitframe();
  }

  while(!player _button_pressed(buttonstring) && !player _button_pressed(keystring)) {
    waitframe();
  }
}

function pauseanims(player, animstruct) {
  animstruct endon(#"stopScene");

  while(true) {
    level.var_e9752d5557df31ee = 0;

    while(player _button_pressed("<dev string:x24>")) {
      waitframe();
    }

    while(!player _button_pressed("<dev string:x24>")) {
      waitframe();
    }

    if(isDefined(animstruct.activepack)) {
      foreach(ent in animstruct.activepack.ents) {
        ent scriptmodelpauseanim(1);
      }

      if(animstruct.activepack uses_xcam()) {
        player pausexcam(1);
      }
    }

    level.var_e9752d5557df31ee = 1;

    while(player _button_pressed("<dev string:x24>")) {
      waitframe();
    }

    while(!player _button_pressed("<dev string:x24>")) {
      waitframe();
    }

    if(isDefined(animstruct.activepack)) {
      foreach(ent in animstruct.activepack.ents) {
        ent scriptmodelpauseanim(0);
      }

      if(animstruct.activepack uses_xcam()) {
        player pausexcam(0);
      }
    }
  }
}

function function_e1fea13d32d736ec(player, animstruct) {
  animstruct endon(#"stopScene");

  while(true) {
    while(!player _button_pressed("<dev string:x3d>")) {
      waitframe();
    }

    player playershow();
    player player_utility::function_4688d689820ff1ed("<dev string:x45>");
    player cameraunlink();
    player disablephysicaldepthoffieldscripting();

    if(isDefined(animstruct.activepack)) {
      [cameraorigin, cameraangles] = animstruct.activepack function_56bb7cdda6ec1858(player);
      newplayerorg = cameraorigin + (0, 0, -60);
      var_4273bc90e0c23d57 = cameraangles;
      player setOrigin(newplayerorg);
      player setplayerangles(var_4273bc90e0c23d57);
    }

    if(!player isufo()) {
      player ufo();
    }

    setDvar(@ "hash_f94addedc8e87b69", 2);

    while(player _button_pressed("<dev string:x3d>")) {
      waitframe();
    }

    while(!player _button_pressed("<dev string:x3d>")) {
      waitframe();
    }

    if(player isufo()) {
      player ufo();
    }

    setDvar(@ "hash_f94addedc8e87b69", 0);

    if(isDefined(animstruct.activepack)) {
      animstruct.activepack function_46fc105ef7e82157(animstruct, player, 1);
    }

    player playerhide();
    player player_utility::function_9d378d725bb4831e("<dev string:x45>");
    player enablephysicaldepthoffieldscripting();

    while(player _button_pressed("<dev string:x3d>")) {
      waitframe();
    }
  }
}

function waitandpause(timesec) {
  while(timesec > 0) {
    waitframe();

    while(level.var_e9752d5557df31ee) {
      waitframe();
    }

    timesec -= level.framedurationseconds;
  }
}

function function_b10a01a9100e6e09(player, animstruct) {
  animstruct endon(#"stopScene");

  foreach(pack in animstruct.packs) {
    animstruct.activepack = pack;

    if(isDefined(pack.startfunc)) {
      animstruct[[pack.startfunc]](pack.paramarray);
    }

    if(isDefined(pack.fov)) {
      allplayers_setfov(pack.fov);
    } else {
      function_4b282a3b31aae42a();
    }

    if(isDefined(pack.fstop) && isDefined(pack.focusdist)) {
      allplayers_setphysicaldof(pack.fstop, pack.focusdist, pack.focusspeed, pack.aperturespeed, pack.focalpoint);
    }

    if(isDefined(pack.fx)) {
      playFX(utility::getfx(pack.fx), pack.fxorigin, anglesToForward(pack.fxangles), anglestoup(pack.fxangles));
    }

    foreach(ent in pack.ents) {
      ent show();
      ent dontinterpolate();
      ent scriptmodelplayanimdeltamotionfrompos(level.scr_anim[ent.animname][pack.anime], animstruct.structorigin, animstruct.structangles, ent.animname);
      ent thread notetrack::start_notetrack_wait(ent, ent.animname, pack.anime, ent.animname, level.scr_anim[ent.animname][pack.anime]);
    }

    foreach(ent in pack.staticents) {
      ent show();
    }

    if(isDefined(player)) {
      if(isDefined(pack.playerfunc)) {
        [[pack.playerfunc]](player, pack.var_6d8067a88da0e813);
      }

      player cameraunlink();
      player stopxcam();
      pack function_46fc105ef7e82157(animstruct, player);
    }

    animlength = pack function_9a1dc7da19b8863();
    waitandpause(animlength);
    waitframe();

    if(isDefined(pack.endfunc)) {
      animstruct[[pack.endfunc]](pack.var_3d181e279a220c81);
    }
  }
}

function endanimsequence(player, animstruct) {
  animstruct notify(#"stopScene");

  if(isDefined(animstruct.activepack) && isDefined(animstruct.activepack.endfunc)) {
    animstruct[[animstruct.activepack.endfunc]](animstruct.activepack.var_3d181e279a220c81);
  }

  foreach(pack in animstruct.packs) {
    foreach(ent in pack.ents) {
      ent scriptmodelclearanim();
      ent hide();
    }

    foreach(ent in pack.staticents) {
      ent hide();
    }
  }

  player cameraunlink();
  player stopxcam();
  function_4b282a3b31aae42a();
  allplayers_clearphysicaldof();
}

# /