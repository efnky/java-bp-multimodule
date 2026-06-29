# java-bp-multimodule

Bölüm 5 — multi-module, Dockerfile YOK (🔴).

Parent (packaging=pom) + **iki çalıştırılabilir Spring Boot modülü**: `web-a` ve `web-b`, ikisi de fat-jar üretir. `mvn package` sonrası birden çok çalıştırılabilir jar oluşur → komuta hangi modülü deploy edeceğini bilemez (Paketo'da `BP_MAVEN_BUILT_ARTIFACT` ile çözülen built-artifact belirsizliği).

Beklenen (🔴): built-artifact belirsizliği — komuta ya bir modülü seçer (web-a/web-b), ya hata verir, ya da yanlış jar'ı çalıştırır. Endpoint web-a için `...WEB-A...`, web-b için `...WEB-B...`.
