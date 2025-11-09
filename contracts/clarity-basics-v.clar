;; clarity-basics-v
;; Revieving more clarity fundamentals
;; Written by Dredge

;; Private are can be called only within the contract, not by external principals or contracts
;; Only define read only or public can call private functions, nothing outside the contract, no principal
;; no wallet no other contract. Nothing can trigger a define-public function outside of the contract.
;; We'd want to use a private funtion when we wan to make sure nothing outside the contarct can call it

;; Day 25 - Private function
(define-read-only (say-hello-read)
    (say-hello-world)
)
(define-public (say-hello-public) 
    (ok (say-hello-world))
)
(define-private (say-hello-world) 
    "hello world"
) 

;; We've touched list extensively in terms of using the append function, as-max-len, index-of, element-at
;; Let's say you want to pay stx out to multipul users at once; how would you do that? using list and 
;; We have to know how to use define-private because these function map fold and filter not only taking the parameters of the list 
;; but also parameters functions, so whenever you want to iterate over lis we want to perform some function along,
;; inorder to do that we need private function
;; It allows you to start with a list, iterate it through a function and every elemnet that returns false is filtred from that function
;; is filtered out of a list, to filter something out of a list

;; DAY 46 - Filter
(define-constant test-list (list u1 u2 u3 u4 u5 u6 u7 u8 u9 u10))
;; Let's remove anything that is larger than 5 from this list
(define-read-only (test-filter-remove-smaller-than-5)
    (filter filter-smaller-than-5 test-list) ;; is the function we're using to iterate
)

(define-read-only (test-filter-remove-odds)
    (filter filter-remove-odds test-list)
)
;; The filter function that we past into filter must return a boolean, either true or false
;; If it returns true it keeps the item inside the list, but if it returns false that's when it filters, removes it
;; item is a commonly used word to refer to a single element

(define-private (filter-smaller-than-5 (item uint))
    (< item u5) ;; if item is smaller than u5 return true or if it's false remove
)

(define-private (filter-remove-odds (item uint))
    (is-eq (mod item u2) u0)
)

;; Day 47 - Map
;; Let's cretae a static lsit of string
(define-constant test-list-string (list "alice" "dredge" "Preshy"))
(define-read-only (test-map-increase-by-one) ;; Increase list by, 
    (map add-by-one test-list)
)

(define-read-only (test-map-double)
    (map double test-list)
)
(define-read-only (test-map-names)
    (map hello-name test-list-string)
)

(define-private (add-by-one (item uint))
    (+ item u1)
)
(define-private (double (item uint))
    (* item u2)
)
(define-private (hello-name (item (string-ascii 24)))
    (concat "hello " item)
)

;; Maps are very powerful because it's assumed that you can only return the same data type you put in but thats not the case
;; whenever you want translate a list of some values to a list of the same lenght with those prvious values in the input.
;; the return type dosen't matter. In this example our input list is a list of strings and we return a list of uint

(define-private (hello-name-1 (item (string-ascii 24)))
    u0
)

;; Day 48 - Map Revisited
;; Map-function helps us iterate over a list and translates a list of values from one set to another

