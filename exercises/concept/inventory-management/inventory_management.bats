#!/usr/bin/env bats
load bats-extra

# Task 1: create_inventory

# bats test_tags=task:1
test_create_inventory_counts_distinct_items() { # @test
    run bash inventory_management.sh create_inventory "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "3"
}

# bats test_tags=task:1
test_create_inventory_with_duplicate_key_overwrites_previous_value() { # @test
    run bash inventory_management.sh create_inventory "gem" 3 "gem" 5 "log" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:1
test_create_inventory_handles_keys_with_spaces_and_glob_characters() { # @test
    run bash inventory_management.sh create_inventory "blue gem" 3 "*" 1 "[box]" 2
    assert_success
    assert_output "3"
}

# bats test_tags=task:1
test_create_inventory_with_empty_inventory() { # @test
    run bash inventory_management.sh create_inventory
    assert_success
    assert_output "0"
}

# Task 2: check_item

# bats test_tags=task:2
test_check_item_finds_an_existing_item() { # @test
    run bash inventory_management.sh check_item "gem" "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "found: 3"
}

# bats test_tags=task:2
test_check_item_reports_missing_for_absent_item() { # @test
    run bash inventory_management.sh check_item "rope" "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "missing"
}

# bats test_tags=task:2
test_check_item_distinguishes_empty_value_from_missing_key() { # @test
    run bash inventory_management.sh check_item "dust" "gem" 3 "dust" ""
    assert_success
    assert_output "found: "
}

# bats test_tags=task:2
test_check_item_handles_keys_and_values_with_spaces_and_glob_characters() { # @test
    run bash inventory_management.sh check_item "*" "blue gem" "in   stock" "*" "*"
    assert_success
    assert_output "found: *"
}

# bats test_tags=task:2
test_check_item_reports_missing_for_absent_glob_character_key() { # @test
    run bash inventory_management.sh check_item "*" "gem" 3 "log" 2
    assert_success
    assert_output "missing"
}

# bats test_tags=task:2
test_check_item_on_empty_initial_inventory_reports_missing() { # @test
    run bash inventory_management.sh check_item "gem"
    assert_success
    assert_output "missing"
}

# Task 3: update_item

# bats test_tags=task:3
test_update_item_adds_a_new_item() { # @test
    run bash inventory_management.sh update_item "rope" 5 "gem" 3 "log" 2
    assert_success
    assert_line --index 0 "3"
    assert_line --index 1 "rope -> 5"
}

# bats test_tags=task:3
test_update_item_overwrites_an_existing_item() { # @test
    run bash inventory_management.sh update_item "log" 10 "gem" 3 "log" 2
    assert_success
    assert_line --index 0 "2"
    assert_line --index 1 "log -> 10"
}

# bats test_tags=task:3
test_update_item_handles_keys_and_values_with_spaces_and_glob_characters() { # @test
    run bash inventory_management.sh update_item "wooden log" "out   of   stock *" "blue gem" 3
    assert_success
    assert_line --index 0 "2"
    assert_line --index 1 "wooden log -> out   of   stock *"
}

# bats test_tags=task:3
test_update_item_into_empty_initial_inventory() { # @test
    run bash inventory_management.sh update_item "gem" 3
    assert_success
    assert_line --index 0 "1"
    assert_line --index 1 "gem -> 3"
}

# Task 4: remove_item

# bats test_tags=task:4
test_remove_item_deletes_an_existing_key() { # @test
    run bash inventory_management.sh remove_item "log" "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
test_remove_item_ignores_a_missing_key() { # @test
    run bash inventory_management.sh remove_item "rope" "gem" 3 "log" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
test_remove_item_safely_removes_keys_with_spaces_and_glob_characters() { # @test
    run bash inventory_management.sh remove_item "*" "blue gem" 3 "*" 1 "[box]" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
test_remove_item_safely_removes_bracketed_key() { # @test
    run bash inventory_management.sh remove_item "crate [1] small" "blue gem" 3 "*" 1 "crate [1] small" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
test_remove_item_on_empty_initial_inventory() { # @test
    run bash inventory_management.sh remove_item "gem"
    assert_success
    assert_output "0"
}

# Task 5: list_inventory

# bats test_tags=task:5
test_list_inventory_prints_all_entries() { # @test
    run bash inventory_management.sh list_inventory "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_line "gem: 3"
    assert_line "log: 2"
    assert_line "rock: 1"
    assert_equal "${#lines[@]}" 3
}

# bats test_tags=task:5
test_list_inventory_handles_keys_and_values_with_spaces_and_glob_characters() { # @test
    run bash inventory_management.sh list_inventory "blue gem" "in   stock" "*" "*"
    assert_success
    assert_line "blue gem: in   stock"
    assert_line "*: *"
    assert_equal "${#lines[@]}" 2
}

# bats test_tags=task:5
test_list_inventory_with_empty_inventory_prints_nothing() { # @test
    run bash inventory_management.sh list_inventory
    assert_success
    assert_output ""
}
