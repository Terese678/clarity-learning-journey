 
;; title: clarity-basics-1
;; Day 1-Clarity: Booleans and read-Only functions
;; Day 2-clarity: not functions and Simple Operators
;; Day3 - Advanced Operators - exponents (pow), square-root (sqrti), modulo (mod), log 
;;            AND/OR functions
;; ;; Day 4: Strings & Concatenation of strings (or addition of strings)
;; Day 4b: Optionals Part 1 [some or none]
;; Day5: Optionals CONT'D - "is some" and "is none" & Parameters



;; Day 1
;;Booleans are true or false statements (> u3 u4). In the console, clarity will return "false"


;;
;; Let's check (view) for how true the statement below is by writing a read-only function.
;; 1. the keyword "define" stands for the function
;; 2. the "-read-only" stands for the type of the function, that is one for only reading inputed values, 
;; not making any editing
;; 3. "show-true-values" stands for the name of the function  
;;  In clarity, a public function is stated differently from a read-only or view function. 
;; That is a public function is on its own. A private
;; function is set apart on its own too. A read-only or view function is also set apart on its own

(define-read-only (show-true-values)
    true ;;this is the body of your code
)

(define-read-only (show-true-values-2)
    (> u5 u3)
)
 
 (define-read-only (show-true-values-3)
    (> u7 u6)
 )

 (define-read-only (show-true-values-4)
    (> u6 u7)
 )
 (define-read-only (show-true-values-5)
    (< u9 u10)
 )
 (define-read-only (show-true-values-6)
    (< u5 u3)
 )
;; Write a read-only function named "show-false-value"
;; Write that u6 is less than u4. 
;; Then let us check or read if it is true or false
;; then check using "clarinet console" to see if your code was successful
;; then test your function if it worked as expected.
;; to test your function, here is the formula:
;; (contract-call? .name-of-the-contract name-of-the-function)
 
(define-read-only (show-false-value)
    (< u6 u4)
)
;; write a read-only function named 'show-true-values-ii'
;; state that u10 is greater than u7

(define-read-only (show-true-values-ii)
    (> u10 u7)
)

(define-read-only (show-false-values-iii)
    (< u7 u3)
)
;;write a read-only function named 'show-false-value-ii
;; state whatever you want
;; then test it in your clarinet console

(define-read-only (show-false-value-ii)
    (< u5 u4)
)

;;write a read-only function named show-false-value-iii

(define-read-only (show-false-value-iii)
    (> u8 u7)
)

;;write another read-only-function named 'show-true-value-iii"

(define-read-only (show-true-value-iii)
    (> u7 u4)
)
(define-read-only (show-true-value-iiii)
    (< u7 u4)
)

;; Day 2-Clarity: not functions and Simple Operators
;; not functions gives us the inverse of booleans
(define-read-only (show-not-value)
    (not true)
) 

(define-read-only (show-true)
    true
)

;; Write the inverse of a false boolean using the "not" function

(define-read-only (show-not-value-i)
    (not false)
)

(define-read-only (show-false-ii)
    (not true)
)

(define-read-only (show-true-ii)
    (not false)
)

;; SIMPLE OPERATORS: + (addition), -(minus),*(multiplication) /(division)
(define-read-only (show-added-value)
    (+ u3 u4)
)

(define-read-only (show-subtraction-value)
    (- 3 4) ;; because these are ints, clarity recognizes them as either positive or negative numbers. So it computes them.
            ;; however if we had written (- u3 u4), it would give us a runtime error because these are uints, absolutely only postive numbers
)

(define-read-only (show-product-value)
    (* u3 u6)
)

(define-read-only (show-quotient-value)
    (/ u6 u2)
)

;; Let's manipulate these simple operators with 
(define-read-only (simple-bodmas-operation)
    (+ 
        (* u6 u2) 
        (/ u3 u3)
    )
)

;; Rearrange the indents of the following no-indents function
(define-read-only (no-indents)
    (* 
        (- 4 7) 
        (- 3 4)
    )
)

(define-read-only (no-indents-2)
    (/ 
        (+ 
            (+ u6 u2) ;; u8
            (+ u3 u1 ) ;; u4
        ) u3
    )
)

(define-read-only (from-uint-to-int)
    (to-int u4)
)
(define-read-only (from-int-uint)
    (to-uint 2)
)
;; Show the following mathematics bodmas equations as a read-only function, properly indenting where there should be, and if not, go on:
;;(3 x 4) - (4 + 6)
;; (6 + 3 - 2)


(define-read-only (show-indentations)
    (- 
        (* u3 u4) 
        (+ u4 u6)
    )
)

(define-read-only (show-indentations-1)
   (- 
        (+ u6 u3) u2
    )
) 

;; More exercises:
;; ;; Show the following mathematics bodmas equations as a read-only function, properly indenting where there should be, and if not, go on:
;;(3 x 5) - (4 + 5)
;; (6 + 4 - 4)
;; (3 X 4) + 3 

(define-read-only (show-indentations-2)
    (-
        (* u3 u5)
        (+ u4 u5)  
    )
)

(define-read-only (show-indentations-3)
    (- 
        (+ u6 u4) u4

    )
)

(define-read-only (show-indentations-4)
    (+ 
        (* u3 u4) u3
        
    )  
)

;; Day3 - Advanced Operators - exponents (pow), square-root (sqrti), modulo (mod), log 
;;    & AND/OR functions
;;1. Exponents, denoted by "pow" are used to show a value raised to the power of another value
(define-read-only (show-exponent)
    (pow u4 u2)
)

(define-read-only (exponent-iii)
    (pow u2 u3)
)
(define-read-only (exponents)
    (pow 4 7)
)
(define-read-only (exponents-2)
    (pow u4 u7)
)
(define-read-only (exponent-i)
    (pow u5 u3)
)
(define-read-only (exponent-ii)
    (pow 3 2)
)
(define-read-only (show-exponent-2)
    (pow u8 u7)
)

;;2. Square Root, denoted by "sqrti" are used to show the square root of a value
(define-read-only (show-square-root)
    (sqrti u64)
)

(define-read-only (show-square-root-ii)
    (sqrti u25)
)

