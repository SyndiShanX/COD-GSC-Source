/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_30a611dc97bb45c.gsc
*********************************************/

#namespace debug;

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
    waitframe();
  }
}

function function_16b0d1fbf9c99e98(var_b35129dcd443c1bf, var_b35128dcd443bf8c, text, var_1ba50906761b2937, color = (1, 0, 0), scale = 1) {
  drawframes = int(var_1ba50906761b2937 / level.framedurationseconds);

  for(frame = 0; frame < drawframes; frame++) {
    printtoscreen2d(var_b35129dcd443c1bf, var_b35128dcd443bf8c, text, color, scale, 1);
    waitframe();
  }
}

# /