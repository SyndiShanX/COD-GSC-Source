/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_synapse\mp_sat_synapse.gsc
*************************************************************/

#using script_3528d80049ffbcc0;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_synapse\gen\mp_sat_synapse_art;
#using scripts\mp\maps\mp_sat_synapse\mp_sat_synapse_fx;
#using scripts\mp\maps\mp_sat_synapse\mp_sat_synapse_lighting;

#namespace mp_sat_synapse;

function main() {
  mp_sat_synapse_art::main();
  namespace_6898003fd231bac7::main();
  namespace_a361ff019ddf942d::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_synapse");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_409cf34875e21eb5 = 0.2;
  level.var_75d8bf80bd40a615 = 175;
  level.var_6dd339a918cc7198 = 64;
  level.var_5ac924e35a6a476 = 4;
  level thread animation_suite::animationsuite();
  level thread function_5fec19b5566dac0d();
}

function function_5fec19b5566dac0d() {
  var_5774d181dd3d6933 = getEntArray("sliding_trigger", #targetname);

  foreach(var_4138f4709bceabde in var_5774d181dd3d6933) {
    var_4138f4709bceabde thread function_97d21f729110b1ab();
  }
}

function function_97d21f729110b1ab() {
  level endon(#"game_ended");
  var_461858a829f9a7de = getEntArray(self.target, #targetname);
  var_ef220494db29bccd = abs(self.origin[0] - var_461858a829f9a7de[0].origin[0]);
  var_ef220394db29ba9a = abs(self.origin[1] - var_461858a829f9a7de[0].origin[1]);
  n_delay = 0.001;
  self.var_ae740a76f0c8ef99 = 0;
  vehiclecontents = physics_createcontents(["physicscontents_vehicle"]);

  while(true) {
    var_f4bea452949ccd87 = arraycombine(getplayersinradius(self.origin, level.var_75d8bf80bd40a615, level.var_6dd339a918cc7198), getaiarrayinradius(self.origin, level.var_75d8bf80bd40a615), entity::getentitiesinradius(self.origin, level.var_75d8bf80bd40a615, undefined, undefined, vehiclecontents));
    var_ae740a76f0c8ef99 = var_f4bea452949ccd87.size > 0;

    if(var_ae740a76f0c8ef99 && !self.var_ae740a76f0c8ef99) {}

    self.var_ae740a76f0c8ef99 = 1;

    foreach(var_86e51a022694ab4d in var_461858a829f9a7de) {
      var_86e51a022694ab4d.var_bfda56491906b9f4 = self.origin;
      var_b78a4d168d50058a = self.origin[0];
      var_b78a4e168d5007bd = self.origin[1];
      var_86e51a022694ab4d connectpaths();

      if(var_f4bea452949ccd87.size > 0) {
        if(var_86e51a022694ab4d.origin[0] < self.origin[0]) {
          var_b78a4d168d50058a = self.origin[0] - var_ef220494db29bccd * 2;
        } else {
          var_b78a4d168d50058a = self.origin[0] + var_ef220494db29bccd * 2;
        }

        if(var_86e51a022694ab4d.origin[1] < self.origin[1]) {
          var_b78a4e168d5007bd = self.origin[1] - var_ef220394db29ba9a * 2;
        } else {
          var_b78a4e168d5007bd = self.origin[1] + var_ef220394db29ba9a * 2;
        }

        n_delay = level.var_5ac924e35a6a476;
      } else {
        if(var_86e51a022694ab4d.origin[0] < self.origin[0]) {
          var_b78a4d168d50058a = self.origin[0] - var_ef220494db29bccd;
        } else {
          var_b78a4d168d50058a = self.origin[0] + var_ef220494db29bccd;
        }

        if(var_86e51a022694ab4d.origin[1] < self.origin[1]) {
          var_b78a4e168d5007bd = self.origin[1] - var_ef220394db29ba9a;
        } else {
          var_b78a4e168d5007bd = self.origin[1] + var_ef220394db29ba9a;
        }

        n_delay = 0.001;
      }

      var_86e51a022694ab4d.var_bfda56491906b9f4 = (var_b78a4d168d50058a, var_b78a4e168d5007bd, self.origin[2]);
      var_86e51a022694ab4d moveTo(var_86e51a022694ab4d.var_bfda56491906b9f4, level.var_409cf34875e21eb5);
    }

    wait n_delay;
  }
}