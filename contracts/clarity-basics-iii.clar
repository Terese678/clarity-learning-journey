;; title: clarity-basics-iii

;; Sequences are instances when we want to hold multiple values of one data type together
;; We create lists of data values that we want to iterate over in our codes later

;; Rules of Lists
;; 1. You cannot make a list of different data types e.g: a list of strings mixed with numbers or booleans and so on
;; they have to be a list of just strings, or just numbers etc. this is quite very different from other programming languages.
;; 2. In Clarity, because the blockchain language needs to be very precise and decidable, Lists must and can ONLY have a fixed length.
;; the list cannot be a dynamic one. its length must be a specific number of values
;; 3. Lists in Clarity are separated by whitespace, and not by commas unlike other programming languages

(define-read-only (list-bool) 
    (list true false true)
)
(define-read-only (list-num)
    (list u1 u2 u3)
)
(define-read-only (list-string)
    (list "hello" "world" "dredge")
)
(define-read-only (list-principal)
    (list tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5)
)


;; Now let's see how to DEFINE a list function 
;; A DATA-VAR initializing a list
;; data type must be defined as a 'list of maximum length of 10 holding only the uint data type': (list 10 uint)
;; data value is a list of the following numbers u1, u2, u3, u4: (list u1 u2 u4)

(define-data-var num-list (list 10 uint) (list u1 u2 u3 u4))
(define-data-var principal-list (list 5 principal) (list tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5))
;; When dealing with "list" these are the two most basic, powerful built functions to use.

;;;;;; More examples on Defining a list data-var function
;; For data type definition in a list data-var function
(define-data-var string-list (list 3 (string-ascii 10)) (list "Dorothy" "Tim" "Suswam"))

;; We can instead create a null (empty or void) list of strings
(define-data-var string-list-1 (list 3 (string-ascii 10)) (list " " " " " "))



(define-data-var num-counter uint u0)
(define-data-var contract-address-tracker principal tx-sender)
(define-data-var counter-username (string-ascii 10) " ")

(define-read-only (get-counter-username)
    (var-get counter-username)
)

(define-read-only (get-string-list)
    (var-get string-list)
)

(define-read-only (get-string-list-1)
    (var-get string-list-1)
)


(define-public (update-username (username-1 (string-ascii 10)))
    (let 
        (
            (current-username-counter (var-get counter-username))
            (next-username (concat username-1 current-username-counter))
        )
          
            (ok (var-set counter-username username-1))

    )

)

(define-public (update-username-string (username-2 (list 3 (string-ascii 10))))
    (let
        (
            (current-string-list (var-get string-list-1))
        
        )
        (begin
            (var-set string-list-1 username-2)
                (ok true)
        )
    )
)

;; NOTE: put the begin outside the let, and only the expressions go inside the let.
;; The let block defines local variables.
;; Then the begin block runs:
;; First, it sets the data variable string-list-1 to the new list.
;; Then it returns (ok true). 

;; Element-At (index- value)
;; You provide it an index and it returns a value or it will return none if it doesn't exist.
;; Element-At is used to extract a value from a position when working with "list"
;; Element-At funtion returns an optional. It returns either 'some' with the value within or 'none' if the Index is out the 'list'
(define-read-only (element-at-num-list (index uint))
    (element-at (var-get num-list) index)
)
(define-read-only (element-at-principal-list (index uint)) 
    (element-at (var-get principal-list) index)
)

;; Index-Of (value - index) 
;; It's the opposite of or inverse of Element-At
;; It's very powerful when you want to check that something is within a list
;; Here we provide a value and we get back an Index
;; It also returns an optional

(define-read-only (index-of-num-list (item uint))
    (index-of (var-get num-list) item)
)
(define-read-only (index-of-principal-list (item principal))
    (index-of (var-get principal-list) item)
)

;; The "index-of" function is powerful when working with pricipal list. We used to check if a single address (tx-sender) 
;; is equal to the single address we set as admin,but when we use "index-of"  works with a list of values,
;; it allows us to work with a list of values. So, instead of using "is-equal-to" use "is-some or is-none"
;; Is-some index-of tx-sender, it will check if tx-sender the principal calling this "an existing principal" in this admin list
;; if it is it will evaluate is-some true, if it's not it will evaluate is-none true.

