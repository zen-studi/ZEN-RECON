#!/bin/bash
echo "Installing ZEN RECON..."

pkg update -y && pkg upgrade -y
pkg install git golang python curl wget clang make -y

mkdir -p $HOME/go/bin
export PATH=$PATH:$HOME/go/bin

echo "Installing essential recon tools..."
go install github.com/projectdiscovery/subfinder/v2/cmd/subfinder@latest
go install github.com/projectdiscovery/httpx/cmd/httpx@latest

chmod +x zenrecon modules/*.sh
echo "INSTALL DONE ✅"
