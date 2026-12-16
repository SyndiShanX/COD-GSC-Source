/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6f63cd4045c57150.gsc
**********************************************/

#using script_493b50b7b643c1cb;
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