/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\perk.gsc
***************************************/

#using scripts\mp\perks\perkpackage;
#using scripts\mp\perks\perks;

#namespace perk;

function perksenabled() {
  return level.allowperks;
}

function giveperk(perkname, var_a22c98308bf0aca2) {
  assert(isDefined(perkname), "<dev string:x24>");
  assert(perkname != "<dev string:x50>", "<dev string:x5f>");
  assert(perkname != "<dev string:x9f>", "<dev string:xa4>");
  var_1181414736c29286 = var_a22c98308bf0aca2 ?? perkname;

  if(isDefined(level.perkbundles[var_1181414736c29286])) {
    self.var_9842326056fd7207 = level.perkbundles[var_1181414736c29286];
    self.var_9842326056fd7207.ref = var_1181414736c29286;
  }

  perks::_setperk(perkname);
  perks::_setextraperks(perkname);
  self.var_9842326056fd7207 = undefined;
}

function resetperkpackage() {
  perkpackage::perkpackage_reset();
}

function removeperk(perkname) {
  if(level.gameended) {
    return;
  }

  assert(isDefined(perkname), "<dev string:xda>");
  assert(perkname != "<dev string:x50>", "<dev string:x108>");
  assert(perkname != "<dev string:x9f>", "<dev string:x138>");

  if(!isDefined(self)) {
    return;
  }

  perks::_unsetperk(perkname);
  perks::_unsetextraperks(perkname);
}

function blockperkfunction(perkname) {
  assert(isDefined(perkname), "<dev string:x15e>");
  assert(perkname != "<dev string:x50>", "<dev string:x18d>");
  assert(perkname != "<dev string:x9f>", "<dev string:x1be>");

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
          if(!function_2f0f457290bf8326(perkname)) {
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
  assert(isDefined(perkname), "<dev string:x1e5>");
  assert(perkname != "<dev string:x50>", "<dev string:x21c>");
  assert(perkname != "<dev string:x9f>", "<dev string:x255>");
  assert(function_2f0f457290bf8326(perkname) && self.perksblocked[perkname] > 0 || isDefined(level.perks_suppressasserts), "<dev string:x284>");
  self.perksblocked[perkname]--;

  if(self.perksblocked[perkname] == 0) {
    self.perksblocked[perkname] = undefined;

    if(isDefined(self.perks[perkname])) {
      perks::_setperkinternal(perkname);

      foreach(perk, array in level.extraperkmap) {
        if(perkname == perk) {
          foreach(extraperk in array) {
            assert(function_2f0f457290bf8326(extraperk) && self.perksblocked[extraperk] > 0 || isDefined(level.perks_suppressasserts), "<dev string:x2bc>");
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