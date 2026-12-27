{...}: {
  den.aspects.pkgs.spotube = {
    homeManager = {pkgs, ...}: {
      home.packages = [pkgs.spotube pkgs.yt-dlp];
    };

    persist.home.data.directories = ["oss.krtirtho.spotube"];
  };
}
