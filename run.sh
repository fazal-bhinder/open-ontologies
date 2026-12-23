cd studio; npm ci 2>&1 | tail -2; npx tsc --noEmit && echo tsc ok; npx vitest run 2>&1 | tail -10
echo "=== without the fix"; git show HEAD~1:studio/src/lib/mcp-client.ts > src/lib/mcp-client.ts
if npx vitest run src/lib/__tests__/mcp-client.test.ts 2>&1 | tail -12; then echo UNEXPECTED; exit 1; else echo "fails as expected"; fi
