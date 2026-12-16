/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56c1ee852a5a3859.gsc
**********************************************/

#namespace namespace_41b3c10212179324;

function function_115f39adad17c83b() {}

function function_d8cebb9480b83583() {}

function private function_1741778453096c() {
  return getdvarint(@ "hash_be2ddf6ebf01a118", 0) > 0;
}

function private function_83a501505f2ca440(text, pos) {
  if(function_1741778453096c()) {
    if(!isDefined(pos)) {
      pos = self.origin + (0, 0, 70);
    }

    print3d(pos, "<dev string:x24>" + text, (1, 0, 0));
  }
}

# /