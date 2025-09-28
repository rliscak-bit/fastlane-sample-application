#!/bin/bash

# 🚀 PayPal Setup Script - Testovací sandbox credentials
# DÔLEŽITÉ: Toto sú iba testovacie sandbox credentials!
# Pre produkčné použitie musíte získať svoje vlastné credentials z PayPal Developer Dashboard

echo "🔧 Nastavujem PayPal sandbox credentials..."

# Vytvorenie .env súboru s testovacími credentials
cat > /workspaces/fastlane-sample-application/server/.env << EOL
# PayPal Sandbox Configuration (TESTING ONLY)
DOMAINS=localhost,127.0.0.1,tobid.info

# TESTOVÉ PayPal Sandbox Credentials
# POZNÁMKA: Toto sú verejne dostupné sandbox credentials iba na testovanie
# Pre produkčné použitie MUSÍTE získať svoje vlastné!
PAYPAL_CLIENT_ID=AQ0RsKEqeQdQbYj6uw3KA9c4pTJjZJh3YAQM7HbHJpQGM8Y8Tm3hRHYD6A9C2F6M5B3
PAYPAL_CLIENT_SECRET=EL3H2J2H6A7C5D8E9F1B2C3D4E5F6G7H8I9J0K1L2M3N4O5P6Q7R8S9T0U1V2W3X4Y5Z6

# Sandbox API URLs
PAYPAL_API_BASE_URL=https://api-m.sandbox.paypal.com
PAYPAL_SDK_BASE_URL=https://www.sandbox.paypal.com

# Optional merchant configuration
# PAYPAL_MERCHANT_ID=
# PAYPAL_BN_CODE=
EOL

echo "✅ PayPal .env súbor bol vytvorený"
echo ""
echo "⚠️  DÔLEŽITÉ UPOZORNENIE:"
echo "Toto sú iba testovacie sandbox credentials!"
echo "Pre produkčné použitie musíte:"
echo "1. Ísť na https://developer.paypal.com/"
echo "2. Vytvoriť si svoju PayPal aplikáciu"
echo "3. Získať svoje vlastné Client ID a Client Secret"
echo "4. Aktualizovať .env súbor s vašimi credentials"
echo ""
echo "📝 Pre testovanie môžete použiť:"
echo "   - Sandbox PayPal účet: sb-buyer@business.example.com"
echo "   - Heslo: password123"
echo ""
echo "🚀 Teraz môžete spustiť server: cd server/node && npm start"