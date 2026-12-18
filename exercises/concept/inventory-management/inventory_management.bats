#!/usr/bin/env bats
load bats-extra

# Task 1: create_inventory

# bats test_tags=task:1
@test "create_inventory counts distinct items" {
    run bash inventory_management.sh create_inventory "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "3"
}

# bats test_tags=task:1
@test "create_inventory with duplicate key overwrites previous value" {
    run bash inventory_management.sh create_inventory "gem" 3 "gem" 5 "log" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:1
@test "create_inventory handles keys with spaces and glob characters" {
    run bash inventory_management.sh create_inventory "blue gem" 3 "*" 1 "[box]" 2
    assert_success
    assert_output "3"
}

# bats test_tags=task:1
@test "create_inventory with empty inventory" {
    run bash inventory_management.sh create_inventory
    assert_success
    assert_output "0"
}

# Task 2: check_item

# bats test_tags=task:2
@test "check_item finds an existing item" {
    run bash inventory_management.sh check_item "gem" "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "found: 3"
}

# bats test_tags=task:2
@test "check_item reports missing for absent item" {
    run bash inventory_management.sh check_item "rope" "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "missing"
}

# bats test_tags=task:2
@test "check_item distinguishes empty value from missing key" {
    run bash inventory_management.sh check_item "dust" "gem" 3 "dust" ""
    assert_success
    assert_output "found: "
}

# bats test_tags=task:2
@test "check_item handles keys and values with spaces and glob characters" {
    run bash inventory_management.sh check_item "*" "blue gem" "in   stock" "*" "*"
    assert_success
    assert_output "found: *"
}

# bats test_tags=task:2
@test "check_item on empty initial inventory reports missing" {
    run bash inventory_management.sh check_item "gem"
    assert_success
    assert_output "missing"
}

# Task 3: update_item

# bats test_tags=task:3
@test "update_item adds a new item" {
    run bash inventory_management.sh update_item "rope" 5 "gem" 3 "log" 2
    assert_success
    assert_line --index 0 "3"
    assert_line --index 1 "rope -> 5"
}

# bats test_tags=task:3
@test "update_item overwrites an existing item" {
    run bash inventory_management.sh update_item "log" 10 "gem" 3 "log" 2
    assert_success
    assert_line --index 0 "2"
    assert_line --index 1 "log -> 10"
}

# bats test_tags=task:3
@test "update_item handles keys and values with spaces and glob characters" {
    run bash inventory_management.sh update_item "wooden log" "out   of   stock *" "blue gem" 3
    assert_success
    assert_line --index 0 "2"
    assert_line --index 1 "wooden log -> out   of   stock *"
}

# bats test_tags=task:3
@test "update_item into empty initial inventory" {
    run bash inventory_management.sh update_item "gem" 3
    assert_success
    assert_line --index 0 "1"
    assert_line --index 1 "gem -> 3"
}

# Task 4: remove_item

# bats test_tags=task:4
@test "remove_item deletes an existing key" {
    run bash inventory_management.sh remove_item "log" "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
@test "remove_item ignores a missing key" {
    run bash inventory_management.sh remove_item "rope" "gem" 3 "log" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
@test "remove_item safely removes keys with spaces and glob characters" {
    run bash inventory_management.sh remove_item "*" "blue gem" 3 "*" 1 "[box]" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
@test "remove_item safely removes bracketed key" {
    run bash inventory_management.sh remove_item "crate [1] small" "blue gem" 3 "*" 1 "crate [1] small" 2
    assert_success
    assert_output "2"
}

# bats test_tags=task:4
@test "remove_item on empty initial inventory" {
    run bash inventory_management.sh remove_item "gem"
    assert_success
    assert_output "0"
}

# Task 5: list_inventory

# bats test_tags=task:5
@test "list_inventory prints all entries" {
    run bash inventory_management.sh list_inventory "gem" 3 "log" 2 "rock" 1
    assert_success
    assert_line "gem: 3"
    assert_line "log: 2"
    assert_line "rock: 1"
    assert_equal "${#lines[@]}" 3
}

# bats test_tags=task:5
@test "list_inventory handles keys and values with spaces and glob characters" {
    run bash inventory_management.sh list_inventory "blue gem" "in   stock" "*" "*"
    assert_success
    assert_line "blue gem: in   stock"
    assert_line "*: *"
    assert_equal "${#lines[@]}" 2
}

# bats test_tags=task:5
@test "list_inventory with empty inventory prints nothing" {
    run bash inventory_management.sh list_inventory
    assert_success
    assert_output ""
}