(define-read-only (show-square-root-2)
    (sqrti u100)
)

;; 3. Modulo, denoted by "mod", simply means remainder value after dividing a number.
(define-read-only (show-remainder)
    (mod u15 u4)
)

(define-read-only (show-remainder-ii)
    (mod u4 u2)
)

(define-read-only (show-remainder-iii)
    (mod u4 u3)
)

(define-read-only (logtwo)
    (log2 u16)
)

(define-read-only (logtwo-i)
    (log2 (* u2 u8))
)
;; Let's combine "not" "boolean" and the modulo advanced operator
;; Check to see that the quotient of 8 and 4 is an even number.
 
 
;; AND & OR  functions
;; "and" checks to see that a list of values are all true. If they are all true, it returns "true", else, 
;; it returns "false"
;; "or" checks to see that at least one of the list of values is true. if so, it returns, "true", else, 
;; it returns "false"

(define-read-only (show-and-value)
   (and 
        (> u5 u7) false ;; (and false false)
    ) 
)

(define-read-only (can-vote? (age int) (is-citizen bool))
    (and
        (>= age 18) ;; Age must be 18 or older
        is-citizen  ;; Must be a citizen  
    )
)
;; This function takes two parameters: 'age' (integer) and 'is-citizen' (boolean)
;; uses and to ensure both conditions are true
;; checks to see if the person is 18 or older
;; checks to see if the person is a citizen
;; you can check with (can-vote? 20 true) Returns- true
;;                    (can-vote? 17 true) Returns- false
;;                    (can-vote? 20 false)Returns-  false


(define-read-only (show-and-value-2)
   (and 
        (> u5 u7) 
        false (> u5 u3)
    ) ;; (and false false true)
)

(define-read-only (show-and-value-4)
    (and 
        (> u6 u7)     ;; this it to show that 6 is not > than 7
            (> u3 u4) ;; and 3 is not greater than 4 ; so its a false value
    )
)

(define-read-only (show-and-value-5)
    (and 
        (< u6 u4) 
            (> u5 u4)
    )
)

(define-read-only (show-and-value-3)
    (and 
        (> u7 u5) 
        true (> u5 u3)
    ) ;; (and true true true)
)

(define-read-only (check-and-value-ii)
    (and 
        (> u5 u4) 
         false (< u4 u10)
    )
)

(define-read-only (show-and-value-iv)
    (and true true)
)

(define-read-only (show-and-value-iiv)
    (and 
        (> u5 u3) 
            (> u4 u2) 
                true
    )
)

(define-read-only (show-or-value)
    (or 
        (> u5 u7) ;; false
        false (> u5 u3) ;; false true
    ) ;; altogether, all three are "false false true"
)

;; Write an OR statement that returns false because none of the two values is true

(define-read-only (show-or-value-2)
    (or 
        (> u5 u7)
        false
    )
)

;; let's make it more intresting with representing true/false



;; Day 4a: Strings & Concatenation of strings (or addition of strings)
;; Strings are words or characters. We join or add words together using the function called "concat", 
;; which stands for concatenation
;; Strings areenvelopedinquotationmarks ""

(define-read-only (string-hello)
    "Hello"
)

(define-read-only (string-hello-Tim)
    "Hello Tim"
)

(define-read-only (string-love-Precious)
    "love Precious"
)

(define-read-only (string-Hi-Precious)
    "Hi Precious"
)

(define-read-only (string-hello-Tim-concat)
    (concat "Hello" "Tim") ;; concat is simply saying add "Hello" to "Tim"
                            ;; Notice that when we run this in our console, it gives us a jumbled word or sentence as such: "HelloTim"
                            ;; No white spaces in between means that the reader may find it difficult to understand the information.
                            ;; so we need to create whitespaces
)

(define-read-only (whitespace-concat)
    (concat "Hello" " Tim")
)

;; Try to concat "Hello Tim and Precious", using your indentation technique to make sense of it all
(define-read-only (indent-concat-whitespace)
    (concat ;; last concat finally joins together both concatenated values below 

        (concat "Hello" " Tim") ;; concat "Hello Tim"
        (concat " and" " Precious")  ;; "and Precious"
    )  
)
 
;; concat Tim loves Precious wife
(define-read-only (indent-concat-whitespace-3)
   (concat 
        (concat "Tim" " loves") 
            (concat " Precious" " wife")
    )
)


;; Try one more by concatenating "Hello World, Team Precious"
(define-read-only (indent-concat-whitespace-2)
    (concat 
        (concat "Hello" " World,") 
        (concat " team" " Precious")
    )
)

;; Day 4b: Optionals Part 1 [some or none]
;; All that an optional does is show us if a value exists or not. 
;; "some" will check if a value exists. If it does, it returns the wrapped value.
;; "none" is meant to check that no value exists. If none exists, it returns none to show that n)othing exists there.
(define-read-only (some-value)
    (some u5)
)

(define-read-only (show-some-string)
    (some "hello")
)

;; Using Optionals with Parameters:  
;; Parameters are arguments we pass into a function to enable the expected user or authorized contract-caller to input data
;; params or parameters are defined as follows "variable name of the data" and the "data type"
;; The example below has "num" as variable name of the data, while "uint" is the data type

;; uint256 chickenstockNum; (there has to be a state variable showing us the condition of the storage)
;; function addChickenStock(_chickenStockNum uint) ;;then we can be able to update that condition
 

(define-read-only (params-example (num uint)) ;; here, we pass the argument for the user to input num as a uint, else if it is a string
                                            ;; it will return an error
    num ;; please get for us what is the figure value of "num"
)

;; Let's pass arguments (parameters) for a string
(define-read-only (params-string-example (my-name (string-ascii 8)))
    my-name
)
(define-read-only (paramss (num uint) (string (string-ascii 48)) (boolean bool))
    num
)
(define-read-only (paramss-optional (num (optional uint)) (string (optional (string-ascii 45))) (boolean (optional bool)))
    num
)


;; Assignment
;; 1. Define a read-only function that checks that user-name (which is a string) exists, and if it does, return the wrapped string value 
;; with a "some" optional 
;; @guide: use the "some" function to unwrap the value

