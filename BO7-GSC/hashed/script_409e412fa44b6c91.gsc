/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_409e412fa44b6c91.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_7a62a760eea61a84;
#using script_7af4b8f37e520205;
#using scripts\common\damage_effects;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\mp_agent;

#namespace namespace_512cbd6ffc19387;

function function_b2c44c2beeec92ac(var_fd216f46d4a33880, var_349ee6f8c30659f1) {
  if(!isDefined(level.var_6c97adc07a70b7fc)) {
    level.var_6c97adc07a70b7fc = [];
  }

  if(!isDefined(level.var_2e61ab2b37d9ba6f)) {
    level.var_2e61ab2b37d9ba6f = [];
  }

  foreach(target_array in var_fd216f46d4a33880) {
    var_95f80e24c6f710b0 = target_array[0];
    target_type = target_array[1];
    origin = target_array[2];
    angles = target_array[3];
    var_8ec6c61df26369da = target_array[4];

    if(target_type == 2) {
      continue;
    }

    [origin, angles] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234(origin, angles, var_349ee6f8c30659f1);
    targetdata = spawnStruct();
    targetdata.target_type = target_type;
    targetdata.origin = origin;
    targetdata.angles = angles;
    targetdata.var_8ec6c61df26369da = var_8ec6c61df26369da;
    targetdata.target = undefined;

    if(target_type == 1) {
      targetdata.health = level.var_4c27a30d5434547b;
    } else if(target_type == 2) {
      targetdata.health = level.var_4c27a30d5434547b;
    }

    if(isDefined(targetdata)) {
      foreach(group_name in var_95f80e24c6f710b0) {
        if(!isDefined(level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][group_name])) {
          level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][group_name] = [];
        }

        if(!isDefined(level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1])) {
          level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1] = [];
        }

        level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][group_name][level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][group_name].size] = targetdata;
        level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1][level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1].size] = targetdata;
      }
    }
  }

  return true;
}

function function_bdd8b3c85cece6b4(var_349ee6f8c30659f1, var_e63d313dfe4e5a40) {
  targets = level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][var_e63d313dfe4e5a40];

  foreach(targetdata in targets) {
    if(targetdata.target_type == 1) {
      targetdata.target = function_139b993fdeb62430(targetdata.origin, targetdata.angles, targetdata.health, targetdata.var_8ec6c61df26369da);
    } else if(targetdata.target_type == 2) {
      targetdata.target = function_bc605a7bf950fe4(targetdata.origin, targetdata.angles, -40, targetdata.health, targetdata.var_8ec6c61df26369da);
    }

    if(isDefined(targetdata.target)) {
      function_ed7e4e390edfa669(targetdata.target, 0);
    }
  }
}

function private function_2b0b7e82b01c054c(targetdata) {
  if(isDefined(targetdata.target)) {
    if(isDefined(targetdata.target.pingmarker)) {
      targetdata.target.pingmarker destroy();
      targetdata.target.pingmarker = undefined;
    }

    targetdata.target delete();
    targetdata.target = undefined;
  }
}

function private function_db5dd1759303d766(var_349ee6f8c30659f1, var_e63d313dfe4e5a40) {
  targets = level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][var_e63d313dfe4e5a40];

  foreach(targetdata in targets) {
    function_2b0b7e82b01c054c(targetdata);
  }
}

function function_a028ec2a35d56827(var_349ee6f8c30659f1) {
  foreach(targetdata in level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1]) {
    function_2b0b7e82b01c054c(targetdata);
  }
}

function private function_2125c1ceca157ae2(var_349ee6f8c30659f1, var_71f08fd2cf853161) {
  foreach(targetdata in level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1]) {
    target = targetdata.target;

    if(isDefined(target)) {
      function_ed7e4e390edfa669(target, var_71f08fd2cf853161);
    }
  }
}

function private function_2d02218ae92b9b9a(var_349ee6f8c30659f1, var_90f374dcdee2f09e, var_5fba7026c242c338) {
  foreach(targetdata in level.var_6c97adc07a70b7fc[var_349ee6f8c30659f1]) {
    target = targetdata.target;

    if(isDefined(target)) {
      function_374d87d39fc4b28f(target, var_5fba7026c242c338);

      if(var_90f374dcdee2f09e) {
        function_dfda46466478db2a(target, undefined);
      }
    }
  }
}

