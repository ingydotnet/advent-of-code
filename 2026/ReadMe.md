# Advent of Code 2026

Solutions are written in YAMLScript.
Makes installs the `ys` interpreter on the first run.

## Starting a day

Run `make 02` from this directory or from an existing day directory.
Targets `02` through `24` create the day directory, link the shared Makefile,
and add starter YAMLScript files and empty answer files for both parts.
Setup downloads the puzzle README when available and copies a Part 1 example
when the page has a single code block.
If the example file is empty, copy the example input from the README.
Rerun setup to fetch a puzzle that was unavailable on the first run.
Existing files stay in place.

## Running solutions

Run these commands from a day directory such as [`01`](01/ReadMe.md):

```sh
make part1-example
make part1-real
make part2-example
make part2-real
```

Each day links its `Makefile` to `../Makefile` and stores its solutions as
`part1.ys` and `part2.ys`.
The example targets use `example.txt` by default.
Use `example1.txt` or `example2.txt` for a part-specific example.
Running `make` in a day directory runs `part1-example`.
To check the example output against `part1.txt` and `part2.txt`, run `make test`.
Tests skip empty answer files.
From the year directory, run `make test day=01`.

## Personal input

Put your GitHub username and Advent of Code session cookie in `credentials`
in this directory:

```sh
AOC_USER=ingydotnet
AOC_SESSION=your-session-cookie
```

Both real targets share the same download, cached in the day directory as
`input.txt`.
Git ignores the credentials file and downloaded inputs.

## Submitting answers

Run `make part1-submit answer=YOUR_ANSWER` or
`make part2-submit answer=YOUR_ANSWER` from the day directory.
Each invocation sends one submission using `credentials` and prints the
response from Advent of Code.

## Puzzle text

Run `make readme` from a day directory to regenerate its `ReadMe.md` from the
Advent of Code puzzle page.
The target uses `credentials` to include any unlocked parts and puzzle answers
shown on the page.
