;; Clarity basics iv
;; Reviewing more Clarity fundamentals
;; Written by Timothy / SpecTechLab

;; Day  26.5 - Let
;; Let's create a variable that keeps track of our counter.
(define-data-var counter uint u0)
(define-map counter-history uint { user: principal, count: uint })

(define-public (increase-count-begin (increase-by uint))
    (begin 
        ;; Assert that tx-sender is not previous counter-history user
        (asserts! (not (is-eq (some tx-sender) (get user (map-get? counter-history (var-get counter))))) (err u0))
        
        ;; var-set counter-history
        (map-set counter-history (var-get counter) {
            user: tx-sender,
            count: (+ increase-by (get count (unwrap! (map-get? counter-history (var-get counter)) (err u1))))
        })

        ;; Var-set increase counter
        (ok (var-set counter (+ (var-get counter) u1)))
    )

)

;; in the other we used "var-get counter" 4 times and in the other one local variables were delared in the let function... 
;; so basically expalin this whole code for, breakit down bit by bit why every logic is applied 

 (define-public (inrease-count-let (increase-by uint))
    (let
        (
            ;; local vars 
            (current-counter (var-get counter))
            (current-counter-history (default-to {user: tx-sender, count: u0} (map-get? counter-history current-counter)))
            (prevoius-counter-user (get user current-counter-history))
            (previous-count-amount (get count current-counter-history))
        )
            ;; Assert that tx-sender is *not* previous counter-history user
            (asserts! (not (is-eq tx-sender prevoius-counter-user)) (err u0))

            ;; Var-set counter-history
            (map-set counter-history current-counter {
                user: tx-sender,
                count: (+ increase-by previous-count-amount)
            })

            ;; Var-set, increase counter
            (ok (var-set counter (+ u1 current-counter)))   
    ) 
)

;; Day 32 - syntax
;; Trailing (heavy parenthesis that trail)
;; Encapsulated (highlights internal functions)
;; The of trailing is you leave the trailing parenthesis the same

(define-public (increase-count-trailing (increase-by uint))
    (begin
        ;; Assert that tx-sender is not previous counter-history user
        (asserts! 
            (not (is-eq 
                (some tx-sender) (get user (map-get? counter-history (var-get counter))))) (err u0))
        
        (ok 
            (var-set counter ;; var-set, increase the counter by u1
                (+ (var-get counter) u1))) ;; this is a trail of parenthesis here as well as the indent on whenever a new function starts
    )
) 

;; The point of encapsulation is to show case the order of operation by going inside out as you read along
(define-public (increase-count-encapsulation (increase-by uint))
    (begin
        ;; Assert that tx-sender is not previous counter-history user
        (asserts! 
            (not (is-eq 
                (some tx-sender) 
                (get user (map-get? counter-history (var-get counter)))
            )) 
            (err u0)
        )
        
        
        (ok (var-set counter 
                (+ 
                    (var-get counter) 
                    u1
                )
            )
        )
    )
) 

;; Day 33 - Stx-Transfer
;; Let's dive into what makes clarity an ingetral part of the stacks ecosystem
;; It all starts with the realization that principals is a primitive data type in clarity,
;; If you go learn other languages; java script, python, etc especially the most commomn ones
;; you will realize that they don't have principal or wallet or anything like that a data type.
;; That's one of the reasons clarity is special and also makes it appropriate for stacks.
;; Whenever you see a primitive data type in clarity just like you saw with other integers, there're no decimals
;; but whenever you're dealing with stx-transfer there're decimals
;; WHENever you're programming in clarity one stacks is represented by one-million micro stx

;; Sending stacks to one address

(define-public (send-stx-single)
    (stx-transfer? u1000000 tx-sender 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5)
)

;; Let's show what happens when you try to send stx transfer twice in one function

(define-public (send-stx-double)
    (begin
        (unwrap! (stx-transfer? u1000000 tx-sender 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5) (err u0))
        (stx-transfer? u1000000 tx-sender 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)
    )
)

;; if we are trying to send not one stack but point one stack, you can divide u1000000 by u10

