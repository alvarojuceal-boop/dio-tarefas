#!/bin/bash
##############################
#Variaveis 
export SENHA="padrao0102"


### Inicio do Script
echo "Criando  Pastas /publico, /adm, /ven, /sec "
sudo mkdir /publico /adm /ven /sec

echo "Criando Grupos GPS_ADM, GRP_VEN, GRP_SEC"
sudo groupadd -f GRP_ADM 
sudo groupadd -f GRP_VEN
sudo groupadd -f GRP_SEC

echo "Criando Usuarios"
sudo useradd -m -d /home/carlos -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_ADM carlos
sudo useradd -m -d /home/maria -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_ADM maria
sudo useradd -m -d /home/joao -p $(openssl passwd -1 $SENHA) -s /bin/bash-g GRP_ADM joao
sudo useradd -m -d /home/debora -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_VEN debora
sudo useradd -m -d /home/sebastiana -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_VEN sebastiana
sudo useradd -m -d /home/roberto -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_VEN roberto
sudo useradd -m -d /home/josefina -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_SEC josfina
sudo useradd -m -d /home/amanda -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_SEC amanda
sudo useradd -m -d /home/rogerio -p $(openssl passwd -1 $SENHA) -s /bin/bash -g GRP_SEC rogerio

echo "Dando permissões aos Usuarios aos Diretorios"
sudo chmod -vfR 777 /publico
sudo chown -vfR root:GRP_ADM /adm
sudo chown -vfR root:GRP_VEN /ven
sudo chown -vfR root:GRP_SEC /sec















