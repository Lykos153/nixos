{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.booq.ssh;
  knownHostsCommon = ".ssh/known_hosts_common";
in {
  options.booq.ssh = {
    enable = lib.mkEnableOption "ssh";
    extraKnownHostsFiles = lib.mkOption {
      type = with lib.types; listOf str;
      default = [];
    };
  };
  config = lib.mkIf cfg.enable {
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
      settings."*" = {
        compression = true;
        forwardAgent = false;
        userKnownHostsFile = lib.strings.concatStringsSep " " (["~/.ssh/known_hosts" "~/${knownHostsCommon}"] ++ cfg.extraKnownHostsFiles);
      };
      extraConfig = ''
        AddKeysToAgent yes
        ServerAliveInterval 30
        ServerAliveCountMax 3
        HashKnownHosts no
      '';
      includes = ["local.d/*" "config.d/*"];
    };
    home.packages = with pkgs; [
      mosh
    ];
    home.file."${knownHostsCommon}".text = ''
      github.com ssh-rsa AAAAB3NzaC1yc2EAAAABIwAAAQEAq2A7hRGmdnm9tUDbO9IDSwBK6TbQa+PXYPCPy6rbTrTtw7PHkccKrpp0yVhp5HdEIcKr6pLlVDBfOLX9QUsyCOV0wzfjIJNlGEYsdlLJizHhbn2mUjvSAHQqZETYP81eFzLQNnPHt4EVVUh7VfDESU84KezmD5QlWpXLmvU31/yMf+Se8xhHTvKSCZIFImWwoG6mbUoWf9nzpIoaSjB+weqqUUmpaaasXVal72J+UX2B+2RPW3RcT0eOzQgqlJL3RKrTJvdsjE3JEAvGq3lGHSZXy28G3skua2SmVi/w4yCE6gbODqnTWlg7+wC604ydGXA8VJiS5ap43JXiUFFAaQ==
      github.com ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBEmKSENjQEezOmxkZMy7opKgwFB9nkt5YRrYMjNuG5N87uRgg6CLrbo5wAdT/y6v0mKV0U2w0WZ2YB/++Tpockg=
      # codeberg.org:22 SSH-2.0-OpenSSH_7.9p1 Debian-10+deb10u1
      codeberg.org ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBL2pDxWr18SoiDJCGZ5LmxPygTlPu+cCKSkpqkvCyQzl5xmIMeKNdfdBpfbCGDPoZQghePzFZkKJNR/v9Win3Sc=
      # codeberg.org:22 SSH-2.0-OpenSSH_7.9p1 Debian-10+deb10u1
      codeberg.org ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQC8hZi7K1/2E2uBX8gwPRJAHvRAob+3Sn+y2hxiEhN0buv1igjYFTgFO2qQD8vLfU/HT/P/rqvEeTvaDfY1y/vcvQ8+YuUYyTwE2UaVU5aJv89y6PEZBYycaJCPdGIfZlLMmjilh/Sk8IWSEK6dQr+g686lu5cSWrFW60ixWpHpEVB26eRWin3lKYWSQGMwwKv4LwmW3ouqqs4Z4vsqRFqXJ/eCi3yhpT+nOjljXvZKiYTpYajqUC48IHAxTWugrKe1vXWOPxVXXMQEPsaIRc2hpK+v1LmfB7GnEGvF1UAKnEZbUuiD9PBEeD5a1MZQIzcoPWCrTxipEpuXQ5Tni4mN
      # codeberg.org:22 SSH-2.0-OpenSSH_7.9p1 Debian-10+deb10u1
      nbg.booq.org ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBEfw3oGP02QzdWzxdn/ONiDKNT1djmuwrLp1UshPkwjMHzgvjzSGqXeCyJAmVPbEP6KW1IBo4GBFYIMlc2op1Yg=
      nbg.booq.org ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAABAQCuyiHStx2A+9LSm+EAJiXMLFEsRU/2kj9bvqlWgxAZ/eSDwp5XRbkWnOSq5pB+e9q/DKP97blacyLkSF8AHPqIrV5i+bNeqsGRL5e9IE9iVURfDwGJwzBupxOF36PbygY1oNzyAafMswBhplIngiQUZtRWoVvD/MxcyvXSBqqGiPkLMMDTvRCTll7Y4wvNg97CXtyw4dvqbT74k7ySkDxq7dHtmz+0Ta1S6R2yqpRwbxOAleQj95SIRcGkKnTqT23mMH/7Za+ZvRstvqegk0ekt7ECaAlrHwJ4riYTzc7suBccQKO4oJtD01r52IShnd/sKI293uLgORRJ5W0Uij9j
      syl.booq.org ssh-mldsa44-ed25519 AAAAE3NzaC1tbGRzYTQ0LWVkMjU1MTkAAAVAgKxp8Esq4yu3oXIqdgggPnreSKXtrUFIUvlTwcbyc6SCfLqCMlB0QBPywRIF+U4unfq2ExPFcEn+yZUHN7mj/fkyDUVdyDTyXs+ymQ/rHGc8ScTG376pE7dBK0mSOX9p+95iMEE1Fk5Rr4VZ7T3DNrsOCLne5M8EQsKKszkWvpAHikAJelI1iGNH2AtNrnzGVSEe7jJ4XTkf5isWvQ6vawQt1q41kU9CwQmn7CYNygyczWxatdPLrJ96a7r7iwhAC5CKpJgCLPXtuNHAoddgHIQaKUxnJhmEErq7Ub+8RiqUeY6+hx5Tn8IV25oE25o3gygu+lZUInCdjFznV4V2D5K45AT4ryI1ePk38+yPG8oUSPWKlKrBMtA948qToY0e99brY+4qUFZKbotS2E7hlAJSXN2VtBixEVwp+PlsEfAqwbk5ItYi3w/wJyTqEoZ6Qj+BLjiBCs/N2wKjRPO241wrFa/Ohg12507k++WQSSR/lw+vtRJzQ/Gi+4+xt12q+clRu2Mf0g9B1QOD4nV7zPTCyD0gwBtaG46gRwusypghhvjYUzckluOlbmQ4007PlMpXHhm3cRznB2JDCZ0Zo/+lC9ikqmvnsUwFYXN6zhMqsr+imPRQT7+pspnJCT5nL40YdVfrFB6PIShOa+rIo0QQo8NgsG3KpPOTmEWKgOiftcQMk07nTuqy6N0yN/sA3TkQhyJQSfT4B+2SNdO1SnS3XzWBj6dR99FlpcuTdKns83V/IWCT8E0Zz7i40R5grtUa1osx1ccGxiGPpnWguRKGv6K1PPSxAJmwWKCKlUMTYiy25JQYpK/EsA65jyiNi3Ykt7GtwbBgmu04tciRfMz2D2XLy4ADyY+hDASJHVvA2MrR5qaVw6kxxI4OGD85hI4I1hP82nsAaLk/HoZjPmEKJt9eEzAk9UCF+AZxg6EfeUum2kaS9sMbESWXiQPJQquS9R4cmxCcaAvbQ4Ha36GOJkRo5Aj3xjGWDDwaE6OqMzQeOUHgLncYxe4KSK1NcT0W8CmrMKjNM9/mSxI3yyXRRpGmCbWsxcc0ubbjUBQE4SpZe9Pjk5cRxvpVoYAPTt96S4rJJmGD4l50M5Hd05yIPx7tgNUzA+kPXlNo/02LxDxqn2AiOBWNKQzIllpSWip8T3JeOpVYxoVK1NaaU4fth5Tz87mgQtT9y9nqEvbUZDlkZEuDjbrcUVjbmzWGqdj0iWW6oBDGSjjH2S5VqIDP/yycNK4Xs+UsU+8ZuVfDEAgK8R7a0vYSNiCPQCqHAAknkEIqm408YpV7GdvWcylY3OIoSSHD4WdK78A+STpPH5Wv7/xZnpE9qQJ/K8Kz9E1q8ZLtejsX2e4WFq/9gVLjXNTn6PQgrFwE4NDk5cEXcJoCJV6uL6mbb7RWE97+NYwlVuTGdhZNJ7BRe5XRqexPGua2XhnhzW7p8eY0aUGX/BgwMda/N8GRWXNSorsidUa0urtKURbNrhuILWTQTA0oQZJHZY5U8xDwQ/z2OxAsr9cPUtGqbFha5nmR6XnSVOrFFEkl/JQ3Ovtl/PPWj/zZUkTCDxr4UG7Cr6CxcseueOp5il4DKfvEITY1gRFjsSRoguIi0eFZlF8u7LRaz3Q0cHuQ2v2Gu7jm4n5GuuoLwltRBXLyKxpD5eUCt+ZU3qPHNeWhs4Ju/fM3mrElhn9oiOCopoaPn5xbhbYwW51OnSILrZ0pkUxiMdzP6dPzXgL8nTsJPn4Z++mKqXlyUIh7CQKPOUeuukNBHPC7Ae4BLv8ryEx8/5w4JPsXQNUg root@syl
      syl.booq.org ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQCnJVgtN9QBXsph5uGds1n7+XK/WRytPPV6ohaZOP/cBhke5lRsUFirXNo2v1Jg9gI5FV8QtOfisRnIowD5K3M7U5e9BgoiK3F9O+AoIxG66K1ya8Kd/F6ZIMzmCYpMg6SNFT71RJbBPpSCWPp7kiBy7fSSVbX+m63r71tCGGOqX4e9C3aLKszuXc2SC9Jx568UdQz4zJqwGgim/jxHlgby86l2oemphSxLbe5fsrhI7UkjTIVzzgRDPlGDkJ2R9uTTAPAEw6cBiPacu9o/RqNb+C3xiZlaGgFftmwng+9Qpa3UG/Nlw3tEd+fJgS//GX88VGSyEBdv0XnTmR0t4hkYNPmZv1tF+6ojnUHDJ4JcxThtADlHupzWrlynglsPr33J5wnCx7Ph7Spk87caZ5Q+gSrVhhQm1fP1G6yv0NrsNBXeumlj6fgvIQEIBneGBKQnAYanW0y/s/DV4yO5s1vjTUYMvdRnnb0AD63MubdV/B3enRyDqegtdyYwI9oUZsZFp6PlAEsodpmdN4+1F4JhV43YagboR8YsMEWPiLO10bumEr5h6BUYTCfA1nNeIGoR515CinCveJpEOvvX2UCH0XHbnbf936YkctxKiuCtFpWKkh8aMvgTrrEL5PffIGQJsJMXlVSiSqkhT57c4gCbl+EeBtcqF6yssEMEs39/gQ== root@syl
    '';
  };
}