;; Write a function that checks if a user is registered by checking if their principal
;; is in a list of voters.


;; Need a map to track list of voters
;; Need a data-var to register voters

;; I know, I'll need @params: user - principal
;; also need a username: A (string-ascii 11)
;; Some "assertions" must be passed whoever is calling this function must be above 18, or throw "error" value
;; Which implies I'll need a constant for mininum-voting age

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;; Cons, Vars, Maps ;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Let's write a map fuction that tracks the list of voters
(define-map list-of-voters-map { user: principal, id: uint} {
    username: (string-ascii 10),
    age: uint    
})

;; This function stores a list of "voter's principal"
(define-data-var principal-list-of-voters (list 50 principal) (list tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5))

;; We write another function to strore the list of voters
(define-data-var num-list-of-voters (list 50 uint) (list u1 u2 u3 u4 u5))


;;;;;;;;;;;;;;;;;;;
;; Read functions ;
;;;;;;;;;;;;;;;;;;;

;; Now we write read only funtions to retrive data using "element-at" by providing it an "index to return a value"
(define-read-only (element-at-principal-list-of-voters (index uint))
    (element-at (var-get principal-list-of-voters) index)
)
(define-read-only (element-at-num-list-of-voters (index uint)) ;; This function retrieves the value of num-list-of-voters
    (element-at (var-get num-list-of-voters) index)
)

;; We write another function to to check if something is within a list, using, "index-of" where we provide it a value and 
;; and it returns the index.
(define-read-only (index-of-principal-list-of-voters (item principal))
    (index-of (var-get principal-list-of-voters) item)
)
(define-read-only (index-of-num-list-of-voters (item uint))
    (index-of (var-get num-list-of-voters) item)
)

;;;;;;;;;;;;;;;;;;;;;
;; Write functions ;;
;;;;;;;;;;;;;;;;;;;;;
;; (define-public (check-user (who principal))
;;    (begin 
;;       (asserts! (is-eq tx-sender (map-get? list-of-voters-map {user: tx-sender, id: uint})) (err "err user not registered"))
;;    )
;;)

;; Day 21 - list cont. & Intro To Unwrapping
;; Unwrap Methods
;; We have the primitive data types, and wrapped types as well which is an optional, "some-value or none" and the response is "ok vlaue or err" 

(define-data-var list-day-21 (list 5 uint) (list u1 u2 u3))

(define-data-var list-of-string (list 4 (string-ascii 10)) (list "Will" "Precious" "Tim" "Chinedu"))

;; @desc: we need to iterate over the entire length of nums in the list, hence the need to use the (len list) function
(define-read-only (list-length) 
    (len (var-get list-day-21)) ;; we var-get the entire len of list-day-21

)

;; @desc: Update the list
(define-public (add-item-to-list (new-item uint))
    (let 
        (
            (current-day-21-list (var-get list-day-21))
        ) 
            
            (ok (var-set list-day-21 
                      
                    ;; we assume that as-max-len? and max-len will either ensure a max-len of u5 or may encounter the list exceeding the max-len,
                    ;; hence we need to unwrap the possibility of it being either the optional of a max-len of u5 or exceeding max-len u5           
                    (unwrap! 
                        (as-max-len? ;; in-built-function to ensure there MUST BE a maximum length of items in the list that cannot be exceeded
                            ;; append new-item to current-day-21-list
                            (append current-day-21-list new-item) u5);; ensuring that there is a max-len of u5 when we append new-item 
                                (err u1)) ;; error out if the max-len exceeds u5 
                ))        
    ) 
)

(define-public (add-to-list (new-num uint))
    (ok (var-set list-day-21
        (unwrap!
             (as-max-len? (append (var-get list-day-21) new-num) u5) 
         (err u0))
    ))
)

;; (len list )- establishes the length of a list. Another word for len is  "how many items are in the list?"

;; (append list item-type) - adding an item to a list
;; (as-max-len? list max-len) 
;;        - as-max-len?: is an in-built function that instructs the code to ensure there MUST BE a maximum length of items in the list that cannot be exceeded
;;                 that a user is adding an item to
;;        - list 
;;        - max-len: is the maximum length that we are enforcing

