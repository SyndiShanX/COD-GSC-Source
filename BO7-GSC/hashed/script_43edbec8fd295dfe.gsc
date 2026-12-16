/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43edbec8fd295dfe.gsc
**********************************************/

#using script_2fe74ee229c972c3;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\weapons;

#namespace namespace_55d445631c1dc6b8;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"teleport_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"teleport_upgrade", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"teleport_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"teleport_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"super_teleport", #"hash_548a96a46473e85f", &function_3cceba3fce463ccc);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_9a74600c9c411871) {
    var_79c19d93af41a9e7 = loadfxasset(var_337abaf6a67108d0.var_9a74600c9c411871);
    fx_id = "teleport_upgrade_damage_vfx_" + var_337abaf6a67108d0.skilllevel;
    level._effect[fx_id] = var_79c19d93af41a9e7;
    var_337abaf6a67108d0.var_d519d1a7d0f0ae44 = fx_id;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_d147fe79e085acd3 = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_4ccf917191611bf4) {
    assert(!callback::exists(#"on_super_use_finished", &function_86724ad848b512e5, var_337abaf6a67108d0.var_4ccf917191611bf4, 1));
    callback::add(#"on_super_use_finished", &function_86724ad848b512e5, var_337abaf6a67108d0.var_4ccf917191611bf4);
  }

  return true;
}

function private function_a2f1157282b6d4fa() {
  return isDefined(self.var_d147fe79e085acd3) && self.var_d147fe79e085acd3.bundle.var_97a36ccfdfa4c50b > 0;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self.var_d147fe79e085acd3 = undefined;

  if(callback::exists(#"on_super_use_finished", &function_86724ad848b512e5, undefined, 1)) {
    callback::remove(#"on_super_use_finished", &function_86724ad848b512e5);
  }
}

function private function_86724ad848b512e5(superinfo, var_c52eb09bbca707b5) {
  if(superinfo.staticdata.ref != #"super_teleport") {
    return;
  }

  weapons::function_937faff615744271(self getcurrentweapon(), var_c52eb09bbca707b5);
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
    bundle = self.var_d147fe79e085acd3.bundle;
    damage_amount = bundle.var_97a36ccfdfa4c50b;

    foreach(trace_result in capsule_trace) {
      var_90ec0886f9ccf215 = trace_result["entity"];

      if(isalive(var_90ec0886f9ccf215) && var_90ec0886f9ccf215.team != self.team) {
        if(bundle.var_d519d1a7d0f0ae44) {
          tag = bundle.var_830c40b623a33604 ?? "tag_origin";
          var_f50f068662b98974 = trace_result["position"];

          if(utility::hastag(var_90ec0886f9ccf215.model, tag)) {
            var_f50f068662b98974 = var_90ec0886f9ccf215 gettagorigin(tag);
          }

          effect_id = utility::getfx(bundle.var_d519d1a7d0f0ae44);
          playFX(effect_id, var_f50f068662b98974);
        }

        if(bundle.var_521c910c674bcbf6) {
          playsoundatpos(trace_result["position"], bundle.var_521c910c674bcbf6);
        }

        var_90ec0886f9ccf215 dodamage(damage_amount, trace_result["position"], self, self, "MOD_IMPACT", "<explicitweaponnone>", "torso_upper");

        if(getdvarint(@ "hash_f88052d363ed6ba9", 0) == 1) {
          utility::draw_capsule(var_90ec0886f9ccf215.origin, player_radius, var_59ccade27a975a03, (0, 0, 0), (1, 0, 0), 1, 200);
        }
      }
    }
  }
}