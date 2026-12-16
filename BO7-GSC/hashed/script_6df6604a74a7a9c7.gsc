/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6df6604a74a7a9c7.gsc
**********************************************/

#using scripts\common\utility;
#using scripts\mp\utility\game;

#namespace namespace_be3150865da9d2f1;

function get_linked_struct() {
  array = utility::get_linked_structs();
  assert(array.size == 1);
  assert(isDefined(array[0]));
  return array[0];
}

function function_6eb7c5946019aa42() {
  array = game_utility_mp::get_linked_vehicle_nodes();
  assert(array.size == 1);
  assert(isDefined(array[0]));
  return array[0];
}

function function_8b142fecb5630677(value, key) {
  array = [];
  var_563bfc80a346bc43 = getvehiclenodearray(value, key);

  if(isDefined(self.script_linkto)) {
    linked_nodes = game_utility_mp::get_linked_vehicle_nodes();
    array = arrayintersection(linked_nodes, var_563bfc80a346bc43);
  }

  return array;
}

function function_b5b4598e7de6558(value, key) {
  array = function_8b142fecb5630677(value, key);
  assert(array.size == 1);
  assert(isDefined(array[0]));
  return array[0];
}

function function_cf08deb3645464d3(value, key) {
  array = [];
  var_2425b5dc0dc5550 = utility::getStructArray(value, key);

  if(isDefined(self.script_linkto)) {
    linknames = utility::get_links();

    for(i = 0; i < linknames.size; i++) {
      linked_structs = utility::getStructArray(linknames[i], "script_linkname");
      structs = arrayintersection(linked_structs, var_2425b5dc0dc5550);

      if(structs.size > 0) {
        array = arraycombine(array, structs);
      }
    }
  }

  return array;
}

function function_e72d791d8bdbe5ec(value, key) {
  array = function_cf08deb3645464d3(value, key);

  if(array.size > 0) {
    return array[0];
  }

  return;
}

function function_597148af11a9c659(value, key) {
  array = [];
  var_d0712797f54da6d0 = getEntArray(value, key);

  if(isDefined(self.script_linkto)) {
    linknames = utility::get_links();

    for(i = 0; i < linknames.size; i++) {
      linked_ents = getEntArray(linknames[i], #script_linkname);
      ents = arrayintersection(linked_ents, var_d0712797f54da6d0);

      if(ents.size > 0) {
        array = arraycombine(array, ents);
      }
    }
  }

  return array;
}

function function_77bf739f59855352(value, key) {
  array = function_597148af11a9c659(value, key);
  assert(array.size == 1);
  assert(isDefined(array[0]));
  return array[0];
}

function function_9386db431ab6d1c6(value, key) {
  array = function_2e27f02649ba3fe5(value, key);
  assert(array.size == 1);
  assert(isDefined(array[0]));
  return array[0];
}

function function_2e27f02649ba3fe5(value, key) {
  array = [];
  var_7cbc8fe28485b2a2 = [];
  entity_scriptables = getscriptablearray(value, key);
  var_18e665d90717fef3 = getentitylessscriptablearray(value, key);
  var_7cbc8fe28485b2a2 = arraycombineunique(entity_scriptables, var_18e665d90717fef3);

  if(isDefined(self.script_linkto)) {
    linknames = utility::get_links();

    for(i = 0; i < linknames.size; i++) {
      var_7c4a63493e09272c = [];
      entity_scriptables = getscriptablearray(linknames[i], #script_linkname);
      var_18e665d90717fef3 = getentitylessscriptablearray(linknames[i], #script_linkname);
      var_7c4a63493e09272c = arraycombineunique(entity_scriptables, var_18e665d90717fef3);
      scriptables = arrayintersection(var_7c4a63493e09272c, var_7cbc8fe28485b2a2);

      if(scriptables.size > 0) {
        array = arraycombine(array, scriptables);
      }
    }
  }

  return array;
}

function function_edb66f81f94f3870(value, key) {
  array = [];
  var_bce359772269ba1 = getnoentvolumearray(value, key);

  if(isDefined(self.script_linkto)) {
    linknames = utility::get_links();

    for(i = 0; i < linknames.size; i++) {
      for(j = 0; j < var_bce359772269ba1.size; j++) {
        if(linknames[i] == var_bce359772269ba1[j].script_linkname) {
          array[array.size] = var_bce359772269ba1[j];
        }
      }
    }
  }

  return array;
}