(define-read-only (check-username)
    (some "Doofan")
)

;; 2. Define a read-only function that passes the argument of a username (which is a string), and let it return the usernam e
;; @guide: Open a params parenthesis just beside your function identifier (that is name of the function) and pass your argument comprising
;; variable name of the data, and the data type.

;; this is a state variable. a state variable is the general condition of the entire storage of this contract
(define-data-var user-name (string-ascii 24) "") ;; this is equivalent to our state storage variable in solidity
                                                 ;; uint256 cakenames 
                                                 ;;function readNumberOfcakeNames() public view returns(string memory)
                                                        

(define-read-only (params-example-i (check-username-i (string-ascii 24)))
    "Doofan"
)

(define-read-only (parameter-strings (check-username-ii (string-ascii 24)))
    "Timothy"
)

(define-read-only (parameter-strings-ii (check-username-iii (string-ascii 24)))
    "Anyfarm"
) 

(define-read-only (parameter-strings-iii (check-username-4 (string-ascii 13)))
    "Hammered"
)

;; 3. Define a read-only function that returns "Merry Christmas", concatenating it with "family and friends!"
;; ("Merry" + "space Christmas")   +  ("family" + "space and") + "space friends") 

(define-read-only (whitespace-concat-4)
    (concat
        (concat "Merry" " Christmas")
        (concat (concat " family" " and") " friends")
    )
)

(define-read-only (whitespace-concat-i)
    (concat ;; this is the general concat
        (concat "Merry" " Christmas") ;; this is the first operation
        (concat (concat " family" " and") " friends");; this is the second and third operation 
        
    )
) 

;; define a read-only function that returns "Celebrating my Wife's birthday today, love chain"
;; ("celebrating" + " my") + (" wife's" + " birthday") + (" today" + " love") + " chain

(define-read-only (whitespace-concat-5)
    (concat 
        (concat "celebrating" " my")
            (concat 
                (concat " wife's" " birthday")
                   (concat (concat " today" " love") " chain")
        )
    )
)



(define-read-only (whitespace-concat-ii)
    (concat 
        (concat "Celebrating" " my") 
            (concat 
                (concat " wife's" " birthday") 
                    (concat (concat " today" " love") " chain") 
            )
    )
)


;; Day-5: Parameters
;; we define a read-only with the following parameters
;; a local variable name: "name",  of data type: "string-ascii 24"
;; a local variable name: "num", of data type: "uint"
;; a local variable name: "true-or-false-statements", of data type: "bool"
;; ;; ;; ;; ;; A local variable is the condition of storage exclusive to just one function
(define-read-only (check-string (name (string-ascii 24)) (num uint) (true-or-false-statements bool))
    name
)

(define-read-only (check-strings-7 (name (string-ascii 10)) (num uint) (boolean bool)) 
    "Happy"
)

;; (check-strings-7 "Happy" u100 true)  ; Output: "Happy"
;; (check-strings-7 "Eve" u5 false)   ; Output: "Not Happy"


(define-public (is-adult (age uint))
    (if (>= age u18) (ok true) (err "underage")) ;; We check if age is equal or greater than 18 if not; we throw err value 
) 

(define-public (greet (name (string-ascii 32)))
    (ok (concat "Hello" " name"))
)



;; we define a read-only with the following parameters
;; a local variable name: "name",  of data type: "string-ascii 24"
;; a local variable name: "num", of data type: "uint"
;; a local variable name: "boolean", of data type: "bool"

(define-read-only (check-num (name (string-ascii 24)) (num uint) (boolean bool))
    num
)

(define-read-only (check-bool (name (string-ascii 24)) (num uint) (boolean bool))
    boolean
)

(define-read-only (check-all (name (string-ascii 24)) (num uint) (boolean bool))
    {
        name:                    name,
        num:                     num,
        true-or-false-statement: boolean   
    }

)

(define-read-only (check-all-i (name (string-ascii 24)) (num uint) (boolean bool))
    {
        name:                   "Musa",
        num:                     u6,
        true-or-false-statement: true
    }
)

(define-read-only (get-name)
    (let ((person { name: "Alice", age: u25, is-student: true }))
        (get name person)
    )
)

;; Using get for Tuple Access:
;; The correct way to access a field in a tuple in Clarity is to use the get keyword.
;; Syntax: (get field-name tuple-variable)
;; Here, get extracts the name field from the person tuple.
;; (contract-call? .clarity-basics-1 get-name)
;; Returns "Alice"

;; Let's access different fields 

(define-read-only (get-name-i)
    (let ((person { name: "Alice", age: u25, is-student: true }))
        person
    )
)
;; Here, the "get-name-i" function when called returns all the values


;; Day 5b: Vars (or Variable functions) & Tuples
;; state variable has a data type and a value that is generally accesible to the overall contract
;; in defining a variable, the following features are important
;; 1. the definition itself "define-data-var"
;; 2. the function identifier/function name "user-account"
;; 3. the variable type
;; 4. the variable  value

;;FOR VARIABLE TYPE
;; In a user account, the likely data (or data type) we can have are: wallet address (denoted by "principal") 
;;                                                                     and a username (denoted by ascii-string),
;;                                                                      amount-balance (uint)

;; FOR VARIABLE VALUE
;; every data has its own value:
;; the function that automatically assigns variable value to a wallet address principal is called TX-SENDER (tx-sender) 
;; value of username = " "
;; value of amount-balance = u0

;; Define a var function that is a tuple that groups the following related values for an account user:
;; wallet address 
;; username
;; an assigned amount balance

 ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;;  ;; ;; ; ;; 
;; (define-data-var user-account user-data-type user-data-value)
(define-data-var user-account-i principal tx-sender) ;; this state variable is tracking the condition of the general wallet 
;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; ;; 

;; step 1: state the related data types in the tuple:
;; user-wallet-address: principal, 
;; username: (string-ascii 48), 
;; amount-balance: uint

;;step 2: state the related data values in the tuple:
;; 
(define-data-var user-account-1 {user-wallet-address: principal, username: (string-ascii 48), amount-balance: uint } {
    user-wallet-address: tx-sender, 
    username: "Precious", 
    amount-balance: u10
    }
)

