/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_dc8e00418efcae7.gsc
*********************************************/

#using scripts\common\trace;

#namespace namespace_66693384f30da12f;

function function_f0076932d98e2191() {
  self endon(#"death");
  self endon(#"hash_b5fcbc77ee7be0ee");
  var_f50a72fd13741a = #"off";

  while(true) {
    currentweapon = self getcurrentweapon();

    if(!isDefined(currentweapon)) {
      wait 0.1;
      continue;
    }

    var_75b95968cfb72c98 = function_cc6d8e547793427a(currentweapon);
    start = self getEye();
    var_419b06c90eb6c5c8 = 99999;
    trace = trace::ray_trace(start, start + anglesToForward(self getgunangles()) * var_419b06c90eb6c5c8);

    if(isDefined(trace["entity"])) {
      end = trace["position"];
      scriptablepart = #"mindamagerange";
      distance = length(start - end);

      if(distance <= var_75b95968cfb72c98[0]) {
        scriptablepart = #"maxdamagerange";
      } else if(distance <= var_75b95968cfb72c98[1]) {
        scriptablepart = #"mid1damagerange";
      } else if(distance <= var_75b95968cfb72c98[2]) {
        scriptablepart = #"mid2damagerange";
      } else if(distance <= var_75b95968cfb72c98[3]) {
        scriptablepart = #"mid3damagerange";
      }

      if(self isscriptable() && var_f50a72fd13741a != scriptablepart) {
        self setscriptablepartstate(#"reactive_damage_range", scriptablepart);
        var_f50a72fd13741a = scriptablepart;
      }
    } else if(var_f50a72fd13741a != #"off") {
      self setscriptablepartstate(#"reactive_damage_range", #"off");
      var_f50a72fd13741a = #"off";
    }

    wait 0.1;
  }
}