/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\asm\asm_mp.gsc
**************************************/

#using scripts\anim\notetracks_mp;
#using scripts\anim\shared;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\asm\shared\utility;
#using scripts\common\scriptable_door;
#using scripts\common\utility;

#namespace asm_mp;

function asm_init(baseasmname, archetypename) {
  self.asmname = baseasmname;
  first_init = 0;

  if(!isDefined(self.asm)) {
    first_init = 1;
    self.asm = spawnStruct();
    self.asm.animoverrides = [];
  }

  if(isDefined(archetypename)) {
    if(!first_init) {
      self setanimset(archetypename);
    }
  }

  self.fnasm_init = &asm_init;
  self.fnasm_setorientmode = &asm_settransitionorientmode_transition;
  self.fnasm_handlenotetrack = &notetracks_mp::handlenotetrack;
  self.fnasm_playadditiveanimloopstate = &asm_playadditiveanimloopstate_mp;
  self.fnasm_playfacialanim = &asm_playfacialanim_mp;
  self.fnplaceweaponon = &shared::placeweaponon;
  self.fndooropen = &scriptable_door::scriptabledoor_open;
  self.fndoorclose = &scriptable_door::scriptabledoor_close;
  self.fndoorneedstoclose = &asm::function_85622bf0cacb63d6;
  self.fngetdoorcenter = &asm::function_a4a0d4a33b623013;
  self.fndooralreadyopen = &scriptable_door::function_ebc4f081a7104b46;
  self.var_56ec7a82956dbf18 = &function_b6181cc2f48930a0;
  self settryopendoor(&utility::tryopendoor);
  hack_setup_a_struct();
  asm::asm_init_common(self.asmname);
}

function function_b6181cc2f48930a0(pos, radius) {
  return function_6cf720856f2ecd74(pos, radius);
}

function hack_setup_a_struct() {
  if(isDefined(self.a)) {
    return;
  }

  self.a = spawnStruct();
  self.currentpose = "stand";
  self.a.movement = "stop";
  self.a.lastenemytime = gettime();
  self.allowlongdeath = 1;
  self.a.paintime = 0;
  self.a.lastshoottime = 0;
  self.reacttobulletchance = 0.8;
  self.misstime = 0;
  self.a.nodeath = 0;
  self.misstimedebounce = 0;
  self.a.disablepain = 0;
  self.laserenabled = 0;
}

function function_f7a8bcd86dc6ead3() {
  level.fnanimatedprop_setup = &animatedprop_setup;
  level.fnanimatedprop_startanim = &animatedprop_setanim;
  level.fnanimatedprop_setanim = &animatedprop_setanim;
}

function animatedprop_setup(modelname, var, origin, angles) {
  assert(isDefined(level.scr_model));
  assert(isDefined(level.scr_model[modelname]));
  prop = spawn("script_model", origin);
  prop.angles = angles;
  prop setModel(level.scr_model[modelname]);
  self.animated_prop = prop;
}

function animatedprop_setanim(propname, param) {
  assert(isDefined(self.animated_prop));
  assert(isDefined(level.scr_anim[propname]));
  propanim = level.scr_anim[propname][param];
  self.animated_prop scriptmodelplayanimdeltamotion(propanim);
}

function asm_handlenotetracks(note, animstate, animindex, animtime) {
  asm::asm_fireevent(self.asmname, note);
}

function asm_shoulddeathtransition(asmname, currentstate) {
  assertmsg("<dev string:x24>" + asmname + "<dev string:x37>");
}

function asm_settransitionorientmode_transition(orient_mode) {
  switch (orient_mode) {
    case #"hash_96a6a25bd7beed30":
      var_bea7fb00cbc6d91e = 1024;

      if(utility::actor_is3d()) {
        orient_angles = self.angles;

        if(isDefined(self.node) && distancesquared(self.origin, self.node.origin) < var_bea7fb00cbc6d91e) {
          orient_angles = self function_dabf98356d840a64(self.node);
        }

        self orientmode("face angle 3d", orient_angles);
      } else {
        yaw = self.angles[1];

        if(isDefined(self.node) && distancesquared(self.origin, self.node.origin) < var_bea7fb00cbc6d91e) {
          yaw = utility::getnodeforwardyaw(self.node);
        }

        self orientmode("face angle", yaw);
      }

      break;
    default:
      self orientmode(orient_mode);
      break;
  }
}

function asm_settransitionorientmode_legacy(orient_mode) {
  switch (orient_mode) {
    case #"hash_a6238b3102248f7f":
      pathgoal = self.pathgoalpos;

      if(isDefined(pathgoal)) {
        delta = pathgoal - self.origin;
        dir = vectorNormalize(delta);
        face_angles = vectortoangles(dir);
        self orientmode("face angle", face_angles[1]);
        break;
      }
    case #"hash_579a1f64b8b40d31":
      self orientmode("face current");
      break;
    case #"hash_87fdfc09c0f3853e":
    case #"hash_f51882822bb936c8":
      self orientmode(orient_mode);
      break;
    case #"hash_96a6a25bd7beed30":
      yaw = self.angles[1];
      var_bea7fb00cbc6d91e = 1024;

      if(isDefined(self.node) && distancesquared(self.origin, self.node.origin) < var_bea7fb00cbc6d91e) {
        yaw = utility::getnodeforwardyaw(self.node);
      }

      self orientmode("face angle", yaw);
      break;
    default:
      assert(0, "<dev string:x67>");
      break;
  }
}

function asm_getanimindex(asmname, statename, params) {
  return self asmgetanim(asmname, statename, params);
}

function asm_playadditiveanimloopstate_mp(asmname, statename, params) {}

function asm_animhasfacialoverridemp(a_anim) {
  if(!animisleaf(a_anim)) {
    return 0;
  }

  return animhasnotetrack(a_anim, "facial_override");
}

function asm_playfacialanim_mp(asmname, statename, animname) {
  if(archetypehasstate(asmname, statename)) {
    animid = animname;

    if(isstring(animname)) {
      animid = asm::asm_lookupanimfromaliasifexists(statename, animname);
    }

    self setfacialindexfromasm(asmname, statename, animid);
  }
}

function asm_playfacialaniminternalmp(a_anim, a_state) {
  if(!utility::isfacialstateallowed("asm")) {
    return;
  }

  if(isDefined(a_anim) && asm_animhasfacialoverridemp(a_anim)) {
    return;
  }

  headknob = asm::asm_lookupanimfromaliasifexists("knobs", "head");

  if(!isDefined(headknob)) {
    return;
  }

  if(!isDefined(self.asm.facial_state)) {
    self.asm.facial_state = "";
  }

  utility::setfacialstate("asm");

  if(isai(self)) {
    self setfacialindex(a_state);
  }
}

function asm_setanimScripted() {
  self animmode("noclip");
  self orientmode("face angle", self.angles[1]);
  asm::asm_clearfacialanim();
  asm_bb::bb_setanimScripted();
  self asmsetstate(self.asmname, "animscripted");
  self scriptedanimstarted();
}