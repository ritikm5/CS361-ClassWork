use "SlidesCode.sml";

val passed = ref 0;
val failed = ref 0;

fun check (name, condition) =
    if condition then
        (passed := !passed + 1; print ("PASS: " ^ name ^ "\n"))
    else
        (failed := !failed + 1;
         print ("FAIL: " ^ name ^ "\n");
         OS.Process.exit OS.Process.failure);

(* Tests for basics, primitive values, and ordinary functions. *)
val _ = check ("integer expression", integerExample = 3);
val _ = check ("arithmetic expression", arithmeticExample = 5);
val _ = check ("boolean negation", booleanExample = false);
val _ = check ("boolean conjunction", conjunctionExample = false);

val _ = check ("boolean disjunction", disjunctionExample = true);
val _ = check ("immutable value bindings", threePlusFive = 8);
val _ = check ("double", double 222 = 444);
val _ = check ("max: first argument", max (3, 2, 1) = 3);

val _ = check ("max: middle argument", max (1, 5, 2) = 5);
val _ = check ("max: last argument", max (1, 2, 7) = 7);
val _ = check ("factorial of zero", factorial 0 = 1);
val _ = check ("factorial of five", factorial 5 = 120);

val _ = check ("factorial of ten", factorial 10 = 3628800);
val _ = check ("pattern-matching factorial", fact 6 = 720);
val _ = check ("gcd example 12 and 30", gcd (12, 30) = 6);
val _ = check ("gcd example 125 and 56345", gcd (125, 56345) = 5);
val _ = check ("real function f", Real.abs (f (2.0, 3.0) - 8.5) < 0.000001);


(* Tests for tuples, lists, and builtin operations. *)
val _ = check ("tuple first component", tupleFirst = 1);
val _ = check ("nested tuple component", tupleNested = 6);
val _ = check ("tuple third component", tupleThird = "nine");
val _ = check ("head of list", listHead = 1);

val _ = check ("tail of list", listTail = [2, 3]);
val _ = check ("cons constructs list", consExample = [1, 2, 3]);
val _ = check ("list equality", listEqualityExample);


(* Tests for recursive list operations and higherorder functions. *)
val _ = check ("concat normal lists", concat ([1, 2], [3, 4, 5]) = [1, 2, 3, 4, 5]);
val _ = check ("concat empty left", concat ([], [1, 2]) = [1, 2]);
val _ = check ("concat empty right", concat ([1, 2], []) = [1, 2]);
val _ = check ("length nonempty", length [5, 4, 3, 2] = 4);

val _ = check ("length empty", length [] = 0);
val _ = check ("doubleall", doubleall [1, 3, 5, 7] = [2, 6, 10, 14]);
val _ = check ("doubleall empty", doubleall [] = []);
val _ = check ("reverse", reverse [1, 2, 3] = [3, 2, 1]);

val _ = check ("reverse empty", reverse [] = []);
val _ = check ("pattern reverse", reverse1 [1, 2, 3] = [3, 2, 1]);
val _ = check ("pattern reverse empty", reverse1 [] = []);
val reversedReals = reverse1 [1.5, 2.5];

val _ = check ("pattern reverse supports reals",
    Real.abs (hd reversedReals - 2.5) < 0.000001 andalso
    Real.abs (hd (tl reversedReals) - 1.5) < 0.000001);
val _ = check ("higher-order apply square", apply (square, [2, 3, 4]) = [4, 9, 16]);
val _ = check ("higher-order apply double", apply (double, [1, 3, 5, 7]) = [2, 6, 10, 14]);
val _ = check ("higher-order apply empty", apply (square, []) = []);

(* Tests for curried functions and the nat datatype. *)
val _ = check ("tupled exponentiation", exp (3, 4) = 81);
val _ = check ("tupled exponentiation zero", exp (7, 0) = 1);
val _ = check ("curried exponentiation", exp1 3 4 = 81);
val _ = check ("partial application", (exp1 10) 3 = 1000);

val _ = check ("plus two Peano naturals", natint (plus (intnat 1) (intnat 2)) = 3);
val _ = check ("times two Peano naturals", natint (times (intnat 3) (intnat 4)) = 12);
val _ = check ("Nat to int", natint (Suc (Suc (Suc Zero))) = 3);
val _ = check ("int to Nat", intnat 3 = Suc (Suc (Suc Zero)));

(* Tests for binary tree lookup, accessors, and all three traversals. *)
val _ = check ("BST lookup existing 6", lookup (Tree, 6));
val _ = check ("BST lookup missing 1", not (lookup (Tree, 1)));
val _ = check ("BST lookup missing 9", not (lookup (Tree, 9)));
val _ = check ("BST lookup existing 8", lookup (Tree, 8));

val _ = check ("lookup in empty tree", not (lookup (btempty, 6)));
val _ = check ("left subtree accessor", label (leftSubtree Tree2) = 1);
val _ = check ("left subtree of empty tree", leftSubtree btempty = btempty);
val _ = check ("right subtree of leaf", rightSubtree Tree1 = btempty);

val _ = check ("label accessor", label Tree1 = 3);
val _ = check ("label raises for empty tree",
    ((label btempty; false) handle EmptyTreeLabel => true));
val _ = check ("inorder empty tree", inorder btempty = []);
val _ = check ("preorder empty tree", preorder btempty = []);

val _ = check ("postorder empty tree", postorder btempty = []);
val _ = check ("inorder integer tree", inorder Tree = [2, 3, 5, 6, 7, 8]);
val _ = check ("preorder integer tree", preorder Tree = [2, 3, 7, 6, 5, 8]);
val _ = check ("postorder integer tree", postorder Tree = [5, 6, 8, 7, 3, 2]);

val _ = check ("inorder expression tree",
    inorder Expression = ["2", "+", "5", "*", "3", "*", "4", "+", "1", "*", "6"]);
val _ = check ("preorder expression tree",
    preorder Expression = ["+", "*", "+", "2", "5", "*", "3", "4", "*", "1", "6"]);
val _ = check ("postorder expression tree",
    postorder Expression = ["2", "5", "+", "3", "4", "*", "*", "1", "6", "*", "+"]);

print ("\nSML test summary: " ^ Int.toString (!passed) ^ " passed, " ^
       Int.toString (!failed) ^ " failed.\n");
OS.Process.exit (if !failed = 0 then OS.Process.success else OS.Process.failure);
