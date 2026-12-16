/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_anims.gsc
************************************************/

#using scripts\mp\common\equipment\fulton.gsc;
#using scripts\common\utility;

#namespace br_anims;

function private autoexec function_ed01b1192a45ba0d() {
  utility::registersharedfunc(#"br", #"hash_51f5e3f503f44967", &init);
}

function init() {
  level.var_d98e7957aed6acf1 = &function_faccffe15b0719f9;
  fulton::fulton_initanims();
}

function function_faccffe15b0719f9(animname) {
  if(!isDefined(level.br_anim[animname])) {
    return 0;
  }

  return getanimlength(level.br_anim[animname]);
}