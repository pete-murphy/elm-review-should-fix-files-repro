module ShouldFixFilesRepro exposing (rule)

{-| A minimal project rule used to reproduce `shouldFixFiles` behaviour for extra files.

It looks for an extra file named `example.json` and reports an error (with a fix)
whenever its content is not exactly `[]`.

The fix replaces the whole content of `example.json` by `[]` (with **no**
trailing newline). In the tests, we will intentionally expect `[]\n` using
`Review.Test.shouldFixFiles`, which should fail but currently passes because
`shouldFixFiles` ignores some trailing whitespace differences.

@docs rule

-}

import Dict exposing (Dict)
import Elm.Syntax.Range exposing (Range)
import Review.FilePattern as FilePattern
import Review.Fix as Fix
import Review.Rule as Rule exposing (Rule)


type alias ProjectContext =
    {}


rule : Rule
rule =
    Rule.newProjectRuleSchema "ShouldFixFilesRepro" initialProjectContext
        |> Rule.withExtraFilesProjectVisitor extraFilesVisitor [ FilePattern.include "example.json" ]
        |> Rule.fromProjectRuleSchema


initialProjectContext : ProjectContext
initialProjectContext =
    {}


extraFilesVisitor :
    Dict String { fileKey : Rule.ExtraFileKey, content : String }
    -> ProjectContext
    -> ( List (Rule.Error { useErrorForModule : () }), ProjectContext )
extraFilesVisitor files context =
    case Dict.get "example.json" files of
        Just { fileKey, content } ->
            if content == "[]" then
                ( [], context )

            else
                let
                    fixes =
                        [ Fix.replaceRangeBy (fullRange content) "[]" ]
                in
                ( [ Rule.errorForExtraFileWithFix
                        fileKey
                        { message = "example.json is not formatted as expected"
                        , details =
                            [ "This contrived rule expects example.json to contain exactly \"[]\"." ]
                        }
                        firstPositionRange
                        fixes
                  ]
                , context
                )

        Nothing ->
            ( [], context )


firstPositionRange : Range
firstPositionRange =
    { start = { row = 1, column = 1 }
    , end = { row = 1, column = 2 }
    }


fullRange : String -> Range
fullRange content =
    let
        lines =
            String.lines content

        lastRow =
            max 1 (List.length lines)

        lastLineLength =
            case List.reverse lines of
                line :: _ ->
                    String.length line + 1

                [] ->
                    1
    in
    { start = { row = 1, column = 1 }
    , end = { row = lastRow, column = lastLineLength }
    }
