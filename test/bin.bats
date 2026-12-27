#!/usr/bin/env bats

@test "dotfiles" {
	run dotfiles
	[[ $output =~ "Usage" ]]
}

@test "tat" {
	# Stub tmux so the test never touches a real session
	mkdir -p "$BATS_TEST_TMPDIR/bin" "$BATS_TEST_TMPDIR/my.project"
	printf '#!/bin/sh\necho "tmux $*"\n' > "$BATS_TEST_TMPDIR/bin/tmux"
	chmod +x "$BATS_TEST_TMPDIR/bin/tmux"
	cd "$BATS_TEST_TMPDIR/my.project"
	TMUX='' PATH="$BATS_TEST_TMPDIR/bin:$PATH" run tat
	[ "$output" = "tmux new-session -As my-project" ]
}

# @test "json" {
# 	ACTUAL=$(echo '{"x":1}' | json)
# 	EXPECTED=$'{ "x": 1 }'
# 	[ "$ACTUAL" = "$EXPECTED" ]
# }
