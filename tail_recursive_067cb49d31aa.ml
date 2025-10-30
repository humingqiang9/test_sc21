(* Tail recursive factorial function in OCaml *)
let factorial n =
  let rec factorial_aux n acc =
    if n <= 1 then
      acc
    else
      factorial_aux (n - 1) (n * acc)
  in
  factorial_aux n 1

(* Example usage *)
let () =
  print_int (factorial 5);
  print_newline ();
  print_int (factorial 0);
  print_newline ();
  print_int (factorial 10);
  print_newline ()