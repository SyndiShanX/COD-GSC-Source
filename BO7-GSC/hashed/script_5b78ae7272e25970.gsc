/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5b78ae7272e25970.gsc
**********************************************/

#using script_353e34c229ca1589;
#using scripts\mp\objidpoolmanager;

#namespace namespace_1cdb218d68ef13f6;

function init() {
  if(isDefined(level.var_75a013a02682cd3a)) {
    return;
  }

  var_17ba03caa89d0fe7 = game_utility_mp::function_4b7180ed8c2e9742(#"hash_327dacd467b9a77b");

  if(!isDefined(var_17ba03caa89d0fe7)) {
    return;
  }

  foreach(var_e786a2e15d4887ad in var_17ba03caa89d0fe7.list) {
    state = {};
    state.var_fe9ef1fc7b55d7fc = var_e786a2e15d4887ad.neutrallabel;
    state.var_dfa49eb5b5b6247c = var_e786a2e15d4887ad.friendlylabel;
    state.var_9ca5c1f71df90edb = var_e786a2e15d4887ad.enemylabel;
    state.var_e8496d542c334bc7 = var_e786a2e15d4887ad.backgroundtype == #"default" ? 0 : var_e786a2e15d4887ad.backgroundtype == #"hash_248355f1dc846e66" ? 1 : var_e786a2e15d4887ad.backgroundtype == #"hash_664804980c2ce4c7" ? 2 : var_e786a2e15d4887ad.backgroundtype == #"mission" ? 3 : var_e786a2e15d4887ad.backgroundtype == #"hash_c16e7a4787e42feb" ? 4 : var_e786a2e15d4887ad.backgroundtype == #"poi" ? 5 : var_e786a2e15d4887ad.backgroundtype == #"circle" ? 6 : var_e786a2e15d4887ad.backgroundtype == #"diamond" ? 7 : var_e786a2e15d4887ad.backgroundtype == #"stronghold" ? 8 : var_e786a2e15d4887ad.backgroundtype == #"hash_7bcf0214de40210a" ? 9 : undefined;
    state.var_54849fe014e617f5 = var_e786a2e15d4887ad.iconimage;
    state.z_offset = var_e786a2e15d4887ad.zoffset;
    state.pulse = var_e786a2e15d4887ad.pulse;
    state.var_14f241eccf70c0a9 = var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_8861019ccbd118e1" ? 0 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_3a8c21384d15f6ed" ? 1 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_973be223e3753cb8" ? 2 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_88b7658abfa7b715" ? 3 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_f0a5c06897c2dd62" ? 4 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_88b7628abfa7b1fc" ? 5 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_f8bbf014395455d7" ? 6 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_88b7638abfa7b3af" ? 7 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_88b7608abfa7ae96" ? 8 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_88b7618abfa7b049" ? 9 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"waypoint_bomb" ? 10 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_1e3be9b83317096d" ? 11 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"waypoint_flag" ? 12 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_d824b243b1d06c24" ? 13 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_92babcafbe2a7f3a" ? 14 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_7a159a7aa7edc65b" ? 15 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_a92c8e881068ed2c" ? 16 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_d2f853eac6031c85" ? 17 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_4abe9da4ace2ae15" ? 18 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_eb3dad07c56887e5" ? 19 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_89447e4d46b2f14b" ? 20 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_89447f4d46b2f2fe" ? 21 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_8944804d46b2f4b1" ? 22 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_8944814d46b2f664" ? 23 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_866cb2bdb98b14d9" ? 24 : var_e786a2e15d4887ad.var_f306cc92ea62cdba == #"hash_88b75e8abfa7ab30" ? 25 : undefined;

    if(!isDefined(level.var_75a013a02682cd3a)) {
      level.var_75a013a02682cd3a = [];
    }

    level.var_75a013a02682cd3a[var_e786a2e15d4887ad.key] = state;
  }
}

function function_d0b21e2d9762b2e0(objective_id, var_cc693a0da084b3f2, var_57d7851ec9e7dab2 = undefined) {
  if(!isxhash(var_cc693a0da084b3f2)) {
    var_cc693a0da084b3f2 = getxhash(var_cc693a0da084b3f2);
  }

  state = level.var_75a013a02682cd3a[var_cc693a0da084b3f2];

  if(!isDefined(state)) {
    assertmsg("<dev string:x24>" + var_cc693a0da084b3f2 + "<dev string:x62>");
    return;
  }

  objidpoolmanager::update_objective_setneutrallabel(objective_id, state.var_fe9ef1fc7b55d7fc);
  objidpoolmanager::update_objective_setfriendlylabel(objective_id, state.var_dfa49eb5b5b6247c);
  objidpoolmanager::update_objective_setenemylabel(objective_id, state.var_9ca5c1f71df90edb);
  objidpoolmanager::update_objective_setbackground(objective_id, state.var_e8496d542c334bc7);
  objidpoolmanager::update_objective_icon(objective_id, state.var_54849fe014e617f5);
  objidpoolmanager::update_objective_setzoffset(objective_id, state.z_offset);
  objidpoolmanager::objective_set_pulsate(objective_id, state.pulse);
  objidpoolmanager::function_8aca17b6b24b886e(objective_id, var_57d7851ec9e7dab2 ?? state.var_14f241eccf70c0a9);
}

function function_f12971507e4920a4(objective_id, var_cc693a0da084b3f2) {
  if(!isxhash(var_cc693a0da084b3f2)) {
    var_cc693a0da084b3f2 = getxhash(var_cc693a0da084b3f2);
  }

  state = level.var_75a013a02682cd3a[var_cc693a0da084b3f2];

  if(!isDefined(state)) {
    assertmsg("<dev string:x24>" + var_cc693a0da084b3f2 + "<dev string:x62>");
    return;
  }

  return state;
}