(define-data-var user-account-1i 
    {
        user-wallet-address: principal, 
        username: (string-ascii 12), 
        amount-balance: uint} 
    
    {
        user-wallet-address: tx-sender,
        username: "Precious",
        amount-balance: u10
    }

)
 
(define-data-var user-account-2 
    {
        user-wallet-address: principal, 
        username: (string-ascii 48), 
        amount-balance: uint } 
    
    {
        user-wallet-address: tx-sender, 
        username: "Precious", 
        amount-balance: u10
    }
)


;; Day 6: More on data-var (Variable) 
;; Define a variable that tracks the initial value of chicken stock in the storehouse of a supermart
;; Remember in defining a variable, the following features are important:
;; 1. the definition itself "define-data-var"
;; 2. the function identifier/function name "original-chicken_stock"
;; 3. the variable type
;; 4. the variable  value

(define-data-var original-chicken-stock uint u2500) ;; Here, all we have simply done is state the 
;; current stock condition of chicken in the store

(define-read-only (get-chicken-stock-in-store)
    (var-get original-chicken-stock) ;; var-get is the legit function used in any read-only function to get/read the initial value set in a 
                                      ;; a data-var (state variable)
)

;; Let's achieve the same thing with beef stock in the store
(define-data-var original-beef-stock uint u1250)

(define-read-only (var-get-beef-stock)
    (var-get original-beef-stock)
)
;; Do the same with pastries stock in the store of this supermart

(define-data-var pastries-stock uint u2000)

(define-read-only (check-pastries-stock)
    (var-get pastries-stock)
)

;; Do another one with toothpaste, stating its condition in the store of the supermart

(define-data-var toothpaste-stock uint u300)

(define-read-only (var-get-toothpaste-stock)
    (var-get toothpaste-stock)
)

;; ;; ;; 
;; Let's account for the following related properties of bags of cement in a warehouse store:
;; current number of bags of cement in the store
;; owner-name of cement bags
;; wallet-address of owner
;; cement-brand
;; amount-balance of owner's wallet

;; Remember in defining a variable, the following features are important:
;; 1. the definition itself "define-data-var"
;; 2. the function identifier/function name "warehouse-inventory"      , string-ascii, bool, uint, principal
;; 3. the variable data type
;; 4. the variable  data value

(define-data-var warehouse-inventory 
    {
        owner-name-of-cement-bags: (string-ascii 50), 
        cement-owner-wallet: principal, 
        cement-brand-of-owner: (string-ascii 50), 
        amount-balance-of-owner-wallet: uint} 
    {
        owner-name-of-cement-bags: "" ,
        cement-owner-wallet: tx-sender, 
        cement-brand-of-owner: "", 
        amount-balance-of-owner-wallet: u1000000
    } 
    
)

(define-read-only (check-cement-customer-info)
    (var-get warehouse-inventory)
)

;; Assignment
;; Let's account for the following related properties of the votes of a director in a company's 
;; board of directors. 
;; current number of directors on board
;; number of votes for a director
;; wallet-address of director
;; amount-balance of director's wallet
;; name of the director

;; Remember in defining a variable, the following features are important:
;; 1. the definition itself "define-data-var"
;; 2. the function identifier/function name "tuple-vote-per-director", string-ascii, bool, uint, principal
;; 3. the variable data type
;; 4. the variable  data value

(define-data-var tuple-vote-per-director 
    {
        number-of-directors-on-board: uint, 
        number-of-votes-for-a-director: uint, 
        wallet-address-of-director: principal, 
        name-of-the-director: (string-ascii 40)
    }

    {
        number-of-directors-on-board: u13, 
        number-of-votes-for-a-director: u35, 
        wallet-address-of-director: tx-sender, 
        name-of-the-director: "Timothy Chimbiv"
    }
)

;; Now that we have a data-var to check each director's vote-count, 
;; go ahead to get the information in a read-only function

(define-read-only (check-director-vote)
    (var-get tuple-vote-per-director)
) 

;; Day 7 Optionals CONT'D - "is some" and "is none"  
;; "is some" checks in the storage for the presence of a value. if it finds some value, 
;; it only returns TRUE. Otherwise, it aborts....or it gives us false if we use is-none
;; "is none" checks in the storage for nothing. If it finds nothing, it only returns TRUE, else, FALSE

;; Let's account for is-some and is-none read-only functions
;; is-some uints

(define-read-only (is-some-example (num (optional uint)))
    (is-some num)  ;; To test in console, we run "(contract-call? .clarity-basics-1 is-some-example (some u10))"
                   ;;    the console will return to us: "true"

                   ;; if we instead test using "(contract-call? .clarity-basics-1 is-some-example none)", 
                   ;; clarinet console expects 
                   ;; a "some value" instead. But since this is a none, then "is-some" returns "false" 
)

;; is-none uints

(define-read-only (is-none-example (num (optional uint)))
    (is-none num ) ;; To test in console, we run "(contract-call? .clarity-basics-1 is-none-example none)"
                   ;;    the console will return to us: "true"

                   ;; if we instead test using "(contract-call? .clarity-basics-1 is-none-example (some u5))", 
                   ;; clarinet console expects 
                   ;; a none value instead. But since this is a some, then "is-none" returns "false" 
)


;; is-some strings
(define-read-only (is-some-string (city (optional (string-ascii 10))))
    (is-some city)
)

;; Write an "is-none strings" read-only function.
(define-read-only (is-none-string (movies (optional (string-ascii 15))))
    (is-none movies)
)

;; Write an "is-some boolean" read-only function
(define-read-only (is-some-boolean (toyota (optional bool)))
    (is-some toyota)
)

;; Write an "is-none boolean" read-only function
(define-read-only (is-none-boolean (rice-production (optional bool)))
    (is-none rice-production)
)
;; (contract-call? .clarity-basics-1 is-none-boolean none) 

;; Finally, go and test all three

;; write more on is-some

(define-constant maybe-age (some 35)) ;; Define the constant value