function private function_6bd2fbc188d8c004(player, var_90f374dcdee2f09e, delay_time, var_5fba7026c242c338) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait delay_time;
  thread function_2d02218ae92b9b9a(player.var_349ee6f8c30659f1, var_90f374dcdee2f09e, var_5fba7026c242c338);
}

function function_1852fc4473135ca4(var_349ee6f8c30659f1, var_e63d313dfe4e5a40, var_9360681aa67fb3d9 = undefined, var_a60e535b918b61cc = undefined) {
  targets = level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][var_e63d313dfe4e5a40];

  foreach(targetdata in targets) {
    target = targetdata.target;

    if(isDefined(target)) {
      function_510b9e0a90270b53(target);
      target_enableoutline(target, var_a60e535b918b61cc);
      target setCanDamage(1);
      function_dfda46466478db2a(target, var_9360681aa67fb3d9);
    }
  }

  return targets;
}

function function_70bfc41268e6eb1d(var_349ee6f8c30659f1, var_e63d313dfe4e5a40) {
  targets = level.var_2e61ab2b37d9ba6f[var_349ee6f8c30659f1][var_e63d313dfe4e5a40];

  foreach(targetdata in targets) {
    target = targetdata.target;

    if(isDefined(target)) {
      function_42c5592ce8a29c26(target);
      target_disableoutline(target);
      target setCanDamage(0);
      function_dfda46466478db2a(target, undefined);
    }
  }

  return targets;
}

