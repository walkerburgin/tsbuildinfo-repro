import { bar } from "@monorepo/bar-lib";

export function foo(): string {
    return "foo";
}

export function main(): void {
    console.log(">>> ", foo(), bar());
}
