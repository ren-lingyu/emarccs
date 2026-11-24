{ }:
final_: prev_:
let
  pkgs = final_.callPackage ({ pkgs }: pkgs) { };
in
{
  org-texmacs = prev_.org-10pre-texmacs.override {
    org = final_.org;
    texmacs = pkgs.texmacs-with-fandol-and-math-syntax;
  };
}
