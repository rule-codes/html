#!/bin/bash
# Compiles each reproduction with debug info. Run from this folder.
set +e
o=${TMPDIR:-/tmp}/repro-out; rm -rf "$o"; mkdir -p "$o"
c() { name=$1; shift; echo "== $name"; swiftc -g -c "$@" -o "$o/$name.o" -module-cache-path "$o/mc" > "$o/$name.log" 2>&1; s=$?; echo "exit $s"; grep -m3 -E "Assertion|Abort|Remangling|While mangling|exception" "$o/$name.log" | cut -c1-300; }
c r1 r1.swift -parse-as-library
c r1-control r1-control.swift -parse-as-library
c r2 r2.swift -parse-as-library
c h1 h1.swift -parse-as-library
swiftc -emit-module -module-name A hA.swift -emit-module-path "$o/A.swiftmodule" -parse-as-library 2>&1 | tail -3
swiftc -emit-module -module-name B hB.swift -emit-module-path "$o/B.swiftmodule" -parse-as-library 2>&1 | tail -3
swiftc -emit-module -module-name C hC.swift -I "$o" -emit-module-path "$o/C.swiftmodule" -parse-as-library 2>&1 | tail -3
c h3 hMain.swift -I "$o" -parse-as-library -module-name Main
c h3-control hMain-control.swift -I "$o" -parse-as-library -module-name Main
swiftc -emit-module -module-name RV rA.swift -emit-module-path "$o/RV.swiftmodule" -parse-as-library 2>&1 | tail -3
c r3 rMain.swift -I "$o" -parse-as-library -module-name Main
swiftc -emit-module -module-name M0 m0.swift -emit-module-path "$o/M0.swiftmodule" -parse-as-library 2>&1 | tail -3
swiftc -emit-module -module-name M1 m1.swift -emit-module-path "$o/M1.swiftmodule" -parse-as-library 2>&1 | tail -3
swiftc -emit-module -module-name M2 m2.swift -I "$o" -emit-module-path "$o/M2.swiftmodule" -parse-as-library 2>&1 | tail -3
swiftc -emit-module -module-name M3 m3.swift -I "$o" -emit-module-path "$o/M3.swiftmodule" -parse-as-library 2>&1 | tail -3
c h4 h4.swift -I "$o" -parse-as-library -module-name Main
c h4-control h4-control.swift -I "$o" -parse-as-library -module-name Main
c h5 h5.swift -I "$o" -parse-as-library -module-name Main
