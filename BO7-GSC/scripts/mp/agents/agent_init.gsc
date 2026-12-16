/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\agents\agent_init.gsc
********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\anim\face;
#using scripts\anim\shared;
#using scripts\asm\asm_mp;
#using scripts\asm\shared\mp\utility;
#using scripts\common\utility;
#using scripts\mp\mp_agent;

#namespace agent_init;

function agent_init() {
  if(isDefined(anim.notfirsttime)) {
    return;
  }

  anim.notfirsttime = 1;
  shared::initanimvars();
  asm_mp::function_f7a8bcd86dc6ead3();
  shared::initmeleecharges();
  shared::setuprandomtable();
  shared::init_squadmanager();
  setupgrenades();
  initanimcallbacks();
  function_aa5164693cf50c5b();
  initstealthfuncsmp();
  face::initlevelface();
}

function setupgrenades() {
  aisetgrenadetimer(undefined, "lethal", randomintrange(0, 20000));
  aisetgrenadetimer(undefined, "tactical", randomintrange(0, 20000));
}

function initanimcallbacks() {
  if(!isDefined(anim.callbacks)) {
    anim.callbacks = [];
  }

  anim.callbacks["PlaySoundAtViewHeight"] = &play_sound_at_viewheightmp;
}

function function_aa5164693cf50c5b() {
  utility::registersharedfunc(#"ai", #"onhumanoidagentkilledcommon_sharedfunc", &mp_agent::on_humanoid_agent_killed_common);
  utility::registersharedfunc(#"ai", #"spawnnewaitype_sharedfunc", &mp_agent::spawnnewagentaitype);
  utility::registersharedfunc(#"ai", #"hack", &mp_agent::agent_hack);
  utility::registersharedfunc(#"ai", #"animscripted_sharedfunc", &utility::animscriptedagent);
  utility::registersharedfunc(#"ai", #"hash_eeabeb442ca0054", &utility::function_4c656524ecb504d6);
  utility::registersharedfunc(#"ai", #"get_aitype_by_subclass_sharedfunc", &agent_utils::function_a1bcd6f672257d86);
  utility::registersharedfunc(#"ai", #"getfreeaicount", &function_52064c9536feae8a);
}

function private function_52064c9536feae8a() {
  return getfreeagentcount();
}

function play_sound_at_viewheightmp(aliasname, notification_string, var_868a4b7218755765) {
  if(!isDefined(aliasname)) {
    return;
  }

  if(!soundexists(aliasname)) {
    return;
  }

  self playsoundatviewheight(aliasname, undefined, self);

  if(isDefined(notification_string)) {
    wait lookupsoundlength(aliasname) / 1000;
    self notify(notification_string);
  }
}

function initstealthfuncsmp() {
  level.stealthinit = &initstealthmp;
}

function getcorpsearraymp() {
  return [];
}

function initstealthmp() {
  level.fngetcorpsearrayfunc = &getcorpsearraymp;
}