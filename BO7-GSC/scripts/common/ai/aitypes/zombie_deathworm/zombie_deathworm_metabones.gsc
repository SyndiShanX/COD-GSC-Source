/*************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_deathworm\zombie_deathworm_metabones.gsc
*************************************************************************************/

#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace zombie_deathworm;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_deathworm";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function init_metabones() {
  metabone::function_b68bd9932f284448(&function_5caad8e61a9a77e7);
  metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);
  metabone::set_metabone_state("gill_bottom_le", "open");
  metabone::set_metabone_state("gill_middle_le", "open");
  metabone::set_metabone_state("gill_top_le", "open");
  metabone::set_metabone_state("gill_bottom_ri", "open");
  metabone::set_metabone_state("gill_middle_ri", "open");
  metabone::set_metabone_state("gill_top_ri", "open");
  self.var_55e1606d1eb021c5 = metabone::function_7b81be2ff0d35c4f("gill_bottom_le", "open");
  self.var_93ebdd9a70f80dee = [];
  self.var_93ebdd9a70f80dee[0] = metabones_def.var_2972332beaa5b174["gill_bottom_le"].tags[0].tagname;
  self.var_93ebdd9a70f80dee[1] = metabones_def.var_2972332beaa5b174["gill_middle_le"].tags[0].tagname;
  self.var_93ebdd9a70f80dee[2] = metabones_def.var_2972332beaa5b174["gill_top_le"].tags[0].tagname;
  self.var_f0034ba493438077 = ["bottom", "middle", "top"];
  self function_786bb6aa1b76c7ee("can_gill_destroyed_end_time", 0);

  function_ca01c33a4b6e51ba();
  thread function_92bd62e610644fd();
}

function function_8e9c938af5a3d49a() {
  var_af5e1b5a5210e86f = ["gill_bottom_le", "gill_middle_le", "gill_top_le", "gill_bottom_ri", "gill_middle_ri", "gill_top_ri"];
  var_768ce7b09d4f9ca1 = [];

  foreach(var_dc342e0ce4689ca6 in var_af5e1b5a5210e86f) {
    if(!metabone::is_metabone_destroyed(var_dc342e0ce4689ca6)) {
      var_768ce7b09d4f9ca1[var_768ce7b09d4f9ca1.size] = var_dc342e0ce4689ca6;
    }
  }

  return var_768ce7b09d4f9ca1;
}

function private function_5caad8e61a9a77e7(dmgstruct) {
  var_698063d079676c6f = undefined;

  if(dmgstruct.shitloc == "soft") {
    var_12390b5b5c927239 = [self gettagorigin(self.var_93ebdd9a70f80dee[0]), self gettagorigin(self.var_93ebdd9a70f80dee[1]), self gettagorigin(self.var_93ebdd9a70f80dee[2])];
    var_3c9f14680f174676 = dmgstruct.vpoint;
    var_d52413208a5942d1 = 0;
    var_dfd86a0d65928fd4 = -1;

    for(tag_index = 0; tag_index < var_12390b5b5c927239.size; tag_index++) {
      dist_sq = distancesquared(var_3c9f14680f174676, var_12390b5b5c927239[tag_index]);

      if(var_dfd86a0d65928fd4 == -1 || dist_sq < var_dfd86a0d65928fd4) {
        var_d52413208a5942d1 = tag_index;
        var_dfd86a0d65928fd4 = dist_sq;
      }
    }

    tag_angles = self gettagangles(self.var_93ebdd9a70f80dee[var_d52413208a5942d1]);
    tag_forward = anglesToForward(tag_angles);
    v_right = anglestoright(tag_angles);
    var_12390b5b5c927239[var_d52413208a5942d1] -= tag_forward * getdvarfloat(@ "hash_19d1b5077a7fb997", 50);
    var_46e09ad37214f422 = var_3c9f14680f174676 - var_12390b5b5c927239[var_d52413208a5942d1];
    var_ea218604e481d57b = vectordot(tag_forward, var_46e09ad37214f422);
    var_856d2f11f6610b15 = vectordot(v_right, var_46e09ad37214f422);
    var_f7472130124d3bac = undefined;
    var_4a9133346e46d733 = 90;

    switch (var_d52413208a5942d1) {
      case 0:
        var_f7472130124d3bac = 27;
        break;
      case 1:
        var_f7472130124d3bac = 50;
        break;
      case 2:
        var_f7472130124d3bac = 85;
        break;
    }

    var_4ede0279ffdb41e5 = 0;

    if(isDefined(dmgstruct.eattacker)) {
      var_4ede0279ffdb41e5 = distance2d(dmgstruct.eattacker.origin, var_12390b5b5c927239[var_d52413208a5942d1]);
      var_2603d361d6fa987a = 0;
      var_f7472130124d3bac *= 1 - clamp(var_2603d361d6fa987a, 0, 1) * 0.8;
    }

    var_af13a78a13ec5d56 = abs(var_856d2f11f6610b15) > var_4a9133346e46d733;

    if(var_af13a78a13ec5d56) {
      var_8ec58a352e014c1d = utility::sign(var_856d2f11f6610b15) > 0;
      hit_armor = 0;
      var_45c6082a1a0de265 = self.var_f0034ba493438077[var_d52413208a5942d1];
      var_23d1ddc9defa6ef0 = "gill_" + var_45c6082a1a0de265 + (var_8ec58a352e014c1d ? "_ri" : "_le");
      var_da5baabc2544fd6d = "plate_" + var_45c6082a1a0de265 + "_armor" + (var_8ec58a352e014c1d ? "_ri" : "_le");

      if(!metabone::is_metabone_destroyed(var_da5baabc2544fd6d)) {
        if(var_ea218604e481d57b > var_f7472130124d3bac) {
          hit_armor = 1;
        }
      }

      if(metabone::is_metabone_destroyed(var_23d1ddc9defa6ef0)) {
        var_23d1ddc9defa6ef0 = undefined;
      }

      var_698063d079676c6f = hit_armor ? var_da5baabc2544fd6d : var_23d1ddc9defa6ef0;
    }

    if(function_4c82f56a24e71c70()) {
      var_4c1f6677b29f33c2 = isDefined(var_698063d079676c6f) ? (0.5, 0.5, 0) : (0.2, 0.5, 0.5);
      projected_pos = var_12390b5b5c927239[var_d52413208a5942d1] + tag_forward * var_ea218604e481d57b;
      sphere(projected_pos, 10, var_4c1f6677b29f33c2);
      line(projected_pos, var_12390b5b5c927239[var_d52413208a5942d1], var_4c1f6677b29f33c2, 1);
      print3d(projected_pos, "<dev string:x24>" + var_ea218604e481d57b + "<dev string:x39>" + var_f7472130124d3bac, var_4c1f6677b29f33c2);
      print3d(projected_pos + (0, 0, 20), "<dev string:x45>" + var_856d2f11f6610b15 + "<dev string:x50>" + var_4a9133346e46d733, var_4c1f6677b29f33c2);
    }
  } else if(dmgstruct.shitloc == "head") {
    var_698063d079676c6f = "inner_jaw";
  }

  if(function_4c82f56a24e71c70()) {
    if(isDefined(dmgstruct.vpoint) && isDefined(dmgstruct.vdir)) {
      sphere(dmgstruct.vpoint, 10, (1, 0, 0));
      line(dmgstruct.vpoint - dmgstruct.vdir * 100, dmgstruct.vpoint, (1, 0, 0), 1);
      function_328a494646bf8579("<dev string:x5f>" + dmgstruct.shitloc, dmgstruct.vpoint);
    }
  }

  return var_698063d079676c6f;
}

