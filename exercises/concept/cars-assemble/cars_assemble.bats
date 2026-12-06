#!/usr/bin/env bats
load bats-extra

# bats test_tags=task:1
test_success_rate_when_the_line_is_off() { # @test
    run bash cars_assemble.sh success-rate 0

    assert_success
    assert_output '100'
}

# bats test_tags=task:1
test_success_rate_at_speed_4() { # @test
    run bash cars_assemble.sh success-rate 4

    assert_success
    assert_output '100'
}

# bats test_tags=task:1
test_success_rate_at_speed_5() { # @test
    run bash cars_assemble.sh success-rate 5

    assert_success
    assert_output '90'
}

# bats test_tags=task:1
test_success_rate_at_speed_8() { # @test
    run bash cars_assemble.sh success-rate 8

    assert_success
    assert_output '90'
}

# bats test_tags=task:1
test_success_rate_at_speed_9() { # @test
    run bash cars_assemble.sh success-rate 9

    assert_success
    assert_output '80'
}

# bats test_tags=task:1
test_success_rate_at_speed_10() { # @test
    run bash cars_assemble.sh success-rate 10

    assert_success
    assert_output '77'
}

# bats test_tags=task:2
test_production_when_the_line_is_off() { # @test
    run bash cars_assemble.sh production 0

    assert_success
    assert_output '0'
}

# bats test_tags=task:2
test_production_at_speed_4() { # @test
    run bash cars_assemble.sh production 4

    assert_success
    assert_output '884'
}

# bats test_tags=task:2
test_production_at_top_speed() { # @test
    run bash cars_assemble.sh production 10

    assert_success
    assert_output '2210'
}

# bats test_tags=task:3
test_working_cars_when_none_are_faulty() { # @test
    run bash cars_assemble.sh working 4 100

    assert_success
    assert_output '884'
}

# bats test_tags=task:3
test_working_cars_are_rounded_down() { # @test
    run bash cars_assemble.sh working 5 90

    assert_success
    assert_output '994'
}

# bats test_tags=task:3
test_working_cars_at_top_speed() { # @test
    run bash cars_assemble.sh working 10 77

    assert_success
    assert_output '1701'
}

# bats test_tags=task:3
test_working_cars_when_the_line_is_off() { # @test
    run bash cars_assemble.sh working 0 100

    assert_success
    assert_output '0'
}

# bats test_tags=task:4
test_working_cars_per_minute_at_speed_1() { # @test
    run bash cars_assemble.sh per-minute 1 100

    assert_success
    assert_output '3'
}

# bats test_tags=task:4
test_working_cars_per_minute_at_speed_5() { # @test
    run bash cars_assemble.sh per-minute 5 90

    assert_success
    assert_output '16'
}

# bats test_tags=task:4
test_working_cars_per_minute_at_top_speed() { # @test
    run bash cars_assemble.sh per-minute 10 77

    assert_success
    assert_output '28'
}

# bats test_tags=task:4
test_working_cars_per_minute_when_the_line_is_off() { # @test
    run bash cars_assemble.sh per-minute 0 100

    assert_success
    assert_output '0'
}

# bats test_tags=task:5
test_shipping_with_cars_left_over() { # @test
    run bash cars_assemble.sh shipping 994 150

    assert_success
    assert_output '6 94'
}

# bats test_tags=task:5
test_shipping_with_no_cars_left_over() { # @test
    run bash cars_assemble.sh shipping 600 150

    assert_success
    assert_output '4 0'
}

# bats test_tags=task:5
test_shipping_less_than_one_full_train() { # @test
    run bash cars_assemble.sh shipping 94 150

    assert_success
    assert_output '0 94'
}

# bats test_tags=task:6
test_factory_before_any_expansion() { # @test
    run bash cars_assemble.sh expanded 4 0

    assert_success
    assert_output '884'
}

# bats test_tags=task:6
test_factory_after_one_expansion() { # @test
    run bash cars_assemble.sh expanded 4 1

    assert_success
    assert_output '1768'
}

# bats test_tags=task:6
test_factory_after_three_expansions() { # @test
    run bash cars_assemble.sh expanded 4 3

    assert_success
    assert_output '7072'
}

# bats test_tags=task:6
test_factory_at_top_speed_after_five_expansions() { # @test
    run bash cars_assemble.sh expanded 10 5

    assert_success
    assert_output '70720'
}
