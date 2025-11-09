;; NFT simple
;; The most simple NFT

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Cons, Vars & Maps ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; This is a constant but if you want an nft that you can expand you would want this to be a constant
;; We'll limit the collection to 100

;; Let's Define NFT
(define-non-fungible-token simple-nft uint)

;; Adhere to SIP09
(impl-trait 'SP2PABAF9FTAJYNFZH93XENAJ8FVY99RRM50D2JG9.nft-trait.nft-trait)

;; Collection Limit
(define-constant collection-limit u100)

;; Collection Index has to be a variable because we need to incremate index by one so whenever 
;; We mint an nft we add the uint

;; Root-URI
(define-constant collection-root-uri "ipfs://ipfs/qmYcrELFT5c9pjSygFFXk8jfVMHB5cBoWJDGaTvrP/")

;;Collection Index
(define-data-var collection-index uint u1)

;; NFT Price
(define-constant simple-nft-price u10000000)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; SIP09 Functions ;;;;;; In order for the network to recognise this contract as an NFT we need to SIP it,
;;;;;;;;;;;;;;;;;;;;;;;;;;; which means we have to implement the 4 functions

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
    (ok (nft-get-owner? simple-nft id))
)

;; Transfer
(define-public (transfer (id uint) (sender principal) (recipient principal))
        (begin
            ;; assert that sender is-eq to tx-sender
            (asserts! (is-eq tx-sender sender) (err u1)) 
            (nft-transfer? simple-nft id sender recipient)
        )
)
;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Core Functions ;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Core Mint Func
;; @dsc: function for minting one nft-simple
(define-public (mint)
    (let
        (
            (current-index (var-get collection-index))
            (next-index (+ current-index u1))
        )
        ;; Assert that current index < than collection limit
        (asserts! (< current-index collection-limit) (err "err-minted-out"))

        ;; if there's any nft left, we want to charge the person buying this nft
        ;; charge tx-sender for Simple-Nft
        ;; Charge tx-sender for Simple-Nft
        (unwrap! (stx-transfer? simple-nft-price tx-sender (as-contract tx-sender)) (err "err-stx-transfer"))

        ;; We assert that if mint left then we go ahead and charge the transaction sender (tx-sender) and if stx go through
        ;; then we can goahead and mint nft to the person
        ;; Mint Simple-NFT
        (unwrap! (nft-mint? simple-nft current-index tx-sender) (err "err-minting"))

        ;; Var-set collection index to next-index
        (ok (var-set collection-index next-index))
    )
)
        ;; NOTE
;; What we know we need to assert for most calssic nfts is "are there any NFTs left AKA augument it out"