function private on_metabone_destroyed(params) {
  function_6f9f3a371b224bac(params.metabone_name);
}

function private function_6f9f3a371b224bac(metabone_name) {
  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, "off");
    self function_786bb6aa1b76c7ee("can_gill_destroyed_end_time", gettime() + 2000);
  }
}

function function_40598c4a26d847b9(scriptable) {
  var_af5e1b5a5210e86f = ["gill_bottom_le", "gill_middle_le", "gill_top_le", "gill_bottom_ri", "gill_middle_ri", "gill_top_ri"];

  foreach(var_dc342e0ce4689ca6 in var_af5e1b5a5210e86f) {
    if(metabone::is_metabone_destroyed(var_dc342e0ce4689ca6)) {
      scriptable setscriptablepartstate(var_dc342e0ce4689ca6, "off");
    }
  }

  plates = ["plate_bottom_armor_le", "plate_middle_armor_le", "plate_top_armor_le", "plate_bottom_armor_ri", "plate_middle_armor_ri", "plate_top_armor_ri"];

  foreach(plate in plates) {
    if(metabone::is_metabone_destroyed(plate)) {
      scriptable setscriptablepartstate(plate, "off");
    }
  }
}

function private function_ca01c33a4b6e51ba() {
  devgui::function_9082edeb5db93280("<dev string:x66>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x82>", "<dev string:x92>", &function_22865d9865245c6d);
  devgui::function_77df7fe7dd273e10();
}

function private function_92bd62e610644fd() {
  self endon(#"death");
  waitframe();

  while(true) {
    metabones_def = metabone::get_metabones_def(self.metabones.bundle_name);

    foreach(metabone in metabones_def.metabones) {
      if(!arraycontains(["<dev string:xac>", "<dev string:xbb>", "<dev string:xca>"], metabone.name)) {
        continue;
      }

      foreach(tag in metabone.tags) {
        function_313179acf9868913(tag.tagname);
        var_33b6bf4b0bf4ec28 = strtok(tag.tagname, "<dev string:xd6>");
        var_32fd2e875511f651 = int(var_33b6bf4b0bf4ec28[var_33b6bf4b0bf4ec28.size - 1]);
        var_11830e10c407e338 = "<dev string:xd8>" + (var_32fd2e875511f651 - 1 < 10 ? "<dev string:xe0>" : "<dev string:xe2>") + var_32fd2e875511f651 - 1;
        var_bba0ab57ed460c48 = "<dev string:xd8>" + (var_32fd2e875511f651 + 1 < 10 ? "<dev string:xe0>" : "<dev string:xe2>") + var_32fd2e875511f651 + 1;
      }
    }

    waitframe();
  }
}

function private function_313179acf9868913(tagname) {
  tag_origin = self gettagorigin(tagname);
  tag_angles = self gettagangles(tagname);
  function_328a494646bf8579(tagname + "<dev string:xe3>" + tag_angles[0] + "<dev string:xe7>" + tag_angles[1] + "<dev string:xe7>" + tag_angles[2], tag_origin);
}

function private function_4c82f56a24e71c70() {
  return getdvarint(@ "deathworm_debug_metabones", 0) > 0;
}

function private function_22865d9865245c6d() {
  devgui::function_3f8a26ec96988e80("<dev string:xe9>", @ "deathworm_debug_metabones");
}

function private function_328a494646bf8579(text, pos) {
  if(function_4c82f56a24e71c70()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x103>" + text, (1, 0, 0));
  }
}

# /