/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\mp_dialogue.gsc
**************************************/

#using script_7b1e082b2533e255;
#using scripts\anim\dialogue;
#using scripts\asm\asm;
#using scripts\asm\shared\utility;
#using scripts\common\utility;

#namespace mp_dialogue;

function main() {
  level.dialogue_playing = 0;
  level.current_dialogue = "";
  level.vo_playsoundfunc = &function_211912730ac7cee1;
  level.var_417561f3a462d6c3 = &function_98f8ec111ca1327;
  level.var_8e07c78f18ec732d = &function_6afd2adca8432d75;
}

function function_98f8ec111ca1327(origin, radius, desiredteam, excludeents) {
  if(isDefined(excludeents) && !isarray(excludeents)) {
    excludeents = [excludeents];
  }

  if(level.var_f8f564d5b2b09e05 ?? utility::function_645a77750f1850b5()) {
    return getentitiesinradiusfrompartitiongrid(origin, radius, createentitytypemask(["etype_player"]), excludeents, desiredteam);
  }

  return player_utility::script_getplayersinradius(origin, radius, desiredteam, excludeents);
}

function function_6afd2adca8432d75(origin, radius, desiredteam, excludeents) {
  if(isDefined(excludeents) && !isarray(excludeents)) {
    excludeents = [excludeents];
  }

  if(level.var_f8f564d5b2b09e05 ?? utility::function_645a77750f1850b5()) {
    return getentitiesinradiusfrompartitiongrid(origin, radius, createentitytypemask(["etype_ai"]), excludeents, desiredteam);
  }

  if(isDefined(excludeents) && excludeents.size) {
    return arrayremove(getaiarrayinradius(origin, radius, desiredteam), excludeents);
  }

  if(isDefined(desiredteam)) {
    return getaiarrayinradius(origin, radius, desiredteam);
  }

  return getaiarrayinradius(origin, radius);
}

