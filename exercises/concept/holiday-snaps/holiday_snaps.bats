#!/usr/bin/env bats
load bats-extra

# Task 1: Find the title of a photo

# bats test_tags=task:1
test_title_removes_the_directories_and_the_extension() { # @test
    run bash holiday_snaps.sh title /home/sam/photos/beach.jpg
    assert_success
    assert_output "beach"
}

# bats test_tags=task:1
test_title_removes_only_the_last_extension() { # @test
    run bash holiday_snaps.sh title "/home/sam/st. ives/harbour.at.dusk.png"
    assert_success
    assert_output "harbour.at.dusk"
}

# bats test_tags=task:1
test_title_of_a_file_without_directories_or_extension() { # @test
    run bash holiday_snaps.sh title "sunset"
    assert_success
    assert_output "sunset"
}

# bats test_tags=task:1
test_title_ignores_dots_in_directory_names() { # @test
    run bash holiday_snaps.sh title "/home/sam/st. ives/harbour"
    assert_success
    assert_output "harbour"
}

# bats test_tags=task:1
test_title_keeps_repeated_spaces_and_glob_characters() { # @test
    run bash holiday_snaps.sh title "/photos/me  and *.jpg"
    assert_success
    assert_output "me  and *"
}

# Task 2: Tidy up a file name

# bats test_tags=task:2
test_tidy_changes_the_name_to_lowercase() { # @test
    run bash holiday_snaps.sh tidy "HARBOUR.PNG"
    assert_success
    assert_output "harbour.png"
}

# bats test_tags=task:2
test_tidy_replaces_every_space_with_an_underscore() { # @test
    run bash holiday_snaps.sh tidy "Fish And  Chips.png"
    assert_success
    assert_output "fish_and__chips.png"
}

# bats test_tags=task:2
test_tidy_shortens_the_jpeg_extension() { # @test
    run bash holiday_snaps.sh tidy "Beach Day.JPEG"
    assert_success
    assert_output "beach_day.jpg"
}

# bats test_tags=task:2
test_tidy_changes_jpeg_only_at_the_end() { # @test
    run bash holiday_snaps.sh tidy "my.jpeg.notes.txt"
    assert_success
    assert_output "my.jpeg.notes.txt"
}

# bats test_tags=task:2
test_tidy_leaves_jpeg_without_a_dot() { # @test
    run bash holiday_snaps.sh tidy "My Jpeg"
    assert_success
    assert_output "my_jpeg"
}

# bats test_tags=task:2
test_tidy_keeps_glob_characters() { # @test
    run bash holiday_snaps.sh tidy "HOLIDAY *"
    assert_success
    assert_output "holiday_*"
}

# Task 3: Find when a photo was taken

# bats test_tags=task:3
test_taken_prints_the_date_with_dashes() { # @test
    run bash holiday_snaps.sh taken IMG_20250714_0042.jpg
    assert_success
    assert_output "2025-07-14"
}

# bats test_tags=task:3
test_taken_prints_another_date() { # @test
    run bash holiday_snaps.sh taken IMG_19991231_9.jpg
    assert_success
    assert_output "1999-12-31"
}

# bats test_tags=task:3
test_taken_reports_a_date_that_is_too_short() { # @test
    run bash holiday_snaps.sh taken IMG_0_0042.jpg
    assert_success
    assert_output "unknown date"
}

# bats test_tags=task:3
test_taken_reports_a_date_that_is_too_long() { # @test
    run bash holiday_snaps.sh taken IMG_202507140930_0042.jpg
    assert_success
    assert_output "unknown date"
}

# bats test_tags=task:3
test_taken_reports_a_date_one_character_short() { # @test
    run bash holiday_snaps.sh taken IMG_2025714_0042.jpg
    assert_success
    assert_output "unknown date"
}

# bats test_tags=task:3
test_taken_reports_a_date_one_character_long() { # @test
    run bash holiday_snaps.sh taken IMG_202507140_0042.jpg
    assert_success
    assert_output "unknown date"
}

# Task 4: Write a caption

# bats test_tags=task:4
test_caption_with_a_place_and_a_year() { # @test
    run bash holiday_snaps.sh caption "lake District" 2025
    assert_success
    assert_output "Lake District (2025)"
}

# bats test_tags=task:4
test_caption_without_a_year() { # @test
    run bash holiday_snaps.sh caption cornwall
    assert_success
    assert_output "Cornwall"
}

# bats test_tags=task:4
test_caption_without_any_arguments() { # @test
    run bash holiday_snaps.sh caption
    assert_success
    assert_output "Unknown place"
}

# bats test_tags=task:4
test_caption_with_empty_arguments() { # @test
    run bash holiday_snaps.sh caption "" ""
    assert_success
    assert_output "Unknown place"
}

# bats test_tags=task:4
test_caption_with_only_a_year() { # @test
    run bash holiday_snaps.sh caption "" 2025
    assert_success
    assert_output "Unknown place (2025)"
}

# bats test_tags=task:4
test_caption_keeps_repeated_spaces_and_glob_characters() { # @test
    run bash holiday_snaps.sh caption "me  and *"
    assert_success
    assert_output "Me  and *"
}

# Task 5: Remove a tag

# bats test_tags=task:5
test_untag_removes_the_tag_from_the_start() { # @test
    run bash holiday_snaps.sh untag "copy of " "copy of pier.jpg"
    assert_success
    assert_output "pier.jpg"
}

# bats test_tags=task:5
test_untag_treats_square_brackets_literally() { # @test
    run bash holiday_snaps.sh untag "[edit] " "[edit] sunset.jpg"
    assert_success
    assert_output "sunset.jpg"

    run bash holiday_snaps.sh untag "[edit]" "eel.jpg"
    assert_success
    assert_output "eel.jpg"
}

# bats test_tags=task:5
test_untag_treats_an_asterisk_literally() { # @test
    run bash holiday_snaps.sh untag "*" "**stars**.jpg"
    assert_success
    assert_output "*stars**.jpg"
}

# bats test_tags=task:5
test_untag_leaves_a_tag_that_is_not_at_the_start() { # @test
    run bash holiday_snaps.sh untag "copy of " "a copy of pier.jpg"
    assert_success
    assert_output "a copy of pier.jpg"
}

# bats test_tags=task:5
test_untag_keeps_repeated_spaces_and_glob_characters() { # @test
    run bash holiday_snaps.sh untag "copy of " "copy of me  and *.jpg"
    assert_success
    assert_output "me  and *.jpg"
}

# Task 6: Put a photo in an album

# bats test_tags=task:6
test_store_prints_the_path_in_the_album() { # @test
    run bash holiday_snaps.sh store "summer trip" "beach day.jpg"
    assert_success
    assert_output "summer trip/beach day.jpg"
}

# bats test_tags=task:6
test_store_fails_when_the_album_name_is_empty() { # @test
    run bash holiday_snaps.sh store "" beach.jpg
    assert_failure
    assert_output --partial "missing album name"
}

# bats test_tags=task:6
test_store_fails_without_any_arguments() { # @test
    run bash holiday_snaps.sh store
    assert_failure
    assert_output --partial "missing album name"
}

# bats test_tags=task:6
test_store_keeps_repeated_spaces_and_glob_characters() { # @test
    run bash holiday_snaps.sh store "me  and *" "us  and *.jpg"
    assert_success
    assert_output "me  and */us  and *.jpg"
}
