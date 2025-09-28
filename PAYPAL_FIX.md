# 🚨 PayPal Služba Nie Je Dostupná - Riešenie Problému

## Problém
Zobrazuje sa chyba: **"PayPal služba nie je dostupná"**

## Príčina
Chýbajú PayPal API credentials (Client ID a Client Secret) potrebné pre komunikáciu s PayPal API.

## 🔧 Riešenie

### Krok 1: Vytvorenie PayPal Developer Account
1. Prejdite na [PayPal Developer Dashboard](https://developer.paypal.com/)
2. Prihláste sa alebo vytvorte nový účet
3. Prejdite do sekcie **"My Apps & Credentials"**

### Krok 2: Vytvorenie Sandbox Aplikácie
1. Kliknite na **"Create App"**
2. Zadajte názov aplikácie (napr. "JurisGPT Integration")
3. Vyberte **"Sandbox"** prostredie
4. Vyberte **"Default Application"** pod Sandbox Business Account
5. V **Features** zaškrtnite:
   - ✅ **Payments Platform**
   - ✅ **PayPal Checkout**
   - ✅ **Subscriptions**
6. Kliknite **"Create App"**

### Krok 3: Získanie Credentials
Po vytvorení aplikácie získate:
- **Client ID** (verejný, môže byť viditeľný)
- **Client Secret** (tajný, nikdy nezdieľajte)

### Krok 4: Konfigurácia
Aktualizujte súbor `/workspaces/fastlane-sample-application/server/.env`:

```bash
# PayPal Sandbox Configuration
DOMAINS=localhost,tobid.info

# Vaše skutočné PayPal credentials
PAYPAL_CLIENT_ID=YOUR_REAL_CLIENT_ID_HERE
PAYPAL_CLIENT_SECRET=YOUR_REAL_CLIENT_SECRET_HERE

# Sandbox URLs pre testovanie
PAYPAL_API_BASE_URL=https://api-m.sandbox.paypal.com
PAYPAL_SDK_BASE_URL=https://www.sandbox.paypal.com
```

### Krok 5: Pre Produkčné Použitie
Pre live prostredie (tobid.info):
1. Vytvorte **Live Application** v PayPal Developer Dashboard
2. Aktualizujte URLs:
```bash
PAYPAL_API_BASE_URL=https://api-m.paypal.com
PAYPAL_SDK_BASE_URL=https://www.paypal.com
```

## 🔍 Diagnostika

### Kontrola Server Logov
```bash
cd /workspaces/fastlane-sample-application/server/node
npm start
```

Ak vidíte chybu `Missing API credentials`, credentials nie sú správne načítané.

### Kontrola Environment Premenných
```bash
echo $PAYPAL_CLIENT_ID
echo $PAYPAL_CLIENT_SECRET
```

### Test API Spojenia
```bash
curl -X POST https://api-m.sandbox.paypal.com/v1/oauth2/token \
-H "Accept: application/json" \
-H "Accept-Language: en_US" \
-u "CLIENT_ID:CLIENT_SECRET" \
-d "grant_type=client_credentials"
```

## 🚀 Po Konfigurácii
1. Reštartujte server
2. Otestujte PayPal tlačidlo na stránke
3. Overte, že sa načítava PayPal SDK
4. Testujte ukážkové platby v sandbox prostředí

## 📱 Častý Problém - CORS
Ak máte problémy s CORS, pridajte do `.env`:
```bash
DOMAINS=localhost,127.0.0.1,tobid.info,www.tobid.info
```

## 🔐 Bezpečnostné Upozornenie
- **NIKDY** nezdieľajte Client Secret
- Používajte sandbox pre testovanie
- Pre produkciu používajte iba live credentials
- Client Secret uchovávajte len na serveri

---
**✅ Po dokončení týchto krokov by mal PayPal fungovať správne!**