(define-public (send-stx-double-divide)
    (begin
        (unwrap! (stx-transfer? u1000000 tx-sender 'ST1SJ3DTE5DN7X54YDH5D64R3BCB6A2AG2ZQ8YPD5) (err u0))
        (stx-transfer? (/ u1000000 u10) tx-sender 'ST2CY5V39NHDPWSXMW9QDT3HC3GD6Q6XX4CFRK9AG)
    )
)
;; One million micro stacks eq one stack

;; Day 34 - Stx-get-Balance & Stx-Burn
;; Balance-of 
;; We are going to check the balance of the tx-sender
;; we are running function that get all the stacks available

(define-read-only (balance-of)
    (stx-get-balance tx-sender)
)

;; Contract owner constant
(define-constant CONTRACT-OWNER tx-sender)

;; Error constant
(define-constant ERR-UNAUTHORIZED (err u1000))
(define-constant ERR-NO-FUNDS (err u1001))

;; Set dynamic hosts of the platform
(define-data-var hosts principal tx-sender)

;; Data map tracking balance
(define-map owner-account { owner: principal} { balance: uint })

;; Let contract owner assign hosts 
(define-public (assign-host (new-host principal))
    (begin 
        (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-UNAUTHORIZED)
        (ok (var-set hosts new-host))
    )
)


;; W're are saying whatever stx-balance this person has send all of it
(define-public (send-stx-balance (recipient principal))
    (begin 

        (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-UNAUTHORIZED)
;; We're trying to get the balance of owner-account, so we get the balance using get balance from the map owner-account
;; we map-get? using the key tx-sender, since it's a map and we unwrap! when using map-get?. if the balance is less than u0 throw an err-no-funds
;; but, if it's more than u0 let the function flow.
        (asserts! (> (get balance (unwrap! (map-get? owner-account { owner: tx-sender }) (err u1))) u0) ERR-NO-FUNDS)
        (stx-transfer? (stx-get-balance tx-sender) (as-contract tx-sender) recipient)
    )
)

;; You dont want to use stx-get-balance it when its a wallet that's calling it. 
;; You usually use it when you're retracting stx from a contract


;; Class Activity
;; Refactor the public function (send-stx-balance) above 
;; Use the let in-built function to make the refactoring efficient

;;(define-public (send-stx-balance (recipient principal))
  ;;  (let
    ;;    (
      ;;      (current-host (var-get hosts))
        ;;)
          ;; (asserts! (is-eq tx-sender CONTRACT-OWNER) ERR-UNAUTHORIZED) 
           ;;(asserts! (> (get balance (unwrap! (map-get? owner-account {owner: tx-sender}) (err u1))) u0) ERR-NO-FUNDS)
            ;;(stx-transfer? (stx-get-balance tx-sender) (as-contract tx-sender) recipient)
        ;;)
;;)


;;STX-BURN 
;; Here when you burn in stx it means the whole assets is beign destroyed, the value decreases
(define-public (burn-some (amount uint))
    (stx-burn? amount tx-sender)
)

(define-public (burn-half-of-balance)
    (stx-burn? (/ (stx-get-balance tx-sender) u2) tx-sender)
)


;; Day - 35 BLOCK HEIGHT
;; A day is-eq 144 bitcoin blocks, information. Stacks is anchored with bitcoin so its 144 stacks block in a day.
;; the keyword block height is used within the contract when you want to grab what the blockheght is now.
;; So when you execute this function and its in the main pool what's the block height.

(define-read-only (read-current-height)
    stacks-block-height
)
;; Variable for a day
(define-constant day-in-blocks u144)
;;Let's write a function to check if a day has passed
(define-read-only (has-a-day-passed)
    (if (> stacks-block-height day-in-blocks) 
        true 
        false
    ) ;; If the block-height when this function is called > than day-in-blocks
)
(define-read-only (has-a-week-passed)
    (if (> stacks-block-height (* day-in-blocks u7)) 
        true 
        false
    )
)
;; NOTE
;; Just how we define constant admin tx-sender
;; we can also
(define-constant deploy-height stacks-block-height) ;; This tells the block-height of when this function was deployed 

;; Day 36 - As-Contract
;; Whenever we use As-contract we use it to change the contract inorder to send or recieve something 
;; We're going to write two functions, one that allows us to send stx to the contract, and one that allows us to send stx from the 
;; conrtract 

(define-public (send-to-contract-literal)
    (stx-transfer? u1000000 tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM.clarity-basics-iv)
)
(define-public (send-to-contract-context)
    (stx-transfer? u1000000 tx-sender (as-contract tx-sender))
)

;; How to execute as a contract
(define-public (send-as-contract)
    (as-contract (stx-transfer? u1000000 tx-sender 'ST1PQHQKV0RJXZFY1DGX8MNSNYVE3VGZJSRTPGZGM))
)


;; another way to use as-contract to run stx-transfer?
(define-public (send-as-contract-2 (amount uint) (recipient principal)) 
    (stx-transfer? amount (as-contract tx-sender) recipient)
)
;; (begin 
;;  body (function 1)
;;        (function 2)
;; )

;; (let 
;;       (
;;        loacl vars go in here
;;           (test-var u0)          
;;        )
;;           body (function 1)
;;           (function 2)
;;    )

;; Let's create a birthday wallet that a parent can create for their child that will only unlock when they're 18yrs