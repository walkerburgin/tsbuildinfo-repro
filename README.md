# `tsbuildinfo-repro`

## Repro

Run `bazel build //...`:


```bash
➜  tsbuildinfo-repro git:(master) ✗ bazel build //...
ERROR: /Users/wburgin/Repositories/walkerburgin/tsbuildinfo-repro/pkgs/bar-lib/BUILD:23:11: in ts_project rule //pkgs/bar-lib:bar-lib:
/Users/wburgin/Library/Caches/bazel/_bazel_wburgin/4ff382b5dbb2348818e8d30483df60bb/external/aspect_rules_ts+/ts/private/ts_project.bzl:70:5: The following files have no generating action:
pkgs/bar-lib/bar-lib.tsbuildinfo
ERROR: /Users/wburgin/Repositories/walkerburgin/tsbuildinfo-repro/pkgs/bar-lib/BUILD:23:11: Analysis of target '//pkgs/bar-lib:bar-lib' (config: ab1598d) failed
ERROR: Analysis of target '//pkgs/bar-lib:bar-lib_typecheck' failed; build aborted: Analysis failed
INFO: Elapsed time: 0.476s
INFO: 0 processes.
ERROR: Build did NOT complete successfully
```
