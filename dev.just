# Run the visual regression suite
test:
    bash tests/run.sh run --no-fail-fast

# Render the examples and build the manual
docs:
    bash docs/build.sh
