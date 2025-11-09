;; Title: SIP-09
;; Implement SIP-09 locally so we can work with traits correctly
;; Written by Dredge
;; Day 51

;; First etherum is the first to define ERC-20 and it gave ICEO tokens, 
;; years later someone made ERC-721. They submitted a proposal to eth network
;; saying this standard set of functions; any function that has these functions 
;; get-owner, get-last-owner, get-Id, get-token-uri. 
;; Any Contract that has these functions implemented can be considered an NFT
;; And that's exactly what Traits is in Clarity/Stacks
;; Instead of ERC we have SIP(Stacks Improvement Proposal) in clarity/Stacks 
;; With those SIP there's something called trait or the defination of a trait
    ;; A Trait is nothing more than a list of function syntax or function signatures
    ;; the name, parameter output type and input type
;; if we wanted to make a set of functions and have other contract adhere to them 
;; you n will use Trait
;; We're going to review the NFT triat defination within stack

(define-trait nft-trait
    (
        ;; Here we have all the functions that a contract must have to adhere to this trait
        ;; Last token-ID
        (get-last-token-id () (response uint uint))
        ;; get URI metadata
        (get-token-uri (uint) (response (optional (string-ascii 256)) uint)) 
        ;; here we need to pass a uint, because we need to pass what nft we're trying to get uri from
        ;; get owner
        (get-owner (uint) (response (optional principal) uint))
        ;; optioal principal incase it's owned by no one
        ;; Tranfer
        (transfer (uint principal principal) (response bool uint))
        ;; we need to know the id fo which token we're transferring
        ;; we need the principal of the sender and reciever 
        ;; we need the return output which is going  to be a response type of either bool for true or false
        ;; or uint error 
    )
)

;; Traits are how a network accepts & conforms to a standard contract or template of a contract.
;; These tempaltes, these traits do not implement functions but function signatures
;; the name, input parameters, output repsonses



;; Let's write a smart contract that takes stock of goods in my MWnaret Fashion Haven
;; @dsc: register all the goods that come in and out. Any solded item is documented and restock as well
;; @name - (string-asccii 24)
;; @total goods - uint
;; We'll need admin functions to regulate the store, update stock and recieve payment

;; CONSTANTS
(define-constant jeans u2000000)
(define-constant Dooshima (as-contract tx-sender))

;; VARS
(define-data-var clothes-collection uint u0)
(define-data-var total-staffs uint u0)

(define-data-var Mwanret-admins (list 10 principal) (list tx-sender))

;; I'm thinking of a contract that can make you laugh when're feeling stressed or just want to relax
;; we have a command, "make-me-laugh"

;; user must be from 13 above
;; user have stx in their wallet
;; user must verify identity


