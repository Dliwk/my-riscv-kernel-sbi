### casino

Для счастливых обладателей Nix порядок такой
```bash
nix develop

scripts/clone.sh
scripts/apply-patches.sh
scripts/build-linux.sh
scripts/build-opensbi.sh
scripts/build-busybox.sh
scripts/mkrootfs.sh
scripts/run.sh

# опционально
#scripts/gen-compile-commands.sh
```

Для всех остальных стоит обзавестись кросс компилятором и выставить `CROSS_COMPILE` (для linux и opensbi) и `APP_CC` (для app/main.c). Также можно применить патчи и скопировать [main.c](/app/main.c) в https://github.com/SergMir/edu-practice

### Сюжет

Необходимо набрать некоторую сумму денег, угадывая число 0 или 1.

Если нужная сумма будет набрана, системой можно спокойно пользоваться дальше.
![casino win](images/win.png)

Если пользователь окажется на нуле, SBI выключит систему.
![casino lose](images/lose2.png)

По сюжету еще должен быть таймер на минуту, но его нет. :(

### Реализация

ГСЧ инициализируется через `CSR_MCYCLE`. По-хорошему стоило бы использовать `CSR_SEED`, но я не придумал, что делать в случае, если энтропии не хватает.