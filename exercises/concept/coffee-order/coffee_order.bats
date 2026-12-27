#!/usr/bin/env bats
load bats-extra

# bats test_tags=task:1
test_default_order_with_no_options() { # @test
    run bash coffee_order.sh
    assert_success
    assert_output "Order: hot regular medium coffee"
}

# bats test_tags=task:1
test_iced_flag() { # @test
    run bash coffee_order.sh -i
    assert_success
    assert_output "Order: iced regular medium coffee"
}

# bats test_tags=task:1
test_decaf_flag() { # @test
    run bash coffee_order.sh -d
    assert_success
    assert_output "Order: hot decaf medium coffee"
}

# bats test_tags=task:1
test_separate_iced_and_decaf_flags() { # @test
    run bash coffee_order.sh -i -d
    assert_success
    assert_output "Order: iced decaf medium coffee"
}

# bats test_tags=task:1
test_bundled_iced_and_decaf_flags() { # @test
    run bash coffee_order.sh -id
    assert_success
    assert_output "Order: iced decaf medium coffee"
}

# bats test_tags=task:2
test_size_option_with_separate_argument() { # @test
    run bash coffee_order.sh -s large
    assert_success
    assert_output "Order: hot regular large coffee"
}

# bats test_tags=task:2
test_size_option_with_attached_argument() { # @test
    run bash coffee_order.sh -ssmall
    assert_success
    assert_output "Order: hot regular small coffee"
}

# bats test_tags=task:2
test_size_and_milk_options() { # @test
    run bash coffee_order.sh -s small -m oat
    assert_success
    assert_output "Order: hot regular small coffee with oat milk"
}

# bats test_tags=task:2
test_bundled_flag_followed_by_option_with_attached_argument() { # @test
    run bash coffee_order.sh -imoat
    assert_success
    assert_output "Order: iced regular medium coffee with oat milk"
}

# bats test_tags=task:2
test_option_argument_with_spaces() { # @test
    run bash coffee_order.sh -m "brown sugar oat"
    assert_success
    assert_output "Order: hot regular medium coffee with brown sugar oat milk"
}

# bats test_tags=task:2
test_repeated_size_option_uses_the_last_value() { # @test
    run bash coffee_order.sh -s small -s large
    assert_success
    assert_output "Order: hot regular large coffee"
}

# bats test_tags=task:2
test_empty_milk_argument_omits_milk() { # @test
    run bash coffee_order.sh -m ""
    assert_success
    assert_output "Order: hot regular medium coffee"
}

# bats test_tags=task:3
test_single_positional_argument_drink_name() { # @test
    run bash coffee_order.sh -i latte
    assert_success
    assert_output "Order: iced regular medium latte"
}

# bats test_tags=task:3
test_multiple_positional_arguments_drink_name() { # @test
    run bash coffee_order.sh -s large -m almond flat white
    assert_success
    assert_output "Order: hot regular large flat white with almond milk"
}

# bats test_tags=task:3
test_double_dash_stops_option_parsing() { # @test
    run bash coffee_order.sh -d -- -special latte
    assert_success
    assert_output "Order: hot decaf medium -special latte"
}

# bats test_tags=task:3
test_flags_after_drink_name_are_kept_as_positional_arguments() { # @test
    run bash coffee_order.sh espresso -i
    assert_success
    assert_output "Order: hot regular medium espresso -i"
}

# bats test_tags=task:3
test_glob_characters_in_drink_name_are_preserved() { # @test
    run bash coffee_order.sh "chai *"
    assert_success
    assert_output "Order: hot regular medium chai *"
}

# bats test_tags=task:4
test_unknown_option_fails_with_error_message() { # @test
    run bash coffee_order.sh -z
    assert_failure
    assert_output --partial "Error: unknown option -z"
}

# bats test_tags=task:4
test_unknown_option_writes_error_to_stderr() { # @test
    run bash -c 'bash coffee_order.sh -z >/dev/null'
    assert_failure
    assert_output --partial "Error: unknown option -z"
}

# bats test_tags=task:4
test_missing_size_argument_fails_with_error_message() { # @test
    run bash coffee_order.sh -s
    assert_failure
    assert_output --partial "Error: option -s requires an argument"
}

# bats test_tags=task:4
test_missing_milk_argument_writes_error_to_stderr() { # @test
    run bash -c 'bash coffee_order.sh -i -m >/dev/null'
    assert_failure
    assert_output --partial "Error: option -m requires an argument"
}

# bats test_tags=task:5
test_help_flag_prints_usage_and_exits_zero() { # @test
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
test_help_flag_takes_precedence_over_other_options() { # @test
    run bash coffee_order.sh -i -s large -h
    assert_success
    assert_output --partial "Usage: coffee_order.sh"
}

# bats test_tags=task:5
test_help_flag_writes_to_stdout() { # @test
    run bash -c 'bash coffee_order.sh -h 2>/dev/null'
    assert_success
    assert_output --partial "Usage: coffee_order.sh"
}