(define-read-only (check-age)
    (if (is-some maybe-age)
        (ok "age is available")     ;; if the value exists
        (ok "age is not available") ;; if the value does not exists
    )                               ;; "if" Expression: Checks if maybe-age contains a value "using is-some"
)                                   ;; If true, it returns (ok "Age is available").
                                    ;; If false, it returns (ok "Age is not available").

;; More on is-some: using is some to check if an optional value exists, if it has something in it.
(define-read-only (paramss-optionall (num (optional uint)) (string (optional (string-ascii 45))) (boolean (optional bool)))
    (and 
        (is-some num)
        (is-some string)
        (is-some boolean)
    )
)
;; Day 8: Public functions
;; Public functions enable us write functionalities that users can interact with, 
;; or the utility that should serve to benefit users
;; Usage: Public functions often are used to update a state variable for varying users 
;; that will interact with the application
;;       They do this updating by first taking advantage of data gotten or grabbed in read-only functions
;;       Then they write or update the var-get using a var-set
    

;; Elements or components of a public function
;; 1. "define-public" keyword
;; 2. the function identifier 
;; 3. the parameters wherein you will pass arguments for the user
;; 4. then the body
;; the first three are called  the function signature, while the last item is called the body

;; ;; ;; ;; ;; CLASS ACTIVITY
;; Let's create a public function that will update our pastries stock
;; We will make use of some of the simple operators we have learned about in past lessons

;; @desc: The following public function is a supermart store with pastries stock worth 1500 units. 
;; The following day, the manager receives a fresh restocking of 500 more pastries. 
;; As the smart contract developer assigned to this project, show the change in your code

;; Solution: We create an outline to state how we will approach this problem
;; This outline is what programmers call "algorithm"

;; Algorithm

 

;; ;; ;; State Variables 
;; @desc: This will store a state of the pastries stock
 (define-data-var pastries-stock-i uint u1500)


;; ;; ;; Read-only or "getter"
;; @desc: This will enable us grab or "var-get" the data from the state
 (define-read-only (get-pastries-stock)
    (var-get pastries-stock-i)
 )

;; Public function or "writer"
 ;; @desc: Just a simple function to help us update the pastries stock
(define-public (update-pastries-stock-i (new-pastries-count uint))
   (ok 
        (var-set pastries-stock-i (+ (var-get pastries-stock-i) u500))
    ) ;; var-set pastries-stock implies that we want to update the state
       ;; by var-get pastries-stock, so that once we grab that key to the store, we then 
       ;; update it by adding 500 new pastries,
       
)
;; Unused Parameter Issue:
;; The parameter (new-pastries-count uint) is not used. To improve the code, 
;; you could modify the function to use it, allowing users to specify the amount to add.
;; Example Fix:
;; Hardcoded Update Logic:
;; Currently, the function always adds u500, which might not be flexible. 
;; Allowing dynamic updates via the parameter (as above) would make it more versatile.


;; let's say we just want to update our chicken stock by whatever the user puts

(define-data-var chicken-stock uint u0) ;; we set the chicken stock to an initial zero for the store 
                                        ;; to start stocking from zero

(define-read-only (get-chicken-stock)
    (var-get chicken-stock) ;; we access the chicken stock
)

(define-public (update-chicken-stock (new-chicken-stock uint))
   (begin
        (var-set chicken-stock new-chicken-stock) ;; Set or Update the old chicken stock to the new 
                                                  ;; chicken stock using "var-set"
        (ok (var-get chicken-stock))              ;; Now that the old chicken stock is filled, 
                                                  ;; let's get the new value using "var-get"
   )
) ;; To test, we first test if the initial chicken stock is equal to u0
  ;; (contract-call? .clarity-basics-1 get-chicken-stock)
  ;; It should return (u0)

;; Next we test if when we update the old chicken stock with the new chicken stock, 
;; it will return an unwrapped SUCCESS response (ok "value we updated")
;; (contract-call? .clarity-basics-1 update-chicken-stock u1500)
;; It should return the response (ok u1500)

;; Then we check again of our chicken stock has now been updated
 ;; (contract-call? .clarity-basics-1 get-chicken-stock)
;; It should return (u1500)

;; Potential Enhancements
;; Validation Logic:
;; Add checks to ensure new-chicken-stock is within acceptable bounds.
;; For example, prevent setting negative values or excessively high values.

(define-public (update-chicken-stock-iiii (new-chicken-stock uint))
    (if (> new-chicken-stock u10000)
        (err u1) ;; Reject if the new stock is greater than 10,000
        (begin
            (var-set chicken-stock new-chicken-stock)
            (ok (var-get chicken-stock))
        )
    )
)

(define-data-var meat-stock uint u0)

(define-read-only (get-meat-stock)
    (var-get meat-stock) ;; first check of state variable
)

(define-public (update-meat-stock (new-meat-stock uint))
    (begin  
        (var-set meat-stock new-meat-stock) ;; setting or updating with local variable
        (ok  (var-get meat-stock)) ;; second or subsequent checks to see that state variable is now 
                                   ;; updated with value of the local variable    
        
    )

)

;; Set a warehouse with fresh storage of cameras(that is equal to u0)
;; read the initial state of the fresh storage
;; update the warehouse with new supply of cameras

(define-data-var camera-stock uint u0)

;; now we write a read-only-function that enables us know the state of the camera storage

(define-read-only (get-camera-stock)
    (var-get camera-stock)
)

;; we write a public function that enables the user update camera stock

(define-public (update-camera-stock (new-camera-stock uint))
    (begin
        (var-set camera-stock new-camera-stock)
        (ok (var-get camera-stock))
    )
) 

(define-data-var camera-stock-i uint u300)

;; now we write a read-only-function that enables us know the state of the camera storage

(define-read-only (get-camera-stock-i)
    (var-get camera-stock-i)
)

;; we write a public function that enables the user update camera stock

(define-public (upate-camera-stock-i (new-camera-stock-i uint))
    (begin
        (var-set camera-stock-i new-camera-stock-i)
        (ok (+ (var-get camera-stock-i) u300))
    
    )
)

