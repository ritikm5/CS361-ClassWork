val integerExample = 3;
val arithmeticExample = 3 + 2;
val realExample = Math.sqrt 2.0;
val booleanExample = not true;

val conjunctionExample = true andalso false;
val disjunctionExample = true orelse false;
val stringExample = "nine";
val three = 3;

val five = 3 + 2;
val threePlusFive = three + five;

fun f (x : real, y : real) = x * x + y + 1.5;
fun double (x : int) = 2 * x;

fun max (x : int, y : int, z : int) =
    if x > y andalso x > z then x
    else if y > z then y
    else z;

fun factorial (x : int) =
    if x = 0 then 1
    else x * factorial (x - 1);

fun gcd (m : int, n : int) : int =
    if m = n then n
    else if m > n then gcd (m - n, n)
    else gcd (m, n - m);

val t1 = (1, 2, 3);
val t2 = (4, (5.0, 6));
val t3 = (7, 8.0, "nine");
val tupleFirst = #1 t1;

val tupleNested = #2 (#2 t2);
val tupleThird = #3 t3;
val integerList = [1, 2, 3];
val booleanList = [true, false, true];

val nestedIntegerList = [[1, 2, 3], [4, 5], [6]];
val emptyList = [];
val singletonByCons = 5 :: [];
val consExample = 1 :: [2, 3];

val listEqualityExample = ([1, 2, 3] = [1, 2, 3]);
val listHead = hd [1, 2, 3];
val listTail = tl [1, 2, 3];


fun concat (x, y) =
    if x = [] then y
    else hd x :: concat (tl x, y);

fun length (items) =
    if items = nil then 0
    else 1 + length (tl items);

fun doubleall (items : int list) =
    if items = [] then []
    else (2 * hd items) :: doubleall (tl items);

fun reverse (items) =
    if items = nil then nil
    else reverse (tl items) @ [hd items];

fun reverse1 (nil) = nil
  | reverse1 (head :: tail) = reverse1 tail @ [head];

fun apply (f, items) =
    if items = [] then []
    else f (hd items) :: apply (f, tl items);

fun square (x : int) = x * x;

fun fact 0 = 1
  | fact n = n * fact (n - 1);


fun exp (x : int, 0) = 1
  | exp (x, y) = x * exp (x, y - 1);

fun exp1 (x : int) 0 = 1
  | exp1 x y = x * exp1 x (y - 1);

datatype Nat = Zero | Suc of Nat;

fun plus n Zero = n
  | plus n (Suc p) = Suc (plus n p);

fun times n Zero = Zero
  | times n (Suc p) = plus (times n p) n;

fun natint Zero = 0
  | natint (Suc n) = natint n + 1;

fun intnat 0 = Zero
  | intnat n = Suc (intnat (n - 1));


datatype 'a BinaryTree =
    btempty
  | bt of 'a * 'a BinaryTree * 'a BinaryTree;

val Tree =
    bt (2, btempty,
        bt (3, btempty,
            bt (7,
                bt (6, bt (5, btempty, btempty), btempty),
                bt (8, btempty, btempty))));

val Tree1 = bt (3, btempty, btempty);
val Tree2 = bt (5, bt (1, btempty, btempty), btempty);
val Tree3 = bt (7, bt (4, btempty, btempty), bt (12, btempty, btempty));

val Expression =
    bt ("+",
        bt ("*",
            bt ("+",
                bt ("2", btempty, btempty),
                bt ("5", btempty, btempty)),
            bt ("*",
                bt ("3", btempty, btempty),
                bt ("4", btempty, btempty))),
        bt ("*",
            bt ("1", btempty, btempty),
            bt ("6", btempty, btempty)));

val Tree4 =
    bt ("*",
        bt ("/",
            bt ("-", bt ("7", btempty, btempty),
                     bt ("a", btempty, btempty)),
            bt ("5", btempty, btempty)),
        bt ("exp",
            bt ("+", bt ("a", btempty, btempty),
                     bt ("b", btempty, btempty)),
            bt ("3", btempty, btempty)));


fun lookup (btempty, _) = false
  | lookup (bt (root : int, left, right), x : int) =
        if x = root then true
        else if x <= root then lookup (left, x)
        else lookup (right, x);

fun inorder btempty = []
  | inorder (bt (root, left, right)) =
        inorder left @ (root :: inorder right);

fun preorder btempty = []
  | preorder (bt (root, left, right)) =
        root :: (preorder left @ preorder right);

fun postorder btempty = []
  | postorder (bt (root, left, right)) =
        (postorder left @ postorder right) @ [root];

fun leftSubtree btempty = btempty
  | leftSubtree (bt (_, left, _)) = left;

fun rightSubtree btempty = btempty
  | rightSubtree (bt (_, _, right)) = right;

exception EmptyTreeLabel;

fun label btempty = raise EmptyTreeLabel
  | label (bt (value, _, _)) = value;
