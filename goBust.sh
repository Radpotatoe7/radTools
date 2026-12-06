#!/bin/bash
mkdir -p ~/radTools/wordlists/{dir,files,vhost,api}                                              ⌂ py ⌉⌊ 3.14.10 15:37

       set BASE "https://raw.githubusercontent.com/danielmiessler/SecLists/master"

       # Directory lists (ordered fast -> thorough)
       curl -sL "$BASE/Discovery/Web-Content/common.txt" -o ~/radTools/wordlists/dir/01-common.txt
       curl -sL "$BASE/Discovery/Web-Content/quickhits.txt" -o ~/radTools/wordlists/dir/02-quickhits.txt
       curl -sL "$BASE/Discovery/Web-Content/raft-large-directories.txt" -o ~/radTools/wordlists/dir/03-raft-dirs.txt
       curl -sL "$BASE/Discovery/Web-Content/directory-list-2.3-medium.txt" -o ~/radTools/wordlists/dir/04-dir-medium.txt

       # File hunting list (use with -x php,txt,bak,zip)
       curl -sL "$BASE/Discovery/Web-Content/raft-large-files.txt" -o ~/radTools/wordlists/files/01-raft-files.txt

       # Virtual host / subdomain lists
       curl -sL "$BASE/Discovery/DNS/subdomains-top1million-5000.txt" -o ~/radTools/wordlists/vhost/01-subdomains-5k.txt
       curl -sL "$BASE/Discovery/DNS/subdomains-top1million-110000.txt" -o ~/radTools/wordlists/vhost/02-subdomains-110k.txt

       # API endpoints
       curl -sL "$BASE/Discovery/Web-Content/api/api-endpoints.txt" -o ~/radTools/wordlists/api/01-endpoints.txt
