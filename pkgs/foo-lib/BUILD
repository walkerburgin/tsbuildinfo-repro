load("@aspect_rules_ts//ts:defs.bzl", "ts_config")
load("@npm//:defs.bzl", "npm_link_all_packages")
load("//bazel:ts_project.bzl", "ts_project")

npm_link_all_packages(name = "node_modules")

ts_config(
    name = "tsconfig",
    src = "tsconfig.json",
    visibility = [":__subpackages__"],
    deps = ["//pkgs/bar-lib:tsconfig"],
)

ts_project(
    name = "foo-lib",
    srcs = ["src/index.mts"],
    composite = True,
    declaration = True,
    declaration_map = True,
    isolated_typecheck = True,
    out_dir = "dist",
    preserve_jsx = False,
    root_dir = "src",
    source_map = True,
    tsconfig = ":tsconfig",
    deps = [":node_modules/@monorepo/bar-lib"],
)
