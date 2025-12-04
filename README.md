# elm-review-should-fix-files-repro

Provides [`elm-review`](https://package.elm-lang.org/packages/jfmengels/elm-review/latest/) rules to REPLACEME.

## Provided rules

- [`ShouldFixFilesRepro`](https://package.elm-lang.org/packages/pete-murphy/elm-review-should-fix-files-repro/1.0.0/ShouldFixFilesRepro) - Reports REPLACEME.

## Configuration

```elm
module ReviewConfig exposing (config)

import ShouldFixFilesRepro
import Review.Rule exposing (Rule)

config : List Rule
config =
    [ ShouldFixFilesRepro.rule
    ]
```

## Try it out

You can try the example configuration above out by running the following command:

```bash
elm-review --template pete-murphy/elm-review-should-fix-files-repro/example
```
