/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_595a818333e2b16f.gsc
**********************************************/

#namespace namespace_ccb8146258a62bd2;

function function_218c01c52fe77060(filenamerequested) {
  if(!isDefined(level.var_b0f4fb9a3d68600c)) {
    level.var_b0f4fb9a3d68600c = [];
  }

  fileobject = function_12e6fda6de17696b(filenamerequested);

  if(!isDefined(fileobject)) {
    fileobject = function_6e82911d8566ac0c(filenamerequested);

    if(fileobject) {
      function_45d594b2a943f769(filenamerequested, fileobject);
    }
  }

  return fileobject;
}

function private function_45d594b2a943f769(filename, fileobject) {
  if(fileobject) {
    var_819221b33f80c3f6 = spawnStruct();
    var_819221b33f80c3f6.id = filename;
    var_819221b33f80c3f6.object = fileobject;
    level.var_b0f4fb9a3d68600c[level.var_b0f4fb9a3d68600c.size] = var_819221b33f80c3f6;
    return true;
  }

  return false;
}

function private function_12e6fda6de17696b(filerequested) {
  foreach(var_b43c6bcdd5d62876 in level.var_b0f4fb9a3d68600c) {
    if(var_b43c6bcdd5d62876.id == filerequested) {
      return var_b43c6bcdd5d62876.object;
    }
  }
}

function private function_6e82911d8566ac0c(filerequested) {
  while(level.var_4024fd7ea8e4c7d4) {
    waitframe();
  }

  if(function_82a2869de5339ee6(filerequested)) {
    level.var_4024fd7ea8e4c7d4 = 1;
    filename = "";
    fileobject = undefined;
    succeed = 0;

    while(filename != filerequested) {
      level waittill(#"hash_f380f91feee0abea", succeed, filename);
    }

    if(succeed) {
      fileobject = function_d6a3470c4d6b4bc5();
    }

    level.var_4024fd7ea8e4c7d4 = 0;
    return fileobject;
  }
}