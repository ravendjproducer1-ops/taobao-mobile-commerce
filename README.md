# Bayon Shop (Taobao-style mobile commerce + Admin stock)

## ដំណើរការលើ Windows (ងាយបំផុត)
Double-click ឯកសារ **start.bat** រួចបើក http://localhost:3000
(មិនត្រូវការ .env, មិនត្រូវដំឡើង PostgreSQL ទេ — ប្រើ database ក្នុងខ្លួនទុកក្នុងថត `data/`)

ឬប្រើ Command Prompt៖
```
npm install
npm run build
npm start
```
Admin គំរូ: `012000000` / `admin123`

## ប្រើ PostgreSQL ពិត (production)
បង្កើតឯកសារ `.env`៖
```
DATABASE_URL=postgres://user:password@localhost:5432/bayonshop
JWT_SECRET=ពាក្យសម្ងាត់វែងៗ
```
រួច `npm start` (បង្កើត table ស្វ័យប្រវត្តិ)។ លើ VPS: `pm2 start "npm start" --name bayonshop`, Nginx proxy ទៅ port 3000, ប្រើ HTTPS។

## Anti-overselling
`POST /api/orders` = transaction + `SELECT ... FOR UPDATE`, ពិនិត្យស្តុក, កាត់ស្តុក, កត់ `OUT`។ បោះបង់/KHQR ផុត ១៥ នាទី => `RETURN`។ Admin restock/adjust => `IN`/`ADJUST` មាន before/after។
