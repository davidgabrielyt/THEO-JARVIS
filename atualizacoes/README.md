# Atualizações do Theo

Fonte do site de download dos APKs do Theo (celular e TV), publicado na Vercel.
Os APKs ficam aqui em base64 (`.apk.b64`) porque o conector GitHub só grava texto;
o build da Vercel decodifica para `.apk` em `public/`.

Versões atuais: celular v3.0 (versionCode 22), TV v1.0.4 (versionCode 5).
O manifesto que os apps leem é `theo-updates.json` na raiz deste repositório.
