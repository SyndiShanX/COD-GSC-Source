/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\systems\aitypes\ob_zombie_mimic.gsc
*************************************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\zombie_mimic\zombie_mimic_prop_spawn.gsc;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_b77a160f625219d4;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_c0d3161f15d40706)) {
    return;
  }

  level.var_c0d3161f15d40706 = 1;
  level thread namespace_a3764ff99ce0cd56::function_de819190b982b94e();
  level.var_29b254229e44041c = "mimicproplist:jup_mimic_prop_list_default";
  namespace_a3764ff99ce0cd56::function_e38030e0f56f312b(1, &namespace_a3764ff99ce0cd56::function_931cd02a834f49f7, &function_d708dbc20efc48c5);

  if(!isDefined(level.var_35b49e9ab3037480)) {
    aitypes = agent_utils::function_a1bcd6f672257d86("zombie_mimic");
    level.var_35b49e9ab3037480 = utility::array_random(aitypes);
  }

  level callback::add("mimic_spawned", &function_6d7e0baa4663e4b);
  level callback::add("on_entity_hidden_in_prop", &function_6b76b64fa1f59a70);
  level thread function_d785f25a4a9a191d();
}

function function_6d7e0baa4663e4b(params) {
  weapon::registerkillstreakweaponmap("zombie_mimic", self.grenadeweapon.basename);
}

function function_d708dbc20efc48c5(var_59c5d992491bc5c4) {
  if(var_59c5d992491bc5c4.interact ishintinoperable() || !var_59c5d992491bc5c4.interact function_45c212dce7227aa7() || !var_59c5d992491bc5c4.interact isusable()) {
    return false;
  }

  if(var_59c5d992491bc5c4.interact isscriptable() && var_59c5d992491bc5c4.interact getscriptablehaspart("base") && var_59c5d992491bc5c4.interact getscriptablepartstate("base") == "power_off") {
    return false;
  }

  return true;
}

function function_a3bfc96cf530146b(zombie, requestid, data) {
  if(issubstr(zombie.subclass, "zombie_mimic")) {
    if(!data.alert && data.ambient) {
      var_dcd1065d9558c114 = namespace_a3764ff99ce0cd56::function_e1614198bafc8acf(zombie.origin, 3000, 1, 1);
      var_8454bddc6032ba93 = [];
      var_cd59ab75f40cf36 = undefined;

      foreach(point in var_dcd1065d9558c114) {
        if(point.script_noteworthy == "ambient_mimic_spawn") {
          var_8454bddc6032ba93[var_8454bddc6032ba93.size] = point;
        }
      }

      if(var_8454bddc6032ba93.size > 0) {
        random_index = randomint(var_8454bddc6032ba93.size);
        var_cd59ab75f40cf36 = var_8454bddc6032ba93[random_index];
      }

      if(isDefined(var_cd59ab75f40cf36) && isDefined(var_cd59ab75f40cf36.proplist)) {
        namespace_a3764ff99ce0cd56::function_93a8605debe833a4([var_cd59ab75f40cf36], zombie, undefined, var_cd59ab75f40cf36.proplist);
      }
    }
  }
}

function function_6b76b64fa1f59a70(params) {
  level endon(#"game_ended");
  self notify(#"hash_680d8f6a58819720");
  self endon(#"hash_680d8f6a58819720");
  var_82209d06b3fad29d = self.var_82209d06b3fad29d;
  self waittill(#"death", killer, meansofdeath);

  if(meansofdeath != "MOD_DESPAWN") {
    return;
  }

  if(!isarray(var_82209d06b3fad29d)) {
    return;
  }

  foreach(prop in var_82209d06b3fad29d) {
    if(!isDefined(prop)) {
      continue;
    }

    if(isDefined(prop.var_8aa77779eb1a5e0b)) {
      [[prop.var_8aa77779eb1a5e0b]]();
    }

    level thread namespace_a3764ff99ce0cd56::function_c727c09ec08aed83(prop);
  }
}

function function_d785f25a4a9a191d() {
  utility::flag_wait("ai_spawn_director_initialized");
  ai_spawn_director::function_c83497dcedebe189(&function_a3bfc96cf530146b);
}