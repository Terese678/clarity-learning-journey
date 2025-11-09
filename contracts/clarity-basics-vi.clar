;; CLARITY BASICS VI
;; Reviewing more Clarity fundamentals
;; Written by Timothy / SpectacularLab

;; Day 57 - Minting Whitelist Logic
;; Whitelist is what you use when you want to write a smart contract for nft that allows 
;; only certain principals you provide to mint,
;; if a random principal tries to mint it will fail
;; let's say ypu have an original nft collection of a thousand and 
;; and you have derivative, they make derivative collectiion that you can mint if you have the original collection

(define-non-fungible-token test-nft uint)
(define-constant collection-limit u10)
(define-constant admin tx-sender) ;; only the deployer has the ability to add a principal to a whitelist
(define-data-var collection-index uint u1)

(define-map whitelist-map principal uint) ;; Map that links principal to am Id

;; Mint Logic
(define-public (mint)
    (let
        (
            (present-index (var-get collection-index))
            (new-index (+ u1 present-index)) ;; increament present-index by u1
            (current-whitelist-mints (unwrap! (map-get? whitelist-map tx-sender) (err "err-whitelist-map-none")))
            ;; getting the whitelist-info for tx-sender to make sure they have the allocated mints
        )

        ;; Asserts that present-index is < that collection limit
        (asserts! (< present-index collection-limit) (err "err-no-mints-left"))

        ;; Asserts that tx-sender (user) has mints allocated remaining
        (asserts! (> current-whitelist-mints u0) (err "err-whitelist-mint-all-used"))

        ;; Mint
        (unwrap! (nft-mint? test-nft present-index tx-sender) (err "err-minting"))

        ;; Update allocated whitelist mints
        (map-set whitelist-map tx-sender (- current-whitelist-mints u1))

        ;; Increament present-index
        (ok (var-set collection-index new-index))
    )
)

;; Add Principal To Whitelist
(define-public (whitelist-principal (whitelist-address principal) (mints-allocated uint))
    (begin
        
        ;; Asserts that tx-sender is adamin
        (asserts! (is-eq tx-sender admin) (err "err-not-admin"))

        ;; Map-set Whitelist-map
        (ok (map-set whitelist-map whitelist-address mints-allocated))
    )
)

;; Day 58 - Non-custodial Functions
(define-map market uint {price: uint, owner: principal})
;; whenever a user list their NFT, it will be added to the marketplace map, 
;; the marketplace is keeping track of all the listings within the collection.

(define-public (list-in-ustx (item uint) (price uint))
    (let
        (
            (nft-owner (unwrap! (nft-get-owner? test-nft item) (err "err-nft-dosent-exist")))
        )

        ;; Asserts that tx-sender is-eq to NFT owner
        (asserts! (is-eq tx-sender nft-owner) (err "err-not-owner"))

        ;; Map set market with new NFT
        (ok (map-set market item {price: price, owner: tx-sender}))
    )
)
;; either the owner can unlsit that and delete the lsiting from the map
;; or soweone can buy that lsiting and transfer the NFT

;; Let's write a helper function that will help us get current listing
(define-read-only (get-list-in-ustx (item uint))
    (map-get? market item)
)

(define-public (unlist-in-ustx (item uint)) 
    (let 
        (
            (current-listing (unwrap! (map-get? market item) (err "err-listing-doesnt-exist")))
            ;; if the listinf returns successfully it's going to be a tuple of two items so we write local vars
            (current-price (get price current-listing))
            (current-owner (get owner current-listing))
        )

        ;; Asserts that tx-sender is-eq to current owner
        (asserts! (is-eq tx-sender current-owner) (err "err-not-owner"))

        ;; Map delete existing listing
        (map-get? market item)
        (ok true)
    )
)

(define-public (buy-in-ustx (item uint))
    (let
        (
            ;; if the listing doesn't exist, error out of this func. reason we use unwrap!
            (current-listing (unwrap! (map-get? market item) (err "err-listing-doesnt-exist")))
            ;; if the listinf returns successfully it's going to be a tuple of two items so we write local vars
            (current-price (get price current-listing))
            (current-owner (get owner current-listing))
        )

        ;; Tx-sender buys by transferring stx
        (unwrap! (stx-transfer? current-price tx-sender current-owner) (err "err-stx-transfer"))

        ;; Transfer nft to new-buyer
        (unwrap! (nft-transfer? test-nft item current-owner tx-sender) (err "err-nft-transfer"))

        ;; Map delete the listing
        (map-delete market item)
        (ok true)
    )
)

