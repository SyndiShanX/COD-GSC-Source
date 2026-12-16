/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_63715c31ee91a2d9.gsc
**********************************************/

#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_2993b3e0251e6f2d;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_boss_virgil";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
  level.var_731234a0d4782c02 = getdvarint(@ "hash_24218857e5f61de7", 680);
}

function function_b141cfb0f4d0e0c1() {
  metabone::function_b68bd9932f284448(&function_a0db63ea3b052417);
  thread function_7925a3d7192404f3();
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {}

function private function_7925a3d7192404f3() {
  self endon(#"death");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 1);
  self.var_efaac172cb50caf4 = [];
  var_71bc9b057f169597 = ["weakspot_forearm_right", "weakspot_elbow_right", "weakspot_chest_right", "weakspot_stomach_left", "weakspot_armpit_left", "weakspot_elbow_left", "weakspot_forearm_left"];
  var_1347633df7a6f9c8 = ["tag_weakspot_1", "tag_weakspot_2", "tag_weakspot_3", "tag_weakspot_4", "tag_weakspot_5", "tag_weakspot_6", "tag_weakspot_7"];

  for(i = 0; i < var_1347633df7a6f9c8.size; i++) {
    tag_name = var_1347633df7a6f9c8[i];
    location = var_71bc9b057f169597[i];
    tagorigin = self gettagorigin(tag_name);
    var_4a633dc72a26ea4e = utility::spawn_model(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_5773644b7fca465e, tagorigin, self.angles);
    var_4a633dc72a26ea4e linkTo(self, tag_name, (0, 0, 0), (0, 0, 0));
    var_4a633dc72a26ea4e.tag_name = tag_name;
    self.var_efaac172cb50caf4[location] = var_4a633dc72a26ea4e;
  }
}

function private function_a0db63ea3b052417(dmg_struct) {
  metabone_name = metabone::get_metabone_name(dmg_struct.shitloc, dmg_struct.partname, dmg_struct.vpoint, dmg_struct.vdir);

  if(!metabone_name && isDefined(dmg_struct.partname)) {
    switch (dmg_struct.partname) {
      case #"tag_weakspot_1":
        metabone_name = "weakspot_forearm_right";
        break;
      case #"tag_weakspot_2":
        metabone_name = "weakspot_elbow_right";
        break;
      case #"tag_weakspot_3":
        metabone_name = "weakspot_chest_right";
        break;
      case #"tag_weakspot_4":
        metabone_name = "weakspot_stomach_left";
        break;
      case #"tag_weakspot_5":
        metabone_name = "weakspot_armpit_left";
        break;
      case #"tag_weakspot_6":
        metabone_name = "weakspot_elbow_left";
        break;
      case #"tag_weakspot_7":
        metabone_name = "weakspot_forearm_left";
        break;
      default:
        metabone_name = undefined;
        break;
    }
  }

  if(metabone_name && (metabone_name == "weakspot_armpit_left" || metabone_name == "weakspot_chest_right") && metabone::function_81906360882441d4("weakspot_elbow_left") == "exposed_enabled") {
    metabone_name = "weakspot_elbow_left";
  }

  var_83a1f186f0819477 = undefined;
  var_1787f2e107039862 = undefined;
  var_51eacf9829aa90f7 = undefined;
  var_f6dedb1f35f6f8f2 = anglestoright(self.angles);

  if(metabone_name && metabone_name == "weakspot_chest_right") {
    var_1787f2e107039862 = self gettagorigin("tag_c_chest");
    var_83a1f186f0819477 = dmg_struct.vpoint - var_1787f2e107039862;

    if(vectordot(var_83a1f186f0819477, var_f6dedb1f35f6f8f2) < 0) {
      metabone_name = undefined;
    }

    if(isDefined(metabone_name)) {
      var_51eacf9829aa90f7 = function_597d6cdb5489a75a(dmg_struct);

      if(var_51eacf9829aa90f7 < 0.995) {
        metabone_name = undefined;
      }
    }
  }

  if(!isDefined(metabone_name) && metabone::function_81906360882441d4("weakspot_chest_right") == "exposed_enabled" && dmg_struct.partname == #"j_head" && dmg_struct.vpoint && isPlayer(dmg_struct.eattacker)) {
    if(!isDefined(var_51eacf9829aa90f7)) {
      var_51eacf9829aa90f7 = function_597d6cdb5489a75a(dmg_struct);
    }

    if(var_51eacf9829aa90f7 >= 0.998) {
      metabone_name = "weakspot_chest_right";
    }
  }

  if(metabone_name == "weakspot_armpit_left" && dmg_struct.vpoint) {
    var_14dec997378c61f3 = self gettagorigin("tag_weakspot_5");
    var_a3b4957aa6cf804d = self gettagorigin("tag_weakspot_6");
    var_d28585cc135a201 = vectorNormalize(var_14dec997378c61f3 - var_a3b4957aa6cf804d);
    var_525ab7eb2a85bdda = vectorNormalize(dmg_struct.vpoint - var_14dec997378c61f3);
    dot = vectordot(var_d28585cc135a201, var_525ab7eb2a85bdda);

    if(dot < -0.35) {
      metabone_name = undefined;
    }
  }

  if(metabone_name && metabone::function_81906360882441d4(metabone_name) != "exposed_enabled") {
    metabone_name = undefined;
  }

  return metabone_name;
}

function private function_597d6cdb5489a75a(dmg_struct) {
  if(!isPlayer(dmg_struct.eattacker)) {
    return;
  }

  var_60658059f29fc40d = self gettagorigin("tag_weakspot_3");
  var_525ab7eb2a85bdda = anglesToForward(dmg_struct.eattacker getplayerangles());
  var_8499ba17e13ec32a = vectorNormalize(var_60658059f29fc40d - dmg_struct.eattacker.origin);
  dot = vectordot(var_525ab7eb2a85bdda, var_8499ba17e13ec32a);
  return dot;
}