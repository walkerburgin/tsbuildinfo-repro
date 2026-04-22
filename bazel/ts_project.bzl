load("@aspect_rules_ts//ts:defs.bzl", _ts_project = "ts_project")
load(":tsc.bzl", "tsc_transpiler", "tsc_declaration_transpiler")

def ts_project(name, tsconfig, root_dir = None, out_dir = None, declaration_map = None, **kwargs):
    transpiler = tsc_transpiler(
        tsconfig = tsconfig,
        root_dir = root_dir,
        out_dir = out_dir,
    )

    declaration_transpiler = tsc_declaration_transpiler(
        tsconfig = tsconfig,
        root_dir = root_dir,
        out_dir = out_dir,
    )

    _ts_project(
        name = name,
        tsconfig = tsconfig,
        root_dir = root_dir,
        out_dir = out_dir,
        declaration_map = declaration_map,
        declaration_transpiler = declaration_transpiler,
        transpiler = transpiler,
        **kwargs,
    )