function function_211912730ac7cee1(alias, audience, var_520a66d8d2b337d3) {
  speaker = self;

  if(!isDefined(audience)) {
    audience = self.var_324f47f53056948;
  }

  if(isstruct(self) && isDefined(self.vo_parent)) {
    speaker = self.vo_parent;
  }

  self notify(#"stop_dialogue");
  context = self.isradioemitter ? "dx_radio_3d" : undefined;
  speaker thread function_ebae15e127c1b107(alias, context, audience, var_520a66d8d2b337d3);

  if(!self.skip_face && (isai(self) || self.fakeactor_face_anim)) {
    face_anim = dialogue::function_511f573a5f91fa32(alias);

    if(isDefined(face_anim)) {
      thread anim_facialanim(self, alias, face_anim);
    } else {
      intensity = get_intensity(alias);
      thread anim_facialfiller("stop_facialFiller", undefined, 0, undefined, intensity);
    }
  }

  result = function_99504ea483ea8eb3(alias);
  self notify(#"stop_facialFiller");
  return istrue(result);
}

function function_99504ea483ea8eb3(alias) {
  self endon(#"death");
  self endon(#"stop_dialogue");
  duration = lookupsoundlength(alias, istrue(level.var_34e2903bffd9b28b)) / 1000;
  wait duration;
  return true;
}

function get_intensity(alias) {
  var_7237854e3be197ca = self.var_b3a63e2f1f8cf95b;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_37138c1c61090afb = ["sm", "sm", "md", "lg"];
  intensity = soundgetintensity(alias) ?? 0;
  return var_37138c1c61090afb[intensity];
}

function function_ebae15e127c1b107(alias, context, audience, var_520a66d8d2b337d3) {
  self stopsounds(1);
  self stopsoundchannel("voice_bchatter_1_3d", 1);
  waitframe();

  if(utility::is_dead_or_dying(self)) {
    return;
  }

  if(isPlayer(audience)) {
    self playsoundtoplayer(alias, audience, self);
    return;
  }

  if(isstring(audience)) {
    if(isPlayer(self)) {
      self playsoundtoteam(alias, audience, self, self);
    } else {
      self playsoundtoteam(alias, audience, undefined, self);
    }

    return;
  }

  if(isarray(audience)) {
    foreach(player_or_team in audience) {
      thread function_ebae15e127c1b107(alias, context, player_or_team);
    }

    return;
  }

  if(isDefined(context)) {
    self playcontextsound(alias, "dx_type", context);
    return;
  }

  if(isPlayer(self) || isagent(self)) {
    self playsoundatviewheight(alias);
    return;
  }

  if(var_520a66d8d2b337d3) {
    self function_79b438d0acfbcc69(alias, undefined, self);
    return;
  }

  self playSound(alias, undefined, self);
}

function anim_facialfiller(msg, looktarget, force, msg_ent, intensity = "sm") {
  self endon(#"death");
  self notify(#"hash_79a5db3b88cd433c");

  if(!isDefined(msg_ent)) {
    msg_ent = self;
  }

  if(isai(self) && !isalive(self)) {
    return;
  }

  if(!isai(self)) {
    if(!isDefined(self.fakeactor_face_anim)) {
      return;
    } else if(!self.fakeactor_face_anim || !isalive(self)) {
      return;
    }
  }

  if(self.nofacialfiller) {
    return;
  }

  if(!force && !utility::isfacialstateallowed("filler")) {
    return;
  }

  if(self.unittype == "c6" || self.unittype == "c8" || self.unittype == "c12") {
    return;
  }

  self notify(#"hash_c3e050e01ac37e5b");
  self endon(#"hash_c3e050e01ac37e5b");
  waittillframeend();

  if(!isDefined(looktarget) && isDefined(self.bc_looktarget)) {
    looktarget = self.bc_looktarget;
  }

  archetype = utility::function_18bf04f16702b9b2();
  talkanim = self.defaulttalk;
  headknob = self.scriptedtalkingknob;
  assert(isalive(self));
  utility::setfacialstate("filler");

  if(archetype != "") {
    if(isai(self)) {
      self setfacialindex("talk_" + intensity);
    } else if(self.var_2eb71d32b982e8a4) {
      utility::function_be1ba362de53a104("talk_" + intensity);
    } else {
      utility::setfacialindexfornonai("talk_" + intensity);
    }
  } else {
    self setanimknoblimitedrestart(talkanim, 1, 0, 1);
    self setanim(headknob, 5, 0.267);
  }

  msg_ent waittill(msg);

  if(archetype != "" && isai(self)) {
    self setfacialindex("none");
  } else if(self.var_2eb71d32b982e8a4 && isDefined(self.capanimset)) {
    utility::function_be1ba362de53a104("none");
  }

  utility::clearfacialstate("filler");
}

function anim_facialanim(guy, anime, faceanim) {
  guy endon(#"death");
  self endon(anime);
  guy notify(#"hash_c3e050e01ac37e5b");
  guy notify(#"hash_79a5db3b88cd433c");
  utility::disabledefaultfacialanims();
  waittillframeend();

  if(!isDefined(self.scriptedtalkingknob)) {
    self.scriptedtalkingknob = asm::asm_getxanim("knobs", asm::asm_lookupanimfromalias("knobs", "scripted_talking"));
  }

  animflag = "scripted_face_" + anime;
  guy setanim(self.scriptedtalkingknob, 1, 0.2);
  guy setflaggedanimknobrestart(animflag, faceanim, 1, 0, 1);
  thread clearfaceanimonanimdone(guy, animflag, anime);
}

function clearfaceanimonanimdone(guy, animflag, anime) {
  guy endon(#"death");
  guy endon(#"hash_79a5db3b88cd433c");
  guy waittillmatch(animflag, #"end");
  guy notify(#"hash_94fb3cd4a45cc26e");
  guy clearanim(self.scriptedtalkingknob, 0.2);
  utility::disabledefaultfacialanims(0);
}