;; Day 22
;; Unwrapping
;; Unwrap! == optionals/response
;; Unwrap-err == response
;; Unwrap-panic == optional/response
;; Unwrap-err-panic == optional/response

(define-public (unwrap-example (new-num uint))
    (ok (var-set list-day-21
        (unwrap!
             (as-max-len? (append (var-get list-day-21) new-num) u5) 
         (err "error list at max-len"))
    ))
)

(define-public (unwrap-panic-example (new-num uint))
    (ok (var-set list-day-21
        (unwrap-panic (as-max-len? (append (var-get list-day-21) new-num) u5))
    ))
)

;; Let's try passing in a response
(define-public (unwrap-err-example (input (response uint uint)))
    (ok (unwrap-err! input (err u10)))
)
(define-public (try-example (input (response uint uint)))
   (ok (try! input)) 
)

;; Day 23 - Default-To / Get
;; Today's Focus
;; 'Get' (get param-key param-tuple) used to retrieve a key/value pair from a tuple
;; 'Default-To' (default-to default-value param-optional) used when unwrapping an optional however, if 'none,' we want to provide a default value.
(define-constant test-tuple {
    user: 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5,
    balance: u10,
    referral: none
})
;; Let's read the tuple
(define-read-only (read-test-tuple)
    test-tuple
)
;; There's a function in clarity called 'Get'. 'Get allows you get the property you want to pull from the tuple, and the tuple.
(define-constant example-tuple {
    example-bool: true,
    example-num: none,
    example-string: (some "example"),
    example-principal: tx-sender
})
;; Default-to isn't just limited to these values, default-to dosen't just work for some properties, it works for the entire tuple
;; This is an "optional-tuple"

(define-constant example-tuple-1 (some {
    example-bool: true,
    example-num: none,
    example-string: none,
    example-principal: tx-sender
})) 
(define-read-only (read-example-tuple-1)
    (default-to {example-bool: false, example-num: (some u1), example-string: (some "world"), example-principal: tx-sender} example-tuple-1)
)
;; It will no longer default-to one key at a time, it will default-to the entire tuple.
;; If you're working with a map or 

(define-read-only (read-example-tuple)
    example-tuple
)
;; Let's read example-principal
(define-read-only (read-example-principal)
    (get example-principal example-tuple)
)
;; Let's read example-string
(define-read-only (read-example-string)
    (get example-string example-tuple)
)
;; Let's read example-bool
(define-read-only (read-example-bool)
    (get example-bool example-tuple)
)
;; Let's read example-num
(define-read-only (read-example-num)
    (get example-num example-tuple) 
)
;; When we run this "read-example-num" in our console it will return "none"
;; But, what if we are working with a smart-contract where the user don't have some balance then we want to give him a 
;; default balance that's not zero maybe a 2 or something. This is where defaul-to becomes powerful.
;; Default-to allows you to set the value you want to default to and the optional that you're checking.

;; Let's say we want to set our user's balance to u10, 
(define-read-only (read-example-num-2)
   (default-to u10 (get example-num example-tuple)) ;; it will now return u10 instead of "none" which is an optional.
)

;;(define-constant example-tuple {
    ;; example-bool: true,
    ;; example-num: none,
    ;; example-string: none ;; it will now return the default-value which is "Dredge"
    ;; example-principal: tx-sender
;;})

(define-read-only (read-example-string-2)
    (default-to "Dredge" (get example-string example-tuple))
)
;; A tuple is a way to fit mulpitle different primitive types to create a larger data to represent someting robust rather than one primitive data type

;; Day - 24 condintionals cont. - Match & If
(define-read-only (if-example (test-bool bool))
    (if test-bool 
        ;; evaluates to true
        "evaluate to true"
        ;; evaluates to false
        "evaluate to false"
    )
)

;; If this number is greater than u0 less than 10 return true, if not return false
;; first: is the number greater u0
;; second: num greater than u10 

