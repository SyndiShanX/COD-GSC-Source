/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43fa7a2f08df465e.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\weapons;

#namespace namespace_55d445631c1dc6b8;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"teleport_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"teleport_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"teleport_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_teleport", #"hash_548a96a46473e85f", &function_3cceba3fce463ccc);
  function_dae30526b3926999();
}

function private function_dae30526b3926999() {
  var_7c34069d474e21b9 = level.var_5ff959d4abc65644[#"teleport_upgrade"];

  for(i = 0; i < var_7c34069d474e21b9.size; i++) {
    var_337abaf6a67108d0 = var_7c34069d474e21b9[i];

    if(!var_337abaf6a67108d0.var_9a74600c9c411871) {
      continue;
    }

    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_9a74600c9c411871);
    var_2b1f270043cc62d2 = "teleport_upgrade_damage_vfx_" + i;
    level._effect[var_2b1f270043cc62d2] = var_79c19d93af41a9e7;
  }
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"teleport_upgrade"][rarity];
  self.var_5a5f8b0db6b7cf1f = function_a98322a6fcc8e2b8(var_337abaf6a67108d0, rarity);

  if(var_337abaf6a67108d0.var_e8bfffcfda212360) {
    assert(!callback::exists(#"on_super_use_finished", &function_86724ad848b512e5));
    callback::add(#"on_super_use_finished", &function_86724ad848b512e5);
  }

  return true;
}

function private function_a2f1157282b6d4fa() {
  return isDefined(self.var_5a5f8b0db6b7cf1f) && self.var_5a5f8b0db6b7cf1f.var_c83f72533a79a3a0 > 0;
}

function private function_a98322a6fcc8e2b8(var_337abaf6a67108d0, rarity) {
  if(var_337abaf6a67108d0.var_9a74600c9c411871) {
    var_e66798b9a28caf6c = "teleport_upgrade_damage_vfx_" + rarity;
  }

  return {
    #var_66e596682d9f7f0b: var_337abaf6a67108d0.var_521c910c674bcbf6, #var_111b4d8a2f271e68: var_337abaf6a67108d0.var_830c40b623a33604 ?? "tag_origin", #var_1e47c767f85da320: var_e66798b9a28caf6c, #var_c83f72533a79a3a0: var_337abaf6a67108d0.var_97a36ccfdfa4c50b
  };
}

function private function_c51f1692ecb73bfe() {
  self.var_5a5f8b0db6b7cf1f = undefined;

  if(callback::exists(#"on_super_use_finished", &function_86724ad848b512e5)) {
    callback::remove(#"on_super_use_finished", &function_86724ad848b512e5);
  }
}

function private function_86724ad848b512e5(superinfo) {
  if(superinfo.staticdata.ref != #"super_teleport") {
    return;
  }

  weapons::function_937faff615744271(self getcurrentweapon());
}

function private function_3cceba3fce463ccc(var_fbf1df48ead5af97) {
  if(!function_a2f1157282b6d4fa()) {
    return;
  }

  start_pos = var_fbf1df48ead5af97.start_pos;
  end_pos = var_fbf1df48ead5af97.end_pos;
  capsule = self getcollision("stand");
  player_radius = capsule.capsule_radius;
  var_59ccade27a975a03 = capsule.capsule_halfheight + capsule.capsule_midpoint_height + capsule.capsule_radius;
  contents = trace::create_contents(1);
  capsule_trace = physics_capsulecast(start_pos, end_pos, player_radius, var_59ccade27a975a03, self.angles, contents, [self], "physicsquery_all");

  if(getdvarint(@ "hash_f88052d363ed6ba9", 0) == 1) {
    line(start_pos, end_pos, (1, 0, 0), 1, 1, 200);
    utility::draw_capsule(start_pos, player_radius, var_59ccade27a975a03, (0, 0, 0), (0, 1, 0), 1, 200);
    utility::draw_capsule(end_pos, player_radius, var_59ccade27a975a03, (0, 0, 0), (0, 1, 0), 1, 200);
  }

  if(capsule_trace.size) {
    damage_amount = self.var_5a5f8b0db6b7cf1f.var_c83f72533a79a3a0;

    foreach(trace_result in capsule_trace) {
      var_90ec0886f9ccf215 = trace_result["entity"];

      if(isalive(var_90ec0886f9ccf215) && var_90ec0886f9ccf215.team != self.team) {
        if(self.var_5a5f8b0db6b7cf1f.var_1e47c767f85da320) {
          tag = self.var_5a5f8b0db6b7cf1f.var_111b4d8a2f271e68;
          var_f50f068662b98974 = trace_result["position"];

          if(utility::hastag(var_90ec0886f9ccf215.model, tag)) {
            var_f50f068662b98974 = var_90ec0886f9ccf215 gettagorigin(tag);
          }

          effect_id = utility::getfx(self.var_5a5f8b0db6b7cf1f.var_1e47c767f85da320);
          playFX(effect_id, var_f50f068662b98974);
        }

        if(self.var_5a5f8b0db6b7cf1f.var_66e596682d9f7f0b) {
          playsoundatpos(trace_result["position"], self.var_5a5f8b0db6b7cf1f.var_66e596682d9f7f0b);
        }

        var_90ec0886f9ccf215 dodamage(damage_amount, trace_result["position"], self, self, "MOD_IMPACT", "<explicitweaponnone>");

        if(getdvarint(@ "hash_f88052d363ed6ba9", 0) == 1) {
          utility::draw_capsule(var_90ec0886f9ccf215.origin, player_radius, var_59ccade27a975a03, (0, 0, 0), (1, 0, 0), 1, 200);
        }
      }
    }
  }
}