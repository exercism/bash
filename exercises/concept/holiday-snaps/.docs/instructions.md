# Instructions

You are back from your holiday with a camera full of photos, and their names are a mess.
You want a script to help you sort them out.

You have six tasks, and they all belong to the same script.
The first argument names the task to perform, and the remaining arguments are the data for that task.
The script you are given already runs the right part of the code for each task, so you only need to fill in each part.

The tasks work only with names: no files are read, renamed or moved.

## 1. Find the title of a photo

The argument is the path of a photo.
Print the file name without its directories and without its extension.
The extension is the last dot and everything after it.
A file name may have no extension.

```console
$ bash holiday_snaps.sh title "/home/sam/st. ives/harbour.at.dusk.png"
harbour.at.dusk
```

## 2. Tidy up a file name

The argument is a file name.
Print it with these changes:

- all letters are lowercase,
- every space is replaced by an underscore, and
- the extension `.jpeg` at the end of the name becomes `.jpg`.

```console
$ bash holiday_snaps.sh tidy "Beach Day.JPEG"
beach_day.jpg
```

## 3. Find when a photo was taken

The camera names each photo `IMG_<date>_<number>.jpg`, where the date is written as year, month and day, such as `20250714`.

Print the date with dashes between the year, month and day.
When the camera's clock is not set, it writes a date of the wrong length.
If the date is not exactly eight characters long, print `unknown date`.

```console
$ bash holiday_snaps.sh taken IMG_20250714_0042.jpg
2025-07-14

$ bash holiday_snaps.sh taken IMG_0_0042.jpg
unknown date
```

## 4. Write a caption

The arguments are the place and the year.
Both are optional, and an empty argument means the same as a missing one.

Print the place with its first letter in uppercase.
If there is no place, use `unknown place`.
If there is a year, add a space and the year in parentheses.

```console
$ bash holiday_snaps.sh caption "lake District" 2025
Lake District (2025)

$ bash holiday_snaps.sh caption cornwall
Cornwall

$ bash holiday_snaps.sh caption "" 2025
Unknown place (2025)
```

## 5. Remove a tag

Your photo editor adds a tag, such as `[edit] `, to the start of some file names.

The arguments are a tag and a file name.
Print the file name with the tag removed from its start.
If the name does not start with the tag, print it unchanged.
The tag is ordinary text: characters such as `*` and `[` have no special meaning.

```console
$ bash holiday_snaps.sh untag "[edit] " "[edit] sunset.jpg"
sunset.jpg
```

## 6. Put a photo in an album

The arguments are the name of an album and a file name.
Print the album name, a `/`, and the file name.

If the album name is missing or empty, the script must fail with an error message that contains `missing album name`.

```console
$ bash holiday_snaps.sh store "summer trip" "beach day.jpg"
summer trip/beach day.jpg

$ bash holiday_snaps.sh store "" beach.jpg
holiday_snaps.sh: line 41: 1: missing album name
```

The exact text before the message depends on how you write your script.
