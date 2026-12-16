/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26449e17ccb5e71b.gsc
**********************************************/

#namespace namespace_9b1aa3bb57fcf203;

function drawent(ent, radius, forwardlen, drawtimeseconds = 0.05, color) {
  ent endon(#"death");
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    sphere(ent.origin, radius, color);
    line(ent.origin, ent.origin + anglesToForward(ent.angles) * forwardlen, color);
    waitframe();
  }
}

function drawline(start, end, drawtimeseconds = 0.05, color = (1, 0, 0)) {
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    line(start, end, color);
    waitframe();
  }
}

function draw_circle(center, radius, color, alpha, depthtest, duration = 1) {
  circle_sides = 24;
  drawframes = int(duration / level.framedurationseconds);
  anglefrac = 360 / circle_sides;
  circlepoints = [];

  for(i = 0; i < circle_sides; i++) {
    angle = anglefrac * i;
    xadd = cos(angle) * radius;
    yadd = sin(angle) * radius;
    x = center[0] + xadd;
    y = center[1] + yadd;
    z = center[2];
    circlepoints[circlepoints.size] = (x, y, z);
  }

  for(i = 0; i < circlepoints.size; i++) {
    start = circlepoints[i];

    if(i + 1 >= circlepoints.size) {
      end = circlepoints[0];
    } else {
      end = circlepoints[i + 1];
    }

    line(start, end, color, alpha, depthtest, drawframes);
  }
}

function drawsphere(origin, radius, drawtimeseconds = 0.05, color, text, var_87c66310656995ee) {
  if(isDefined(var_87c66310656995ee)) {
    self endon(var_87c66310656995ee);
  }

  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    sphere(origin, radius, color);

    if(text) {
      print3d(origin, text, color, 1, 1, 1, 1);
    }

    waitframe();
  }
}

function drawcylinder(origin, radius, height, drawtimeseconds = 0.05, color) {
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    cylinder(origin, origin + (0, 0, height), radius, color);
    waitframe();
  }
}

function drawangles(origin, angles, var_1ba50906761b2937 = 0.05, scalar) {
  if(!isDefined(scalar)) {
    scalar = 1;
  }

  drawframes = int(var_1ba50906761b2937 / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    fwd = anglesToForward(angles);
    right = anglestoright(angles);
    up = anglestoup(angles);
    line(origin, origin + fwd * 12 * scalar, (1, 0, 0));
    line(origin, origin + right * 12 * scalar, (0, 1, 0));
    line(origin, origin + up * 12 * scalar, (0, 0, 1));
    waitframe();
  }
}

function drawtrigger(color = (0, 1, 0), depthtest = 0, duration = 0, var_24b476e6e9c1ef2f = 0, var_ac05300c5e13badd = (1, 0, 0)) {
  self notify(#"hash_b11ee5b2936d7e0e");
  self endon(#"hash_b11ee5b2936d7e0e");

  self endon(#"death");

  while(true) {
    drawtrigger(self, color, depthtest, duration, var_24b476e6e9c1ef2f, var_ac05300c5e13badd);
    waitframe();
  }
}

function function_ad307e20cea64956() {
  timescalecode = getdvarfloat(@ "timescale");

  while(true) {
    timescale = getdvarfloat(@ "timescale");

    if(timescalecode != timescale) {
      adddebugcommand("<dev string:x24>" + timescale);
      timescalecode = timescale;
    }

    if(timescale >= 1) {
      wait 0.25;
      continue;
    }

    waitframe();
  }
}

function waitfordvar(dvar, dvar_type, input_func) {
  level notify("<dev string:x33>" + getxhashhexname(dvar));
  level endon("<dev string:x33>" + getxhashhexname(dvar));
  setdvarifuninitialized(dvar, "<dev string:x3d>");

  while(true) {
    if(getDvar(dvar, "<dev string:x3d>") != "<dev string:x3d>") {
      var_e1f70dc44f099ae5 = "<dev string:x3d>";

      switch (dvar_type) {
        case #"hash_4730906c2f53f03e":
          var_e1f70dc44f099ae5 = getdvarint(dvar);
          break;
        case #"hash_3e4a6f464c850b65":
          var_e1f70dc44f099ae5 = getdvarfloat(dvar);
          break;
        case #"hash_a08ace5b3c23c762":
          var_e1f70dc44f099ae5 = getdvarvector(dvar);
          break;
        case #"hash_2ac140ce3b5ea398":
        default:
          var_e1f70dc44f099ae5 = getdvarint(dvar, 0);
          break;
      }

      level thread[[input_func]](var_e1f70dc44f099ae5);
      setDvar(dvar, "<dev string:x3d>");
    }

    wait 0.1;
  }
}

function debugmsg(msg, log = 0) {
  if(log) {
    logstring("ZTRON DEBUG(" + gettime() + ") : " + msg);
    return;
  }

  println("<dev string:x56>" + gettime() + "<dev string:x63>" + msg);
}

function function_7a494955e7b24aa3(posx, posy, text, color = (1, 1, 1), var_1ba50906761b2937 = 3, scale = 1) {
  if(!isDefined(text) || text == "<dev string:x3d>") {
    return;
  }

  drawframes = int(var_1ba50906761b2937 / level.framedurationseconds);
  printtoscreen2d(posx, posy, text, color, scale, drawframes);
}

function function_cadec874ded26d36(text, color = (1, 1, 1), offset = (0, 0, 100), scale = 1, var_1ba50906761b2937 = 3, var_87c66310656995ee) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_e60755241178f016");

  if(isDefined(var_87c66310656995ee)) {
    self endon(var_87c66310656995ee);
  }

  for(drawframes = int(var_1ba50906761b2937 / level.framedurationseconds); drawframes; drawframes--) {
    print3d(self.origin + offset, text, color, 1, scale, 1, 1);
    waitframe();
  }
}

function function_9f9ad9887fd5d1c5(color = (1, 1, 0), offset = (0, 0, 120), scale = 1) {
  self endon(#"death");
  self endon(#"hash_43c5f10e3b6aa35f");

  while(true) {
    print3d(self.origin + offset, "<dev string:x68>" + self.health, color, 1, scale, 1, 1);
    waitframe();
  }
}

# /