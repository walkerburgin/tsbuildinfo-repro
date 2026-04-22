load("@bazel_skylib//lib:paths.bzl", "paths")

def remap(src, source_root = None, out_dir = None, rewrite_extensions = {}):
    """
    Helper method for remapping source files to an output directory

    Args:
        src: The source file path to remap.

        source_root: The root directory containing the source file.

        out_dir: An optional output directory to remap into.

        rewrite_extensions: An optional mapping of file extensions to their replacements.

    Returns:
        The output file path corresponding to the provided source file.
    """

    if out_dir != None and source_root == None:
        fail("If 'out_dir' is specified, 'source_root' must be specified as well")

    output_file = src
    if source_root != None:
        output_file = output_file.removeprefix(source_root + "/")
    if out_dir != None:
        output_file = paths.join(out_dir, output_file)

    [_root, ext] = paths.split_extension(output_file)
    if ext in rewrite_extensions:
        output_file = paths.replace_extension(output_file, rewrite_extensions[ext])

    return output_file
