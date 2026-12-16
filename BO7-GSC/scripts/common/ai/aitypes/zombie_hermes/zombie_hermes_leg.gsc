/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_hermes\zombie_hermes_leg.gsc
*************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\utility;

#namespace namespace_a98ca53d1bd456c0;

function function_66acb6346f3dee15() {
  if(getdvarint(@ "hash_cd11081ca06dcc8f", 0) <= 0) {
    return;
  }

  var_b68afec65a7e98e3 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.legmodel;
  var_1fb60cde5ed5f9f = getdvarfloat(@ "hash_7dc3fa1f9b118820", 600);
  self.var_4935d0d0a909f404 = [var_1fb60cde5ed5f9f, var_1fb60cde5ed5f9f, var_1fb60cde5ed5f9f];
  self.var_186a7d5f1221620f = [50, 90, 180];
  self.var_9fb8ab00758753b3 = [];
  self.var_c75bce65ff240bf5 = [];
  self.var_bc6c9b9cb55f949 = 0;
  self.var_33cb2653fd21d125 = 0;
  var_74216992420e2332 = 0;

  while(var_74216992420e2332 < 4) {
    self.var_821fa1ad24ea8c00[var_74216992420e2332] = 2;
    self.var_c75bce65ff240bf5[var_74216992420e2332] = self.origin;
    self.var_52137224dddc4f68[var_74216992420e2332] = 0;
    self.var_4d6f6f298abe5889[var_74216992420e2332] = self.origin;
    self.var_a296d6682834e215[var_74216992420e2332] = self.origin;
    self.var_9fb8ab00758753b3[var_74216992420e2332] = [];
    var_882bcfaba3f2a4a0 = 0;

    while(var_882bcfaba3f2a4a0 < 3) {
      self.var_9fb8ab00758753b3[var_74216992420e2332][var_882bcfaba3f2a4a0] = utility::spawn_model(var_b68afec65a7e98e3, self.origin, self.angles);
      self.var_9fb8ab00758753b3[var_74216992420e2332][var_882bcfaba3f2a4a0].length = self.var_4935d0d0a909f404[var_882bcfaba3f2a4a0];
      self.var_9fb8ab00758753b3[var_74216992420e2332][var_882bcfaba3f2a4a0].var_53f9b12fa8ce1fd2 = (0, 0, 0);
      self.var_9fb8ab00758753b3[var_74216992420e2332][var_882bcfaba3f2a4a0].var_f0815c6bf2c84f60 = (0, 0, 0);
      self.var_9fb8ab00758753b3[var_74216992420e2332][var_882bcfaba3f2a4a0] notsolid();
      var_882bcfaba3f2a4a0 += 1;
    }

    var_74216992420e2332 += 1;
  }

  thread function_61dbd628865e56b1(self);

  function_5f5a8579a978dc9d();
}

