@echo off
set CARGO_PROFILE_RELEASE_BUILD_OVERRIDE_DEBUG=true
set RUST_BACKTRACE=1
call cargo build --release