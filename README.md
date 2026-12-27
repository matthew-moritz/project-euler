# Project Euler

Solutions to [Project Euler](https://projecteuler.net/) problems.
Written in Blood, C#, F#, Python, and Scheme.

[![Profile](https://projecteuler.net/profile/m.moritz.png)](https://projecteuler.net/)

## Layout

    src/
      blood/       Blood solutions (.blood) and package.blood
      csharp/      C# script solutions (.csx)
      fsharp/      F# script solutions (.fsx)
      python/      Python solutions (.py)
      scheme/      Scheme solutions (.scm)
      resources/   Input data files

Each file starts with the problem statement as a comment.

File names hold the problem number. C# files use PascalCase, for example
`Problem001.csx`. The other languages use a hyphen, for example
`problem-001.fsx`.

## Progress

| Language | Problems solved |
|----------|-----------------|
| Blood    | 1               |
| C#       | 1&ndash;23      |
| F#       | 1&ndash;18, 61  |
| Python   | 51, 686         |
| Scheme   | 1&ndash;4       |

## Running a solution

### Blood (`.blood`)

Install [Blood](https://github.com/anomalyco/blood) and Clang, then run
these commands from `src/blood`.

Run one problem through its test and print the answer:

    blood test -k p001 --show-output

Or run a file that has a `main` function:

    blood run problem-001.blood

`blood test` on its own runs every problem.

Each file uses its own namespace and prints its answer from a test:

```blood
namespace euler.p001

fn solve() -> u64 {
    // ...
}

test "p001 solution" {
    let _ = dbg(solve())
}
```

- `-k p001` selects the tests with `p001` in their name.
- `dbg` prints the value, and `--show-output` shows it when the test passes.
- A test cannot return a value, so `let _ =` discards it.
- `main` is optional. It is only needed for `blood run`.

### C# (`.csx`)

1. Install [dotnet-script](https://github.com/filipw/dotnet-script):

       dotnet tool install -g dotnet-script

2. Run a file:

       dotnet script src/csharp/Problem001.csx

### F# (`.fsx`)

Install the [.NET SDK](https://dotnet.microsoft.com/download), then run:

    dotnet fsi src/fsharp/problem-001.fsx

Note: some F# files return a value but do not print it. Open the file in
F# Interactive to see the result, or add a `printfn` line.

### Python (`.py`)

Needs Python 3.

    python src/python/problem-051.py

### Scheme (`.scm`)

Tested with [Chez Scheme](https://cisco.github.io/ChezScheme/).

    scheme --script src/scheme/problem-001.scm

## Spoiler warning

These files contain answers. Solve the problems yourself first.

Project Euler also asks people not to publish solutions for problems
above 100 in a form that search engines can index.

## License

MIT. See [LICENSE](LICENSE).