function private function_61dbd628865e56b1(var_cdca89bc3ffd7e2c) {
  var_cdca89bc3ffd7e2c endon(#"death");

  while(true) {
    function_60c6c9df7a14620b(var_cdca89bc3ffd7e2c);
    var_74216992420e2332 = 0;

    while(var_74216992420e2332 < 4) {
      var_cdca89bc3ffd7e2c.var_9fb8ab00758753b3[var_74216992420e2332][0].origin = function_f28a9e9920944f82(var_cdca89bc3ffd7e2c, var_74216992420e2332);
      var_cdca89bc3ffd7e2c.var_c75bce65ff240bf5[var_74216992420e2332] = function_9152186a92b9c31f(var_cdca89bc3ffd7e2c, var_74216992420e2332);

      for(var_882bcfaba3f2a4a0 = 2; var_882bcfaba3f2a4a0 >= 0; var_882bcfaba3f2a4a0--) {
        var_cdca89bc3ffd7e2c.var_9fb8ab00758753b3[var_74216992420e2332][var_882bcfaba3f2a4a0].var_53f9b12fa8ce1fd2 = (0, 0, 0);
      }

      var_cdca89bc3ffd7e2c.var_9fb8ab00758753b3[var_74216992420e2332][0].angles = (0, 0, 0);
      function_c0137b9497ae619c(var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c.var_9fb8ab00758753b3[var_74216992420e2332], 0);
      var_74216992420e2332 += 1;
    }

    var_74216992420e2332 = 0;

    while(var_74216992420e2332 < 4) {
      function_198f659958845007(var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c.var_9fb8ab00758753b3[var_74216992420e2332], var_cdca89bc3ffd7e2c.var_c75bce65ff240bf5[var_74216992420e2332], var_74216992420e2332);
      function_c0137b9497ae619c(var_cdca89bc3ffd7e2c, var_cdca89bc3ffd7e2c.var_9fb8ab00758753b3[var_74216992420e2332], 0);
      var_74216992420e2332 += 1;
    }

    waitframe();
  }
}

function private function_198f659958845007(var_cdca89bc3ffd7e2c, var_355394c38658e8f2, target_pos, var_a79678c565695275) {
  max_iterations = getdvarint(@ "hash_90bc43bfebbabd0e", 2);
  var_4cfd95e927697102 = getdvarint(@ "hash_1a9ae6a6e31d1ea0", 0);
  var_9919b3f71d289ad6 = anglesToForward(var_cdca89bc3ffd7e2c.angles);
  var_e63097cd58a8e72b = var_355394c38658e8f2[0].origin;
  var_994ed978ebacd9dc = vectorNormalize(target_pos - var_e63097cd58a8e72b);
  var_994ed978ebacd9dc = target_pos - var_e63097cd58a8e72b;
  var_1f6394c55da15efc = utility::flatten_vector(var_994ed978ebacd9dc);
  var_41f1268a7b70688e = vectorNormalize(vectorcross(var_1f6394c55da15efc, (0, 0, 1)));
  iter = 0;

  while(iter < max_iterations) {
    for(var_74216992420e2332 = 2; var_74216992420e2332 >= var_4cfd95e927697102; var_74216992420e2332--) {
      end_pos = function_a2c022a2d21f6e1b(var_cdca89bc3ffd7e2c, var_355394c38658e8f2[2]);
      var_e63097cd58a8e72b = var_355394c38658e8f2[var_74216992420e2332].origin;
      var_13ab845f6b847908 = end_pos - var_e63097cd58a8e72b;
      var_994ed978ebacd9dc = target_pos - var_e63097cd58a8e72b;
      var_13ab845f6b847908 = vectorNormalize(var_13ab845f6b847908);
      var_994ed978ebacd9dc = vectorNormalize(var_994ed978ebacd9dc);
      axis = vectorcross(var_13ab845f6b847908, var_994ed978ebacd9dc);
      var_a6473cc962ab95b3 = var_74216992420e2332 > 0 ? var_355394c38658e8f2[var_74216992420e2332 - 1].angles : var_355394c38658e8f2[0].angles;
      var_f6a9e15819e1abca = function_cff07be0058cd021(var_994ed978ebacd9dc, var_355394c38658e8f2[var_74216992420e2332].angles, var_41f1268a7b70688e, var_a6473cc962ab95b3, 1);
      var_ecf56319c44b70d1 = function_cff07be0058cd021(var_13ab845f6b847908, var_355394c38658e8f2[var_74216992420e2332].angles, var_41f1268a7b70688e, var_a6473cc962ab95b3, 1);
      var_40d3d3d9181ac1e = combineanglesinverted(var_ecf56319c44b70d1, var_f6a9e15819e1abca);
      var_53f9b12fa8ce1fd2 = var_40d3d3d9181ac1e;
      limit = getdvarfloat(@ "hash_26110e939443470b", 110);
      var_e5a7b9ebbe8b2c49 = 0;
      target_angle = angleclamp180(var_355394c38658e8f2[var_74216992420e2332].var_53f9b12fa8ce1fd2[2] + var_53f9b12fa8ce1fd2[2]);
      new_angle = undefined;
      clamp = [limit * -1, limit];
      var_2b9686b6fbbfe18 = var_74216992420e2332 == 0 ? 30 : 0;

      if(var_a79678c565695275 == 0 || 2) {
        clamp = [var_2b9686b6fbbfe18 * -1, limit];
      } else {
        clamp = [limit * -1, var_2b9686b6fbbfe18];
      }

      if(target_angle > clamp[0] && target_angle < clamp[1]) {
        new_angle = target_angle;
      } else {
        new_angle = clamp(target_angle, clamp[0], clamp[1]);
      }

      var_7eacba2b3896d295 = (var_53f9b12fa8ce1fd2[0], var_ecf56319c44b70d1[1] + var_53f9b12fa8ce1fd2[1], new_angle);
      var_355394c38658e8f2[var_74216992420e2332].var_53f9b12fa8ce1fd2 = var_7eacba2b3896d295;
      var_355394c38658e8f2[var_74216992420e2332].angles = var_a6473cc962ab95b3 + var_7eacba2b3896d295;
      function_c0137b9497ae619c(var_cdca89bc3ffd7e2c, var_355394c38658e8f2, var_74216992420e2332);
    }

    iter += 1;
  }

  if(function_cb04f61974463557()) {
    line(var_e63097cd58a8e72b, var_e63097cd58a8e72b + var_41f1268a7b70688e * 100, (0, 1, 0));
    print3d(var_e63097cd58a8e72b, "<dev string:x24>" + var_41f1268a7b70688e[0] + "<dev string:x2f>" + var_41f1268a7b70688e[1] + "<dev string:x2f>" + var_41f1268a7b70688e[2]);
  }
}

function private function_c0137b9497ae619c(var_cdca89bc3ffd7e2c, var_355394c38658e8f2, var_aab6e240fcc7e5ef) {
  iter = var_aab6e240fcc7e5ef + 1;

  while(iter < 3) {
    var_a6473cc962ab95b3 = var_355394c38658e8f2[iter - 1].angles;
    new_pos = function_a2c022a2d21f6e1b(var_cdca89bc3ffd7e2c, var_355394c38658e8f2[iter - 1]);
    var_355394c38658e8f2[iter].origin = new_pos;
    var_bc17867937da92dc = var_355394c38658e8f2[iter].angles;
    var_355394c38658e8f2[iter].angles = (var_a6473cc962ab95b3[0] + var_355394c38658e8f2[iter].var_53f9b12fa8ce1fd2[0], var_a6473cc962ab95b3[1], var_a6473cc962ab95b3[2] + var_355394c38658e8f2[iter].var_53f9b12fa8ce1fd2[2]);
    iter += 1;
  }
}

function private function_cff07be0058cd021(var_467f59a10830d8fe, var_6673a1ec6ae5c786, forward_vec, var_a6473cc962ab95b3, var_38b419c554ad1cac) {
  if(var_38b419c554ad1cac) {
    var_e573c337fd79453e = math::vector_project_onto_plane(var_467f59a10830d8fe, forward_vec);
  }

  new_forward = var_e573c337fd79453e ?? var_467f59a10830d8fe;
  new_up = vectorcross(new_forward, forward_vec);
  new_right = vectorcross(new_forward, new_up);
  var_bc17867937da92dc = var_6673a1ec6ae5c786;
  new_angles = axistoangles(new_right, new_up, new_forward);
  var_53f9b12fa8ce1fd2 = combineanglesinverted(var_a6473cc962ab95b3, new_angles);
  return var_53f9b12fa8ce1fd2;
}

function private function_c8f68d949d7c86bb(var_e63097cd58a8e72b, target_pos, var_41f1268a7b70688e, var_e59e792199d82f3) {
  var_6629245465bc9084 = var_e63097cd58a8e72b + var_41f1268a7b70688e;
  var_916c9ff18ad752d7 = vectorNormalize(var_6629245465bc9084 - var_e63097cd58a8e72b);
  var_b6f761bcc4f8dde4 = vectorNormalize(target_pos - var_e63097cd58a8e72b);
  var_a2b5533c75e99e70 = vectorNormalize(vectorcross(var_b6f761bcc4f8dde4, var_916c9ff18ad752d7));
  return var_a2b5533c75e99e70;
}

function private function_a2c022a2d21f6e1b(var_cdca89bc3ffd7e2c, Leg) {
  return Leg.origin + anglestoup(Leg.angles) * Leg.length;
}

function private function_f28a9e9920944f82(var_cdca89bc3ffd7e2c, var_74216992420e2332) {
  var_b8f1678dc6e40092 = var_cdca89bc3ffd7e2c.origin + (0, 0, getdvarfloat(@ "hash_ac80b76b68ea6daf", -40));
  var_117671d09bd1d95 = var_cdca89bc3ffd7e2c.angles;
  var_613818ab815161ae = var_b8f1678dc6e40092;
  var_68997cc5611b6ed9 = 300;
  right_offset = 220;

  switch (var_74216992420e2332) {
    case 0:
      var_613818ab815161ae = var_613818ab815161ae + anglestoright(var_117671d09bd1d95) * right_offset * -1 + anglesToForward(var_117671d09bd1d95) * var_68997cc5611b6ed9;
      break;
    case 1:
      var_613818ab815161ae = var_613818ab815161ae + anglestoright(var_117671d09bd1d95) * right_offset * 1 + anglesToForward(var_117671d09bd1d95) * var_68997cc5611b6ed9;
      break;
    case 2:
      var_613818ab815161ae = var_613818ab815161ae + anglestoright(var_117671d09bd1d95) * right_offset * -1 + anglesToForward(var_117671d09bd1d95) * var_68997cc5611b6ed9 * -1;
      break;
    case 3:
      var_613818ab815161ae = var_613818ab815161ae + anglestoright(var_117671d09bd1d95) * right_offset * 1 + anglesToForward(var_117671d09bd1d95) * var_68997cc5611b6ed9 * -1;
      break;
    default:
      break;
  }

  return var_613818ab815161ae;
}

function private function_9152186a92b9c31f(var_cdca89bc3ffd7e2c, var_74216992420e2332) {
  var_b8f1678dc6e40092 = function_f28a9e9920944f82(var_cdca89bc3ffd7e2c, var_74216992420e2332);
  var_117671d09bd1d95 = var_cdca89bc3ffd7e2c.angles;
  target_origin = var_b8f1678dc6e40092;
  var_68997cc5611b6ed9 = 0;
  right_offset = 500;
  var_9919b3f71d289ad6 = anglesToForward(var_117671d09bd1d95);
  var_ee886f86196a7f91 = anglestoright(var_117671d09bd1d95);

  if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] == 2) {
    target_origin = function_74363dee90c3d663(var_cdca89bc3ffd7e2c, var_74216992420e2332);
    var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] = 0;
    var_cdca89bc3ffd7e2c.var_4d6f6f298abe5889[var_74216992420e2332] = target_origin;
    return target_origin;
  }

  var_fd7a51f8106abd57 = var_cdca89bc3ffd7e2c.var_4d6f6f298abe5889[var_74216992420e2332];
  var_cac4cfd08fd8d197 = distance(var_b8f1678dc6e40092, var_fd7a51f8106abd57);

  if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] == 0 && function_f0f4f292b155e91f(var_cdca89bc3ffd7e2c, var_74216992420e2332)) {
    target_origin = function_74363dee90c3d663(var_cdca89bc3ffd7e2c, var_74216992420e2332);
    var_cdca89bc3ffd7e2c.var_52137224dddc4f68[var_74216992420e2332] = gettime();
    var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] = 1;
    var_cdca89bc3ffd7e2c.var_a296d6682834e215[var_74216992420e2332] = target_origin;
  }

  if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] == 1) {
    t = (gettime() - var_cdca89bc3ffd7e2c.var_52137224dddc4f68[var_74216992420e2332]) / 1000;
    vertical_offset = sin(t * 180) * 500;
    current_target = vectorlerp(var_fd7a51f8106abd57, var_cdca89bc3ffd7e2c.var_a296d6682834e215[var_74216992420e2332], t);
    current_target = (current_target[0], current_target[1], current_target[2] + vertical_offset);
    target_origin = current_target;

    if(t >= 1) {
      var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] = 0;
      var_cdca89bc3ffd7e2c.var_4d6f6f298abe5889[var_74216992420e2332] = var_cdca89bc3ffd7e2c.var_a296d6682834e215[var_74216992420e2332];
    }
  } else if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[var_74216992420e2332] == 0) {
    target_origin = var_fd7a51f8106abd57;
  }

  return target_origin;
}

