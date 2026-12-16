/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cdd5dd8acedd45f.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\damage_effects;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_abece581d00acbd4;

function function_e6f9ca6684759ebe(var_352724c3846e9c3a, var_38b635581d7f2442, var_e38e3beafc581d37) {
  var_f8742a447c4f78f3 = getEntArray(var_352724c3846e9c3a, #script_noteworthy);

  foreach(var_9ff58d5f9c2f6e32 in var_f8742a447c4f78f3) {
    var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3 = getEnt(var_9ff58d5f9c2f6e32.script_linkto, #script_linkname);
    var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3.count = 0;
    var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3 linkTo(var_9ff58d5f9c2f6e32);
    var_9ff58d5f9c2f6e32.trigger_damage = getEnt(var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3.target, #targetname);
    var_9ff58d5f9c2f6e32.trigger_damage enablelinkTo();
    var_9ff58d5f9c2f6e32.trigger_damage linkTo(var_9ff58d5f9c2f6e32);
    player_clip = getEnt(var_9ff58d5f9c2f6e32.trigger_damage.target, #targetname);
    player_clip linkTo(var_9ff58d5f9c2f6e32);
    var_7a82e283629633d0 = getEnt(player_clip.target, #targetname);
    var_7a82e283629633d0 linkTo(var_9ff58d5f9c2f6e32);
    [var_f38b31839b38390] = getscriptablearray(var_7a82e283629633d0.target, #targetname);
    var_f38b31839b38390 enablelinkTo();
    var_f38b31839b38390 linkTo(var_9ff58d5f9c2f6e32);
    var_9ff58d5f9c2f6e32.var_f38b31839b38390 = var_f38b31839b38390;

    if(isDefined(var_9ff58d5f9c2f6e32.target)) {
      start_struct = utility::getStruct(var_9ff58d5f9c2f6e32.target, "targetname");
      var_9ff58d5f9c2f6e32.origin = start_struct.origin;
      var_9ff58d5f9c2f6e32.angles = start_struct.angles;
      var_9ff58d5f9c2f6e32.current_target = var_9ff58d5f9c2f6e32.target;
    }

    if(isDefined(var_e38e3beafc581d37)) {
      var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3.var_e38e3beafc581d37 = var_e38e3beafc581d37;
    }
  }

  var_65ce9444334d9d1f = utility::getStructArray(var_38b635581d7f2442, "script_noteworthy");

  foreach(var_cc964c051f774516 in var_65ce9444334d9d1f) {
    var_2ce543aa20e45d72 = getEnt(var_cc964c051f774516.target, #targetname);

    if(isDefined(var_2ce543aa20e45d72)) {
      var_2ce543aa20e45d72 delete();
    }
  }
}

function function_3be9c58b3da706bb(var_e5970667017bc7f) {
  level endon(var_e5970667017bc7f);

  while(!utility::flag(var_e5970667017bc7f)) {
    self.trigger_damage waittill(#"damage", idamage, eattacker, vhitdir, vpoint, damagetype, modelname, tagname, partname, idflags, objweapon);

    if(isPlayer(eattacker) && damage_effects::function_ae27c589e09c3181(damagetype)) {
      if(objweapon.basenamehash != % "t10_flash_grenade_mp") {
        utility::flag_set(var_e5970667017bc7f);

        iprintlnbold("<dev string:x24>");
      }
    }
  }
}

function function_93d6853cd71db592(var_e5970667017bc7f) {
  level endon(var_e5970667017bc7f);

  while(!utility::flag(var_e5970667017bc7f)) {
    self.var_d0361b1d8c7f1ba3 waittill(#"hash_22170fff358de300");

    do {
      self.var_d0361b1d8c7f1ba3.var_189c5268f29a77ab = utility::array_removedead_or_dying(self.var_d0361b1d8c7f1ba3.var_189c5268f29a77ab);
      var_f73859b3123cac42 = self.trigger_damage getistouchingentities(self.var_d0361b1d8c7f1ba3.var_189c5268f29a77ab);
      wait 1;
    }
    while(var_f73859b3123cac42.size > 0);

    utility::flag_set(var_e5970667017bc7f);
  }
}

function function_75c19bb02c190f86(var_d84f2d4d3c0893dc, var_e5970667017bc7f) {
  level endon(var_e5970667017bc7f);

  while(!utility::flag(var_e5970667017bc7f)) {
    var_d84f2d4d3c0893dc waittill(#"weak_point_destroyed");
    utility::flag_set(var_e5970667017bc7f);
  }
}

function function_3cdfb2ac6ce6549d(struct_targetname, var_e5970667017bc7f, var_a4c086caa1cbfd68, var_41c91f0196923af0, var_49827ced5392711, time_out, var_9fd703e8e079c458, var_9ffa19e8e0a03c72, move_time = 5, rotate_time = 5, acceleration_time = 0.5, deceleration_time = 0.5) {
  utility::flag_clear(var_e5970667017bc7f);
  level endon(var_e5970667017bc7f);
  struct = utility::getStruct(struct_targetname, "targetname");
  thread function_e2f5560f63a19f46(struct, move_time, rotate_time, acceleration_time, deceleration_time);
  wait max(move_time, rotate_time);
  thread function_eec83e80439c009b(var_e5970667017bc7f, var_a4c086caa1cbfd68, var_41c91f0196923af0, var_49827ced5392711, time_out);
}

function function_e2f5560f63a19f46(var_ed92d3edd3eded9, move_time = 5, rotate_time = 5, acceleration_time = 0.5, deceleration_time = 0.5) {
  self.current_target = var_ed92d3edd3eded9.targetname;
  self moveTo(var_ed92d3edd3eded9.origin, move_time, acceleration_time, deceleration_time);
  self rotateTo(var_ed92d3edd3eded9.angles, rotate_time, acceleration_time, deceleration_time);
}

function function_eec83e80439c009b(var_e5970667017bc7f, var_a4c086caa1cbfd68, var_41c91f0196923af0, var_49827ced5392711, time_out, var_d84f2d4d3c0893dc, cleanup_flag, var_1672719186d5bc22) {
  utility::flag_clear(self.targetname);
  self.var_f38b31839b38390 setscriptablepartstate("base", "open_id");
  wait 2;
  self.var_f38b31839b38390 connectpaths();
  requestid = ai_spawn_director::spawn_request(var_a4c086caa1cbfd68, self.var_d0361b1d8c7f1ba3.origin, 20, 1, 1);
  function_c505198907e0d306(requestid, self.var_d0361b1d8c7f1ba3, 1);

  if(isDefined(var_41c91f0196923af0)) {
    function_1a9d724a960fa19d(requestid, var_41c91f0196923af0, 1);
  }

  self.var_d0361b1d8c7f1ba3.var_e5970667017bc7f = var_e5970667017bc7f;
  self.var_d0361b1d8c7f1ba3.var_49827ced5392711 = var_49827ced5392711;
  self.var_d0361b1d8c7f1ba3.var_a4c086caa1cbfd68 = var_a4c086caa1cbfd68;
  self.var_d0361b1d8c7f1ba3.var_189c5268f29a77ab = [];
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_7a69f5a657e24110, self.var_d0361b1d8c7f1ba3);
  ai_spawn_director::function_c99d360d62c49a9c(requestid, &function_877cc7f38cab197b, self);
  ai_spawn_director::function_53289c032f506bb1(requestid, &function_84b4cbf7c849cc4f, self.var_d0361b1d8c7f1ba3);

  if(isDefined(var_d84f2d4d3c0893dc)) {
    thread function_75c19bb02c190f86(var_d84f2d4d3c0893dc, var_e5970667017bc7f);
  } else {
    thread function_3be9c58b3da706bb(var_e5970667017bc7f);
    thread function_93d6853cd71db592(var_e5970667017bc7f);
  }

  if(isDefined(time_out)) {
    thread function_86a92d3ef214c59(var_e5970667017bc7f, time_out);
  }

  thread function_7ad41370b2673e95(var_e5970667017bc7f, var_1672719186d5bc22);
  thread function_41de747edd5c7639(cleanup_flag);
}

function function_7a69f5a657e24110(requestid, var_d0361b1d8c7f1ba3, agent, data) {
  data.spawnspeed = 2;

  if(utility::cointoss()) {
    agent zombie_utils::function_a8ce00e0448cb6f0("super_sprint", "ADZ", 999);
  }

  if(agent.agent_type == "actor_sat_spawner_zombie_base_ob" || agent.agent_type == "actor_sat_spawner_zombie_base_ob_aries_unknown") {
    agent namespace_659599414270bd0a::function_80623a2279a4d888();
  } else {
    agent val::set("mars_parasites", "dont_evolve", 1);
  }

  if(agent.type == "zombie" && isDefined(var_d0361b1d8c7f1ba3.var_e38e3beafc581d37)) {
    agent.var_e38e3beafc581d37 = var_d0361b1d8c7f1ba3.var_e38e3beafc581d37;
  }

  var_d0361b1d8c7f1ba3.var_189c5268f29a77ab[var_d0361b1d8c7f1ba3.var_189c5268f29a77ab.size] = agent;
  var_d0361b1d8c7f1ba3.count++;

  if(var_d0361b1d8c7f1ba3.count >= var_d0361b1d8c7f1ba3.var_49827ced5392711) {
    var_d0361b1d8c7f1ba3 notify(#"hash_22170fff358de300");
  }

  agent.angles = var_d0361b1d8c7f1ba3.angles;

  if(level.players.size > 0) {
    player = utility::function_c8d94894e1fd8fc8(agent.origin, level.players);
  } else {
    return;
  }

  agent.favoriteenemy = player;
  agent function_fa32376aaa88a7a2(player.origin, 9000);
  agent setgoalentity(player);

  if(var_d0361b1d8c7f1ba3.var_a4c086caa1cbfd68 == "ai_encounter:aries_p2_spawn_closet_encounter_cradle_guild") {
    agent.goalradius = 0;
    agent thread function_724e163176bddc7e(var_d0361b1d8c7f1ba3);
  }

  if(utility::flag("flag_spawncloset_nerf")) {
    switch (agent.basearchetype) {
      case #"hash_95ca02b3cab53ad5":
        if(level.playercount > 2 || !level.is_squad_size_small) {
          agent function_7d6dc7dae304843b(3, 5, 8);
        } else {
          agent function_7d6dc7dae304843b(3, 5, 8);
        }

        break;
      case #"hash_c8364cded587d807":
        if(level.playercount > 2 || !level.is_squad_size_small) {
          agent function_7d6dc7dae304843b(3, 5, 8);
        } else {
          agent function_7d6dc7dae304843b(3, 5, 8);
        }

        break;
    }
  }

  if(agent.agent_type == "actor_sat_spawner_zombie_base_ob_aries" || agent.agent_type == "actor_sat_spawner_zombie_base_ob_aries_unknown") {
    spawnpoint = agent.origin;
    var_5cfb21298117c9fd = squared(512);

    while(agent.health > 0 && var_5cfb21298117c9fd < squared(256)) {
      var_5cfb21298117c9fd = distance2dsquared(spawnpoint, agent.origin);
      wait 0.5;
    }
  }
}

function function_7d6dc7dae304843b(var_6f73b5c324f7e317, var_bc1e195d3ce91986, var_c79e08a5d32f74d4) {
  self function_786bb6aa1b76c7ee("spit_max_target_count", var_6f73b5c324f7e317);
  self.var_fe9bb2f0c2468d9a = var_bc1e195d3ce91986;
  self.var_95fe29c1ef1d5ac0 = var_c79e08a5d32f74d4;
}

function function_86a92d3ef214c59(var_e5970667017bc7f, time_out) {
  level endon(var_e5970667017bc7f);
  wait time_out;
  utility::flag_set(var_e5970667017bc7f);
}

function function_877cc7f38cab197b(requestid, var_9ff58d5f9c2f6e32) {
  if(var_9ff58d5f9c2f6e32.moving || !isDefined(var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3) || utility::flag(var_9ff58d5f9c2f6e32.var_d0361b1d8c7f1ba3.var_e5970667017bc7f)) {
    return false;
  }

  return true;
}

function function_84b4cbf7c849cc4f(requestid, var_d0361b1d8c7f1ba3) {
  if(!isDefined(var_d0361b1d8c7f1ba3) || utility::flag(var_d0361b1d8c7f1ba3.var_e5970667017bc7f) || var_d0361b1d8c7f1ba3.count >= var_d0361b1d8c7f1ba3.var_49827ced5392711) {
    return true;
  }

  return false;
}

function function_7ad41370b2673e95(var_e5970667017bc7f, var_1672719186d5bc22 = 1) {
  utility::flag_wait(var_e5970667017bc7f);
  self.var_f38b31839b38390 setscriptablepartstate("base", "close_id");
  wait 3;

  if(var_1672719186d5bc22) {
    self.var_f38b31839b38390 disconnectPaths();
  }

  thread function_79f79d226d17150e();
}

function function_41de747edd5c7639(cleanup_flag) {
  self waittill(#"hash_2e02ec4af75e5311");
  linked_children = self getlinkedchildren();

  foreach(children in linked_children) {
    if(children.code_classname != "scriptable" && children.code_classname != "script_brushmodel") {
      children delete();
      continue;
    }

    if(children.code_classname == "script_brushmodel") {
      children thread function_a0a58a5d56cc742a(cleanup_flag);
    }
  }

  self delete();
}

function function_a0a58a5d56cc742a(cleanup_flag) {
  if(isDefined(cleanup_flag)) {
    utility::flag_wait(cleanup_flag);
    self delete();
  }
}

function function_79f79d226d17150e() {
  a_ai = getaiarrayinradius(self.var_d0361b1d8c7f1ba3.origin, 200);

  foreach(ai in a_ai) {
    if(ai istouching(self.trigger_damage)) {
      ai.nocorpse = 1;
      ai.diequietly = 1;
      ai kill(self.origin);
    }
  }

  wait 0.2;
  a_ai = getaiarrayinradius(self.origin, 200);

  foreach(ai in a_ai) {
    if(ai istouching(self.trigger_damage)) {
      ai.nocorpse = 1;
      ai.diequietly = 1;
      ai kill(self.origin);
    }
  }

  self notify(#"hash_2e02ec4af75e5311");
}

function function_724e163176bddc7e(var_d0361b1d8c7f1ba3) {
  self.ignoreall = 1;
  var_87980f9a28eb226c = var_d0361b1d8c7f1ba3.origin + 160 * vectorNormalize(anglesToForward(var_d0361b1d8c7f1ba3.angles));
  ground_pos = getgroundposition(var_87980f9a28eb226c, 1);

  sphere(ground_pos, 25, (1, 1, 1), undefined, 1000);

  self setgoalpos(ground_pos);
  self waittill(#"goal");
  self setgoalentity(self);
  self.goalradius = 480;
  self.ignoreall = 0;
}