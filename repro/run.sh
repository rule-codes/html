#!/bin/bash
# Compiles each reproduction with debug info. Run from this folder.
set +e
o=${TMPDIR:-/tmp}/repro-out; rm -rf "$o"; mkdir -p "$o"
c() { name=$1; shift; echo "== $name"; swiftc -g -c "$@" -o "$o/$name.o" -module-cache-path "$o/mc" > "$o/$name.log" 2>&1; s=$?; echo "exit $s"; grep -m6 -E "Assertion|Abort|Remangling|original|remangled|While mangling|exception|error:" "$o/$name.log" | cut -c1-400; }
swiftc -emit-module -module-name A zA.swift -emit-module-path "$o/A.swiftmodule" -parse-as-library 2>&1 | tail -3
c z4 z4.swift -I "$o" -parse-as-library -module-name Main
c z5-control z5.swift -I "$o" -parse-as-library -module-name Main
