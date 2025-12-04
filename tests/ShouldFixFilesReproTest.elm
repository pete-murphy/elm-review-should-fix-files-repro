module ShouldFixFilesReproTest exposing (all)

import Dict
import Review.Project as Project exposing (Project)
import Review.Test
import ShouldFixFilesRepro exposing (rule)
import Test exposing (Test, describe, test)


all : Test
all =
    describe "ShouldFixFilesRepro"
        [ test "assert no newline in fixed extra file" <|
            \() ->
                let
                    project : Project
                    project =
                        Project.addExtraFiles
                            (Dict.fromList
                                [ ( "example.json", "[]\n" )
                                ]
                            )
                            Project.new
                in
                """module A exposing (a)
a = 1
"""
                    |> Review.Test.runWithProjectData project rule
                    |> Review.Test.expect
                        [ Review.Test.extraFileErrors "example.json"
                            [ Review.Test.error
                                { message = "example.json is not formatted as expected"
                                , details =
                                    [ "This contrived rule expects example.json to contain exactly \"[]\"." ]
                                , under = "["
                                }
                                |> Review.Test.shouldFixFiles
                                    [ ( "example.json", "[]" )
                                    ]
                            ]
                        ]
        , test "assert newline in fixed extra file" <|
            \() ->
                let
                    project : Project
                    project =
                        Project.addExtraFiles
                            (Dict.fromList
                                [ ( "example.json", "[]\n" )
                                ]
                            )
                            Project.new
                in
                """module A exposing (a)
a = 1
"""
                    |> Review.Test.runWithProjectData project rule
                    |> Review.Test.expect
                        [ Review.Test.extraFileErrors "example.json"
                            [ Review.Test.error
                                { message = "example.json is not formatted as expected"
                                , details =
                                    [ "This contrived rule expects example.json to contain exactly \"[]\"." ]
                                , under = "["
                                }
                                |> Review.Test.shouldFixFiles
                                    [ ( "example.json", "[]\n" )
                                    ]
                            ]
                        ]
        , test "assert many newlines in fixed extra file" <|
            \() ->
                let
                    project : Project
                    project =
                        Project.addExtraFiles
                            (Dict.fromList
                                [ ( "example.json", "[]\n" )
                                ]
                            )
                            Project.new
                in
                """module A exposing (a)
a = 1
"""
                    |> Review.Test.runWithProjectData project rule
                    |> Review.Test.expect
                        [ Review.Test.extraFileErrors "example.json"
                            [ Review.Test.error
                                { message = "example.json is not formatted as expected"
                                , details =
                                    [ "This contrived rule expects example.json to contain exactly \"[]\"." ]
                                , under = "["
                                }
                                |> Review.Test.shouldFixFiles
                                    [ ( "example.json", "[]\n\n\n\n" )
                                    ]
                            ]
                        ]
        ]
