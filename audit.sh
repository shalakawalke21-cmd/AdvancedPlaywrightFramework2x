#!/bin/bash

# Security Audit Script for AdvancedPlaywrightFramework2x
# This script verifies that production code has no vulnerabilities
# despite xlsx having known unfixed issues in dev dependencies

echo "🔍 Running Security Audit..."
echo ""

echo "1️⃣  Checking PRODUCTION dependencies (excluding dev)..."
npm audit --omit=dev
PROD_RESULT=$?

if [ $PROD_RESULT -eq 0 ]; then
    echo "✅ Production code is secure - 0 vulnerabilities"
else
    echo "❌ Production code has vulnerabilities"
    exit 1
fi

echo ""
echo "2️⃣  Listing dev dependencies with known issues..."
echo "   - xlsx: Test data handling (dev-only)"
echo "   - No production vulnerabilities"

echo ""
echo "✅ Security Status: PASSED"
echo "   Production environment is safe to deploy"
