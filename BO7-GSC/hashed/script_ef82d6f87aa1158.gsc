/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ef82d6f87aa1158.gsc
*********************************************/

#using scripts\common\trace;

#namespace namespace_de57904b5fe72d7d;

function function_b6071d0f69a1b445(var_fb787424a9c92a80, var_8597641bb99fda7e) {
  level endon(#"game_ended");

  if(!(getdvarint(@ "hash_3a8ef2bfa46a43f2", 1) > 0)) {
    return;
  }

  var_9eab97a0c005c0b6 = getdvarfloat(@ "hash_ba83c20aafaac380", 200);
  padding = getdvarfloat(@ "hash_ee96a14af4e81b1d", 100);
  var_70ed3a43fe8a9d09 = var_fb787424a9c92a80;
  var_7089792ded87990b = [];
  var_7089792ded87990b[var_7089792ded87990b.size] = var_70ed3a43fe8a9d09;

  foreach(var_74a00f2e2e52fa51 in var_8597641bb99fda7e) {
    var_7089792ded87990b[var_7089792ded87990b.size] = var_74a00f2e2e52fa51.origin;
  }

  min_x = var_7089792ded87990b[0][0];
  min_y = var_7089792ded87990b[0][1];
  min_z = var_7089792ded87990b[0][2];
  max_x = min_x;
  max_y = min_y;
  max_z = min_z;

  foreach(point in var_7089792ded87990b) {
    if(point[0] < min_x) {
      min_x = point[0];
    }

    if(point[1] < min_y) {
      min_y = point[1];
    }

    if(point[2] < min_z) {
      min_z = point[2];
    }

    if(point[0] > max_x) {
      max_x = point[0];
    }

    if(point[1] > max_y) {
      max_y = point[1];
    }

    if(point[2] > max_z) {
      max_z = point[2];
    }
  }

  min_x -= padding;
  min_y -= padding;
  min_z -= padding;
  max_x += padding;
  max_y += padding;
  max_z += padding;
  var_36f5bc57f33049ab = (min_x, min_y, min_z);
  var_4a1adc98d589c3d4 = int((max_x - min_x) / var_9eab97a0c005c0b6) + 1;
  var_4a1add98d589c607 = int((max_y - min_y) / var_9eab97a0c005c0b6) + 1;
  var_4a1ade98d589c83a = int((max_z - min_z) / var_9eab97a0c005c0b6) + 1;
  level.var_84d83700071f0a8f = spawnStruct();
  level.var_84d83700071f0a8f.var_480e2eca8f8c574b = [];
  level.var_84d83700071f0a8f.var_36f5bc57f33049ab = var_36f5bc57f33049ab;
  level.var_84d83700071f0a8f.var_9eab97a0c005c0b6 = var_9eab97a0c005c0b6;
  level.var_84d83700071f0a8f.var_4a1adc98d589c3d4 = var_4a1adc98d589c3d4;
  level.var_84d83700071f0a8f.var_4a1add98d589c607 = var_4a1add98d589c607;
  level.var_84d83700071f0a8f.var_4a1ade98d589c83a = var_4a1ade98d589c83a;
  level.var_84d83700071f0a8f.var_a0925184b030c5e4 = 0;
  var_e087c59abb5dfea3 = physics_createcontents(["physicscontents_missileclip"]);
  level thread function_3cd44a0ee353289c(var_36f5bc57f33049ab, var_4a1adc98d589c3d4, var_4a1add98d589c607, var_4a1ade98d589c83a, var_9eab97a0c005c0b6, var_e087c59abb5dfea3);
}

function private function_3cd44a0ee353289c(var_36f5bc57f33049ab, var_4a1adc98d589c3d4, var_4a1add98d589c607, var_4a1ade98d589c83a, var_9eab97a0c005c0b6, var_e087c59abb5dfea3) {
  level endon(#"game_ended");
  var_6433eebddcb5040a = getdvarint(@ "hash_fb3c377d6dbbf224", 20);
  var_70bd0e7e62b31815 = getdvarint(@ "hash_762335c14c9ee7cb", 1);
  sphere_radius = var_9eab97a0c005c0b6 * 0.5;
  trace_count = 0;
  level.var_84d83700071f0a8f.sphere_radius = sphere_radius;
  level.var_84d83700071f0a8f.var_e087c59abb5dfea3 = var_e087c59abb5dfea3;
  var_f54defac515eb0db = [];

  for(var_bc920a82a6ae7a19 = 0; var_bc920a82a6ae7a19 < var_4a1ade98d589c83a; var_bc920a82a6ae7a19++) {
    for(var_bc920782a6ae7380 = 0; var_bc920782a6ae7380 < var_4a1add98d589c607; var_bc920782a6ae7380++) {
      for(var_bc920882a6ae75b3 = 0; var_bc920882a6ae75b3 < var_4a1adc98d589c3d4; var_bc920882a6ae75b3++) {
        var_694881bf52bbf2d7 = var_36f5bc57f33049ab + (var_bc920882a6ae75b3 * var_9eab97a0c005c0b6, var_bc920782a6ae7380 * var_9eab97a0c005c0b6, var_bc920a82a6ae7a19 * var_9eab97a0c005c0b6);
        key = var_bc920882a6ae75b3 + "_" + var_bc920782a6ae7380 + "_" + var_bc920a82a6ae7a19;
        var_df37a6b98a331c32 = trace::sphere_trace_passed(var_694881bf52bbf2d7, var_694881bf52bbf2d7 + (0, 0, 0.1), sphere_radius, undefined, var_e087c59abb5dfea3);

        if(var_df37a6b98a331c32) {
          var_efa4177c0a422efa = spawnStruct();
          z_offset = getdvarfloat(@ "hash_ef06bac91af81aa8", -300);
          var_efa4177c0a422efa.origin = var_694881bf52bbf2d7 + (0, 0, z_offset);
          var_efa4177c0a422efa.var_bc920882a6ae75b3 = var_bc920882a6ae75b3;
          var_efa4177c0a422efa.var_bc920782a6ae7380 = var_bc920782a6ae7380;
          var_efa4177c0a422efa.var_bc920a82a6ae7a19 = var_bc920a82a6ae7a19;
          var_efa4177c0a422efa.neighbors = [];
          level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key] = var_efa4177c0a422efa;
        } else {
          blocked = spawnStruct();
          blocked.var_bc920882a6ae75b3 = var_bc920882a6ae75b3;
          blocked.var_bc920782a6ae7380 = var_bc920782a6ae7380;
          blocked.var_bc920a82a6ae7a19 = var_bc920a82a6ae7a19;
          var_f54defac515eb0db[var_f54defac515eb0db.size] = blocked;
        }

        trace_count++;

        if(trace_count >= var_6433eebddcb5040a) {
          trace_count = 0;
          waitframe();
        }
      }
    }
  }

  if(var_70bd0e7e62b31815 > 0) {
    foreach(blocked in var_f54defac515eb0db) {
      for(dy = var_70bd0e7e62b31815 * -1; dy <= var_70bd0e7e62b31815; dy++) {
        for(dx = var_70bd0e7e62b31815 * -1; dx <= var_70bd0e7e62b31815; dx++) {
          if(dx == 0 && dy == 0) {
            continue;
          }

          var_657cf35e75aa3bc3 = blocked.var_bc920882a6ae75b3 + dx;
          var_657cf25e75aa3990 = blocked.var_bc920782a6ae7380 + dy;
          var_657cf55e75aa4029 = blocked.var_bc920a82a6ae7a19;
          var_29d2c8bca33d3a3f = var_657cf35e75aa3bc3 + "_" + var_657cf25e75aa3990 + "_" + var_657cf55e75aa4029;

          if(isDefined(level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_29d2c8bca33d3a3f])) {
            level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_29d2c8bca33d3a3f] = undefined;
          }
        }
      }
    }
  }

  var_60a92ae220d6abfa = [];
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = (1, 0, 0);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = (-1, 0, 0);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = (0, 1, 0);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = (0, -1, 0);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = (0, 0, 1);
  var_60a92ae220d6abfa[var_60a92ae220d6abfa.size] = (0, 0, -1);
  var_c05225eadb335d26 = getarraykeys(level.var_84d83700071f0a8f.var_480e2eca8f8c574b);

  foreach(key in var_c05225eadb335d26) {
    var_efa4177c0a422efa = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key];

    if(!isDefined(var_efa4177c0a422efa)) {
      continue;
    }

    foreach(offset in var_60a92ae220d6abfa) {
      var_8294d61d9db0c6dd = int(var_efa4177c0a422efa.var_bc920882a6ae75b3 + offset[0]);
      var_8294d51d9db0c4aa = int(var_efa4177c0a422efa.var_bc920782a6ae7380 + offset[1]);
      var_8294d41d9db0c277 = int(var_efa4177c0a422efa.var_bc920a82a6ae7a19 + offset[2]);
      var_49bcf0a827415dbc = var_8294d61d9db0c6dd + "_" + var_8294d51d9db0c4aa + "_" + var_8294d41d9db0c277;

      if(isDefined(level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_49bcf0a827415dbc])) {
        neighbor = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_49bcf0a827415dbc];
        var_f9e0ccd9685558a0 = trace::sphere_trace_passed(var_efa4177c0a422efa.origin, neighbor.origin, sphere_radius, undefined, var_e087c59abb5dfea3);

        if(var_f9e0ccd9685558a0) {
          var_efa4177c0a422efa.neighbors[var_efa4177c0a422efa.neighbors.size] = var_49bcf0a827415dbc;
        }

        trace_count++;

        if(trace_count >= var_6433eebddcb5040a) {
          trace_count = 0;
          waitframe();
        }
      }
    }
  }

  level.var_84d83700071f0a8f.var_a0925184b030c5e4 = 1;
  var_5f7b46f287a5df5f = getarraykeys(level.var_84d83700071f0a8f.var_480e2eca8f8c574b);

  foreach(key in var_5f7b46f287a5df5f) {
    var_efa4177c0a422efa = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key];

    if(!isDefined(var_efa4177c0a422efa)) {
      continue;
    }

    var_253bf91d4037a3dd = [];

    foreach(var_49bcf0a827415dbc in var_efa4177c0a422efa.neighbors) {
      if(isDefined(level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_49bcf0a827415dbc])) {
        var_253bf91d4037a3dd[var_253bf91d4037a3dd.size] = var_49bcf0a827415dbc;
      }
    }

    var_efa4177c0a422efa.neighbors = var_253bf91d4037a3dd;
  }

  var_5f7b46f287a5df5f = getarraykeys(level.var_84d83700071f0a8f.var_480e2eca8f8c574b);

  foreach(key in var_5f7b46f287a5df5f) {
    var_efa4177c0a422efa = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key];

    if(isDefined(var_efa4177c0a422efa) && var_efa4177c0a422efa.neighbors.size == 0) {
      level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key] = undefined;
    }
  }

  if(getdvarint(@ "hash_da6a1d946a4d9c9f", 0) > 0) {
    level thread function_79d7deb441a0cb01();
  }
}

