;; Offspring-Will
;; Smart contract that allows parents to create & fund wallet unlockable only by an assigned off-spring
;; Written by Timothy

;; Offspring Wallet
;; This is our main map that is created and funded by a parent and unlockable only by an assigned offspring (principal)
;; Principal >>> {Offspring-principal: principal, Offspring-dob: uint, balance: uint}
;; 1. Create Wallet
;; 2. Fund Wallet
;; 3. Claim Wallet 
    ;; A. Offspring
    ;; B. Parent/Admin

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Cons, Vars & Maps ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; The person or principal that deploys this
(define-constant deployer tx-sender)

;; Contract
(define-constant contract (as-contract tx-sender))

;; Create Offspring Wallet fee
(define-constant create-wallet-fee u5000000)

;; Add offspring wallet funds fee
(define-constant add-wallet-funds-fee u2000000) ;; anytime a parent adds funds we want to charge them a fee

;; Min. Add Offspring Wallet Funds amount
(define-constant min-add-wallet-amount u5000000)

;; Early withdrawal Fee (10%)
(define-constant early-withdrawal-fee u10)

;; Normal withdrawal Fee (2%)
(define-constant normal-withdrawal-fee u2)

;; 18 years in block-height (18 * 356 days * 144 blocks/day)
(define-constant eighteen-years-in-block-height (* u18 (* u365 u144)))

;; Admin list of principals
(define-data-var admins (list 10 principal) (list tx-sender))

;; Total Fees Earned
(define-data-var total-fees-earned uint u0)

;; Offspring wallet
(define-map offspring-wallet principal {
    offspring-principal: principal,
    offspring-dob: uint,
    balance: uint
})

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Read Functions ;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;
 
;; Get offspring wallet
(define-read-only (get-offspring-wallet (parent principal))
    (map-get? offspring-wallet parent)
)

;; if we want specific details from a wallet we can extract specific key-value-pairs or individual 
;; key-value-pairs from a tuple

;; Get offspring principal
(define-read-only (get-offspring-wallet-principal (parent principal))
    (get offspring-principal (map-get? offspring-wallet parent))
)
;; For the principal it's a bit unclear what we'll default-to, we can defaulto parent, admin, or the parent address 
;; that lives on stacks but it's not a great idea, so here we'll leave it to return none or err out but we'll use none

;; Get offspring wallet "balance"
(define-read-only (get-offspring-wallet-balance-i (parent principal))
    (get balance (map-get? offspring-wallet parent))
)
;; if we call this function it will return none which is not the behaviour that we want since 
;; balance is a uint, so we default-to, and we call it we get u0
(define-read-only (get-offspring-wallet-balance-ii (parent principal))
    (default-to u0 (get balance (map-get? offspring-wallet parent)))
)

;; Get offspring DOB
(define-read-only (get-offspring-wallet-dob (parent principal))
    (get offspring-dob (map-get? offspring-wallet parent))
)

;; Get Offspring wallet unlock height
;; unblock height, we know date of birth and how many blocks per day. Let's calculate unlock block-height
(define-read-only (get-offspring-wallet-unlock-height (parent principal))
    (let
        (
            ;; local vars
            (offspring-dob (unwrap! (get-offspring-wallet-dob parent) (err u1)))
        )
        

            ;; function
            ;; we know that our dob is in blockheight to get to the unlock dod all we nned to do is to add our constant
            (ok (+ offspring-dob eighteen-years-in-block-height))
    )
)
;; we have to wrap this in a response because in line 84 when we are getting the offspring dob we are 
;; either getting an unwrapping of the dob or we are err out if this map doesnt exist or if this offspring wallet 
;; doesnt exixt. 
;; our last has to be wrapped in ok or clarity won't know where to exit.

;; Get Earned fees
(define-read-only (get-earned-fees)
    (var-get total-fees-earned)
)