;; Day 8: Constants, tx-sender & Conditionals part 1 [asserts!], "is-eq"
;; CONSTANTS: Like the name suggests, constants define values that cannot and should never be changed 
;; in the course of use within functions in a smart contract
;; properties of a constant
;; a. the "define-constant" key word
;; b. the name or constant identifier
;; c. the expression or value of the constant

;; Day 10 constants and Intro To Variables
(define-constant fav-num u10)
(define-constant fav-string "Hi,")
(define-constant allien-knowledge "wizard yard")
(define-data-var fav-num-var uint u11)
(define-data-var your-name (string-ascii 24) " Timothy Chimbiv")


(define-read-only (show-constant)
    fav-num
)
(define-read-only (show-constant-double)
    (* fav-num u2)
)
(define-read-only (show-fav-num-var)
    (var-get fav-num-var)
)
(define-read-only (show-var-double)
    (* u2 (var-get fav-num-var))
)
(define-read-only (say-hi)
    (concat fav-string (var-get your-name))
)
(define-read-only (show-your-name)
    (var-get your-name)
)

;; Day 11 - Public Functions & Responses
(define-read-only (response-example)
    (ok u10)
)
(define-public (change-name (new-name-f (string-ascii 24)))
    (ok (var-set your-name new-name-f))
)
(define-public (change-fav-num (new-num uint))
    (ok (var-set fav-num-var new-num))
)

;; Day 12 - Tuples & Merging
(define-read-only (read-tuple-i) ;; This function only reads the properties in the tuple.
    {
        user-principal: 'STNHKEPYEPJ8ET55ZZ0M5A34J0R3N5FM2CMMMAZ6,
        user-name: "Timothy",
        user-balance: u10
    }
)
(define-public (write-tuple-i (new-user-principal principal) (new-user-name (string-ascii 24)) (new-user-balance uint))
    (ok {
        user-principal: new-user-principal, ;; This function updates a tuple. 
        user-name: new-user-name,
        user-balance: new-user-balance
    })
) 
;; Let's write 3 functions that help us update one of the properties of our tuple and one that updates all at once.
;; We are going to create a variable that will save our tuple, will'l use it to var-get and merge.
(define-data-var original {user-principal: principal, user-name: (string-ascii 24), user-balance: uint}
    {
        user-principal: 'STNHKEPYEPJ8ET55ZZ0M5A34J0R3N5FM2CMMMAZ6,
        user-name: "Timothy",
        user-balance: u10
    }
) ;; we have now created a 'variable-tuple' called original that holds all the three prmitivies we practiced with.
(define-read-only (read-original)
    (var-get original)
)
(define-public (merge-principal (new-user-principal principal))
    (ok (merge 
        (var-get original)
        {user-principal: new-user-principal}

    ))
)
(define-public (merge-user-name (new-user-name (string-ascii 24)))
    (ok (merge 
        (var-get original)
        {user-name: new-user-name}
    ))
)
(define-public (merge-all (new-user-principal principal) (new-user-name (string-ascii 24)) (new-user-balance uint))
    (ok (merge 
        (var-get original)
        {
            user-principal: new-user-principal,
            user-name: new-user-name,
            user-balance: new-user-balance
        }
    ))
)

(define-public (merge-balance (new-user-balance uint))
    (ok (merge
        (var-get original)
        {user-balance: new-user-balance}
    ))
)

;; Day 13 - Tx-sender & is-eq
(define-read-only (show-tx-sender)
    tx-sender
)
(define-constant admin-i 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5)
(define-read-only (check-admin) 
    (is-eq admin tx-sender)
)
;; Day 14 - Conditionals 1 (asserts)
(define-read-only (show-asserts!! (num uint))
    (ok (asserts!  (> num u2) (err u1)))
)
(define-constant err-too-large (err u1))
(define-constant err-too-small (err u2))
(define-constant err-not-auth (err u3))
(define-constant admin-one tx-sender)

(define-read-only (asserts-admin)
    (ok (asserts! (is-eq tx-sender admin-one) err-not-auth))
)

;; Day 15 - Begin 
;; set & say hello
;; counter by even

(define-data-var hello-name (string-ascii 48) "Alice")
;; @desc - This Function alloows a user to provide a name, which, if different, changes a name variable & returns "hello new name"
;; @param - new-name: (string-ascii 48)  that represents the new name 

(define-public (set-and-say-hello (new-name (string-ascii 48)))
    (begin 

        ;; Assert that name is not empty
        (asserts! (not (is-eq "" new-name)) (err u1))

        ;; Assert that name is not equal to current name
        (asserts! (not (is-eq (var-get hello-name) new-name)) (err u2))
        
        ;; Var-set the new name
        (var-set hello-name new-name)

        ;; say hello new name
        (ok (concat "Hello " (var-get hello-name)))
    ) 
)
(define-read-only (get-hello-name)
    (var-get hello-name)
)

(define-data-var counter uint u0)
(define-read-only (read-counter)
    (var-get counter)
)

;; @dsc - this function allows a user to increase the counter by only an even amount
;; @param - add-num: uint that user submits to counter 
(define-public (increament-counter-even (add-num uint))
    (begin 
        ;; Assert that add-num is even
        (asserts! (is-eq u0 (mod add-num u2)) (err u3))

        ;; Increament & var-set counter
        (ok (var-set counter (+ (var-get counter) add-num)))

    )
)




;; for example, the constant below specifies the address (tx-sender) of the admin of a website, 
;; apparently a web3 application
;; (define-constant admin tx-sender)

;; TX-SENDER acts as the address of either a contract or a user interacting with an app, 
;; depending on the context

;; The asserts! CONDITIONALS: They are best used when we want to check if a statement is true, if its false, 
;; the statement fails, and the conditional 
;; returns an error uint
;; IS-EQ is best used along with the asserts! conditionals. 
;; It helps check if one value is equal to another value being compared by the asserts!
;; conditional
;; (asserts! (is-eq user admin) (err 100))

;; we can make the conditional above throw a much more readable error for anybody to understand. 
;; They don't have to be developers
;; We do this by writing error constants
(define-constant ERR_NOT_ADMIN (err u100))


