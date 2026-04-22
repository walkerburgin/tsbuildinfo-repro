load("@gazelle//:def.bzl", "gazelle")
load("@npm//:defs.bzl", "npm_link_all_packages")

# Gazelle configuration
# ────────────────────────────────────────────────────────────────────────────────
# gazelle:build_file_name BUILD
# gazelle:map_kind ts_project ts_project //bazel:ts_project.bzl
# gazelle:generation_mode update_only
# gazelle:js_npm_package_target_name pkg

npm_link_all_packages(name = "node_modules")

gazelle(
    name = "gazelle",
    env = {
        "ENABLE_LANGUAGES": ",".join(["js"]),
    },
    gazelle = "@multitool//tools/gazelle",
)
