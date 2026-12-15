## Ex1
### 1
#### a
La commande `ps` permet d'afficher les processus enfant du terminal courant

#### b
- PID : identifiant du processus
- TTY : Depuis quel terminal a été lancé le processus
- TIME : Le temps d'execution du processus
- CMD : Le processus lancé

#### c
`-A` permet d'afficher tous les processus en cours

#### d
    ps -u fg960360

#### e
    echo $$
    ps -p $$

### 2
#### a
- `%CPU` Affiche le pourcentage d'utilisation du cpu utilisé par ce processus
- `%MEM` Affiche le pourcentage d'utilisation de ram utilisé par ce processus

## Ex2
### 1
`sleep` permet de faire une pause dans l'execution du processus courant

### 2
    sleep 9999 &

### 3
    9261

### 4
    fg960360@INFO-NEV2-22-15:~/but$ kill -STOP 9261
    [1]+  Stopped                    sleep 9999
    fg960360@INFO-NEV2-22-15:~/but$ jobs
    [1]+  Stopped                    sleep 9999

### 5
    bg %1

### 6 
    kill 9261

### 7
Non, on aurait du stopper la commande `sleep` qui occupait le terminal d'abord

### 8
Il faut passer `sleep` à l'arriere plan ou la stopper

## Ex3
### 1
    xeyes &
### 2
    jobs -r
### 3 
    fg %1
### 4
`CTRL + Z`
### 5
    kill %1

## Ex4

