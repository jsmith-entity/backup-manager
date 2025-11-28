let name = ref ""
let usage_msg = "Usage: backup_mgr create <name>"

let input_files = ref []

let set_name n = name := n

let anon_fun filename =
    input_files := filename :: !input_files

let speclist = 
    [("--name", Arg.String set_name, "Name of the backup")]

let () = 
    Arg.parse speclist anon_fun usage_msg;
    Printf.printf "Backup name: %s\n" !name
