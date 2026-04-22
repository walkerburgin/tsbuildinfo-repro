load("@aspect_rules_js//npm:defs.bzl", "npm_package")
load("@aspect_rules_ts//ts:defs.bzl", "ts_config")
load("@npm//:defs.bzl", "npm_link_all_packages")
load("//bazel:ts_project.bzl", "ts_project")

npm_link_all_packages(name = "node_modules")

ts_config(
    name = "tsconfig",
    src = "tsconfig.json",
    visibility = ["//visibility:public"],
)

npm_package(
    name = "pkg",
    srcs = [
        "package.json",
        ":bar-lib",
    ],
    visibility = ["//:__pkg__"],
)

ts_project(
    name = "bar-lib",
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
)