function private function_d72e36d9a0e2a877(var_694881bf52bbf2d7) {
  if(!level.var_84d83700071f0a8f) {
    return;
  }

  var_9eab97a0c005c0b6 = level.var_84d83700071f0a8f.var_9eab97a0c005c0b6;
  var_36f5bc57f33049ab = level.var_84d83700071f0a8f.var_36f5bc57f33049ab;
  var_bc920882a6ae75b3 = int((var_694881bf52bbf2d7[0] - var_36f5bc57f33049ab[0] + var_9eab97a0c005c0b6 * 0.5) / var_9eab97a0c005c0b6);
  var_bc920782a6ae7380 = int((var_694881bf52bbf2d7[1] - var_36f5bc57f33049ab[1] + var_9eab97a0c005c0b6 * 0.5) / var_9eab97a0c005c0b6);
  var_bc920a82a6ae7a19 = int((var_694881bf52bbf2d7[2] - var_36f5bc57f33049ab[2] + var_9eab97a0c005c0b6 * 0.5) / var_9eab97a0c005c0b6);
  var_bc920882a6ae75b3 = clamp(var_bc920882a6ae75b3, 0, level.var_84d83700071f0a8f.var_4a1adc98d589c3d4 - 1);
  var_bc920782a6ae7380 = clamp(var_bc920782a6ae7380, 0, level.var_84d83700071f0a8f.var_4a1add98d589c607 - 1);
  var_bc920a82a6ae7a19 = clamp(var_bc920a82a6ae7a19, 0, level.var_84d83700071f0a8f.var_4a1ade98d589c83a - 1);
  key = var_bc920882a6ae75b3 + "_" + var_bc920782a6ae7380 + "_" + var_bc920a82a6ae7a19;

  if(isDefined(level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key])) {
    return key;
  }

  var_a078d952792f8cdc = undefined;
  best_dist = 999999;

  for(radius = 1; radius <= 10; radius++) {
    for(dz = radius * -1; dz <= radius; dz++) {
      for(dy = radius * -1; dy <= radius; dy++) {
        for(dx = radius * -1; dx <= radius; dx++) {
          if(abs(dx) != radius && abs(dy) != radius && abs(dz) != radius) {
            continue;
          }

          six = var_bc920882a6ae75b3 + dx;
          var_b3312e25c7477b29 = var_bc920782a6ae7380 + dy;
          var_b3312b25c7477490 = var_bc920a82a6ae7a19 + dz;

          if(six < 0 || six >= level.var_84d83700071f0a8f.var_4a1adc98d589c3d4) {
            continue;
          }

          if(var_b3312e25c7477b29 < 0 || var_b3312e25c7477b29 >= level.var_84d83700071f0a8f.var_4a1add98d589c607) {
            continue;
          }

          if(var_b3312b25c7477490 < 0 || var_b3312b25c7477490 >= level.var_84d83700071f0a8f.var_4a1ade98d589c83a) {
            continue;
          }

          var_3e507f152b7e813e = six + "_" + var_b3312e25c7477b29 + "_" + var_b3312b25c7477490;

          if(isDefined(level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_3e507f152b7e813e])) {
            dist = distancesquared(var_694881bf52bbf2d7, level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_3e507f152b7e813e].origin);

            if(dist < best_dist) {
              best_dist = dist;
              var_a078d952792f8cdc = var_3e507f152b7e813e;
            }
          }
        }
      }
    }

    if(isDefined(var_a078d952792f8cdc)) {
      return var_a078d952792f8cdc;
    }
  }
}

