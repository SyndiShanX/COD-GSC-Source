/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_brtdm_mgl.gsc
*******************************************************/

#using scripts\engine\trace;
#using scripts\engine\utility;
#using scripts\mp\bots\bots_gametype_mp_super;
#using scripts\mp\bots\bots_gametype_super_shared;

#namespace bots_gametype_brtdm_mgl;

function main() {
  setup_callbacks();
  setup_bot_brtdm();
}

function setup_callbacks() {
  namespace_20e38f6d9b1bec9d::initialize();
  level.bot_funcs["\xc5\xb7\xb7l\x11\x91\x93\xf46\xf2$xy\xf2\xd4.f\xfe8}\xf8\xf0\xbe\x91\xbaH\xb3\xbb"] = &function_7d9306fd16e8b270;
}

function setup_bot_brtdm() {
  allieshq = level.brtdm_config.spawnorigin["\x11$\x01a\xde?"];
  axishq = level.brtdm_config.spawnorigin["<|\xd7\x1f"];
  level.var_89e73d54d14df97f = vectornormalize2(allieshq - axishq);
  level.var_2368138431efb55a = (allieshq - axishq) * 0.5 + axishq;
  level.var_3479140c809d7706 = vectornormalize2(level.brtdm_config.circlecenter - level.var_2368138431efb55a);
  level.var_ac666be836b8ae86 = (level.brtdm_config.circleradius - distance2d(level.brtdm_config.circlecenter, level.var_2368138431efb55a)) * 0.8;
  level.var_ff463d207e0cabd3 = level.var_ac666be836b8ae86 * 0.2;
}

function function_7d9306fd16e8b270() {
  randompoint = level.var_2368138431efb55a + (randomfloat(2) - 1) * level.var_ac666be836b8ae86 * level.var_3479140c809d7706 + (randomfloat(2) - 1) * level.var_ff463d207e0cabd3 * level.var_89e73d54d14df97f;
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1);
  randompoint = utility::drop_to_ground((randompoint[0], randompoint[1], 4000), undefined, undefined, undefined, contents);
  randompoint = namespace_ef4547f85724edd1::function_95089351b7addf9f(randompoint);
  return randompoint;
}