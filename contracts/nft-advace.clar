;; NFT advance
;; An advance nft that has all the modern requirements for a high-quality nft project
;; written by EDGE

;; Unique properties & feautures
;; 1. implement non-custodial market-palce functions
;; 2. implements a whitelist minting system
;; 3. option to mint 1,2, or 5
;; 4. Multiple admin systems

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Cons, Vars & Maps ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Let's Define NFT
(define-non-fungible-token advance-nft uint)

;; Adhere to SIP09
;; (impl-trait 'SP2PABAF9FTAJYNFZH93XENAJ8FVY99RRM50D2JG9.nft-trait.nft-trait)

;; Collection Limit
(define-constant collection-limit u100)

;; Collection Index has to be a variable because we need to incremate index by one so whenever 
;; We mint an nft we add the uint

;; Root-URI
(define-constant collection-root-uri "ipfs://ipfs/qmYcrELFT5c9pjSygFFXk8jfVMHB5cBoWJDGaTvrP/")

;; NFT Price
(define-constant advance-nft-price u10000000)

;;Collection Index
(define-data-var collection-index uint u1)

;; Amin deployer (constant that points to the person that deploys this contract)
(define-constant deployer tx-sender)

;; Admin List
(define-data-var admins (list 10 principal) (list tx-sender))


;; What this map does is, it associates any Id or any uint Id of the NFT item
;; to a tuple that then holds the price & the owner
(define-map market uint {
    price: uint,
    owner: principal
})

;; Whitelist map
(define-map whitelist-map principal uint)


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; SIP-09 Funcs ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Get last token id
(define-read-only (get-last-token-id)
    (ok (var-get collection-index))
)

;; Get token URL
(define-read-only (get-token-uri (id uint))
    (ok (some (concat "https://domain.tld/metadata/" (int-to-ascii id))))
)

;; Get token owner
(define-read-only (get-owner (id uint))
    (ok (nft-get-owner? advance-nft id))
)

;; Transfer
(define-public (transfer (id uint) (sender principal) (recipient principal))
        (begin
            ;; assert that sender is-eq to tx-sender
            (asserts! (is-eq tx-sender sender) (err u1)) 

            ;; If someone transfers an nft and there's a listing we should delete it
            (if (is-some (map-get? market id))
            ;; this is checking if there's a listing that exists here, and if it does then delete map
            ;;map delete market-which listing do we want to delete the -id
                (map-delete market id)
            ;; if it's not lsited then return a boolean
                false
            )
            (nft-transfer? advance-nft id sender recipient)
        )
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Non-custodial Funcs;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; List in ustx
(define-public (list-in-ustx (item uint) (price uint))
    (let
        (
            ;; Check if the person calling is the owner of the nft
            (nft-owner (unwrap! (nft-get-owner? advance-nft item) (err "err-nft-doesnt-exist")))
        )

            ;; Asserts that tx-sender is the current owner
            (asserts! (is-eq nft-owner tx-sender) (err "err-not-owner"))

            ;; Map set and update market
            (map-set market item {
                price: price,
                owner: tx-sender
            })
            (ok true)
    )
)

;; Unlist in ustx
(define-public (unlist-in-ustx (item uint))
    (let
        (
            (current-listing (unwrap! (map-get? market item) (err "err-not-listed")))
            (current-price (get price current-listing))
            (current-owner (get owner current-listing))
        )

        ;; Asserts that tx-sender(the person trying to unlist this) is current owner(the person that list this)
        (asserts! (is-eq tx-sender current-owner) (err "err-not-owner"))

        ;; Delete the listing
        (ok (map-delete market item))
    )
)

;; Buy in ustx
(define-public (buy-in-ustx (item uint)) 
    (let
        (
            (current-listing (unwrap! (map-get? market item) (err "err-not-listed")))
            (current-price (get price current-listing))
            (current-owner (get owner current-listing))   
        )

        ;; Send stx to start purchase
        (unwrap! (stx-transfer? current-price tx-sender current-owner) (err "err-stx-transfer"))

        ;; Send nft to purchaser
        (unwrap! (nft-transfer? advance-nft item current-owner tx-sender) (err "err-nft-transfer"))

        ;; Delete the listing
        (map-delete market item)
        (ok true)
    )
)

;; Check listing
(define-read-only (check-listing (item uint)) 
    (map-get? market item)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Mint Func ;;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Mint 1
(define-public (mint-one) 
    (let
        (
            (current-index (var-get collection-index))
            (next-index (+ u1 current-index))
            (whitelist-mints (unwrap! (map-get? whitelist-map tx-sender) (err "err-not-whitelisted")))
        )

        ;;Asserts that collection is not minted out (current-index < collection limit)
        (asserts! (< current-index collection-limit) (err "err-minted-out"))

        ;; Asserts that user has mints left (whitelist-mint > u0)
        (asserts! (> whitelist-mints u0) (err "err-no-whitelist-mint-left"))


        ;; Stx transfer ? pay for mint
        (unwrap! (stx-transfer? advance-nft-price tx-sender deployer) (err "err-stx-tranfer"))

        ;; Mint NFT to tx-sender
        (unwrap! (nft-mint? advance-nft current-index tx-sender) (err "err-nft-mint"))
        
        ;; Var set collection-index to next-index
        (var-set collection-index next-index)

        ;; Var set whitelist-mints for user to whitelist-mints - u1
        (map-set whitelist-map tx-sender (- whitelist-mints u1))

        (ok true)
    )
)

;; Mint 2
(define-public (mint-two)
    (begin
        (unwrap! (mint-one) (err "err-mint-1"))
        (ok (unwrap! (mint-one) (err "err-mint-2")))
    )
)

;; Mint 5
(define-public (mint-five)
    (begin
        (unwrap! (mint-one) (err "err-mint-1"))
        (unwrap! (mint-one) (err "err-mint-2"))
        (unwrap! (mint-one) (err "err-mint-3"))
        (unwrap! (mint-one) (err "err-mint-4"))
        (ok (unwrap! (mint-one) (err "err-mint-5")))
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Whitelist Funcs ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Add whitelist
(define-public (whitelist-principal (user principal) (mints uint))
    (let
        (
            (whitelist-mints (map-get? whitelist-map user))
        )

        ;; Asserts that tx-sender is admin
        (asserts! (is-some (index-of (var-get admins) tx-sender)) (err "err-not-admin"))
        
        ;; Asserts that whitelist-mints is-none
        (asserts! (is-none whitelist-mints) (err "err-user-already-whitelisted"))
        
        ;; Map set the whitelist-map
        (map-set whitelist-map user mints)
        (ok true)
    )
)

;; Check whitelist status
(define-read-only (whitelist-status (user principal))
    (map-get? whitelist-map user)
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Admin Funcs ;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Add admin
(define-public (add-admin (new-admin principal))
    (let
        (
            (current-admins (var-get admins))
        )

        ;; Asserst that tx-sender is admin
        (asserts! (is-some (index-of (var-get admins) tx-sender)) (err "err-not-admin"))

        ;; Asserts that new-admin is not already an admin
        (asserts! (not (is-some (index-of (var-get admins) new-admin))) (err "err-already-admin"))

        ;; Var-set admins
        (var-set admins (unwrap! (as-max-len? (append current-admins new-admin) u10) (err "err-admin-overflow")))
        (ok true)
    )
)


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Helper Funcs ;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; @desc: utility funtion that takes in a uint and returns a string
;; @param value; the uint we're casting into a string to concatenate
(define-read-only (uint-to-ascii (value uint))
    (if (<= value u9)
        (unwrap-panic (element-at "0123456789" value))
        (get r (fold uint-to-ascii-inner 
            0x000000000000000000000000000000000000000000000000000000000000000000000000000000
            {v: value, r: ""}
        ))
    )
)