function function_5bd26d02aa72e4e7(start_pos, end_pos) {
  if(!level.var_84d83700071f0a8f.var_a0925184b030c5e4) {
    return;
  }

  var_2d5fe2baf3a595ea = function_d72e36d9a0e2a877(start_pos);
  var_b17361b32792a0ff = function_d72e36d9a0e2a877(end_pos);

  if(!isDefined(var_2d5fe2baf3a595ea) || !isDefined(var_b17361b32792a0ff)) {
    return;
  }

  var_5710bd65d7bd908c = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_b17361b32792a0ff];
  var_84a4ef293de11769 = var_5710bd65d7bd908c.var_bc920882a6ae75b3;
  var_84a4ee293de11536 = var_5710bd65d7bd908c.var_bc920782a6ae7380;
  var_84a4ed293de11303 = var_5710bd65d7bd908c.var_bc920a82a6ae7a19;

  if(var_2d5fe2baf3a595ea == var_b17361b32792a0ff) {
    return [var_5710bd65d7bd908c.origin];
  }

  visited = [];
  parent = [];
  queue = [];
  var_db9f45539ca51ac0 = 0;
  visited[var_2d5fe2baf3a595ea] = 1;
  queue[queue.size] = var_2d5fe2baf3a595ea;
  var_1f0a2dbd693536ba = undefined;

  while(var_db9f45539ca51ac0 < queue.size) {
    var_75af32a051f5b277 = queue[var_db9f45539ca51ac0];
    var_db9f45539ca51ac0++;
    var_98b87e28e418bbd4 = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_75af32a051f5b277];

    if(!isDefined(var_98b87e28e418bbd4)) {
      continue;
    }

    if(var_98b87e28e418bbd4.var_bc920882a6ae75b3 == var_84a4ef293de11769 && var_98b87e28e418bbd4.var_bc920782a6ae7380 == var_84a4ee293de11536 && var_98b87e28e418bbd4.var_bc920a82a6ae7a19 == var_84a4ed293de11303) {
      var_1f0a2dbd693536ba = var_75af32a051f5b277;
      break;
    }

    foreach(var_49bcf0a827415dbc in var_98b87e28e418bbd4.neighbors) {
      if(!isDefined(visited[var_49bcf0a827415dbc])) {
        visited[var_49bcf0a827415dbc] = 1;
        parent[var_49bcf0a827415dbc] = var_75af32a051f5b277;
        queue[queue.size] = var_49bcf0a827415dbc;
      }
    }
  }

  if(!isDefined(var_1f0a2dbd693536ba)) {
    if(getdvarint(@ "hash_da6a1d946a4d9c9f", 0) > 0) {
      println("<dev string:x24>" + var_2d5fe2baf3a595ea + "<dev string:x47>" + var_b17361b32792a0ff + "<dev string:x4e>" + queue.size);
    }

    return;
  }

  path = [];

  for(key = var_1f0a2dbd693536ba; isDefined(key) && isDefined(parent[key]); key = parent[key]) {
    path[path.size] = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key].origin;
  }

  reversed = [];

  for(i = path.size - 1; i >= 0; i--) {
    reversed[reversed.size] = path[i];
  }

  return function_c9b5a5d17d8fb107(reversed);
}

