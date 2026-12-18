# Pure-Janet JetBrains-style language intelligence for nix.

(def- nix-keywords ["assert" "builtins" "else" "false" "if" "import" "in" "inherit" "let" "null" "or" "rec" "then" "true" "with"])
(def- nix-stdlib ["pkgs.mkShell" "pkgs.stdenv.mkDerivation" "lib.mkIf" "lib.mkOption" "builtins.map" "builtins.attrNames" "builtins.readFile"])
(def- nix-symbol-rules [["mkShell" "module"] ["mkDerivation" "module"]])
(def- nix-import-prefixes ["import "])

(lang-intel/define "nix"
  {:keywords nix-keywords
    :completions (janet-intel/context-completions "nix" nix-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "nix" buf path text nix-symbol-rules nix-import-prefixes))
    :hover (janet-intel/hover-with-ast "nix")
    :inspections [(janet-intel/todo-inspection "nix")
                  (janet-intel/trailing-ws-inspection "nix")]
    :intentions [(janet-intel/flip-eq-intention "nix")
                 (janet-intel/doc-comment-intention "nix" "#")]})
