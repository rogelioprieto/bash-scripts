# author: Rogelio Prieto Alvarado
# date: dec 2026
# note: execute this script using sudo.

#install latest pandoc version
FILE=pandoc-crossref-Linux-X64--v0.3.26b.tar.xz
sudo tar xvf ${FILE} -C /usr/local/bin
sudo mv /usr/local/bin/pandoc-crossref.1 /usr/local/man/man1
echo -e  "\n\n---------------------------------------------------------------------"
echo "The lastest pandoc-crossref version 0.3.26b (nov 2026) was installed."
echo ${FILE}
echo "---------------------------------------------------------------------"
echo "pandoc-crossref --version"
pandoc-crossref --version

# downloaded from:
# https://github.com/lierdakil/pandoc-crossref/releases/tag/v0.3.26b
