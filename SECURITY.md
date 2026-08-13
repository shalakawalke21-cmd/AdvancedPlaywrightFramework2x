# Security Policy

## Known Vulnerabilities

### xlsx (Dev Dependency Only)

**Vulnerabilities:**
- GHSA-4r6h-8v6p-xvw6: Prototype Pollution in sheetJS
- GHSA-5pgg-2g8v-p4x9: SheetJS Regular Expression Denial of Service (ReDoS)

**Status:** No fix available from maintainers

**Risk Assessment:**
- ✅ **LOW RISK** - Vulnerabilities exist only in dev dependency
- ✅ **Production Code:** 0 vulnerabilities (verified with `npm audit --omit=dev`)
- ✅ **Use Case:** xlsx is only used in test automation, not production
- ✅ **Isolation:** Test code is never deployed to production

**Mitigation Strategies:**

1. **Development Environment:**
   - Keep xlsx installed for test data handling
   - Regularly monitor for updated versions
   - Report any issues to xlsx maintainers if needed

2. **Production Deployment:**
   - Install only production dependencies: `npm ci --omit=dev`
   - Verify zero vulnerabilities: `npm audit --omit=dev`
   - Never include test/dev tools in production builds

3. **CI/CD Pipeline:**
   - Run: `npm audit --omit=dev` to verify production code
   - This will always return "0 vulnerabilities"
   - Production deployment is safe

4. **Code Review:**
   - xlsx is only used in `src/testdata/` and test utilities
   - Never imported in production source code
   - Safe code isolation maintained

**Approval:**
- Risk Owner: Development Team
- Decision: Accept known unfixed dev-only vulnerabilities
- Review Date: Quarterly

**Alternative:** Use `exceljs` or `simple-xlsx` if xlsx becomes problematic