function private function_c9b5a5d17d8fb107(path) {
  if(path.size <= 2) {
    return path;
  }

  var_98af11f2dcaa88f9 = getdvarfloat(@ "hash_12f3385807736d6b", 0.85);
  var_10b05a48c33518c4 = [];
  var_10b05a48c33518c4[var_10b05a48c33518c4.size] = path[0];
  anchor = 0;
  var_df46d5a32e18b90b = vectorNormalize(path[1] - path[anchor]);

  for(i = 2; i < path.size; i++) {
    var_542a90397d99ee08 = vectorNormalize(path[i] - path[anchor]);
    dot = vectordot(var_df46d5a32e18b90b, var_542a90397d99ee08);

    if(dot < var_98af11f2dcaa88f9) {
      var_10b05a48c33518c4[var_10b05a48c33518c4.size] = path[i - 1];
      anchor = i - 1;
      var_df46d5a32e18b90b = vectorNormalize(path[i] - path[anchor]);
      continue;
    }

    var_df46d5a32e18b90b = var_542a90397d99ee08;
  }

  var_10b05a48c33518c4[var_10b05a48c33518c4.size] = path[path.size - 1];
  return var_10b05a48c33518c4;
}

function function_88abe01e3f09c49a(position) {
  if(!(getdvarint(@ "hash_3a8ef2bfa46a43f2", 1) > 0)) {
    return;
  }

  self.var_1e77de435a1981a7 = position;
}