function private function_74363dee90c3d663(var_cdca89bc3ffd7e2c, var_74216992420e2332) {
  var_b8f1678dc6e40092 = function_f28a9e9920944f82(var_cdca89bc3ffd7e2c, var_74216992420e2332);
  var_117671d09bd1d95 = var_cdca89bc3ffd7e2c.angles;
  target_origin = var_b8f1678dc6e40092;
  var_68997cc5611b6ed9 = 0;
  right_offset = 600;
  var_9919b3f71d289ad6 = anglesToForward(var_117671d09bd1d95);
  var_ee886f86196a7f91 = anglestoright(var_117671d09bd1d95);

  switch (var_74216992420e2332) {
    case 0:
    case 2:
      target_origin += anglestoright(var_117671d09bd1d95) * right_offset * -1;
      break;
    case 1:
    case 3:
      target_origin += anglestoright(var_117671d09bd1d95) * right_offset * 1;
      break;
    default:
      break;
  }

  target_origin += var_9919b3f71d289ad6 * 300;
  target_origin = getgroundposition(target_origin, 5, 500, 2500);
  return target_origin;
}

function private function_60c6c9df7a14620b(var_cdca89bc3ffd7e2c) {
  if(!var_cdca89bc3ffd7e2c.var_33cb2653fd21d125) {
    if(var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 == 0) {
      if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[0] == 1 || var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[3] == 1) {
        var_cdca89bc3ffd7e2c.var_33cb2653fd21d125 = 1;
      }
    } else if(var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 == 1) {
      if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[1] == 1 || var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[2] == 1) {
        var_cdca89bc3ffd7e2c.var_33cb2653fd21d125 = 1;
      }
    }
  }

  if(var_cdca89bc3ffd7e2c.var_33cb2653fd21d125) {
    if(var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 == 0) {
      if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[0] != 1 && var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[3] != 1) {
        var_cdca89bc3ffd7e2c.var_33cb2653fd21d125 = 0;
        var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 = 1;
      }

      return;
    }

    if(var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 == 1) {
      if(var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[1] != 1 && var_cdca89bc3ffd7e2c.var_821fa1ad24ea8c00[2] != 1) {
        var_cdca89bc3ffd7e2c.var_33cb2653fd21d125 = 0;
        var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 = 0;
      }
    }
  }
}