;;for example, let us check if user is admin, else throw error value
(define-public (check-admin-status (user principal))

    ;; check/or assert that user is the same as admin, otherwise let the transaction fail, and throw ERR_NOT_ADMIN
    (ok (asserts! (is-eq user admin) ERR_NOT_ADMIN))
)


;; for example, check that the mathematical operation below is same as the whole uint value 
;; (2 + 3 + 4) = 9
;; so check that the sum of 2, 3, and 4 is greater than (>) u5
;; if it is, print an "ok response", else fail the transaction and throw an error value

;; we write an error constant to convey the error in readable langauge for use in the public function below
(define-constant ERR_SUM_NOT_GREATER_THAN  (err u101))

(define-public (comparison-check)

;; check that the sum of all three numbers (u2, u3, u4) is > u5. 
;; print "ok response" if true, else, throw ERR_SUM_NOT_GREATER
   (ok (asserts! (> (+ u2 u3 u4) u5) ERR_SUM_NOT_GREATER_THAN)) 
)

;; ASSIGNMENT:
;; title: eligibility-voting-check
;; summary: A simple smart contract for a voting system. Each user can register their age in the system. 
;; The contract should verify whether a user is eligible to vote based on their age. The voting age threshold is 18.

;; Define a constant "min-voting-age" with the value 18.
;; Define a data-var voter-age set to the value 0
;; Create a public function to check that the voter age is greater than 18. 
;; if it is, pass "ok response". If it isn't, throw error value
;; Create a map-function voter-map to track associated data value of voters

;; Then go back to write an error constant message readable for all, 
;; as well as effecting the error message in your asserts! throw error value

;; Constant
;; @desc: A constant certifying that the eligible voting age is an immutable (unchanging or constant) 18 years
(define-constant min-voting-age u18) ;; voter must be 18 years and above

;; Error-code  constants
(define-constant ERR_AGE_NOT_REACHED (err u100))
(define-constant ERR_VOTER_NOT_FOUND (err u101))


;; Constants
;; admin of the voter system
(define-constant admin tx-sender)

;; Map function voter-map
(define-map voter-map principal {
    username: (string-ascii 34),
    voter-id: uint,
    voter-age: uint
})

;; State variable - data-var 
;; @desc: Assigns initial vote value of u0 to the original (votes) state storage, because we do not have any votes yet
;;  stores the value of current votes
;; tracks each update to the votes state storage 
(define-data-var current-votes uint u0)

;; Retrieve or get voter-age
;; @desc: this function is to get or retrieve the current number of votes in the state
(define-read-only (get-current-votes) 
    (var-get current-votes)
)

;; Public function to update voter map
;; @desc: allows new voter to register themselves and if their age is >= 18 yrs, they pass their votes
;; check the voter age is greater than or equal to 18
;; 
(define-public (update-voter-map (new_voter-age uint) (user principal) (new_username (string-ascii 34)) (new_voter-id uint))
    (begin 
        ;; update voter-map
        (map-set voter-map user {
            username: new_username,
            voter-id: new_voter-id,
            voter-age: new_voter-age
        })

        ;; provide your ok response value 
        (ok true)
    )
)

;; another public function to validate voter's registered age
;; @params: 
(define-public (cast-votes (new-voter principal))
    (begin 
    
    ;; assert that registered age is >= min-voting-age, else trigger ERR_AGE_NOT_REACHED
        (asserts! (>= (get voter-age (unwrap! (map-get? voter-map tx-sender) ERR_VOTER_NOT_FOUND)) min-voting-age) ERR_AGE_NOT_REACHED)
    
    ;; update current votes with new-votes (+ u1)
    ;; that is, increment (var-get current-votes) by u1, and var-set current-votes by it
        (var-set current-votes (+ (var-get current-votes) u1))
    ;; ok response
        (ok true)
    )
)

;; Classwork
;; @desc: This solution is a School voting system that enables high school kids vote for best teacher per session. 
;; @params: {student name: (string-ascii 34),
            ;; student-id: uint,
            ;; class: uint}
;; Implementation:
;; 1. Create a constant for minimum class-criteria
;; that can vote as (u14)

;; 2. Create a voter-map containing the following:
;; a. key value
;; - principal of the student
;; b. data values
;; {class: uint,
;; age: uint
;; student-id: uint,
;; student-name: (string-ascii 34)}

;; 3. create a map tracking teaching staff
;; 4. A map tracking non-teaching staff

;; 5. create a data var to store index or id of current-votes
;; 6. a data-var to store index of registered teachers
;; 7. a data-var to store unique addresses/tx-sender of each registered teacher
;; A data-var to track index of non-teaching staff id
;; A data-var to track unique tx-sender of each non-teaching staff
;; 8. create a read-only function to retrieve current-votes
;; 9. A read-only function to retrieve index of currently registered teachers
;; 10. A read-only function to retrieve unique tx-sender of each currently registered teacher 
;; 11. create a public function to register students 
;; 12. Public function to update teaching-staff 
;; 13. Public function to update non-teaching staff
;; 14. create another public function for each student to cast their votes

;; This smart contract will enable high school kids to vote for the best teacher.

;;;;;;;;;;;;;;;;;;;;;
;;;; CONS & MAPS ;;;;
;;;;;;;;;;;;;;;;;;;;;
;;;; Constants
;; Minimum voting-age for kids must be u14
(define-constant mini-class-criteria u14)

;;;; Error code constants
(define-constant ERR_VOTER_AGE_NOT_REACHED (err u201))
(define-constant ERR_UNAUTHORIZED_STUDENT (err u202))
(define-constant ERR_UNAUTHORIZED_ADMIN (err u203))
(define-constant ERR_UNAUTHORIZED_VOTER (err u204))
(define-constant ERR_INVALID_STAFF (err u205))
(define-constant ERR_TEACHER_NOT_FOUND (err u206))

;;;; Maps
;; Create a voter-map
(define-map kids-voter-map { user: principal} {
    class: uint,
    age: uint,
    student-id: uint,
    student-name: (string-ascii 34)
    }
)

;; Teacher's registry map
;; @desc It tracks school teachers by their principal and id
(define-map teaching-staff { teacher: principal, id: uint} {
    username: (string-ascii 10),
    department: (string-ascii 24),
    class: (string-utf8 24),
    main-course: (string-ascii 24)

})

