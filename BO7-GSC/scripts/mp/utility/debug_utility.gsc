/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\debug_utility.gsc
************************************************/

#namespace debug_utility;

function drawent(ent, radius, forwardlen, drawtimeseconds, color) {
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    sphere(ent.origin, radius, color);
    line(ent.origin, ent.origin + anglesToForward(ent.angles) * forwardlen, color);
    waitframe();
  }
}

function drawline(start, end, drawtimeseconds, color) {
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    line(start, end, color);
    waitframe();
  }
}

function drawsphere(origin, radius, drawtimeseconds, color) {
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    sphere(origin, radius, color);
    waitframe();
  }
}

function drawcylinder(origin, radius, height, drawtimeseconds, color) {
  drawframes = int(drawtimeseconds / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    cylinder(origin, origin + (0, 0, height), radius, color);
    waitframe();
  }
}

function drawangles(origin, angles, var_1ba50906761b2937, scalar) {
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
    print3d(origin + fwd * 12 * scalar, "<dev string:x24>", (1, 0, 0), 0.5, 0.1, 1, 1);
    print3d(origin + right * 12 * scalar, "<dev string:x28>", (0, 1, 0), 0.5, 0.1, 1, 1);
    print3d(origin + up * 12 * scalar, "<dev string:x2b>", (0, 0, 1), 0.5, 0.1, 1, 1);
    waitframe();
  }
}

function function_ad307e20cea64956() {
  timescalecode = getdvarfloat(@ "timescale");

  while(true) {
    timescale = getdvarfloat(@ "timescale");

    if(timescalecode != timescale) {
      adddebugcommand("<dev string:x2e>" + timescale);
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
  level notify("<dev string:x3d>" + getxhashhexname(dvar));
  level endon("<dev string:x3d>" + getxhashhexname(dvar));
  setdvarifuninitialized(dvar, "<dev string:x47>");

  while(true) {
    if(getDvar(dvar, "<dev string:x47>") != "<dev string:x47>") {
      var_e1f70dc44f099ae5 = "<dev string:x47>";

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
          var_e1f70dc44f099ae5 = getDvar(dvar, 0);
          break;
      }

      level thread[[input_func]](var_e1f70dc44f099ae5);
      setDvar(dvar, "<dev string:x47>");
    }

    wait 0.1;
  }
}

# /