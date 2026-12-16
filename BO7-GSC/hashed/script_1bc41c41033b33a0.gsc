/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1bc41c41033b33a0.gsc
**********************************************/

#namespace outofrange;

function setupoutofrangewatcher(var_fcdef177c65a8cf9, var_8b6823e8677d5878, var_7f1fbb521aba5d33, var_212150adbea44ed1, minrangesq, maxrangesq, inverserange) {
  assert(isDefined(self.owner), "<dev string:x24>");
  self.owner setclientomnvar("ui_out_of_range", 0);

  if(inverserange == 1) {
    assert(isDefined(var_8b6823e8677d5878) || isDefined(var_7f1fbb521aba5d33), "<dev string:x63>");
  } else if(!isDefined(var_8b6823e8677d5878)) {
    var_8b6823e8677d5878 = var_fcdef177c65a8cf9.origin;
  }

  if(!isDefined(minrangesq)) {
    minrangesq = 4000000;
  }

  if(!isDefined(maxrangesq)) {
    maxrangesq = 16000000;
  }

  if(isDefined(var_7f1fbb521aba5d33)) {
    var_fcdef177c65a8cf9 thread watchdistancefromentity(var_7f1fbb521aba5d33, var_212150adbea44ed1, minrangesq, maxrangesq, inverserange);
    return;
  }

  var_fcdef177c65a8cf9 thread watchdistancefromstaticpoint(var_8b6823e8677d5878, minrangesq, maxrangesq, inverserange);
}

function watchdistancefromentity(var_7f1fbb521aba5d33, var_212150adbea44ed1, minrangesq, maxrangesq, inverserange) {
  self endon(#"death");
  inverted = inverserange == 1;

  if(!isDefined(var_212150adbea44ed1)) {
    var_212150adbea44ed1 = "tag_origin";
  }

  while(true) {
    if(!isDefined(var_7f1fbb521aba5d33)) {
      self.owner setclientomnvar("ui_out_of_range", 0);
      return;
    }

    var_8b6823e8677d5878 = var_7f1fbb521aba5d33 gettagorigin(var_212150adbea44ed1);
    distancefrom = distancesquared(self.origin, var_8b6823e8677d5878);

    if(distancefrom >= minrangesq && !inverted || distancefrom <= maxrangesq && inverted) {
      watchoutofrangestrength(var_8b6823e8677d5878, minrangesq, maxrangesq, var_7f1fbb521aba5d33, var_212150adbea44ed1, inverserange);
    }

    waitframe();
  }
}

function watchdistancefromstaticpoint(var_8b6823e8677d5878, minrangesq, maxrangesq, inverserange) {
  self endon(#"death");
  inverted = inverserange == 1;

  while(true) {
    distancefrom = distancesquared(self.origin, var_8b6823e8677d5878);

    if(distancefrom >= minrangesq && !inverted || distancefrom <= maxrangesq && inverted) {
      watchoutofrangestrength(var_8b6823e8677d5878, minrangesq, maxrangesq, inverserange);
    }

    waitframe();
  }
}

function watchoutofrangestrength(var_8b6823e8677d5878, minrangesq, maxrangesq, var_7f1fbb521aba5d33, var_212150adbea44ed1, inverserange) {
  inverted = inverserange == 1;

  while(true) {
    if(isDefined(var_7f1fbb521aba5d33)) {
      var_8b6823e8677d5878 = var_7f1fbb521aba5d33 gettagorigin(var_212150adbea44ed1);
    }

    currentdistancevalue = distancesquared(self.origin, var_8b6823e8677d5878);

    if(!inverted) {
      signalscale = currentdistancevalue / maxrangesq;
    } else if(currentdistancevalue == 0) {
      signalscale = minrangesq;
    } else {
      signalscale = minrangesq / currentdistancevalue;
    }

    assert(isDefined(self.owner), "<dev string:x90>");
    self.owner setclientomnvar("ui_out_of_range", signalscale);

    if(isDefined(self.owner.outofrangefunc) && !inverted) {
      self.owner thread[[self.owner.outofrangefunc]](self.owner);
    }

    if(currentdistancevalue >= maxrangesq && !inverted || currentdistancevalue <= minrangesq && inverted) {
      weapon = makeweapon("nuke_multi_mp");
      meansofdeath = "MOD_EXPLOSIVE";
      self.owner setclientomnvar("ui_out_of_range", 0);
      self dodamage(10000, self.origin, self.owner, self.owner, meansofdeath, weapon);
      break;
    } else if(currentdistancevalue < minrangesq && !inverted || currentdistancevalue > minrangesq && inverted) {
      self.owner setclientomnvar("ui_out_of_range", 0);
      break;
    }

    waitframe();
  }
}