{...}: {
  dev-tools.jujutsu = {
    persist.home.config.directories = ["jj/repos"];

    homeManager = {config, ...}: {
      programs.jujutsu = {
        enable = true;
        settings = {
          # user.name = config.gitName or "";
          # user.email = config.gitEmail or "";

          ui = {
            default-command = "log";
            diff-editor = ":builtin";
            merge-editor = ":builtin";
          };

          signing = {
            behavior = "own";
            backend = "ssh";
            key = "~/.ssh/github_signing.pub";
          };

          aliases = {
            e.definition = ["edit"];
            e.doc = "Edit shorthand";

            ll.definition = ["log" "-T" "change_id.short() ++ \" \" ++ description ++ \"\\n\" "];
            ll.doc = "Extended log form";

            bk.definition = ["bookmark"];
            bk.doc = "Bookmark shorthand";
          };

          git = {
            # Default new repos to use SHA-256
            # object-hash = "sha256";
          };
        };
      };

      programs.jjui = {
        enable = true;
      };
    };
  };
}