;; A map tracking non-teaching staff
(define-map non-teaching-staff { personnel: principal, id: uint }  
                    { 
                        username: (string-ascii 24),
                        role: (string-ascii 24)
                    }
)


;;;;;;;;;;;;;;;;;;;
;;;; DATA-VARS ;;;;
;;;;;;;;;;;;;;;;;;;
;; Create a data-var to store/track current votes
(define-data-var kids-votes uint u0)

;; Track current tx-sender of each potential student
(define-data-var unique-voter-address principal tx-sender)

;; Track each registered teacher id 
(define-data-var teacher-id uint u0)

;; Track each registered teacher tx-sender s a dynamic container of addresses 
(define-data-var teacher-address principal tx-sender)

;; A data-var to track index of non-teaching staff id
(define-data-var non-teaching-staff-id uint u0)

;; A data-var to track unique tx-sender of each non-teaching staff
(define-data-var non-teacher-address principal tx-sender)



;;;;;;;;;;;;;;;;;;;
;;;; READ-ONLY ;;;;
;;;;;;;;;;;;;;;;;;;
;; Create a read-only function to retrieve kids-votes
(define-read-only (get-kids-votes)
    (var-get kids-votes)
)

;; Retrieve current teacher ids
(define-read-only (get-teacher-id)
    (var-get teacher-id)
)

;; Retrieve unique current teacher principal
(define-read-only (get-teacher-address)
    (var-get teacher-address)
)



;; create a public function to register students
(define-public (update-kids-voter-map (new-class uint) (new-age uint) (new-student-id uint) (new-student-name (string-ascii 34)) (new-user principal))
    (begin
        ;; update kids voter map
            (map-set kids-voter-map { user: new-user}  {
               class: new-class,
               age: new-age,
               student-id: new-student-id,
               student-name: new-student-name
            })
            (ok true)
    )
)


;;;; Update the teaching-staff registry with details of each eligible teaching staff
;;@desc: Allow only authorized admin to update the teaching-staff registry
(define-public (create-teaching-staff (new-teacher principal) (new-teacher-id uint) (new-username (string-ascii 10)) (new-department (string-ascii 24)) (new-class (string-utf8 24)) (new-course (string-ascii 24)))
    (let
        (
            ;; local-vars go here
            (current-teacher-id (var-get teacher-id))
            (next-teacher-id (+ u1 current-teacher-id))

        )
        
            ;; BODY of function go here
            ;; assert that tx-sender is authorized admin, else trigger ERR_UNAUTHORIZED_ADMIN
            (asserts! (is-eq tx-sender admin) ERR_UNAUTHORIZED_ADMIN)

            ;; update map with teacher details
            (map-set teaching-staff { teacher: new-teacher, id: new-teacher-id} {
                username: new-username,
                department: new-department,
                class: new-class,
                main-course: new-course
                } 
            )

            ;; var-set/update the teacher-id 
            (ok (var-set teacher-id next-teacher-id))
    
    )

    
)

;; Public function to update non-teaching staff
(define-public (update-non-teaching-staff (new-personnel principal) (new-id uint) (new-username (string-ascii 24)) (new-role (string-ascii 24)))
    (let 
           ;; our local vars 
        (
            (current-non-teaching-staff-id (var-get non-teaching-staff-id))
            (next-non-teaching-staff-id (+ u1 current-non-teaching-staff-id))
        )

            ;; assert that the tx-sender is authorized admin or throw error_unauthorized admin
            (asserts! (is-eq tx-sender admin) ERR_UNAUTHORIZED_ADMIN) 
        
            ;; Map-set non-teaching-staff map
            (map-set non-teaching-staff {personnel: new-personnel, id: new-id} {
                username: new-username,
                role: new-role      
                } 
            )

            ;; increment the count of newly added non-teaching staff
            (ok (var-set non-teaching-staff-id next-non-teaching-staff-id))   
    )

)

;; This public function is to enable kids cast their votes only if they're above 14yrs

;; go back to the kids-cast-votes and assert also that new-teaching-staff is found in the teaching-staff map, but not in the non-teaching-staff
   ;; clue: (asserts new-teacher (map-get? teaching-staff {}) (not (some new-teacher non-teaching-staff))
    ;; if thenew-teaching-staff is found in the former, then let student cast their vote 

(define-public (kids-cast-votes (new-voter principal))
    (let 

        (
            ;; local vars go here
            (current-teacher (var-get teacher-address))      
            (current-teacher-id (var-get teacher-id))
            (current-teaching-staff (unwrap! (map-get? teaching-staff { teacher: current-teacher, id: current-teacher-id}) ERR_TEACHER_NOT_FOUND))
            (current-voter (var-get unique-voter-address))
            (current-kids-voter-map (unwrap! (map-get? kids-voter-map { user: current-voter}) ERR_VOTER_AGE_NOT_REACHED))
            (current-voter-age (get age current-kids-voter-map))
            (current-kids-unique-votes (var-get kids-votes))
            (next-kids-unique-votes (+ u1 current-kids-unique-votes)) ;; local-var that tracks CHANGE of the state of current-kids-unique-votes in the data-var called kids-votes

        ) 
        ;; body of function go here 
        ;; assert that tx-sender is new-voter, else trigger ERR_UNAUTHORIZED_STUDENT
        (asserts! (is-eq tx-sender new-voter) ERR_UNAUTHORIZED_VOTER)

        ;; Here "assert! that registered age is >= "minimum-class-criteria" of voting or throw an err value
        (asserts! (>= current-voter-age mini-class-criteria) ERR_VOTER_AGE_NOT_REACHED)
        
        ;; update kids-votes with new-votes (+1)
        (ok (var-set kids-votes next-kids-unique-votes))        
    )
)


























;; Practice
;; Write a function that deducts a fee (u10) from a user's deposits
;; Returns the new deposit value


;; NOTE: you can't use variables store data of multiple users or a system that stores the user's data,
;; varibles can only the data of a single entity. In this case of managing a system with multiple users,
;; we use Map instead
