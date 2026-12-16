/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e3cd7c58ae8f1e8.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_3ab6e780a7cbd499;
#using script_527a95758c08af24;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_58ed26d80010196c;

function private autoexec __init__system__() {
  system::register(#"hash_de34f7e791d8ddf3", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_SEAL_DESTRUCTION", &activity_type_init);
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_DESTRUCTION", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_DESTRUCTION", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_DESTRUCTION", 2, &activity_end);
  activity_common::function_944074f3079c1d4e("REV_OB_SEAL_DESTRUCTION", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06("sat_activity_definition_seal_destruction", "haunting_seal_destruction");
}

function private activity_setup() {
  var_69d407eedfd5bdca = [2: "ice", "electric", 0: "fire"];
  spawn_data = activity_instance_common::function_a45920af4495e9f(self);
  var_693fb9e86ddb27ea = spawn_data.var_693fb9e86ddb27ea;
  self.var_362fa5dc0f34d514 = var_693fb9e86ddb27ea.var_362fa5dc0f34d514 ?? 0;
  self.var_b6b617d7b5579b69 = var_693fb9e86ddb27ea.base;
  self.Obelisk = var_693fb9e86ddb27ea.Obelisk;
  self.var_902c328537b865b5 = var_693fb9e86ddb27ea.var_902c328537b865b5;
  self.var_6680cb1a768b362a = spawn_data.var_6680cb1a768b362a;
  self.var_b6028660fd5543e7 = spawn_data.var_b6028660fd5543e7;
  self.var_c6989d0273b373bd = spawn_data.var_c6989d0273b373bd;
  self.var_6d860fac09fc464a = var_693fb9e86ddb27ea.var_6d860fac09fc464a;
  self.var_b6b617d7b5579b69.activity = self;
  self.var_b6b617d7b5579b69 setscriptablepartstate(#"interact", #"off");
  self.var_b6b617d7b5579b69 setscriptablepartstate(#"body", hashcat(#"hash_e859ddb6d5b1b590", var_69d407eedfd5bdca[self.var_362fa5dc0f34d514]));
  self.Obelisk setscriptablepartstate(#"icon", #"visible");
  var_3f6c82343ef387a4 = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);

  switch (self.var_362fa5dc0f34d514) {
    case 0:
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(1, self);
      self.var_b83611de2e0df1f8 = var_3f6c82343ef387a4.var_ae64b4309b52790d;
      break;
    case 1:
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(2, self);
      self.var_b83611de2e0df1f8 = var_3f6c82343ef387a4.var_e11c8d1bc41f4e2f;
      break;
    case 2:
      namespace_9085ae059032a84f::function_a0a94881bc380bbf(0, self);
      self.var_b83611de2e0df1f8 = var_3f6c82343ef387a4.var_86bc8573e9dbbc7a;
      break;
    default:
      assertmsg("<dev string:x24>" + self.var_362fa5dc0f34d514);
      break;
  }

  self.var_cc7ac0c7ac2df53c = 0;
  self.region_difficulty = "difficulty5";
  spatial_zone_container::function_5252f95edcf9e32c(self, "Awareness_Zone", &function_6477207e06825e6b, [self]);
  self.var_3489737e43ed9b97 = spatial_zone_container::function_847140d2863dfbf8(self, "Awareness_Zone", undefined, 1000, 1);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function private activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_a81d76001d8ac72c();
  namespace_fba73d9f6b95e388::function_33d7c1273681ab9f(self.var_6d860fac09fc464a.origin, self.var_6d860fac09fc464a.radius);
  waitframe();
  namespace_fba73d9f6b95e388::function_e67794b46217642e(self.varianttag + self.var_c6989d0273b373bd, self.var_6d860fac09fc464a.origin, self.var_6d860fac09fc464a.radius, self.var_6d860fac09fc464a.height);
  namespace_fba73d9f6b95e388::function_794686ee5a2eb3b6(self.var_b6b617d7b5579b69.origin, 5000, self.var_b6b617d7b5579b69.origin);
  wait 5;
  function_2303dc95861fc3cc();
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, self.var_b83611de2e0df1f8);
}

function private activity_end() {
  var_69d407eedfd5bdca = [2: #"ice", #"electric", 0: #"fire"];
  var_77c07814e1824f48 = [2: "ice", "electric", 0: "fire"];
  self.Obelisk setscriptablepartstate(#"icon", #"invisible");
  self.Obelisk setscriptablepartstate(#"fx", hashcat(var_69d407eedfd5bdca[self.var_362fa5dc0f34d514], "_done"));
  self.Obelisk setscriptablepartstate(#"body", #"destroyed");
  self.Obelisk calloutmarkerping::function_608710c894185549();
  self.var_b6b617d7b5579b69 setscriptablepartstate(#"body", hashcat(#"hash_d8f7bd8dc356f472", var_77c07814e1824f48[self.var_362fa5dc0f34d514]));
  self.var_902c328537b865b5 setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", self.var_362fa5dc0f34d514), #"done");

  if(activity_instance_common::function_6bb0be4a3940d6e3(self)) {
    if(self.var_6680cb1a768b362a) {
      self.var_6680cb1a768b362a thread[[self.var_b6028660fd5543e7]]();
    }
  }
}

function private function_d4acef179eb9f9b2() {
  self.Obelisk utility::function_32b24db3127bff40(#"icon", #"invisible");
}

function private function_b9ba7e08f677f663(var_3d5d0bd9f9622192) {
  if(!isDefined(var_3d5d0bd9f9622192)) {
    return;
  }

  if(!namespace_76de21d55cf80789::function_e9bac21ccee7cf24(var_3d5d0bd9f9622192)) {
    return;
  }

  data = function_9b649316adcccbaa(var_3d5d0bd9f9622192);

  foreach(agent in data.ai) {
    if(!isalive(agent)) {
      continue;
    }

    agent thread function_a041a54f40b7dc8a();
  }

  namespace_76de21d55cf80789::function_1010ba035d94f9f1(var_3d5d0bd9f9622192);
}

function private function_a041a54f40b7dc8a() {
  self endon(#"death");
  self.var_a13bed1ac47e1b2c = 1;
  self.dropweapon = 0;
  self.nodrop = 1;
  val::set("seal_destruction_end", "ignoreall", 1);
  var_68d856e9730bd509 = randomfloat(2);
  wait var_68d856e9730bd509;
  self kill();
}

function private function_6477207e06825e6b(activityinstance) {
  return activityinstance.var_b6b617d7b5579b69.origin;
}

function private function_2303dc95861fc3cc() {
  switch (self.var_362fa5dc0f34d514) {
    case 0:
      var_b146a427a72e6cfa = "ai_encounter:sat_enc_ob_seal_guardians_precision";
      break;
    case 1:
      var_b146a427a72e6cfa = "ai_encounter:sat_enc_ob_seal_guardians_ruin";
      break;
    case 2:
      var_b146a427a72e6cfa = "ai_encounter:sat_enc_ob_seal_guardians_control";
      break;
  }

  self.var_671b55344bb0546d = namespace_76de21d55cf80789::function_eb8506829193f5eb(var_b146a427a72e6cfa, self.var_b6b617d7b5579b69.origin, 200, 1, 1, 1, 0);
  namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_671b55344bb0546d, &on_agent_spawned, [self]);
  namespace_76de21d55cf80789::function_d33de057e760c97b(self.var_671b55344bb0546d, &function_ea14171d40ef2811, [self]);
}

function private function_ea14171d40ef2811(var_671b55344bb0546d, var_3c793eed5f22ab1a) {
  return false;
}

function private on_agent_spawned(request_id, var_3c793eed5f22ab1a, agent, var_cf4ae794ba2bbb28) {
  activity_instance = var_3c793eed5f22ab1a[0];
  agent.var_647981cb4f0d9796 = activity_instance;
  agent callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7, activity_instance);

  if(agent.subclass == "juggerbot") {
    agent.var_a13bed1ac47e1b2c = 1;
  }
}

function private function_8c5e06ee1e60aeb7(params, activity_instance) {
  if(self.var_b6fba264632f0984 == "despawn") {
    return;
  }

  if(distance2d(activity_instance.Obelisk.origin, self.origin) >= 400) {
    return;
  }

  if(function_a5cd5a36ccebe58("<dev string:x5f>", 0) == 1) {
    activity_instance function_e1b11f6893045136(self.origin);
    return;
  }

  if(function_a5cd5a36ccebe58("<dev string:x71>", 0) == 1) {
    activity_instance.var_cc7ac0c7ac2df53c = activity_instance.var_b83611de2e0df1f8 - 1;
  }

  weapon = params.sweapon;
  attacker = params.eattacker.owner ?? params.eattacker;

  if(isPlayer(attacker) && isweapon(weapon) && (weapon::function_52f1736c4c1b06d4(params.sweapon) || 5 <= attacker item_weapon::function_fb81bd2fe070faa6(weapon))) {
    activity_instance function_e1b11f6893045136(self.origin);
  }
}

function private function_e1b11f6893045136(origin) {
  self.var_cc7ac0c7ac2df53c += 1;
  self notify(#"hash_bf9c67cb39b26ca0");

  if(self.var_b83611de2e0df1f8 > self.var_cc7ac0c7ac2df53c) {
    level thread function_e7b0da4a7e69c366(origin, self.var_362fa5dc0f34d514, self.var_902c328537b865b5.origin);
  }
}

function private function_e7b0da4a7e69c366(origin, var_362fa5dc0f34d514, target_origin) {
  var_ef1a87d7687de3b3 = 250;
  mover = utility::spawn_model("tag_origin", origin, (0, 0, 0));
  scriptable = spawnscriptable(%"sat_ob_haunting_soul_collect_fx", origin);
  scriptable setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", var_362fa5dc0f34d514), #"visible");
  scriptable utility::scriptable_setparententity(mover);
  var_12b15e26fd3fd87 = distance(mover.origin, target_origin) / var_ef1a87d7687de3b3;
  mover moveTo(target_origin, var_12b15e26fd3fd87);
  utility::waittill_any_ents(mover, "movedone");
  scriptable setscriptablepartstate(hashcat(#"hash_3b52534f1bdca387", var_362fa5dc0f34d514), #"impact");
  wait 0.2;
  scriptable freescriptable();
  mover delete();
}

function private function_a81d76001d8ac72c() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_69d407eedfd5bdca = [2: #"ice", #"electric", 0: #"fire"];
  self.Obelisk.currentstate = 1;

  while(true) {
    self waittill(#"hash_bf9c67cb39b26ca0");
    namespace_9085ae059032a84f::updateprogress(self.var_cc7ac0c7ac2df53c, self, self.var_b83611de2e0df1f8);
    progress = self.var_cc7ac0c7ac2df53c / self.var_b83611de2e0df1f8 * 100;
    state = 1;

    if(progress >= 66) {
      state = 3;
    } else if(progress >= 33) {
      state = 2;
    }

    if(self.Obelisk.currentstate != state) {
      self.Obelisk.currentstate = state;
      self.Obelisk setscriptablepartstate(#"fx", hashcat(var_69d407eedfd5bdca[self.var_362fa5dc0f34d514], self.Obelisk.currentstate));
    }

    if(self.var_b83611de2e0df1f8 <= self.var_cc7ac0c7ac2df53c) {
      if(self.var_362fa5dc0f34d514 == 2) {
        function_b9ba7e08f677f663(self.var_4327a4d1e41d7bed);
        function_b9ba7e08f677f663(self.var_671b55344bb0546d);
      }

      waitframe();
      activity_instance_common::endactivity(self, 1);
      break;
    }
  }
}

function private function_b1d0019c5f98840c(name, defaultvalue) {
  return getdvarint(hashcat(@ "hash_836f00298387cd8a", name), defaultvalue);
}

function private function_a5cd5a36ccebe58(name, defaultvalue) {
  return function_b1d0019c5f98840c(name, defaultvalue);
}

# /