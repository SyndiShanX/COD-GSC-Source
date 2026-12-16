/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_50d64da88d76cc49.gsc
**********************************************/

#using script_3f182ddb21e37fd3;
#using scripts\autotests\autotests;

#namespace namespace_3de4448935d84ec8;

function event_handler[testautomation] main() {
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("gettestparameters", &function_43ef8af194b1a64c, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("settestassets", &function_71ae9ed6b8e5af69, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("gettestassettypes", &function_322605c62b7c25fe, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("gettestfeaturetargets", &function_fd56b556ec51765f, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getautotestsdebuginformation", &function_50310a626c81728, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getautotests", &function_87c330e88c8ad00c, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getautotestslist", &function_275517a1259fb194, "autotest");
  namespace_3637061638c5e37a::function_6b8b68fa6ee6a023("getautotestslistcontent", &function_35e88f370a1d1456, "autotest");
}

function private function_50310a626c81728() {
  res = spawnStruct();

  if(isDefined(level.autotests)) {
    if(isDefined(level.autotests.var_299b18fe7755901b)) {
      res.var_299b18fe7755901b = level.autotests.var_299b18fe7755901b;
    }

    if(isDefined(level.autotests.var_beb62c0d6c43d463)) {
      res.var_beb62c0d6c43d463 = level.autotests.var_beb62c0d6c43d463;
    }
  }

  return res;
}

function private function_87c330e88c8ad00c() {
  res = spawnStruct();

  if(isDefined(level.autotests) && isDefined(level.autotests.tests)) {
    res.type = "hash";

    res.type = "<dev string:x24>";

    res.keys = [];

    foreach(key, value in level.autotests.tests) {
      var_e7e1f07c9168e73d = getxhashhexname(key);

      var_e7e1f07c9168e73d = getxhashsourcename(key);

      res.keys[res.keys.size] = var_e7e1f07c9168e73d;
    }
  }

  return res;
}

function private function_275517a1259fb194() {
  res = spawnStruct();

  if(isDefined(level.autotests) && isDefined(level.autotests.var_dc5c2d60123d0b4f)) {
    res.type = "hash";

    res.type = "<dev string:x24>";

    res.keys = [];

    foreach(key, value in level.autotests.var_dc5c2d60123d0b4f) {
      var_e7e1f07c9168e73d = getxhashhexname(key);

      var_e7e1f07c9168e73d = getxhashsourcename(key);

      res.keys[res.keys.size] = var_e7e1f07c9168e73d;
    }
  }

  return res;
}

function private function_35e88f370a1d1456(params) {
  res = spawnStruct();

  if(isDefined(level.autotests) && isDefined(level.autotests.var_dc5c2d60123d0b4f) && isDefined(params.autotestlist)) {
    var_f9bef20ec277ab43 = hashcat(%"hash_4ccbd4c240f98b31", params.autotestlist);

    if(isDefined(level.autotests.var_dc5c2d60123d0b4f[var_f9bef20ec277ab43])) {
      if(isDefined(level.autotests.var_dc5c2d60123d0b4f[var_f9bef20ec277ab43].autotest_list)) {
        res.type = "hash";

        res.type = "<dev string:x24>";

        res.keys = [];

        foreach(key, value in level.autotests.var_dc5c2d60123d0b4f[var_f9bef20ec277ab43].autotest_list) {
          var_e7e1f07c9168e73d = getxhashhexname(key);

          var_e7e1f07c9168e73d = getxhashsourcename(key);

          res.keys[res.keys.size] = var_e7e1f07c9168e73d;
        }
      }
    }
  }

  return res;
}

function private function_43ef8af194b1a64c(data) {
  return autotests::function_1676d5bbfb60ce82(data.parameter);
}

function private function_322605c62b7c25fe(data) {
  return autotests::function_3b4985eec125f0ae(data.parameter);
}

function private function_fd56b556ec51765f(data) {
  return autotests::function_61a59ea25ae0943(data.parameter);
}

function private function_71ae9ed6b8e5af69(data) {
  return autotests::function_88ba1bc61faf56d9(data.parameter);
}