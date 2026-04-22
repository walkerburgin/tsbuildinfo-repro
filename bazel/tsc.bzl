"""
Adapter from the TypeScript CLI to the ts_project#transpiler/declaration_transpiler interface

See: https://github.com/aspect-build/rules_ts/blob/fbf09dcb7400f9e3f4e212be754b1d5254c90e08/examples/transpiler/tsc.bzl
"""

load("@npm//:typescript/package_json.bzl", typescript_bin = "bin")
load("@bazel_skylib//lib:partial.bzl", "partial")
load(":remap.bzl", "remap")

# tsc configured with --outDir and --emitDeclarationOnly
def tsc_dts(name, srcs, tsconfig, root_dir, out_dir, **kwargs):
    typescript_bin.tsc(
        name = name,
        srcs = srcs + [tsconfig],
        outs = [
            remap(src = src, source_root = root_dir, out_dir = out_dir, rewrite_extensions = {
                ".ts": ".d.ts",
                ".tsx": ".d.ts",
                ".mts": ".d.mts",
                ".cts": ".d.cts",
            })
            for src in srcs
        ],
        args = [
            "-p $(rootpath {tsconfig})".format(tsconfig = tsconfig),
            "--emitDeclarationOnly",
            "--rootDir %s/%s" % (native.package_name(), root_dir),
            "--outDir %s/%s" % (native.package_name(), out_dir),
        ],
        **kwargs
    )

# tsc configured with --outDir and --declaration false
def tsc_js(name, srcs, tsconfig, root_dir, out_dir, **kwargs):
    typescript_bin.tsc(
        name = name,
        srcs = srcs + [tsconfig],
        outs = [

            remap(src = src, source_root = root_dir, out_dir = out_dir, rewrite_extensions = {
                ".ts": ".js",
                ".tsx": ".js",
                ".mts": ".mjs",
                ".cts": ".cjs",
            })
            for src in srcs
        ],
        args = [
            "-p $(rootpath {tsconfig})".format(tsconfig = tsconfig),
            "--declaration",
            "false",
            "--rootDir %s/%s" % (native.package_name(), root_dir),
            "--outDir %s/%s" % (native.package_name(), out_dir),
        ],
        **kwargs
    )

def tsc_transpiler(tsconfig, root_dir, out_dir):
    return partial.make(
        tsc_js,
        tsconfig = tsconfig,
        root_dir = root_dir,
        out_dir = out_dir,
    )

def tsc_declaration_transpiler(tsconfig, root_dir, out_dir):
    return partial.make(
        tsc_dts,
        tsconfig = tsconfig,
        root_dir = root_dir,
        out_dir = out_dir,
    )