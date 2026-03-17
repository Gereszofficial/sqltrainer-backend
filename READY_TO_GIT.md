Backend repo készen áll külön GitHub repóhoz.

Amit már megcsináltam:
- kiszedtem a frontend fájlokat ebből a csomagból
- benne hagytam a teljes ASP.NET backend projektet
- hozzáadtam Dockerfile-t Railway deployhoz
- production-barát CORS beállítást raktam be
- Forwarded Headers támogatást raktam be Railway mögé
- a HTTPS redirect csak Development módban fut
- kitisztítottam a Visual Studio ideiglenes fájlokat

Git után még ezeket kell megadni Railway-ben / adatbázisnál:
- ConnectionStrings__AppDb
- ConnectionStrings__Sandbox
- Jwt__SigningKey
- Cors__AllowedOrigins__0
- Cors__AllowedOrigins__1
- Cors__AllowedOrigins__2

Javasolt Railway env értékek:
- Cors__AllowedOrigins__0 = http://localhost:5173
- Cors__AllowedOrigins__1 = https://localhost:5173
- Cors__AllowedOrigins__2 = https://A-TE-VERCEL-DOMAINED.vercel.app

Swagger URL deploy után általában:
/swagger
