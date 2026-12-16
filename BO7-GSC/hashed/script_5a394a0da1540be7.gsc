/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a394a0da1540be7.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\mp\player\grapple.gsc;
#using scripts\common\callbacks;
#using scripts\mp\equipment;
#using scripts\mp\supers;

#namespace namespace_e6b8ff332c074970;

function register(ref, setfunc, unsetfunc, beginusefunc, endusefunc, var_49661824f9845c52, var_a56c1a02c5ff6eb0, var_a7ba5cee6855a3ad, var_38dc538a0a318623, var_9d4e2d5725711898) {
  staticdata = level.superglobals.staticsuperdata[ref];

  if(!isDefined(staticdata)) {
    return;
  }

  bundle = staticdata.bundle;

  if(!isDefined(bundle)) {
    return;
  }

  supers_mp::function_48aaa60b2ce7b8a1(ref, setfunc, unsetfunc, beginusefunc, endusefunc, var_49661824f9845c52, var_a56c1a02c5ff6eb0, var_a7ba5cee6855a3ad, var_38dc538a0a318623, var_9d4e2d5725711898);
}

function function_251d165b4a7c89fd(superref) {
  namespace_999f317f0f814479::function_a0d6ef86f55e7cfd(self);
}

function function_3eefe88676c66a(superref) {
  namespace_999f317f0f814479::function_a94e14b573700765(self);
  function_a4d52f8852dbfa6b(superref);
}

function function_8b5c1e5efaeccd48(superref, callbackparams, var_a457446b45edbad9, var_c89b325a95abf06a, var_9b8284562d031fb7) {
  if(callbackparams.superref == superref) {
    namespace_999f317f0f814479::function_17da84fdf0008ba6(self, var_a457446b45edbad9, var_c89b325a95abf06a, var_9b8284562d031fb7);

    if(!self isgrapplefiring()) {
      var_428d5ff93e95ea84 = callbackparams.var_ad5ed056cc5bb841 - callbackparams.currentammo;
      equipment_mp::incrementequipmentslotammo("secondary", var_428d5ff93e95ea84);
    }
  }
}

function beginuse(superref, var_a457446b45edbad9, var_c89b325a95abf06a, var_9b8284562d031fb7, var_805246f45cb6ab2, var_d58499cb1b02d04e) {
  assert(superref);
  assert(isfunction(var_a457446b45edbad9));
  assert(isfunction(var_c89b325a95abf06a));
  assert(isfunction(var_9b8284562d031fb7));
  assert(isfunction(var_805246f45cb6ab2));
  bundle = supers::function_5ffd3dfa9cc1e8de(superref);
  assert(isDefined(bundle), "<dev string:x24>");

  if(bundle.var_8b9eade13fbfb044) {
    function_34390a7662271ec6(superref, #"hash_c01295ba6fceedef", var_805246f45cb6ab2);
  }

  superhasammousage = supers_mp::superhasammousage(supers_mp::getcurrentsuper(#"tactical"), #"tactical");

  if(superhasammousage) {
    if(var_d58499cb1b02d04e) {
      function_34390a7662271ec6(superref, #"hash_ffc49165b0271655", var_d58499cb1b02d04e);
    }
  } else {
    namespace_999f317f0f814479::function_17da84fdf0008ba6(self, var_a457446b45edbad9, var_c89b325a95abf06a, var_9b8284562d031fb7);
  }

  return true;
}

function function_4c805b1719fe0f8f(superref) {
  namespace_999f317f0f814479::function_555d55bf2fb00f5f(self);
  bundle = supers::function_5ffd3dfa9cc1e8de(superref);

  if(bundle.var_8b9eade13fbfb044) {
    function_a4d52f8852dbfa6b(superref);
  }
}

function function_44fb742853607576(superref) {
  bundle = supers::function_5ffd3dfa9cc1e8de(superref);
  assert(isDefined(bundle), "<dev string:x8d>" + superref + "<dev string:xae>");

  if(bundle.var_8b9eade13fbfb044) {
    function_a4d52f8852dbfa6b(superref);
  }

  return false;
}

function function_e17dc08128380813(superref) {
  superhasammousage = supers_mp::superhasammousage(supers_mp::getcurrentsuper(#"tactical"), #"tactical");

  if(!superhasammousage) {
    supers_mp::refundsuper(#"tactical");
  }
}

function function_44acf016f264110c(superref) {}

function function_f5003f9cde4967d5(superref) {}

function private function_34390a7662271ec6(superref, callbackname, callbackfunc) {
  assert(isfunction(callbackfunc));
  assert(!callback::exists(callbackname, callbackfunc));
  callback::add(callbackname, callbackfunc);

  if(!isDefined(self.var_14bd22e2a61ad399)) {
    self.var_14bd22e2a61ad399 = [];
  }

  if(!isDefined(self.var_14bd22e2a61ad399[superref])) {
    self.var_14bd22e2a61ad399[superref] = [];
  }

  self.var_14bd22e2a61ad399[superref][callbackname] = callbackfunc;
}

function private function_a4d52f8852dbfa6b(superref) {
  if(!self.var_14bd22e2a61ad399) {
    return;
  }

  foreach(callbackname, callbackfunc in self.var_14bd22e2a61ad399[superref]) {
    if(callbackfunc) {
      assert(callback::exists(callbackname, callbackfunc));
      callback::remove(callbackname, callbackfunc);
    }
  }

  self.var_14bd22e2a61ad399[superref] = undefined;

  if(self.var_14bd22e2a61ad399.size == 0) {
    self.var_14bd22e2a61ad399 = undefined;
  }
}