function private function_f0f4f292b155e91f(var_cdca89bc3ffd7e2c, var_74216992420e2332) {
  if(var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 == 0) {
    if(arraycontains([0, 3], var_74216992420e2332)) {
      return true;
    }
  } else if(var_cdca89bc3ffd7e2c.var_bc6c9b9cb55f949 == 1) {
    if(arraycontains([1, 2], var_74216992420e2332)) {
      return true;
    }
  }

  return false;
}

function private function_5f5a8579a978dc9d() {
  devgui::function_9082edeb5db93280("<dev string:x31>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x49>", "<dev string:x54>", &function_ce2752785cd41119, 1);
  devgui::function_77df7fe7dd273e10();

  if(function_cb04f61974463557()) {
    level thread function_a0aaab29d81f9132();
  }
}

function private function_ce2752785cd41119(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x66>", @ "hash_b107a4dce689f83b");

  if(function_cb04f61974463557()) {
    level thread function_a0aaab29d81f9132();
    return;
  }

  level notify(#"hash_ebca4e5a99e969b");
}

function private function_cb04f61974463557() {
  return getdvarint(@ "hash_b107a4dce689f83b", 0) > 0;
}

function private function_a0aaab29d81f9132() {
  level endon(#"hash_ebca4e5a99e969b");

  while(true) {
    var_cdca89bc3ffd7e2c = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x77>");

    if(!isDefined(var_cdca89bc3ffd7e2c)) {
      waitframe();
      continue;
    }

    foreach(target_pos in var_cdca89bc3ffd7e2c.var_c75bce65ff240bf5) {
      sphere(target_pos, 15, (1, 0, 0), 1);
    }

    var_74216992420e2332 = 0;

    while(var_74216992420e2332 < 4) {
      sphere(function_f28a9e9920944f82(var_cdca89bc3ffd7e2c, var_74216992420e2332), 10, (0, 1, 0.2));
      var_74216992420e2332 += 1;
    }

    waitframe();
  }
}

# /