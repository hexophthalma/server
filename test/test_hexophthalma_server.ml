let lib_name = "hexophthalma_server"
let suite_name = "tests"

let test_xdd () =
  Alcotest.check' Alcotest.string ~msg:"xdd is xdd" ~expected:"xdd" ~actual:"xdd"
;;

let test_suite = [ Alcotest.test "xdd" test_xdd ]
let () = Alcotest.run lib_name [ Alcotest.suite suite_name test_suite ]