function function_70c8f8eedf85e0c1() {
  if(!(getdvarint(@ "hash_3a8ef2bfa46a43f2", 1) > 0)) {
    return;
  }

  self.var_1e77de435a1981a7 = undefined;
}

function function_1e49aa6db8b96807(target_pos, var_2a946b2ade71491b) {
  if(!(getdvarint(@ "hash_3a8ef2bfa46a43f2", 1) > 0)) {
    return;
  }

  self notify(#"hash_dbd02c9189629804");
  level.var_84d83700071f0a8f.var_9c602096dff14762 = self;
  thread function_ca46b08c5cfa642a(target_pos, var_2a946b2ade71491b);
}

function function_fe781bbfbc5ebfd1() {
  if(!(getdvarint(@ "hash_3a8ef2bfa46a43f2", 1) > 0)) {
    return;
  }

  z_offset = getdvarfloat(@ "hash_ef06bac91af81aa8", -300);
  var_5290e343e7cabade = level.var_d61ad599a05754c7.origin + (0, 0, z_offset);
  self notify(#"hash_dbd02c9189629804");
  level.var_84d83700071f0a8f.var_9c602096dff14762 = self;
  thread function_ec3ff1cbe468a33d(var_5290e343e7cabade);
}

function function_8afab1d6f2ef922d() {
  if(!(getdvarint(@ "hash_3a8ef2bfa46a43f2", 1) > 0)) {
    return;
  }

  self notify(#"hash_dbd02c9189629804");
  function_70c8f8eedf85e0c1();
  self.var_3bc9e2e3f64167fb = undefined;
  self.var_852faea2b04bc2a8 = undefined;
}

function private function_ca46b08c5cfa642a(target_pos, var_2a946b2ade71491b) {
  self endon(#"death");
  self endon(#"hash_dbd02c9189629804");
  var_a264f8a9c5734a7e = getdvarfloat(@ "hash_80f0ac08e4327414", 75);
  path = function_5bd26d02aa72e4e7(self.mover.origin, target_pos);

  if(!isDefined(path) || path.size == 0) {
    path = [target_pos];
    assertmsg("<dev string:x59>");
  }

  self.var_3bc9e2e3f64167fb = path;
  var_f2be4bedba103e1a = 0;

  for(i = 0; i < path.size; i++) {
    self.var_852faea2b04bc2a8 = i;
    waypoint = path[i];
    function_88abe01e3f09c49a(waypoint);

    while(distance(self.mover.origin, waypoint) > var_a264f8a9c5734a7e) {
      if(distance2d(self.mover.origin, target_pos) <= var_2a946b2ade71491b) {
        var_f2be4bedba103e1a = 1;
        break;
      }

      waitframe();
    }

    if(var_f2be4bedba103e1a) {
      break;
    }
  }

  if(var_f2be4bedba103e1a) {
    function_88abe01e3f09c49a(self.mover.origin);
  } else {
    function_88abe01e3f09c49a(target_pos);
  }

  self.var_3bc9e2e3f64167fb = undefined;
  self.var_852faea2b04bc2a8 = undefined;
}

function private function_ec3ff1cbe468a33d(var_5290e343e7cabade) {
  self endon(#"death");
  self endon(#"hash_dbd02c9189629804");
  var_a264f8a9c5734a7e = getdvarfloat(@ "hash_80f0ac08e4327414", 75);
  var_f167d93f17687090 = getdvarfloat(@ "hash_e6b484eedef6c5ce", 150);
  path = function_5bd26d02aa72e4e7(self.mover.origin, var_5290e343e7cabade);

  if(!isDefined(path) || path.size == 0) {
    self.var_3bc9e2e3f64167fb = undefined;
    self.var_852faea2b04bc2a8 = undefined;
    function_88abe01e3f09c49a(var_5290e343e7cabade);

    while(distance(self.mover.origin, var_5290e343e7cabade) > var_f167d93f17687090) {
      waitframe();
    }

    function_70c8f8eedf85e0c1();
    return;
  }

  self.var_3bc9e2e3f64167fb = path;

  for(i = 0; i < path.size; i++) {
    self.var_852faea2b04bc2a8 = i;
    waypoint = path[i];
    function_88abe01e3f09c49a(waypoint);

    while(distance(self.mover.origin, waypoint) > var_a264f8a9c5734a7e) {
      waitframe();
    }
  }

  function_88abe01e3f09c49a(var_5290e343e7cabade);

  while(distance(self.mover.origin, var_5290e343e7cabade) > var_f167d93f17687090) {
    waitframe();
  }

  function_70c8f8eedf85e0c1();
  self.var_3bc9e2e3f64167fb = undefined;
  self.var_852faea2b04bc2a8 = undefined;
}

function private function_79d7deb441a0cb01() {
  self notify("d93c7a5f6bc68019");
  self endon("d93c7a5f6bc68019");
  level endon(#"game_ended");

  while(true) {
    if(getdvarint(@ "hash_da6a1d946a4d9c9f", 0) <= 0) {
      wait 1;
      continue;
    }

    var_c05225eadb335d26 = getarraykeys(level.var_84d83700071f0a8f.var_480e2eca8f8c574b);

    foreach(key in var_c05225eadb335d26) {
      var_efa4177c0a422efa = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[key];
      sphere(var_efa4177c0a422efa.origin, 10, (0, 1, 0), 1, 1, 1);

      foreach(var_49bcf0a827415dbc in var_efa4177c0a422efa.neighbors) {
        neighbor = level.var_84d83700071f0a8f.var_480e2eca8f8c574b[var_49bcf0a827415dbc];
        line(var_efa4177c0a422efa.origin, neighbor.origin, (0, 0.5, 0), 1, 1, 1);
      }
    }

    var_b0e23ec528cdbab5 = level.var_84d83700071f0a8f.var_9c602096dff14762;

    if(isDefined(var_b0e23ec528cdbab5) && isDefined(var_b0e23ec528cdbab5.var_3bc9e2e3f64167fb) && isDefined(var_b0e23ec528cdbab5.var_852faea2b04bc2a8)) {
      var_3bc9e2e3f64167fb = var_b0e23ec528cdbab5.var_3bc9e2e3f64167fb;
      var_7ec51dc914830dd1 = var_b0e23ec528cdbab5.var_852faea2b04bc2a8;

      if(var_7ec51dc914830dd1 < var_3bc9e2e3f64167fb.size) {
        line(var_b0e23ec528cdbab5.mover.origin, var_3bc9e2e3f64167fb[var_7ec51dc914830dd1], (1, 0, 0), 1, 1, 1);
        sphere(var_3bc9e2e3f64167fb[var_7ec51dc914830dd1], 20, (1, 0, 0), 1, 1, 1);
      }

      for(pi = var_7ec51dc914830dd1; pi < var_3bc9e2e3f64167fb.size - 1; pi++) {
        line(var_3bc9e2e3f64167fb[pi], var_3bc9e2e3f64167fb[pi + 1], (1, 1, 0), 1, 1, 1);
        sphere(var_3bc9e2e3f64167fb[pi + 1], 15, (1, 1, 0), 1, 1, 1);
      }
    }

    waitframe();
  }
}

# /