;; Get STX in contract
;; Let's calculate how many stx is currently in the contract
(define-read-only (get-contract-stx-balance)
    (stx-get-balance contract)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Private Function ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Let's write a function that checks if the tx-sender is either admin or parent
(define-private (is-parent-or-owner (parent principal))
(asserts! (or (is-eq tx-sender parent) (is-some (index-of (var-get admins) tx-sender))) false)
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Parent Functions ;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Create wallet
;; @dsc: creates new offspring wallet with new parent (no initial deposit)
;; @params: new offspring princinpal: principal, new offspring dob: uint
(define-public (create-wallet (new-offspring-principal principal) (new-offspring-dob uint))
    (let
        (
            ;; local vars
            (current-total-fees (var-get total-fees-earned))
            (new-total-fees (+ current-total-fees create-wallet-fee))
        )

            ;; Asserts that the person that is calling this function (tx-sender does not have an offspring wallet set-up)
            ;; Asserts that map-get? offspring-wallet "is-none" (if is-some that means that it exists and function terminates)
            (asserts! (is-none (map-get? offspring-wallet tx-sender)) (err "err-wallet-already-exist"))

            (is-parent-or-owner new-offspring-principal)

            ;; Assert that new-offspring-dob is at least higher than block-height - 18 years of blocks
            ;; (asserts! (> new-offspring-dob (- stacks-block-height eighteen-years-in-block-height)) (err "err-past-18-years"))

            ;;The new offspring principal being past is neither the parent/admin
            ;; so, we assert that the new offspring principal past is either admin or the tx-sender
            ;; Assert that new-offspring-principal is NOT admin or tx-sender
            (asserts! (or (not (is-eq tx-sender new-offspring-principal)) (is-none (index-of (var-get admins) new-offspring-principal))) (err "err-invalid-offspring-principal"))
            
            ;; Pay create-wallet-fee in stx (5 stx )
            ;; here, you can't send stacks to yourself since you're the deployer and you're calling it
            (unwrap! (stx-transfer? create-wallet-fee tx-sender deployer) (err "err-stx-transfer"))

            ;; Var-set total-fees
            (var-set total-fees-earned new-total-fees) ;; update total fees earned
             
            ;; Map-set offspring wallet or create 
            (ok (map-set offspring-wallet tx-sender {
                offspring-principal: new-offspring-principal,
                offspring-dob: new-offspring-dob,
                balance: u0
            }))
    )
)

;; Fund Wallet
;; @desc: allows anyone to fund an existing wallet
;; @params: parent: principal, amount: uint
(define-public (fund-wallet (parent principal) (amount uint))
    (let
        (
            ;; local vars
            (current-offspring-wallet (unwrap! (map-get? offspring-wallet parent) (err "no-offspring-wallet-found")))
            (current-offspring-wallet-balance (get balance current-offspring-wallet))
            (new-offspring-wallet-balance (+ (- amount add-wallet-funds-fee) current-offspring-wallet-balance))
            (current-total-fees (var-get total-fees-earned))
            (new-total-fees (+ current-total-fees min-add-wallet-amount))
        )

            ;; Assert that amount is higher than min-add-wallet amount (5 stx)
            (asserts! (> amount min-add-wallet-amount) (err "err-not-enough-stx"))

            ;; Sens stx (amount - fee) to contract
            (unwrap! (stx-transfer? (- amount add-wallet-funds-fee) tx-sender contract) (err "err-sending-stx-to-contract"))

            ;; Send stx (fee) to deployer
            ;; now we're sending it to a different person
            (unwrap! (stx-transfer? add-wallet-funds-fee tx-sender deployer) (err "err-sending-stx-to-contract"))

            ;; Var-set total-fees 
            (var-set total-fees-earned new-total-fees)

            ;; Map-set the current offspring-wallet by merging with old balance + amount  
            (ok (map-set offspring-wallet parent 
                (merge
                    current-offspring-wallet
                    { balance: new-offspring-wallet-balance }
                )
            ))
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Offspring Function ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Claim Wallet
;; @desc: allows offspring to claim wallet once & once only
;; @params: parent: principal, amount: uint
(define-public (claim-wallet (parent principal) (amount uint))
    (let
        (
            ;; this func should not work if there's no wallet
            (test true)
            (current-offspring-wallet (unwrap! (map-get? offspring-wallet parent) (err "err-no-offspring-wallet")))
            (current-offspring (get offspring-principal current-offspring-wallet))
            (current-dob (get offspring-dob current-offspring-wallet))
            (current-balance (get balance current-offspring-wallet))
            (current-withdrawal-fee (/ (* current-balance u2) u100))
            (current-total-fees (var-get total-fees-earned))
            (new-total-fees (+ current-total-fees current-withdrawal-fee))
        )
            ;; Assert that tx-sender is-eq to offspring-principal
            (asserts! (is-eq tx-sender current-offspring) (err "err-not-offspring"))

            ;; Assert that the block-height is 18 years in block later than offspring-dob
            (asserts! (> stacks-block-height (+ current-dob eighteen-years-in-block-height)) (err "err-not-eighteen"))

            ;; Send stx (amount - withdrawal fee) to offspring
            (unwrap! (stx-transfer? (- current-balance current-withdrawal-fee) tx-sender current-offspring) (err "err-sending-stx-to-offspring"))

            ;; Send stx withdrawal to deployer
            (unwrap! (as-contract (stx-transfer? current-withdrawal-fee tx-sender deployer)) (err "err-sending-stx-to-deployer"))

            ;; delete offspring-wallet map
            (map-delete offspring-wallet parent)

            ;; update total-fees-earned
            (ok (var-set total-fees-earned new-total-fees))
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Emergency Withdrawal ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Emergency claim
;; @desc - allows parent/admin to withdraw all stx (minus emergency withdrwal fee) back to parent and removes wallet
;; @params - parent: principal
(define-public (emergency-claim (parent principal))
    (let
        (
            ;; this checks if the wallet exists or err out the fucn
            (test true)
            (current-offspring-wallet (unwrap! (map-get? offspring-wallet parent) (err "err-no-offspring-wallet-found")))
            (current-offspring-dob (get offspring-dob current-offspring-wallet))
            (current-balance (get balance current-offspring-wallet))
            (current-withdrawal-fee (/ (* current-balance early-withdrawal-fee) u100))
            (current-total-fees (var-get total-fees-earned))
            (new-total-fees (+ current-total-fees current-withdrawal-fee))
        )

            ;; Assert that tx-sender either parent or tx-sender is one of the admins
            (asserts! (or (is-eq tx-sender parent) (is-some (index-of (var-get admins) tx-sender))) (err "err-unauthorized"))

            ;; Assert that block-height is less than 18 years from dob
            (asserts! (< stacks-block-height (+ current-offspring-dob eighteen-years-in-block-height)) (err "err-too-late"))

            ;; Send stx (amount - emergency withdrawal fee) to parent
            (unwrap! (as-contract (stx-transfer? (- current-balance current-withdrawal-fee) tx-sender parent)) (err "err-sending-stx-to-parent"))

            ;; Send stx emergency withdrawal to deployer
            (unwrap! (as-contract (stx-transfer? current-withdrawal-fee tx-sender deployer)) (err "err-sending-stx-to-deployer"))

            ;; delete offspring-wallet map 
            (map-delete offspring-wallet parent)

            ;; update total-fees-earned
            (ok (var-set total-fees-earned new-total-fees))
    )
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Admin Functions ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Add Admin
;; @desc - function to add admin to the existing admin list
;; @param - new-admin: principal
(define-public (add-admin (new-admin principal))
    (let
        (
            (current-admins (var-get admins))
        )
            ;; Assert that tx-sender is a current admin
            ;; whenever you want to check that a particular value exists in a list we use index-of
            (asserts! (is-some (index-of current-admins tx-sender)) (err "err-not-authorized"))

            ;; Assert that new-admin does not exist in admin list
            (asserts! (is-some (index-of current-admins new-admin)) (err "err-not-duplicate-admins"))

            ;; Append new admin to list of admins
            (ok (var-set admins 
                (unwrap! (as-max-len? (append current-admins new-admin) u10) (err "err-admin-list-overflow"))
            ))
    )
)
