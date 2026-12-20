#!/usr/bin/env bats
load bats-extra

# bats test_tags=task:1
@test "default order with no options" {
    run bash coffee_order.sh
    assert_success
    assert_output "Order: hot regular medium coffee"
}

# bats test_tags=task:1
@test "iced flag" {
    run bash coffee_order.sh -i
    assert_success
    assert_output "Order: iced regular medium coffee"
}

# bats test_tags=task:1
@test "decaf flag" {
    run bash coffee_order.sh -d
    assert_success
    assert_output "Order: hot decaf medium coffee"
}

# bats test_tags=task:1
@test "separate iced and decaf flags" {
    run bash coffee_order.sh -i -d
    assert_success
    assert_output "Order: iced decaf medium coffee"
}

# bats test_tags=task:1
@test "bundled iced and decaf flags" {
    run bash coffee_order.sh -id
    assert_success
    assert_output "Order: iced decaf medium coffee"
}

# bats test_tags=task:2
@test "size option with separate argument" {
    run bash coffee_order.sh -s large
    assert_success
    assert_output "Order: hot regular large coffee"
}

# bats test_tags=task:2
@test "size option with attached argument" {
    run bash coffee_order.sh -ssmall
    assert_success
    assert_output "Order: hot regular small coffee"
}

# bats test_tags=task:2
@test "size and milk options" {
    run bash coffee_order.sh -s small -m oat
    assert_success
    assert_output "Order: hot regular small coffee with oat milk"
}

# bats test_tags=task:2
@test "bundled flag followed by option with attached argument" {
    run bash coffee_order.sh -imoat
    assert_success
    assert_output "Order: iced regular medium coffee with oat milk"
}

# bats test_tags=task:2
@test "option argument with spaces" {
    run bash coffee_order.sh -m "brown sugar oat"
    assert_success
    assert_output "Order: hot regular medium coffee with brown sugar oat milk"
}

# bats test_tags=task:2
@test "repeated size option uses the last value" {
    run bash coffee_order.sh -s small -s large
    assert_success
    assert_output "Order: hot regular large coffee"
}

# bats test_tags=task:2
@test "empty milk argument omits milk" {
    run bash coffee_order.sh -m ""
    assert_success
    assert_output "Order: hot regular medium coffee"
}

# bats test_tags=task:3
@test "single positional argument drink name" {
    run bash coffee_order.sh -i latte
    assert_success
    assert_output "Order: iced regular medium latte"
}

# bats test_tags=task:3
@test "multiple positional arguments drink name" {
    run bash coffee_order.sh -s large -m almond flat white
    assert_success
    assert_output "Order: hot regular large flat white with almond milk"
}

# bats test_tags=task:3
@test "double dash stops option parsing" {
    run bash coffee_order.sh -d -- -special latte
    assert_success
    assert_output "Order: hot decaf medium -special latte"
}

# bats test_tags=task:3
@test "flags after drink name are kept as positional arguments" {
    run bash coffee_order.sh espresso -i
    assert_success
    assert_output "Order: hot regular medium espresso -i"
}

# bats test_tags=task:3
@test "glob characters in drink name are preserved" {
    run bash coffee_order.sh "chai *"
    assert_success
    assert_output "Order: hot regular medium chai *"
}

# bats test_tags=task:4
@test "unknown option fails with error message" {
    run bash coffee_order.sh -z
    assert_failure
    assert_output --partial "Error: unknown option -z"
}

# bats test_tags=task:4
@test "unknown option writes error to stderr" {
    run bash -c 'bash coffee_order.sh -z >/dev/null'
    assert_failure
    assert_output --partial "Error: unknown option -z"
}

# bats test_tags=task:4
@test "missing size argument fails with error message" {
    run bash coffee_order.sh -s
    assert_failure
    assert_output --partial "Error: option -s requires an argument"
}

# bats test_tags=task:4
@test "missing milk argument writes error to stderr" {
    run bash -c 'bash coffee_order.sh -i -m >/dev/null'
    assert_failure
    assert_output --partial "Error: option -m requires an argument"
}

# bats test_tags=task:5
@test "help flag prints usage and exits zero" {
    run bash coffee_order.sh -h
    assert_success
    assert_output "$(cat <<'EOF'
Usage: coffee_order.sh [-h] [-i] [-d] [-s SIZE] [-m MILK] [--] [DRINK...]

Options:
  -h        Show this help message and exit
  -i        Make the drink iced
  -d        Use decaf coffee
  -s SIZE   Set the cup size (default: medium)
  -m MILK   Add milk of the specified type
EOF
)"
}

# bats test_tags=task:5
@test "help flag takes precedence over other options" {
    run bash coffee_order.sh -i -s large -h
    assert_success
    assert_output --partial "Usage: coffee_order.sh"
}

# bats test_tags=task:5
@test "help flag writes to stdout" {
    run bash -c 'bash coffee_order.sh -h 2>/dev/null'
    assert_success
    assert_output --partial "Usage: coffee_order.sh"
}