(define-read-only (if-num-example (num uint))
    (if (and (> num u0) (< num u10))
        ;; Evaluates to true
        num
        ;; Evaluates to false
        u10
    )
)
;; Whenever you wanna do a conditional and it deals with either a response or an optional it preferable to use match and especially when want- 
;; to save and use the value of the response and the optional. Match allows you to bind the return values from the conditionals
(define-read-only (match-optional-some)
    (match (some u1) 
        ;; Some value/ there was an optional
        match-value (+ u1 match-value) ;; if there's some value here goahead and save it to a variable "match-value"
        ;; None value / there was no optional
        u0
    )
)
;; 1. We know it's a some so it will run the optional on some branch
;; 2. Binding the value to match value
;; 3. Increasing the value by U1, the return here should be u2

(define-read-only (match-optional (test-value (optional uint)))
    (match test-value
        match-value (+ u2 match-value)
        u0
    )
)

(define-read-only (match-response (test-value (response uint uint)))
    (match test-value 
        ok-value ok-value ;; we bind the first value and say "ok-value" respond with "ok-value"
        err-value u0 ;; "err-value" respond with u0
    )
)
;; Whenever you pass a response to a map, the syntax accually changes a little becasw it let's you assing a 'binded name" 
;; not just to the "ok response" not just a the 'error response'. But that's not what happens in optionals, when you pass in an optional it 
;; it does not allow you to bind the second case, when you pass in a response it allows you bind the seconnd case AKA "err"

;; Day - 25
;; A map is a way to associate data together from one key to one value
;; Let's give a user the ability to associate their principal with some random user-name and we want everyone to be able to see that username
(define-map first-map principal (string-ascii 24))
(define-public (set-first-map (username (string-ascii 24))) ;; update a map
    (ok (map-set first-map tx-sender username))
)
;; Let's read the map
(define-read-only (get-first-map (key principal))
    (map-get? first-map key)
)

;; Imagine we have a wallet and for every user we want to keep track of the three properties and wether they were referrerd or not
;; We can now bulid functionality because we can test where a particular user is tied to in terms of data

(define-map second-map principal {
    username: (string-ascii 24),
    balance: uint,
    referral: (optional principal)
})

;; If my key is only one value like "principal, bool, etc" I can leave it as it is above
;; It's also valid that you have a tuple as a key
(define-map second-example {user: principal, test: uint} {
    username: (string-ascii 24),
    balance: uint,
    referal: (optional principal)
})

(define-public (set-second-map (new-username (string-ascii 24)) (new-balance uint) (new-referral (optional principal)))
    (ok (map-set second-map tx-sender {
        username: new-username,
        balance: new-balance,
        referral: new-referral
    }))
)
(define-read-only (get-second-map (key principal))
    (map-get? second-map key)
)

;; Day - 26 Mps cont.
;; Maps, aka hash tables, are what we use when we need to "associate or tie" together any two data types.
;; Eaxmples / when to use
;; Keeping track of a user balance (define-map balance principal uint)
;; checking whether a user is whitelisted (define-map is-whitelisted principal bool) 
;; NFT stake status

;; What if we want to safe guard existing maps and not allow the user to over write - use map-insert
(define-public (insert-first-map (username (string-ascii 24))) 
    (ok (map-insert first-map tx-sender username))
)
;; When ever you want to allow a map value to be overwritten oveer and over you can use map-set,
;; Whenever you want to allow a value in a map to written only once you can use map-insert
;; Most times we define maps with a single primitive data type being it "bool" "principal" "uint" 
;; The most complex map are maps that have a "key that is a tuple, and a value that is a tuple" 
;; Maps returns optional
;; Keeping track of a co-hort of simple wallets users, a cohort is the uint and the principal aka user: EXPLAIN

(define-map third-map {user: principal, cohort: uint} {
    username: (string-ascii 24),
    balance: uint,
    referral: (optional principal)
})

(define-public (set-third-map (new-username (string-ascii 24)) (new-balance uint) (new-referral (optional principal)))
    (ok (map-set third-map { user: tx-sender, cohort: u1 } {
        username: new-username,
        balance: new-balance,
        referral: new-referral
    }))
)
(define-public (delete-third-map)
    (ok (map-delete third-map {user: tx-sender, cohort: u1}))
)
;; Let's write a function to read third map
(define-read-only (read-third-map)
    (map-get? third-map {user: tx-sender, cohort: u1})
)



