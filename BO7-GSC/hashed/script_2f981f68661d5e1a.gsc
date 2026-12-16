/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f981f68661d5e1a.gsc
**********************************************/

#using scripts\common\math;

#namespace ftue_movement;

function function_18c7b96a7a2afacd() {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.var_ea7ef92a877720af = 0;

  while(!self issprinting()) {
    waitframe();
  }

  self.var_ea7ef92a877720af = 1;
}

function function_9563a8eb6d150b80() {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.var_b9594d38e4979266 = 0;

  while(!self issupersprinting()) {
    waitframe();
  }

  self.var_b9594d38e4979266 = 1;
}

function function_716b247f4427a04e() {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.var_4e9dc625fe912108 = 0;

  while(!self isautosprinting()) {
    waitframe();
  }

  self.var_4e9dc625fe912108 = 1;
}

function function_3d0087e7aee586e0(var_ec862c3a81422c05, positivecallback, negativecallback) {
  assert(!isbot(self));
  self endon(#"disconnect");
  inittime = gettime();
  var_ec862c3a81422c05 *= 1000;

  while(!self.var_ea7ef92a877720af) {
    if(gettime() - inittime >= var_ec862c3a81422c05) {
      inittime = gettime();
      [[negativecallback]](self);
    }

    waitframe();
  }

  [[positivecallback]](self);
}

function function_9d2bda1b7767ca1(var_ec862c3a81422c05, positivecallback, negativecallback) {
  assert(!isbot(self));
  self endon(#"disconnect");
  inittime = gettime();
  var_ec862c3a81422c05 *= 1000;

  while(!self.var_b9594d38e4979266) {
    if(gettime() - inittime >= var_ec862c3a81422c05) {
      inittime = gettime();
      [[negativecallback]](self);
    }

    waitframe();
  }

  [[positivecallback]](self);
}

function function_dbcf1c53667ddeef(var_ec862c3a81422c05, positivecallback, negativecallback) {
  assert(!isbot(self));
  self endon(#"disconnect");
  inittime = gettime();
  var_ec862c3a81422c05 *= 1000;

  while(!self.var_4e9dc625fe912108) {
    if(gettime() - inittime >= var_ec862c3a81422c05) {
      inittime = gettime();
      [[negativecallback]](self);
    }

    waitframe();
  }

  [[positivecallback]](self);
}

function function_4aa68cd6002c229(targetdistance) {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.var_d25afa64f1d7dba6 = 0;
  self.init_pos = self.origin;
  dist = 0;

  while(dist < targetdistance * 10) {
    dist = distance(self.origin, self.init_pos);
    wait 0.5;
  }

  self.var_d25afa64f1d7dba6 = 1;
}

function function_57c6a95a77bf7734(targetlocation, targetdistance) {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.hasmovedto = 0;
  dist = targetdistance * 10;

  while(dist > targetdistance) {
    dist = distance(self.origin, targetlocation);
    wait 0.2;
  }

  self.hasmovedto = 1;
}

function function_a5f2a55c67641492(anglediff) {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.var_ccb312234042a0d6 = 0;
  init_angles = anglesToForward(self getplayerangles(0));
  init_angles = vectorNormalize(init_angles);

  while(true) {
    current_angles = anglesToForward(self getplayerangles(0));
    current_angles = vectorNormalize(current_angles);
    dist_angles = math::anglebetweenvectors(current_angles, init_angles);

    if(dist_angles >= anglediff) {
      self.var_ccb312234042a0d6 = 1;
      break;
    }

    waitframe();
  }
}

function function_7277ffd13b9163be(targetdistance, anglediff) {
  assert(!isbot(self));
  self endon(#"disconnect");
  self.var_54d19a841bad173a = 0;
  function_377c8296e1e51739(targetdistance, anglediff);
}

function function_377c8296e1e51739(targetdistance, anglediff) {
  assert(!isbot(self));
  self endon(#"disconnect");
  self endon(#"currentContextualTipCompleted");
  self endon(#"currentContextualTipAborted");
  self.var_54d19a841bad173a = 0;
  init_pos = self.origin;
  init_angles = anglesToForward(self getplayerangles(0));

  while(true) {
    dist_pos = distance(self.origin, init_pos);
    current_angles = anglesToForward(self getplayerangles(0));

    if(current_angles != init_angles) {
      dist_angles = math::anglebetweenvectorsunit(current_angles, init_angles);

      if(isDefined(dist_angles) && isDefined(dist_pos) && dist_angles >= anglediff && dist_pos > targetdistance) {
        self.var_54d19a841bad173a = 1;
        break;
      }
    }

    waitframe();
  }
}

function function_33e1f59dca0ce78c(var_ec862c3a81422c05, positivecallback, negativecallback) {
  assert(!isbot(self));
  self endon(#"disconnect");
  inittime = gettime();
  var_ec862c3a81422c05 *= 1000;

  while(!self.var_d25afa64f1d7dba6) {
    if(gettime() - inittime >= var_ec862c3a81422c05) {
      inittime = gettime();
      [[negativecallback]](self);
    }

    waitframe();
  }

  [[positivecallback]](self);
}

function function_6fe8b7f4243724ac(var_ec862c3a81422c05, positivecallback, negativecallback) {
  assert(!isbot(self));
  self endon(#"disconnect");
  inittime = gettime();
  var_ec862c3a81422c05 *= 1000;

  while(!self.var_ccb312234042a0d6) {
    if(gettime() - inittime >= var_ec862c3a81422c05) {
      inittime = gettime();
      [[negativecallback]](self);
    }

    waitframe();
  }

  [[positivecallback]](self);
}

function function_f7f64787506e2978(var_ec862c3a81422c05, positivecallback, negativecallback) {
  assert(!isbot(self));
  self endon(#"disconnect");
  inittime = gettime();
  var_ec862c3a81422c05 *= 1000;

  while(!self.var_54d19a841bad173a) {
    if(gettime() - inittime >= var_ec862c3a81422c05) {
      inittime = gettime();
      [[negativecallback]](self);
    }

    waitframe();
  }

  [[positivecallback]](self);
}

function function_b637614feabc055f() {
  result = self isonground();
  return self isonground();
}