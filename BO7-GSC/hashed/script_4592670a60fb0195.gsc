/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4592670a60fb0195.gsc
**********************************************/

#namespace namespace_b3087bd586139a5a;

function function_7b5b0ace3857f472() {
  level endon(#"hash_ee6c6cbce51ca4db");
  level waittill(#"prematch_started");
  var_43b1f284c811b97 = {
    #var_522523a4482cb7b6: 4, #var_d2f5c218da5cd61b: -15000, #var_27e75c66cd00c901: 15, #var_c21bb8ebf870c1c7: 7, #var_31b48cc072e022df: 1, #var_8890d6c7ed37d5fb: [], #var_edc85112b1eeb375: [(-6475, 15000, 0), (6475, 15000, 0), (-7475, 15000, 0), (7475, 15000, 0)], #var_bfa960aa5701ca5b: [], #a_e_movers: getEntArray("near_vista_ocean_mover", #script_noteworthy)
  };
  function_5bdc5ce76b9e6dd5(var_43b1f284c811b97);
  function_a1b3f06bb1533615(var_43b1f284c811b97);

  while(true) {
    function_8a74d45999119c84(var_43b1f284c811b97);
    function_23c051e0486710ad(var_43b1f284c811b97);
    waitframe();
  }
}

function private function_5bdc5ce76b9e6dd5(var_4692fc4eb13945c6) {
  if(isDefined(var_4692fc4eb13945c6.a_e_movers)) {
    foreach(e_mover in var_4692fc4eb13945c6.a_e_movers) {
      if(!isDefined(e_mover.script_parameters)) {
        assertmsg(e_mover.name + "<dev string:x24>");
      }

      var_fb3a9a50c517657e = strtok(e_mover.script_parameters, ",");
      e_mover.starting_origin = e_mover.origin;
      e_mover.var_de3ff8bdcccc529c = isDefined(var_fb3a9a50c517657e[0]) ? float(var_fb3a9a50c517657e[0]) : 1;
      e_mover.var_c73f27fabed23595 = isDefined(var_fb3a9a50c517657e[1]) ? float(var_fb3a9a50c517657e[1]) : 0;
      e_mover hide();
      e_mover notsolid();
    }

    return;
  }

  assert(isDefined(var_4692fc4eb13945c6.a_e_movers), var_4692fc4eb13945c6 + "<dev string:x81>");
}

function private function_23c051e0486710ad(var_1cf5d2b3c09ff13b) {
  foreach(e_mover in var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b) {
    if(e_mover.origin[1] > var_1cf5d2b3c09ff13b.var_d2f5c218da5cd61b) {
      e_mover function_fb26a7edff0e781d(var_1cf5d2b3c09ff13b.var_522523a4482cb7b6);
      continue;
    }

    e_mover function_4079ff1f539fa453(var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b);
    var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b = arrayremove(var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b, e_mover);
  }
}

function private function_8a74d45999119c84(var_1cf5d2b3c09ff13b) {
  if(var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b.size < var_1cf5d2b3c09ff13b.var_31b48cc072e022df) {
    wait randomintrange(var_1cf5d2b3c09ff13b.var_c21bb8ebf870c1c7, var_1cf5d2b3c09ff13b.var_27e75c66cd00c901);
    function_a1b3f06bb1533615(var_1cf5d2b3c09ff13b);
  }
}

function private function_a1b3f06bb1533615(var_1cf5d2b3c09ff13b) {
  if(var_1cf5d2b3c09ff13b.var_31b48cc072e022df >= var_1cf5d2b3c09ff13b.a_e_movers.size) {
    foreach(e_mover in var_1cf5d2b3c09ff13b.a_e_movers) {
      var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b[var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b.size] = e_mover;
      e_mover function_dd595a1b7456574(var_1cf5d2b3c09ff13b);
      waitframe();
      e_mover show();
    }

    return;
  }

  while(var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b.size < var_1cf5d2b3c09ff13b.var_31b48cc072e022df) {
    var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b = arraycombineunique(var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b, [var_1cf5d2b3c09ff13b.a_e_movers[randomint(var_1cf5d2b3c09ff13b.a_e_movers.size)]]);
  }

  foreach(e_mover in var_1cf5d2b3c09ff13b.var_bfa960aa5701ca5b) {
    e_mover function_dd595a1b7456574(var_1cf5d2b3c09ff13b);
    waitframe();
    e_mover show();
  }
}

function private function_fb26a7edff0e781d(var_b6e4470f83909016) {
  self.origin -= (0, var_b6e4470f83909016 * self.var_de3ff8bdcccc529c, 0);
}

function private function_dd595a1b7456574(var_1cf5d2b3c09ff13b) {
  var_5c96d70cb50899a8 = [];
  var_5436542ff39a6049 = randomint(var_1cf5d2b3c09ff13b.var_edc85112b1eeb375.size);

  if(arraycontains(var_1cf5d2b3c09ff13b.var_8890d6c7ed37d5fb, var_5436542ff39a6049)) {}

  var_5c96d70cb50899a8 = var_1cf5d2b3c09ff13b.var_edc85112b1eeb375[var_5436542ff39a6049];
  self.origin = (var_5c96d70cb50899a8[0], var_5c96d70cb50899a8[1], var_5c96d70cb50899a8[2] + self.var_c73f27fabed23595);
}

function private function_4079ff1f539fa453(var_23ea7575c1e18cc5) {
  self flagteleport();
  self.origin = self.starting_origin ?? self.origin;
  self hide();
}