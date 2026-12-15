#!/usr/bin/env bash

if [ "$(id -u)" != 0 ]; then
    echo "please run as root"
    exit 1
fi



ChangeFile(){
    mkdir -p /home/nono/{nixos,code,data,.ssh}
    mv /etc/nixos /etc/nixos-bak
    ln -s /home/nono/nixos/ /etc/nixos
    cp /etc/nixos-bak/{configuration.nix,hardware-configuration.nix} /etc/nixos
    chown -R nono:wheel /home/nono
    echo "upload ssh-key to .ssh and chmod 600 private-key"
}



GetPasswd(){
    CodeServerPasswd=$(sed -n 's/^password: //p' /home/nono/.config/code-server/config.yaml)
    JenkinsPasswd=$(cat /var/lib/jenkins/secrets/initialAdminPassword)
    echo "code-server-passwd : $CodeServerPasswd"
    echo "jenkins-passwd : $JenkinsPasswd"
}