;; let's test how to iterate over a list of map
(define-constant test-list-principals (list 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG 'ST2JHG361ZXG51QTKY2NQCVBPPRRE2KZB1HR05NNC))
(define-constant test-list-tuple (list {user: "Dredge", balance: u10} {user: "preshy", balance: u1} {user: "niggas", balance: u12}))

;; Let's send stx to everyone of the test list principals
(define-public (test-send-stx-multiple) 
    (ok (map send-stx-multiple test-list-principals))
)
;; When ever you run a function that changes the state of the contract on the blockchain, it has to be a public function
;; the network memebers has to confirm it

(define-read-only (test-get-users)
    (map get-users test-list-tuple)
)
(define-read-only (test-get-balance)
    (map get-balance test-list-tuple)
)

(define-private (send-stx-multiple (item principal)) 
    (stx-transfer? u100000000 tx-sender item)
)
(define-private (get-users (item {user: (string-ascii 24), balance: uint}))
    (get user item) ;; we are pulling a key-value-pair from a tuple so we can't just write user we need to user
)
(define-private (get-balance (item {user: (string-ascii 24), balance: uint}))
    (get balance item)
)

;; Map returns the function of the exact same length of the list, if you enter a list of 5 elements it will return 
;; a list of 5 elements
;; fold returns a single element, if you put 5 elemnets it will return just a single element

;; 3 functions you can use to iterate over a list => filter, map, fold
;; Functional programming
;; there's andditional parameter when using fold, you have fold+the name of the function you want to perform over every element
;; then squence and a starting value
;; Fold runs through a list or a loop recursively, every value you;re performing is the output of the previous itertion

;; Day 49 - fold
(define-constant test-list-ones (list u1 u1 u1 u1 u1))
(define-constant test-list-two (list u1 u2 u3 u4 u5))
(define-constant test-alphabet (list "r" "e" "d" "g" "e"))

;; Let's add every value here to a fold function
;; All we want to do is add every element to the previous element and fold to get the final value
;; if your are running an investment wallet and you want to send everyone's funds to a single wallet, that's when you'll 
;; use fold, you'll iterate through the list balances that everyone has add them up to get a single value
(define-read-only (fold-add-start-zero) 
    (fold + test-list-ones u0)
)
(define-read-only (fold-add-start-ten) 
    (fold + test-list-ones u10)
)
(define-read-only (fold-multiple-one)
    (fold * test-list-two u1)
)
(define-read-only (fold-multiple-two)
    (fold * test-list-two u2)
)

;; This time it's going to take in two parameters, this time we need to take care of two values,
;; one is the current value which is computed and the second is the element that we're iterating through
(define-read-only (fold-characters)
    (fold concat-string test-alphabet "d")
)

(define-private (concat-string (a (string-ascii 10)) (b (string-ascii 10)))
    (unwrap-panic (as-max-len? (concat b a) u10))
) 

;; Day 50 - Contract-call? 
;; Instead of calling from wallet to contract, we call wallet to contract, to another contract.
(define-read-only (call-basics-1-show-true-value-ii)
    (contract-call? .clarity-basics-1 show-true-ii)
)

(define-read-only (call-basics-1-love-precious)
    (contract-call? .clarity-basics-1 string-love-Precious)
)

(define-public (call-basics-1-hello (name (string-ascii 48)))
    (contract-call? .clarity-basics-1 set-and-say-hello name)
)
;; The contract-call itself the return is always a response so we don't need to wrap it up in an OK

(define-public (call-basics-iii-second-map (new-username (string-ascii 24)) (new-balance uint) (new-referral (optional principal)))
    (begin
        (try! (contract-call? .clarity-basics-1 set-and-say-hello new-username))
        (contract-call? .clarity-basics-iii set-second-map new-username new-balance none)
    )
)
;; We're doing two contract calls within this one body of function. 
;; So, instead of one wallet calling one contract, this is one wallet within one function calling
;; two contracts

;; Day 52 - Native NFT functions
(define-non-fungible-token nft-test uint)

;; nft-mint
    ;; let's try minting nft
    ;; we always test our new functions define-readonly but since we're minting changing the state of things
    ;; so we use a define-public
(define-public (test-mint)
    (nft-mint? nft-test u0 tx-sender)
)
;; Asset identifier, here you want to have an id that continously increases anytime it's minted
;; or you'll be trying to mint the same nft with the same id and it will fail. 
;; Set @u0 to be dynamic, recipient tx-sender whoever calls this function
;; @an nft dosen't neessarily have to be a jpeg, it could be as simple as this, 
;; it might not have any metadata associated, it could be as simple as what we've seen here

(define-read-only (test-get-owner (id uint))
    (nft-get-owner? nft-test id)
)

(define-public (test-burn (id uint) (sender principal)) 
    (nft-burn? nft-test id sender)
)

(define-public (transfer (id uint) (sender principal) (recipient principal))
    (nft-transfer? nft-test id sender recipient)
)

;; NOTE: 
;; let's say we want to implement a trait.
;; To call a trait identifier we have to call the name of the contract which is SIP and the name of the trait NFT trait
;; An NFT doesn't necessary have to be a JEPEG might not evrn have metadata associated to it
;; whenever you're programming in clarity you're dealing with micro stx
;; goggle- learn about sip09 github
;; nft market places find the contract for nft and then control F for where you can find nft mint

;; The first thing you're going to do with writing an NFT contract is how do you deal with the Identifier?

;; Day 53 - Basic Minting Logic
(define-non-fungible-token nft-test-2 uint)

;; Let's create another variable here
(define-data-var nft-index uint u1)

;; let's say we have an nft collection but we want it to be a certain size, let's define a constant
(define-constant nft-limit u6)

;; let's say we want to charge 10 stx per nft, let's define the price
(define-constant nft-price u10000000)

;; let's add the deployer address
(define-constant nft-admin tx-sender)

;; Let's write a mint function
(define-public (basic-mint)
    (let
        (
            (current-index (var-get nft-index))
            (next-index (+ current-index u1))
        )
            ;; let's goahead and mint nft to tx-sender
            (unwrap! (nft-mint? nft-test-2 current-index tx-sender) (err "nft-mint"))
            
            ;; we need to update our nft-index because we don't want the same nft to mint again, nft u1
            ;; we want the next person to call nft u2
            ;; Var-set nft-index by increasing it by one
            (ok (var-set nft-index next-index))
    )
)

;; we want this to be a certain size
(define-public (free-unlimted-mint)
    (let
        (
            (current-index (var-get nft-index))
            (next-index (+ current-index u1))
        )

            ;; Assert that nft index is lower < than nft limit
            (asserts! (< current-index nft-limit) (err "out of nfts"))

            ;; let's goahead and mint nft to tx-sender
            (unwrap! (nft-mint? nft-test-2 current-index tx-sender) (err "nft-mint"))
            
            ;; we need to update our nft-index because we don't want the same nft to mint again, nft u1
            ;; we want the next person to call nft u2
            ;; Var-set nft-index by increasing it by one
            (ok (var-set nft-index next-index))
    )
)


(define-public (limted-mint)
    (let
        (
            (current-index (var-get nft-index))
            (next-index (+ current-index u1))
        )

            ;; Assert that nft index is lower < than nft limit
            (asserts! (< current-index nft-limit) (err "out of nfts"))

            ;; Charge 10 STX before mint
            (unwrap! (stx-transfer? nft-price tx-sender nft-admin) (err "stx transfer"))

            ;; let's goahead and mint nft to tx-sender
            (unwrap! (nft-mint? nft-test-2 current-index tx-sender) (err "nft-mint"))
            
            ;; we need to update our nft-index because we don't want the same nft to mint again, nft u1
            ;; we want the next person to call nft u2
            ;; Var-set nft-index by increasing it by one
            (ok (var-set nft-index next-index))
    )
)

;; NOTE

;; https://github.com/stacksgov/sips/pull//44 for comunity test
;; all nft does is it holds a link or a connection to outside link wether something on a decentralized
;; or distributed network such as IPFS or something centralized like an AW p
;; nfts refers to the link within the nft itself, it's properties

;; the function above is not yet adhering to the nft standards because we haven't written those for functions
;; that define trait
;; in day 54 we're going to write all 4 functions

;; Day 54 -  NFT Metadata Logic
(define-constant static-url "https://example.com/")

;; Let's implement the get-token-uri
(define-public (get-token-uri-test (id uint))
    (ok static-url) ;; get-token-url function. All it does is return the same url token
)

;;(define-public (get-token-uri (id uint))
    ;;(ok (concat 
            ;;static-url 
            ;;(concat (uint-ascii id) ".json")
        ;;) 
    ;;)
;;)

;; @dsc: utility function that takes in a uint and returns a string
;; @param value: the uint we're are casting into a string to concatenate
;; thanks to lnow for the guidance
;;(define-read-only (uint-ascii (value uint))
    ;;(if (<= value u9)
        ;;(unwrap-err-panic (element-at? "0123456789" value))
        ;;(get r (fold uint-to-ascii-inner
        ;;0x0000000000000000000000000000000000000000000000000000000000000000000000
        ;;{v: value, r: ""}
        ;;))
    ;;)
;;)

;;(define-read-only (uint-to-ascii-inner (i (buff 1)) (d {v: uint, r: (string-ascii 39)}))
    ;;(if (> (get v d) u0)
        ;;(tuple
            ;;(v (/ (get v d) u10))
            ;;(r (unwrap-panic 
                ;;(as-max-len? 
                    ;;(concat 
                        ;;(char-to-string 
                            ;;(unwrap-panic (element-at? "0123456789" (mod (get v d) u10)))
                        ;;) 
                        ;;(get r d)
                    ;;)
                ;;)
            ;;)
            ;;)
        ;;)
       ;; d
    ;;)
;;)