/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_762e73cd6088bff.gsc
*********************************************/

#using script_4ca4a30b15eb95bb;
#using script_9b5f893c39bde3a;

#namespace perk;

function perksenabled() {
  return level.allowperks;
}

function giveperk(perkname, var_a22c98308bf0aca2, var_4b2b3dc56d37a58) {
  assert(isDefined(perkname), "<dev string:x24>");
  assert(perkname != "<dev string:x50>", "<dev string:x5f>");
  assert(perkname != "<dev string:x9f>", "<dev string:xa4>");
  var_1181414736c29286 = var_a22c98308bf0aca2 ?? perkname;

  if(isDefined(level.perkbundles[var_1181414736c29286])) {
    self.var_9842326056fd7207 = level.perkbundles[var_1181414736c29286];
    self.var_9842326056fd7207.ref = var_1181414736c29286;
  }

  var_5383885085cf45c3 = var_4b2b3dc56d37a58 ? function_568f797e7642c672("perk", var_4b2b3dc56d37a58) : undefined;

  if(isDefined(var_5383885085cf45c3)) {
    self.var_9842326056fd7207 = var_5383885085cf45c3;
    self.var_9842326056fd7207.ref = var_1181414736c29286;
  } else if(isDefined(var_4b2b3dc56d37a58)) {
    assertmsg("<dev string:xda>" + var_4b2b3dc56d37a58 + "<dev string:xf1>");
  }

  perks::_setperk(perkname, var_4b2b3dc56d37a58);
  perks::_setextraperks(perkname, var_4b2b3dc56d37a58);
  self.var_9842326056fd7207 = undefined;
}

function resetperkpackage() {
  perkpackage::perkpackage_reset();
}

function removeperk(perkname, var_4b2b3dc56d37a58) {
  if(level.gameended) {
    return;
  }

  assert(isDefined(perkname), "<dev string:x106>");
  assert(perkname != "<dev string:x50>", "<dev string:x134>");
  assert(perkname != "<dev string:x9f>", "<dev string:x164>");

  if(!isDefined(self)) {
    return;
  }

  perks::_unsetperk(perkname, var_4b2b3dc56d37a58);
  perks::_unsetextraperks(perkname, var_4b2b3dc56d37a58);
}

function blockperkfunction(perkname) {
  assert(isDefined(perkname), "<dev string:x18a>");
  assert(perkname != "<dev string:x50>", "<dev string:x1b9>");
  assert(perkname != "<dev string:x9f>", "<dev string:x1ea>");

  if(!function_2f0f457290bf8326(perkname)) {
    self.perksblocked[perkname] = 1;
  } else {
    self.perksblocked[perkname]++;
  }

  if(self.perksblocked[perkname] == 1 && isDefined(self.perks[perkname])) {
    perks::_unsetperkinternal(perkname);

    foreach(perk, array in level.extraperkmap) {
      if(perkname == perk) {
        foreach(extraperk in array) {
          if(!function_2f0f457290bf8326(extraperk)) {
            self.perksblocked[extraperk] = 1;
          } else {
            self.perksblocked[extraperk]++;
          }

          if(self.perksblocked[extraperk] == 1) {
            perks::_unsetperkinternal(extraperk);
          }
        }

        break;
      }
    }
  }

  level notify(#"hash_b21f590d1568ec6d");
}

function unblockperkfunction(perkname) {
  assert(isDefined(perkname), "<dev string:x211>");
  assert(perkname != "<dev string:x50>", "<dev string:x248>");
  assert(perkname != "<dev string:x9f>", "<dev string:x281>");
  assert(function_2f0f457290bf8326(perkname) && self.perksblocked[perkname] > 0 || isDefined(level.perks_suppressasserts), "<dev string:x2b0>");
  self.perksblocked[perkname]--;

  if(self.perksblocked[perkname] == 0) {
    self.perksblocked[perkname] = undefined;

    if(isDefined(self.perks[perkname])) {
      perks::_setperkinternal(perkname);

      foreach(perk, array in level.extraperkmap) {
        if(perkname == perk) {
          foreach(extraperk in array) {
            assert(function_2f0f457290bf8326(extraperk) && self.perksblocked[extraperk] > 0 || isDefined(level.perks_suppressasserts), "<dev string:x2e8>");
            self.perksblocked[extraperk]--;

            if(self.perksblocked[extraperk] == 0) {
              perks::_setperkinternal(extraperk);
              self.perksblocked[extraperk] = undefined;
            }
          }

          break;
        }
      }
    }
  }

  level notify(#"hash_b21f590d1568ec6d");
}

function getbaseperkname(perkname) {
  if(isendstr(perkname, "_ks")) {
    perkname = getsubstr(perkname, 0, perkname.size - 3);
  }

  return perkname;
}

function lightweightscalar() {
  return 1.06;
}

function function_2f0f457290bf8326(perkname) {
  return isDefined(self.perksblocked[perkname]);
}

function function_93baad77ae8e5757() {
  if(isDefined(level.gamemodebundle)) {
    return istrue(level.gamemodebundle.perkpackageenabled);
  }

  if(isDefined(level.enableperkpackages)) {
    return level.enableperkpackages;
  }

  return 0;
}

function function_2d1b2c825510b212() {
  if(isDefined(level.gamemodebundle)) {
    return istrue(level.gamemodebundle.var_ed83f0f1668a6ed2);
  }

  return getdvarint(@ "hash_7a1dc05c581af6f8", 0);
}

function function_2461b046fc74d8de() {
  if(level.disableBonusPerks) {
    return;
  }

  if(isDefined(level.gamemodebundle)) {
    return istrue(level.gamemodebundle.var_98c12e8c808d91ce);
  }

  return 0;
}