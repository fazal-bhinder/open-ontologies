sudo apt-get install -y -q protobuf-compiler >/dev/null 2>&1 || true
cargo test --test readme_claims_test 2>&1 | grep -vE "Compiling|Download" | tail -45
cargo clippy --test readme_claims_test -- -D warnings 2>&1 | tail -6
echo "=== planted"; printf '\nthe full 113-tool engine here.\n' >> docs/reasoning.md
if cargo test --test readme_claims_test no_file_states 2>&1 | grep -A3 "docs/reasoning"; then echo "caught as expected"; else echo MISSED; exit 1; fi