function function_dd238173cc767f87(player, var_e63d313dfe4e5a40, amount = undefined) {
  level endon(#"game_ended");
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  targets = level.var_2e61ab2b37d9ba6f[player.var_349ee6f8c30659f1][var_e63d313dfe4e5a40];
  var_d998843bd69bb6ff = [];

  for(i = 0; i < targets.size; i++) {
    target = targets[i].target;

    if(isDefined(target) && !target getcandamage()) {
      var_d998843bd69bb6ff[i] = 1;
    }
  }

  if(var_d998843bd69bb6ff.size == targets.size) {
    self notify(#"targets_dead");
    return;
  }

  if(!isDefined(amount)) {
    amount = targets.size - var_d998843bd69bb6ff.size;
  }

  if(amount > 1) {
    namespace_47bdc2ae1bd4d592::function_98702f770499bea1(player, 0, amount);
  }

  targets_dead = 0;

  while(true) {
    for(i = 0; i < targets.size; i++) {
      target = targets[i].target;

      if(isDefined(target) && !var_d998843bd69bb6ff[i] && !target getcandamage()) {
        targets_dead++;
        var_d998843bd69bb6ff[i] = 1;
        namespace_47bdc2ae1bd4d592::function_baee265bb13dd11e(player, targets_dead, amount);
      }
    }

    if(targets_dead >= amount) {
      self notify(#"targets_dead");

      if(namespace_47bdc2ae1bd4d592::function_ce08700870078f55(player)) {
        namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player, 1);
      }

      break;
    }

    waitframe();
  }
}

function private function_139b993fdeb62430(origin, angles, health = level.var_4c27a30d5434547b, var_8ec6c61df26369da = 1) {
  var_c9d386cb6d4f8f03 = 32;
  target = spawn("script_model", origin);
  target function_b398682b38f521f5(1);
  target.angles = angles;
  target setModel(level.var_1998df42818378d8);
  target.health = health;
  target.maxhealth = health;
  target.type = 1;
  target.var_7972880ea8fb5b4c = level.var_3db0c01d529ca46;
  target.var_8ec6c61df26369da = var_8ec6c61df26369da;
  target.attached_models = [];
  target.standing_state = 1;

  if(level.var_8a57f85550bb9bfc != "") {
    arm = spawn("script_model", origin);
    arm notsolid();
    target function_b398682b38f521f5(1);
    arm.angles = angles;
    arm setModel(level.var_8a57f85550bb9bfc);
    arm linkTo(target);
    target.attached_models[target.attached_models.size] = arm;
  }

  target.var_514ac96c6290c3a3 = target.angles + (-90, 0, 0);
  target.var_659ccd9320b9e9 = target.angles + (90, 0, 0);
  target.up_angles = target.angles;
  return target;
}

function private function_bc605a7bf950fe4(origin, angles, z_offset = 0, health = level.var_9a263f6a24a22e91, var_8ec6c61df26369da = 1) {
  origin = (origin[0], origin[1], origin[2] + z_offset);
  target = spawn("script_model", origin);
  target.angles = angles;
  target setModel(level.var_86909adbf29bcee);
  target.health = health;
  target.maxhealth = health;
  target.type = 2;
  target.var_7972880ea8fb5b4c = level.var_3db0c01d529ca46;
  target.var_8ec6c61df26369da = var_8ec6c61df26369da;
  return target;
}

function private target_delete(target) {
  foreach(model in target.attached_models) {
    model delete();
  }

  target.attached_models = [];
  target delete();
}

function private function_42c5592ce8a29c26(target, backwards = 1, var_71f08fd2cf853161 = 1, instant = 0) {
  if(isDefined(target.pingmarker)) {
    target.pingmarker.alpha = 0;
  }

  if(target.type == 2) {
    return 0;
  }

  anim_time = 0;

  if(target.standing_state === 1) {
    anim_time = level.var_2852aba0c58f9a49;
    down_angles = backwards ? target.var_514ac96c6290c3a3 : target.var_659ccd9320b9e9;

    if(instant) {
      target.angles = down_angles;
    } else {
      target rotateTo(down_angles, anim_time);

      if(var_71f08fd2cf853161) {
        playsoundatpos(target.origin + (0, 0, 10), level.var_985afc1a619bdf7c);
      }
    }
  }

  target disableaimassist();
  target.standing_state = 2;
  return anim_time;
}

function private function_510b9e0a90270b53(target, var_5fba7026c242c338 = 1) {
  if(isDefined(target.pingmarker)) {
    target.pingmarker.alpha = 1;
  }

  if(target.type == 2) {
    return 0;
  }

  anim_time = 0;

  if(target.standing_state === 2) {
    anim_time = level.var_2852aba0c58f9a49;
    target rotateTo(target.up_angles, anim_time);

    if(var_5fba7026c242c338) {
      playsoundatpos(target.origin + (0, 0, 10), level.var_b0bce36ee2f13c0b);
    }
  }

  target enableaimassist();
  target.standing_state = 1;
  return anim_time;
}

function private target_enableoutline(target, var_a60e535b918b61cc = undefined) {
  if(!isDefined(target.outline_id)) {
    target.outline_id = outline::outlineenableforall(target, var_a60e535b918b61cc ?? "outline_nodepth_red", "level_script");
  }
}

function private target_disableoutline(target) {
  if(isDefined(target.outline_id)) {
    outline::outlinedisable(target.outline_id, target);
    target.outline_id = undefined;
  }
}

function private function_dfda46466478db2a(target, var_78a357bb27545fd4) {
  target.ondamagevalidation = var_78a357bb27545fd4;
}

function private function_374d87d39fc4b28f(target, var_5fba7026c242c338) {
  target notify(#"hash_4f194e6fc0613101");

  if(!target.var_8ec6c61df26369da) {
    function_42c5592ce8a29c26(target, 1, var_5fba7026c242c338);
    target_disableoutline(target);
    target setCanDamage(0);
    return;
  }

  function_510b9e0a90270b53(target, var_5fba7026c242c338);
  target_disableoutline(target);
  target setCanDamage(1);
  target.health = target.maxhealth;
  thread function_71a7c54086f9cd2c(target);
}

function private function_ed7e4e390edfa669(target, var_71f08fd2cf853161) {
  target notify(#"hash_e10ad0cc75ee9a0a");
  target setCanDamage(0);
  function_42c5592ce8a29c26(target, 0, var_71f08fd2cf853161, 1);
  target_disableoutline(target);
  target.var_79a79be0f58aae7f = 1;
  target.var_6615e137ca2bc970 = 0;
  thread function_1980abc5d9a71f67(target);
}

function private function_71a7c54086f9cd2c(target) {
  level endon(#"game_ended");
  target endon(#"delete");
  target endon(#"hash_e10ad0cc75ee9a0a");

  while(true) {
    target waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);
    var_cb531b3fd6432802 = function_7cef94a8490b6371(attacker.angles, target.angles);

    if(!target.var_7972880ea8fb5b4c && var_cb531b3fd6432802 && utility::getdamagetype(meansofdeath) == "bullet") {
      continue;
    }

    target.health -= damage;
    is_dead = target.health <= 0;
    showhitmarker(attacker, target, is_dead);

    if(is_dead) {
      target notify(#"death");
      target setCanDamage(0);
      function_42c5592ce8a29c26(target, !var_cb531b3fd6432802);
      wait 1.5;
      anim_time = function_510b9e0a90270b53(target);
      wait anim_time;
      target setCanDamage(1);
      target.health = target.maxhealth;
    }
  }
}

function private function_1980abc5d9a71f67(target) {
  level endon(#"game_ended");
  target endon(#"delete");
  target endon(#"hash_4f194e6fc0613101");

  while(true) {
    target waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon, origin, angles, normal, var_7edd83e15d43a9b0);

    if(weapon.offhandtype == "secondary" && isDefined(attacker)) {
      equipment_ref = attacker equipment_mp::getcurrentequipment("secondary");

      if(equipment_ref === level.var_4ff6f0255a31be66 || equipment_ref == level.var_60d960ce8b588279) {
        continue;
      }
    }

    if(damage_effects::function_1e948faff668cf2(meansofdeath)) {
      continue;
    }

    if(isDefined(target.ondamagevalidation) && ![[target.ondamagevalidation]](attacker, meansofdeath, weapon)) {
      if(isPlayer(attacker)) {
        target playsoundtoplayer(level.var_4304404996b50194, attacker);
      }

      continue;
    }

    var_cb531b3fd6432802 = function_7cef94a8490b6371(attacker.angles, target.angles);

    if(!target.var_7972880ea8fb5b4c && var_cb531b3fd6432802 && utility::getdamagetype(meansofdeath) == "bullet") {
      continue;
    }

    target.var_6615e137ca2bc970++;
    is_dead = target.var_6615e137ca2bc970 >= target.var_79a79be0f58aae7f;
    showhitmarker(attacker, target, is_dead);

    if(is_dead) {
      target notify(#"death");
      target setCanDamage(0);
      function_42c5592ce8a29c26(target, !var_cb531b3fd6432802);
      target_disableoutline(target);

      if(isPlayer(attacker)) {
        target playsoundtoplayer(level.var_8487ce72cc048693, attacker);
      }

      target.var_6615e137ca2bc970 = 0;
    }
  }
}

function private function_7cef94a8490b6371(attacker_angles, target_angles) {
  attacker_forward = vectorNormalize(anglesToForward(attacker_angles));
  target_forward = vectorNormalize(anglesToForward(target_angles));
  var_9d592b3c8ebdee3b = vectordot(attacker_forward, target_forward);
  var_6b36a7cb674fe419 = var_9d592b3c8ebdee3b >= 0;
  return var_6b36a7cb674fe419;
}

function private showhitmarker(attacker, victim, is_dead) {
  attacker damagefeedback::updatehitmarker("standard", is_dead, 0, 0, undefined, undefined, undefined, undefined, 1, undefined, 1);
  attacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", is_dead ? 1 : 0, {
    #victimentity: victim
  });
}

function spawnagent(origin, angles, health, team, add_outline = 0, body_model, head_model, hat_model) {
  agent = mp_agent::spawnnewagentaitype("enemy_sat_mp_training_course_bot", origin, angles);
  agent.team = team;
  agent.health = health;
  agent.cannotmelee = 1;
  agent.disablebulletwhizbyreaction = 1;
  agent setcanusecover(0);
  agent.disablerunngun = 1;
  agent.disabledodge = 1;
  agent.aggressivemode = 0;
  agent.var_63f1ffef1eafa4e4 = 1;
  agent.allowlongdeath = 0;
  agent.var_e404556cbd0d36fd = &function_2d459ce49ce8b45e;
  agent.var_1bf926518b0cb33 = 1;
  agent.allowpain = 0;
  agent.agentdamagefeedback = 1;
  agent enabletraversals(0);
  agent utility::set_movement_speed(0);
  agent.scripted_mode = 1;
  agent.ignoreme = 1;
  agent agent_utils::function_5a10a41aa3be89a0(1);

  if(add_outline) {
    outline::outlineenableforall(agent, "outline_nodepth_red", "level_script");
  }

  if(agent.headmodel && head_model) {
    agent detach(agent.headmodel);
    agent.headmodel = undefined;
    agent attach(head_model, "", 1);
    agent.headmodel = head_model;
  }

  if(agent.hatmodel) {
    agent detach(agent.hatmodel);
    agent.hatmodel = undefined;
  }

  if(body_model) {
    agent setModel(body_model);
  }

  if(hat_model && hat_model != "") {
    agent attach(hat_model, "", 1);
    agent.hatmodel = hat_model;
  }

  return agent;
}

function despawnagent(agent) {
  if(isalive(agent)) {
    agent agent_utils::despawnagent();
  }
}

function function_1c93b967fb276438(player, origin, angles) {
  var_71b3d5720ee1154e = spawn("script_model", origin);
  var_71b3d5720ee1154e setModel("fullbody_mp_hero_wood_training_course");
  var_71b3d5720ee1154e.targetname = "yanim_Woods";
  var_71b3d5720ee1154e solid();
  var_71b3d5720ee1154e.script_animname = var_71b3d5720ee1154e.targetname;
  var_71b3d5720ee1154e.team = player.team;
  wheelchair = spawn("script_model", origin);
  wheelchair setModel("c_t10_usa_hero_woods_safehouse_wheelchair_01_anim");
  wheelchair.targetname = "yanim_Wheelchair";
  wheelchair.script_animname = wheelchair.targetname;
  wheelchair solid();
  var_71b3d5720ee1154e.wheelchair = wheelchair;
  var_5c11ace5ae14ad8 = spawn("script_model", origin);
  var_5c11ace5ae14ad8 setModel("wpn_wm_p01_ar_coslo723_training_course");
  var_5c11ace5ae14ad8.targetname = "yanim_Gun";
  var_5c11ace5ae14ad8.script_animname = var_5c11ace5ae14ad8.targetname;
  var_5c11ace5ae14ad8 solid();
  var_5c11ace5ae14ad8 hide();
  var_71b3d5720ee1154e.var_5c11ace5ae14ad8 = var_5c11ace5ae14ad8;
  return var_71b3d5720ee1154e;
}

function function_cf5c6d1b5b216a8e() {
  return ["dx_bc_panc_tcac_pan1_moving", "dx_bc_panc_tcac_pan2_moving", "dx_bc_panc_tcac_pan3_moving", "dx_bc_panc_tcac_pan1_immoving", "dx_bc_panc_tcac_pan2_immoving", "dx_bc_panc_tcac_pan3_immoving", "dx_bc_panc_tcac_pan1_pushingup", "dx_bc_panc_tcac_pan2_pushingup", "dx_bc_panc_tcac_pan3_pushingup", "dx_bc_panc_tcac_pan1_pushingforward", "dx_bc_panc_tcac_pan2_pushingforward", "dx_bc_panc_tcac_pan3_pushingforward", "dx_bc_panc_tcac_pan1_movingup", "dx_bc_panc_tcac_pan2_movingup", "dx_bc_panc_tcac_pan3_movingup"];
}

function function_f7e26bf874373e37(player, entity, shader, alpha = 1, y_offset = 0) {
  pingmarker = newclienthudelem(player);
  pingmarker.alpha = alpha;
  pingmarker setshader(shader, 128, 128);
  pingmarker setwaypoint(1, 1, 0, 0);
  pingmarker linkwaypointtotargetwithoffset(entity, (0, 0, y_offset));
  entity.pingmarker = pingmarker;
  return pingmarker;
}

function function_e8d6f6d526d3e9d2() {
  return true;
}

function function_b3d358f2f43b564c(agent, value) {
  agent.magicbulletshield = value;
}

function function_d42a29e61dd9e610(agent, player, damage_amount) {
  player endon(#"hash_ab82ae52a4052a44");
  agent endon(#"death");
  player endon(#"death_or_disconnect");

  if(!agent tagexists("tag_flash")) {
    return;
  }

  function_bc2d17578622fd93(agent, player, 0);
  wait 0.2;
  player dodamage(damage_amount, agent.origin, agent, undefined, "MOD_RIFLE_BULLET", agent.primaryweapon);
}

function function_bc2d17578622fd93(agent, player, var_c970e33ca7a31862) {
  agent shoot(0, player, 1, 0, 1);
  end = player getEye();
  start = agent.origin + (0, 0, 40);

  if(agent tagexists("tag_flash") == 1) {
    start = agent gettagorigin("tag_flash");
    playFX(utility::getfx("vfx_muzzle_flash"), start, anglesToForward(start), anglestoup(start));
  }

  if(var_c970e33ca7a31862) {
    magicbullet(agent.primaryweapon, start, player.origin + (0, 0, 15), agent);
  }
}

function function_2d459ce49ce8b45e(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(self.var_4a874452f6cc8b16) {
    return (function_bbcd7f83bcda79a5(eattacker, smeansofdeath, objweapon) ? 999 : 0);
  }

  if(self.var_e09d9d99243f8f4f && sweapon.classname == "turret") {
    return idamage;
  }

  if(self.var_a6537bd86d98c4c3 && smeansofdeath == "MOD_GRENADE_SPLASH" || self.var_a0f6e018ec1791ce && smeansofdeath == "MOD_EXECUTION") {
    return 999;
  }

  if(smeansofdeath == "MOD_EXPLOSIVE" && self.var_24a1420909f74bf4) {
    return idamage;
  }

  if(!utility::isbulletdamage(smeansofdeath)) {
    return 0;
  }

  if(self.magicbulletshield) {
    return 0;
  }

  if(isDefined(eattacker) && !isalive(eattacker)) {
    return 0;
  }

  return idamage;
}

function function_bbcd7f83bcda79a5(eattacker, smeansofdeath, objweapon) {
  var_5f64f9d265ee7357 = self[[self.var_4a874452f6cc8b16]](eattacker, smeansofdeath, objweapon);

  if(!isPlayer(eattacker)) {
    eattacker = eattacker.owner;
  }

  if(eattacker && isPlayer(eattacker)) {
    eattacker playsoundtoplayer(var_5f64f9d265ee7357 ? level.var_8487ce72cc048693 : level.var_4304404996b50194, eattacker);
  }

  return var_5f64f9d265ee7357;
}

function function_2e48a30dec1b5d77(player, agent, success, var_e4f35e32dab36d71, var_bf38bee2faed52a, success_damage, fail_damage, var_526b354c2ff59e1, var_54aa554c327b5cf) {
  player endon(#"hash_ab82ae52a4052a44");
  agent endon(#"death");
  player endon(#"disconnect");
  wait success ? var_e4f35e32dab36d71 : var_bf38bee2faed52a;

  while(true) {
    trace = trace::ray_trace(agent getEye(), player getEye(), agent, undefined);

    if(trace["entity"] === player) {
      var_65c55325765f1984 = success ? success_damage : fail_damage;
      thread function_d42a29e61dd9e610(agent, player, var_65c55325765f1984);

      if(isalive(player)) {
        wait randomfloatrange(var_526b354c2ff59e1, var_54aa554c327b5cf);
      }
    }

    waitframe();
  }
}

function function_627eacd3e7dbf412(player, var_e3a1280cc76fafc8) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  corpses = function_955f614470e71cb2(player.origin, 4000, 1);

  if(corpses.size == 0) {
    return;
  }

  while(true) {
    foreach(index, corpse in corpses) {
      if(!isDefined(corpse)) {
        continue;
      }

      var_4a1e4cdbe9485a48 = vectorNormalize(corpse.origin - player getEye());
      dotproduct = vectordot(vectorNormalize(anglesToForward(player.angles)), var_4a1e4cdbe9485a48);

      if(dotproduct < 0.5 && distancesquared(player.origin, corpse.origin) >= var_e3a1280cc76fafc8) {
        corpse delete();
        corpses[index] = undefined;
      }
    }

    if(corpses.size == 0) {
      break;
    }

    wait 1;
  }
}

function function_c06c98d7da9ead59(player) {
  function_a62e9fb7be9ff0a6(player.origin, 4000, 1);
}