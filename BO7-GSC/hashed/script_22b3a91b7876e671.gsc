/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22b3a91b7876e671.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_c10806d5ff08c8d7;

function autoexec init() {
  level.var_763ad2b0eb339897 = {
    #instances: [], #var_cc7c9aaf61d3ac7e: 0
  };
  utility::registersharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe", &function_18fda9b7bb634ebb);
  utility::registersharedfunc(#"hash_d17d31abbd59d905", #"register", &function_88fd520d1945a12e);
  utility::registersharedfunc(#"hash_d17d31abbd59d905", #"hash_8f0ee43079ae77e3", &function_56a8a7978fb489a7);
  utility::registersharedfunc(#"hash_d17d31abbd59d905", #"hash_eee3d7a747ac525b", &function_45c992f6d2919b50);
  callback::add(#"hash_68c2b2b3fda7e07f", &function_e55a1198880dd219);
  callback::add(#"hash_94c378f17366e439", &function_cf400fb2d65013e7);
}

function function_18fda9b7bb634ebb() {
  return !getdvarint(@ "hash_938142be8a80a7cd", 0);
}

function private function_7c7b1508d2d1faae() {
  id = level.var_763ad2b0eb339897.var_cc7c9aaf61d3ac7e + 1;
  level.var_763ad2b0eb339897.var_cc7c9aaf61d3ac7e++;
  return id;
}

function function_88fd520d1945a12e(trigger, origin, radius, height, lifetime, id = function_7c7b1508d2d1faae()) {
  endtime = lifetime ? gettime() + lifetime : undefined;
  level.var_763ad2b0eb339897.instances[id] = {
    #endtime: endtime, #height: height ?? trigger.height, #radius: radius ?? trigger.radius, #origin: origin ?? trigger.origin, #trigger: trigger
  };
  trigger.var_4e9283b0a7d994aa = id;
  callback::callback(#"hash_ae95ad2412685b5f", level.var_763ad2b0eb339897.instances[id]);
  return id;
}

function function_56a8a7978fb489a7(var_e784cb75d3521446) {
  if(!isDefined(var_e784cb75d3521446)) {
    return;
  }

  id = isnumber(var_e784cb75d3521446) ? var_e784cb75d3521446 : var_e784cb75d3521446.var_4e9283b0a7d994aa;

  if(isDefined(id)) {
    level.var_763ad2b0eb339897.instances[id] = undefined;
  }
}

function function_45c992f6d2919b50(pos) {
  timestamp = gettime();

  foreach(id, var_f51c8c188ebe69c2 in level.var_763ad2b0eb339897.instances) {
    if(var_f51c8c188ebe69c2.endtime && timestamp > var_f51c8c188ebe69c2.endtime || !var_f51c8c188ebe69c2.trigger) {
      function_56a8a7978fb489a7(id);
      continue;
    }

    if(ispointinvolume(pos, var_f51c8c188ebe69c2.trigger, 1)) {
      return true;
    }
  }

  return false;
}

function function_e55a1198880dd219(params) {
  if(params.bundle.var_9e40ef6aa8652378) {
    params.player function_b99c6cf89554a251();
  }
}

function function_cf400fb2d65013e7(params) {}

function function_b99c6cf89554a251(immediate) {
  utility::callsharedfunc(#"molotov", #"hash_4083464def81198e", immediate);
  utility::callsharedfunc(#"napalm_strike", #"hash_50a3e263ce95377", 0.1, 1);
}