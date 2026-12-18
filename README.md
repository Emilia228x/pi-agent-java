# pi-agent-java

`michaelwadman/pi-agent:latest` + OpenJDK 21 (JRE headless).
Пересобирается ежедневно через GitHub Actions.
## Требования хоста

На хосте должен быть разрешён exec для пути `/usr/lib/jvm/java-21-openjdk/bin/java`
в AppArmor-профиле (в дистрибутиве мог остаться профиль для OpenJDK после удаления пакета).
Правило в секции профиля:

    /usr/lib/jvm/java-21-openjdk/bin/java ix,

После правки: `sudo systemctl reload apparmor`.
