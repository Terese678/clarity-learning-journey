;; Title: Vogue-Verse Fashion TV
;; Summary: Decentralized Fashion Content Platform Smart Contract
;; Description: A blockchain-based platform for fashion creators to publish, monetize, and managing self-custody of publishing content
;; Author: Timothy Terese Chimbiv

;; Fashion TV Platform
;; This platform enables fashion creators to:
;; 1. Register content with immutable attribution (censorship resistance)
;; 2. Receive direct tips and payments (transparent monetization) 
;; 3. Mint NFTs for their content (immutable attribution)
;; 4. Build global communities (cross-border access)

;; Core Modules:
;; MODULE 1: Content Registry (Censorship Resistance)
    ;; A. Register Content
    ;; B. Get Content Details
    ;; C. Verify Content Ownership

;; MODULE 2: Direct Monetization (Fair Revenue)
    ;; A. Tip Creators
    ;; B. Set Subscription Rates
    ;; C. Process Payments

;; MODULE 3: NFT System (Immutable Attribution)
    ;; A. Mint Content NFTs
    ;; B. Transfer NFTs
    ;; C. Set Royalties
    ;; D. Handle Secondary Sales

;; MODULE 4: User Management (Cross-Border Access)
    ;; A. Register User Profiles
    ;; B. Update Profile Information
    ;; C. Global User Discovery


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Cons, Vars & Maps ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Platform & System Errors
(define-constant err-platform-not-operational (err u1))
(define-constant err-emergency-pause-active (err u2))
(define-constant err-invalid-category (err u3))
(define-constant err-fee-payment-failed (err u4))

;; User Profile Errors
(define-constant err-no-user-profile (err u11))
(define-constant err-profile-not-found (err u12))
(define-constant err-profile-already-exists (err u13))
(define-constant err-username-empty (err u14))
(define-constant err-display-name-empty (err u15))
(define-constant err-profile-fee-failed (err u16))
(define-constant err-creator-not-found (err u17))
(define-constant err-creator-profile-not-found (err u18))
(define-constant err-follower-profile-not-found (err u19))
(define-constant err-following-profile-not-found (err u20))

;; Content Management Errors
(define-constant err-content-not-found (err u21))
(define-constant err-not-content-creator (err u22))

;; Monetization & Tipping Errors
(define-constant err-tip-below-minimum (err u31))
(define-constant err-tip-transfer-failed (err u32))
(define-constant err-fee-transfer-failed (err u33))

;; Subscription Errors
(define-constant err-subscription-rate-too-low (err u41))
(define-constant err-already-subscribed (err u42))
(define-constant err-subscription-payment-failed (err u43))
(define-constant err-subscription-not-found (err u44))
(define-constant err-subscription-inactive (err u45))
(define-constant err-payment-not-due (err u46))
(define-constant err-renewal-payment-failed (err u47))

;; NFT System Errors
(define-constant err-already-minted (err u51))
(define-constant err-royalty-too-high (err u52))
(define-constant err-minting-fee-failed (err u53))
(define-constant err-nft-not-found (err u54))
(define-constant err-not-nft-owner (err u55))
(define-constant err-nft-not-for-sale (err u56))
(define-constant err-cannot-buy-own-nft (err u57))
(define-constant err-payment-to-seller-failed (err u58))
(define-constant err-royalty-payment-failed (err u59))
(define-constant err-platform-fee-failed (err u60))
(define-constant err-invalid-sale-price (err u61))

;; Social Features Errors
(define-constant err-already-following (err u71))
(define-constant err-cannot-follow-self (err u72))
(define-constant err-not-following (err u73))

;; Admin & Authorization Errors
(define-constant err-not-admin (err u81))
(define-constant err-already-admin (err u82))
(define-constant err-admin-list-full (err u83))
;; (define-constant err-not-an-admin (err u84))


(impl-trait 'SP2PABAF9FTAJYNFZH93XENAJ8FVY99RRM50D2JG9.nft-trait.nft-trait)

;; #### Need to take this entire nft smart contract out and implement in a fresh nft contract 
;; Define the NFT Trait


;; Define the Non-Fungible Token
(define-non-fungible-token vogue-nft uint)

;; Auto-incrementing ID for NFTs
(define-data-var next-nft-id uint u1) 

;; SIP09 Functions

;; Get last token id
(define-read-only (get-last-token-id)
    (ok (var-get next-nft-id))
)


;; ### Since we have no access to the metadata storage yet, ensure the response value of the (get-token-uri) is "none" for now
;; Get token URI
(define-read-only (get-token-uri (id uint))
    (ok none)
)

;; Get owner
(define-read-only (get-owner (id uint))
    (ok (nft-get-owner? vogue-nft id))
)

;; Transfer 
(define-public (transfer (id uint) (sender principal) (recipient principal))
    (begin
        ;; Assert that sender is equal to tx-sender
        (asserts! (is-eq tx-sender sender) err-not-nft-owner)
        (nft-transfer? vogue-nft id sender recipient)
    )
)

;; =============================================================================================================



;;  The person or principal that deploys this contract
(define-constant deployer tx-sender)

;; Contract principal for holding funds
(define-constant contract (as-contract tx-sender))

;; Platform Fees
(define-constant content-registration-fee u1000000) ;; 1 STX to register content
(define-constant profile-creation-fee u500000)     ;; 0.5 STX to create profile
(define-constant nft-minting-fee u2000000)         ;; 2 STX to mint NFT
(define-constant platform-tip-percentage u5)       ;; 5% platform cut on tips  
(define-constant min-tip-amount u100000)           ;; Minimum tip: 0.1 STX
(define-constant min-subscription-rate u1000000)   ;; Minimum subscription: 1 STX

;; NFT Constants
(define-constant max-royalty-percentage u20)       ;; Max 20% royalty on resales
(define-constant default-royalty-percentage u10)   ;; Default 10% royalty rate for NFT resales

;; Content Categories

;; Fashion content categories for the platform
;; Each category is assigned a unique identifier (uint)
(define-constant category-fashion-show u1)      ;; Fashion runway shows and events
(define-constant category-lookbook u2)          ;; Style collections and outfit showcases 
(define-constant category-tutorial u3)          ;; How-to guides and styling tips
(define-constant category-behind-scenes u4)     ;; Behind-the-scenes content and process videos
(define-constant category-review u5)            ;; Product reviews and fashion critiques

;; Platform Statistics & Analytics

;; Content & User Metrics
(define-data-var total-content-registered uint u0)
;; Tracks total content pieces registered on platform
;; Incremented each time new content is successfully uploaded

(define-data-var total-users uint u0)
;; Total unique users who have interacted with the platform
;; Includes both content creators and content consumers

;; Transaction Metrics
(define-data-var total-tips-processed uint u0)
;; Count of completed tip transactions between users
;; Used for platform engagement analytics

(define-data-var total-nfts-minted uint u0)
;; Total NFTs minted from platform content
;; Tracks adoption of NFT monetization features

;; Revenue Tracking
(define-data-var total-platform-fees-earned uint u0)
;; Cumulative platform fees collected in micro STX
;; Updated whenever platform takes transaction fees

;; System Utilties
(define-data-var next-content-id uint u1)
;; Auto-incrementing unique identifier for content
;; Ensures each piece of content has a unique ID starting from 1

;; ADMIN MANAGEMENT
(define-data-var platform-admins (list 10 principal) (list tx-sender))
;; List of up to 10 admin users (by wallet address)
;; Starts with the person who deployed the contract

;; Store the admin to remove temporarily
(define-data-var admin-being-removed (optional principal) none)

(define-data-var platform-active bool true)
;; Shows if the platform is on or off
;; True means it's working normally

(define-data-var emergency-pause bool false)
;; Used to quickly stop the platform in case of problems (e.g., bugs, attack)
;; True means everything is paused for safety

;; MAPS

;; Content Registry Map
;; Stores content details with a unique ID as the key
(define-map content-registry uint {
    creator: principal,                  ;; Creator's wallet address
    content-hash: (buff 32),             ;; Unique hash of the content (e.g. IPFS hash)
    timestamp: uint,                     ;; Time content was uploaded
    category: uint,                      ;; Category ID for sorting/filtering
    title: (string-utf8 64),             ;; Title of the content
    description: (string-utf8 256),      ;; Description of the content
    tags: (string-utf8 128),             ;; Tags for search or filters
    tip-count: uint,                     ;; Number of times the content was tipped
    total-tips-received: uint,           ;; Total amount of tips received
    is-nft: bool,                        ;; Whether the content is also an NFT
    nft-price: uint,                     ;; Price if sold as an NFT
    view-count: uint                     ;; Number of views the content has
})

;; User Profiles Map
;; Stores each user's profile using their wallet address as the key
(define-map user-profiles principal {
    username: (string-ascii 32),         ;; Unique username (ASCII only)
    display-name: (string-utf8 32),      ;; Display name (can include special characters)
    bio: (string-utf8 256),              ;; Short biography or description
    avatar-hash: (buff 32),              ;; IPFS or content hash of avatar image
    website: (string-utf8 64),           ;; User's website link (can be left empty)
    social-links: (string-utf8 128),     ;; Links to social media accounts
    verified: bool,                      ;; True if the user is verified
    registration-date: uint,             ;; Timestamp of account creation
    total-content: uint,                 ;; Number of content items uploaded
    total-earnings: uint,                ;; Total tips or earnings received
    follower-count: uint,                ;; Number of users following this profile
    following-count: uint,               ;; Number of users this profile is following
    reputation-score: uint               ;; Score based on activity, trust, etc.
})

;; NFT Marketplace Data Map
;; Stores marketplace-specific data for each NFT,  keep track of any listings for NFTs
(define-map nft-marketplace-data uint {
    content-id: uint,                   ;; The content this NFT is linked to
    mint-date: uint,                    ;; When the NFT was created
    original-price: uint,               ;; Original price when first minted
    royalty-percentage: uint,           ;; How much the creator earns on resales
    total-sales: uint,                  ;; How many times this NFT has been sold
    current-price: uint,                ;; Price if listed for sale now
    for-sale: bool,                     ;; True if it's currently for sale
    metadata: (buff 32)                 ;; Additional metadata for the NFT
})

;; Creator Royalties Map
;; Keeps track of royalty settings and earnings for each content
;; @param: key value: content-id - uint
(define-map content-royalties uint {
    creator: principal,                      ;; Who created the content
    royalty-percentage: uint,                ;; % the creator earns on each resale
    total-royalties-earned: uint             ;; Total royalties the creator has made
})

;; Tipping History Map
;; Records each time someone tips a piece of content
(define-map tip-history {content-id: uint, tipper: principal} {
    amount: uint,                          ;; Amount tipped
    timestamp: uint,                       ;; When the tip was sent
    message: (string-utf8 128)             ;; Optional message from the tipper
})

;; Subscription System Map
;; This map stores subscription records between a creator and a subscriber
;; Each entry is uniquely identified by the `creator` and `subscriber` principals
(define-map subscriptions {creator: principal, subscriber: principal} {
    monthly-rate: uint,         ;; Monthly subscription fee in microSTX
    start-date: uint,           ;; Timestamp when subscription started
    last-payment: uint,         ;; Timestamp of last payment
    active: bool                ;; Is the subscription currently active?
})

;; Follow Relationships Map
;; Keeps track of who follows who
(define-map user-follows {follower: principal, following: principal} {
    follow-date: uint,                  ;; When the follow started
    active: bool                        ;; True if currently following, false if unfollowed
})

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Read Functions ;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Get content details by content ID
(define-read-only (get-content-details (content-id uint))
    (map-get? content-registry content-id)
)

;; Get user profile by principal
(define-read-only (get-user-profile (user principal))
    (map-get? user-profiles user)
)

;; Get NFT details marketplace
(define-read-only (get-nft-details (token-id uint))
    (map-get? nft-marketplace-data token-id)
)

;; Get royalty info by content ID
(define-read-only (get-content-royalty (content-id uint))
    (map-get? content-royalties content-id)
)

;; Get tip history for a specific tipper and content 
(define-read-only (get-tip-history (content-id uint) (tipper principal)) 
    (map-get? tip-history {content-id: content-id, tipper: tipper})
)

;; Get subscription info for a creator and subscriber 
(define-read-only (get-subscription (creator principal) (subscriber principal))
    (map-get? subscriptions {creator: creator, subscriber: subscriber})
)

;; Get follow relationships between two users
(define-read-only (get-follow (follower principal) (following principal))
    (map-get? user-follows {follower: follower, following: following})
)

;; Get platform statistics
;; Returns an overview of key platform metrics such as the number of users, content items, NFTs, tips, and total fees earned
(define-read-only (get-platform-stats)
    {
        total-content: (var-get total-content-registered),
        total-users: (var-get total-users),
        total-tips: (var-get total-tips-processed),
        total-nfts: (var-get total-nfts-minted),
        total-fees: (var-get total-platform-fees-earned)
    }
)

;; Admin Management

;; Returns the list of all current platform administrators
(define-read-only (get-platform-admin)
    (var-get platform-admins)
)

;; Check the current value of admin-being-removed
(define-read-only (get-admin-being-removed)
    (var-get admin-being-removed)
)

;; Returns true if the platform is currently active and operational
(define-read-only (is-platform-active)
    (var-get platform-active)
)

;; Returns true if the emergency pause is enabled, temporarily halting platform operations
(define-read-only (get-emergency-pause)
    (var-get emergency-pause)
)

;; Checks if a given principal is currently an admin of the platform
(define-read-only (is-admin (user principal))
    (is-some (index-of (var-get platform-admins) user))
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Private (helper) Functions ;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Check if platform is active and not paused
(define-private (platform-operational) 
    (let 
        (
            ;; Get platform-active
            (existing-platform-active (var-get platform-active))
    
            ;; Get emergency-paused
            (existing-emergency-pause (var-get emergency-pause))

        ) 
    ;; Ensure that the platform is active, and not on paused
    (asserts! (and existing-platform-active (not existing-emergency-pause)) err-platform-not-operational)
    ;; Return operational message success response
    (ok true)
    )
)

;; Helper function that adds admins to a new list, excluding the one being removed
(define-private (filter-admin-helper (admin principal) (filtered-admins (list 10 principal)))
    (let 
        (
        ;; Get the admin that is being removed
            (admin-to-exclude (var-get admin-being-removed))
        )

        ;; If the current admin matches the one being removed, skip it; else, add admin to the list
        (if 
            (and 
                (is-some admin-to-exclude) 
                (is-eq admin (unwrap-panic admin-to-exclude))
            )
            ;; If true skip this admin
            filtered-admins

            ;; if fasle add this admin to the list
            (unwrap-panic (as-max-len? (append filtered-admins admin) u10))
        )
    )
)

;; Validate content category
;; Checks that the given category is within the valid range (inclusive)
;; Throws err-invalid-category if the check fails
(define-private (is-category-valid (category uint))
  ;; Returns true if category is valid, false otherwise
  (and (>= category category-fashion-show)
       (<= category category-review))
)
;; So, only values u1, u2, u3, u4, and u5 pass this check which matches all defined categories

;; Calculates the platform's fee as a percentage of the given amount
;; (u100 is the unsigned integer 100, used for percentage calculation)
(define-private (calculate-platform-fee (amount uint))
    (/ (* amount platform-tip-percentage) u100)
)

;; Update platform statistics
;; Increments the total count of content items registered on the platform
(define-private (update-content-stats)
    (var-set total-content-registered (+ (var-get total-content-registered) u1))
)

;; Calculate royalty payment
(define-private (calculate-royalty (sale-price uint) (royalty-percentage uint))
    (/ (* sale-price royalty-percentage) u100)
)
;; Calculates the royalty amount based on the sale price and the specified royalty percentage

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Content Functions ;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Function to register a new user profile
;; @params
;;  username (string-ascii 32): Unique identifier for the profile, must be non-empty
;;  display-name (string-utf8 32): Public name for the user, must be non-empty
;;  bio (string-utf8 256): Short biography of the user, up to 256 characters
;;  avatar-hash (buff 32): Hash of the user's avatar image
(define-public (register-profile (username (string-ascii 32)) (display-name (string-utf8 32)) (bio (string-utf8 256)) (avatar-hash (buff 32))) 
    (let
        (
            ;; Get the current total fees to update after profile creation
            (current-total-fees (var-get total-platform-fees-earned))
        )

        ;; Assert that the user does not already have a profile
        (asserts! (is-none (map-get? user-profiles tx-sender)) err-profile-already-exists)

        ;; Validate username and display name are not empty
        (asserts! (> (len username) u0) err-username-empty)
        (asserts! (> (len display-name) u0) err-display-name-empty)

        ;; Pay profile creation fee
        (unwrap! (stx-transfer? profile-creation-fee tx-sender deployer) err-profile-fee-failed)

        ;; Create the user profile record in the user-profiles map
        (map-set user-profiles tx-sender {
            username: username,
            display-name: display-name,
            bio: bio,
            avatar-hash: avatar-hash,
            website: u"",               ;; Optional website field (can be left empty)
            social-links: u"",          ;; Optional social links field (can be left empty)
            verified: false,            ;; Initially set to false; can be updated later
            registration-date: stacks-block-height,  ;; Timestamp of account creation
            total-content: u0,         ;; Number of content items uploaded (initially 0)
            total-earnings: u0,        ;; Total earnings from tips (initially 0)
            follower-count: u0,        ;; Number of users following this profile (initially 0)
            following-count: u0,       ;; Number of users this profile is following (initially 0)
            reputation-score: u100      ;; Starting reputation score
        })

        ;; Update total users count
        (var-set total-users (+ (var-get total-users) u1))

        ;; Update total platform fees earned
        (var-set total-platform-fees-earned (+ current-total-fees profile-creation-fee))

        ;; Return success message or profile creation confirmation
        (ok true)
    )
)

;; Register new content on platform
;; @dsc: Registers a new piece of content on the platform, storing its metadata and updating all relevant statistics
;;       Requires the platform to be operational and the user to have a registered profile. A fee is paid upon registration
;; @params: 
;;   content-hash: (buff 32) - The unique hash identifier of the uploaded content
;;   title: (string-utf8 64) - The title of the content, up to 64 UTF-8 characters
;;   description: (string-utf8 256) - A description of the content, up to 256 UTF-8 characters
;;   category: uint - The category identifier for the content
;;   tags: (string-utf8 128) - Comma- or space-separated tags for easier searching, up to 128 UTF-8 characters
(define-public (register-content (content-hash (buff 32)) (title (string-utf8 64)) (description (string-utf8 256)) (category uint) (tags (string-utf8 128))) 
    (let
        (
            (content-id (var-get next-content-id))
            (current-total-fees (var-get total-platform-fees-earned))
            (new-total-fees (+ current-total-fees content-registration-fee))
        )

        ;; Asserts platform is operational
        (unwrap! (platform-operational) err-platform-not-operational)

        ;; Asserts user has profile registered
        (asserts! (is-some (map-get? user-profiles tx-sender)) err-no-user-profile)

        ;; Asserts category is valid
        (asserts! (is-category-valid category) err-invalid-category)

        ;; Pay content registration fee
        (unwrap! (stx-transfer? content-registration-fee tx-sender deployer) err-fee-payment-failed)

        ;; Create content record in map
        (map-set content-registry content-id {
            creator: tx-sender,
            content-hash: content-hash,
            timestamp: stacks-block-height,
            category: category,
            title: title,
            description: description,
            tags: tags,
            tip-count: u0,
            total-tips-received: u0,
            is-nft: false,
            nft-price: u0,
            view-count: u0
        })

        ;; Update creator's content count
        (let ((current-profile (unwrap! (map-get? user-profiles tx-sender) err-profile-not-found)))
            (map-set user-profiles tx-sender
                (merge current-profile {total-content: (+ (get total-content current-profile) u1)})
            )
        )

        ;; Update platform statistics
        (var-set total-content-registered (+ (var-get total-content-registered) u1))
        (var-set total-platform-fees-earned new-total-fees)
        (var-set next-content-id (+ content-id u1))
        
        ;; Return content ID
        (ok content-id)
    )
)

;; Update content metadata (creator only)
;; @dsc: Allows the content creator to update the title, description, and tags of an existing content entry
;;       Only the original creator of the content may perform this operation; all other users are restricted
;; @params: 
;;   content-id: uint - The unique identifier of the content to be updated
;;   new-title: (string-utf8 64) - The new title for the content, up to 64 UTF-8 characters
;;   new-description: (string-utf8 256) - The new description for the content, up to 256 UTF-8 characters
;;   new-tags: (string-utf8 128) - The new set of tags for the content, up to 128 UTF-8 characters
(define-public (update-content-metadata (content-id uint) (new-title (string-utf8 64)) (new-description (string-utf8 256)) (new-tags (string-utf8 128)))
    (let
        (
            (current-content (unwrap! (map-get? content-registry content-id) err-content-not-found))

            ;; Get current creator
            (current-creator (get creator current-content))
        )

        ;; Ensure tx-sender is the content creator (content existence already verified above)
        (asserts! (is-eq tx-sender current-creator) err-not-content-creator)

        ;; Update content meta-data
        (map-set content-registry content-id 
            (merge current-content {
                title: new-title,
                description: new-description,
                tags: new-tags
            })
        )
        (ok true)
    )
) 

;; Increment content view count
;; @dsc: Increments the view count for the specified content by one. 
;;       This function is called whenever a user views the content, keeping track of engagement. 
;;       It retrieves the current view count, adds one, updates the record, and returns the new view count.
;; @params:
;;   content-id: uint - The unique identifier of the content whose view count should be incremented.
(define-public (view-content (content-id uint))
    (let
        (
            (current-content (unwrap! (map-get? content-registry content-id) err-content-not-found))
        )
        
        ;; Increment view counter
        (map-set content-registry content-id 
            (merge current-content {view-count: (+ (get view-count current-content) u1)})
        )
        
        (ok (+ (get view-count current-content) u1))
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Monetization System ;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Send tip to content creator
;; @dsc: Allows a user to tip a content creator in STX for their work
;;       The function calculates a platform fee from the tip amount, sends the creator's share and fee appropriately, 
;;       records the tip in history, updates content tip statistics and the creator's total earnings, and maintains platform-wide statistics
;; @params:
;;   content-id: uint - The unique identifier of the content whose creator is to be tipped
;;   tip-amount: uint - The amount of STX to send as a tip; must meet or exceed the minimum allowed tip
;;   message: (string-utf8 128) - An optional message from the tipper to the creator, up to 128 UTF-8 characters
(define-public (tip-creator (content-id uint) (tip-amount uint) (message (string-utf8 128)))
    (let
        (
            (current-content (unwrap! (map-get? content-registry content-id) err-content-not-found))
            (creator (get creator current-content))
            (platform-fee (calculate-platform-fee tip-amount))
            (creator-amount (- tip-amount platform-fee))
            (current-creator-profile (unwrap! (map-get? user-profiles creator) err-creator-profile-not-found))
            (current-total-fees (var-get total-platform-fees-earned))
        )

        ;; Asserts tip amount meets minimum
        (asserts! (>= tip-amount min-tip-amount) err-tip-below-minimum)

        ;; Transfer STX to creator (minus platform fee)
        (unwrap! (stx-transfer? creator-amount tx-sender creator) err-tip-transfer-failed)

        ;; Transfer platform fee to deployer
        (unwrap! (stx-transfer? platform-fee tx-sender deployer) err-fee-transfer-failed)

        ;; Record tip in history
        (map-set tip-history {content-id: content-id, tipper: tx-sender} {
            amount: tip-amount,
            timestamp: stacks-block-height,
            message: message
        })

        ;; Update content tip statistics
        (map-set content-registry content-id 
            (merge current-content {
                tip-count: (+ (get tip-count current-content) u1),
                total-tips-received: (+ (get total-tips-received current-content) tip-amount)
            })
        )

        ;; Update creator earnings
        (map-set user-profiles creator 
            (merge current-creator-profile {
                total-earnings: (+ (get total-earnings current-creator-profile) creator-amount)
            })
        )
        
        ;; Update platform statistics
        (var-set total-tips-processed (+ (var-get total-tips-processed) u1))
        (var-set total-platform-fees-earned (+ current-total-fees platform-fee))
        
        (ok true)
    )
)

;; Set up monthly subscription to creator
;; @desc Set up monthly subscription to creator with immediate first payment
;; The function validates the creator exists, ensures minimum subscription rate, processes the first month's payment
;;        with platform fee deduction, and creates a subscription record to track the ongoing relationship
;; @params creator: principal - The creator's principal address to subscribe to
;;         monthly-rate: uint - Monthly subscription amount 
(define-public (subscribe-to-creator (creator principal) (monthly-rate uint))
    (let
        (
            (creator-profile (unwrap! (map-get? user-profiles creator) err-creator-not-found))
            (platform-fee (calculate-platform-fee monthly-rate))
            (creator-amount (- monthly-rate platform-fee))
        )

        ;; Asserts creator has profile
        (asserts! (is-some (map-get? user-profiles creator)) err-creator-profile-not-found)

        ;; Asserts monthly subscription rate meets the minimum threshold of 1 STX
        (asserts! (>= monthly-rate min-subscription-rate) err-subscription-rate-too-low)

        ;; Asserts not already subscribed
        (asserts! (is-none (map-get? subscriptions {creator: creator, subscriber: tx-sender})) err-already-subscribed)

        ;; Process first month payment
        (unwrap! (stx-transfer? creator-amount tx-sender creator) err-subscription-payment-failed)
        (unwrap! (stx-transfer? platform-fee tx-sender deployer) err-fee-payment-failed)

         ;; Create subscription record
        (map-set subscriptions {creator: creator, subscriber: tx-sender} {
            monthly-rate: monthly-rate,
            start-date: stacks-block-height,
            last-payment: stacks-block-height,
            active: true
        })

        (ok true)
    )
)

;; Process subscription renewal
;; @desc: Processes monthly subscription renewal payment to a creator
;; @params: creator: principal - The creator's principal address for the subscription to renew
(define-public (renew-subscription (creator principal))
    (let
        (
            (subscription (unwrap! (map-get? subscriptions {creator: creator, subscriber: tx-sender}) err-subscription-not-found))
            (monthly-rate (get monthly-rate subscription))
            (platform-fee (calculate-platform-fee monthly-rate))
            (creator-amount (- monthly-rate platform-fee))
            (blocks-per-month u4320) ;; Approximately 30 days
        )

        ;; Asserts subscription exists and is active
        (asserts! (get active subscription) err-subscription-inactive)
        
        ;; Check if payment is due (30 days since last payment)
        (asserts! (>= stacks-block-height (+ (get last-payment subscription) blocks-per-month)) err-payment-not-due)
        
        ;; Process monthly payment
        (unwrap! (stx-transfer? creator-amount tx-sender creator) err-renewal-payment-failed)
        (unwrap! (stx-transfer? platform-fee tx-sender deployer) err-fee-payment-failed)
        
        ;; Update last payment date
        (map-set subscriptions {creator: creator, subscriber: tx-sender}
            (merge subscription {last-payment: stacks-block-height})
        )
        
        (ok true)
    )
)

;; Cancel subscription
;; @dsc Cancels a subscription for the specified creator
;; @params creator (principal): The principal identifier of the creator of the subscription
(define-public (cancel-subscription (creator principal))
    (let
        (
            (subscription (unwrap! (map-get? subscriptions {creator: creator, subscriber: tx-sender}) err-subscription-not-found))
        )

        ;; Mark subscription as inactive
        (map-set subscriptions {creator: creator, subscriber: tx-sender}
            (merge subscription {active: false})
        )

        (ok true)
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; NFT System ;;;;;;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; @dsc Mints an NFT from registered content, setting its initial price and royalty percentage
;; @params
;;  content-id (uint): The unique identifier for the content being minted as an NFT
;;  initial-price (uint): The initial price set for the NFT
;;  royalty-percentage (uint): The percentage of sales that will be paid as royalties to the content creator
;; Mint NFT from registered content 
(define-public (mint-content-nft (content-id uint) (initial-price uint) (royalty-percentage uint)) 
    (let
        (
            (current-content (unwrap! (map-get? content-registry content-id) err-content-not-found))
            (nft-id (var-get next-nft-id))
            (metadata (get content-hash current-content))
        )

        ;; Validation checks
        (asserts! (is-eq tx-sender (get creator current-content)) err-not-content-creator)
        (asserts! (not (get is-nft current-content)) err-already-minted)
        (asserts! (<= royalty-percentage max-royalty-percentage) err-royalty-too-high)
        
        ;; Pay minting fee
        (unwrap! (stx-transfer? nft-minting-fee tx-sender deployer) err-minting-fee-failed)
        
        ;; Mint the NFT 
        (unwrap! (nft-mint? vogue-nft nft-id tx-sender) err-minting-fee-failed)
        
        ;; Store marketplace data
        (map-set nft-marketplace-data nft-id {
            content-id: content-id,
            mint-date: stacks-block-height,
            original-price: initial-price,
            royalty-percentage: royalty-percentage,
            total-sales: u0,
            current-price: initial-price,
            for-sale: false,
            metadata: metadata
        })

        ;; Set up royalty structure
        (map-set content-royalties content-id {
            creator: tx-sender,
            royalty-percentage: royalty-percentage,
            total-royalties-earned: u0
        })

        ;; Mark content as NFT
        (map-set content-registry content-id 
            (merge current-content {
                is-nft: true,
                nft-price: initial-price
            })
        )
        
        ;; Update counters
        (var-set total-nfts-minted (+ (var-get total-nfts-minted) u1))
        (var-set total-platform-fees-earned (+ (var-get total-platform-fees-earned) nft-minting-fee))
        (var-set next-nft-id (+ nft-id u1))

        (ok nft-id)
    )
)

;; @dsc Lists an existing NFT for sale at a specified asking price
;; @params 
;;  token-id (uint): The unique identifier of the NFT being listed for sale
;;  listing-price (uint): The price at which the NFT is being offered for sale
;; List NFT for sale
(define-public (list-nft-for-sale (token-id uint) (listing-price uint))
    (let
        (
            (current-nft-data (unwrap! (map-get? nft-marketplace-data token-id) err-nft-not-found))
            (nft-owner (unwrap! (nft-get-owner? vogue-nft token-id) err-nft-not-found))
        )

        ;; Assert NFT exists and is owned by tx-sender
        (asserts! (is-eq tx-sender nft-owner) err-not-nft-owner)

        ;; Set NFT as for-sale with asking price
        (map-set nft-marketplace-data token-id
            (merge current-nft-data {
                for-sale: true,
                current-price: listing-price
            })
        )

        (ok true)
    )
)

;; Create NFT metadata function
;; @dsc: Returns the content hash for the NFT metadata, which can be used to look up off-chain metadata
;; @params:
;;   content-id (uint): The unique identifier of the content for which metadata is being created
(define-private (create-nft-metadata (content-id uint))
    (let
        (
            (content (unwrap! (map-get? content-registry content-id) err-content-not-found))
        )
        
        (ok (get content-hash content))
    )
)

;; Purchase NFT from marketplace
;; @dsc Facilitates the purchase of an NFT from the marketplace, transferring payment to the seller and managing royalties
;; @params token-id (uint): The unique identifier of the NFT being purchased
(define-public (purchase-nft (token-id uint))
    (let
        (
            ;; Retrieve the NFT marketplace data for the specified token ID
            (nft-data (unwrap! (map-get? nft-marketplace-data token-id) err-nft-not-found))

            ;; Get the current owner of the NFT
            (owner (unwrap! (nft-get-owner? vogue-nft token-id) err-nft-not-found))

            ;; Get the current sale price of the NFT
            (sale-price (get current-price nft-data))

            ;; Check if the NFT is currently for sale
            (for-sale (get for-sale nft-data))

            ;; Retrieve the content ID associated with the NFT for royalty information
            (content-id (get content-id nft-data))

            ;; Fetch the royalty information for the content
            (royalty-info (unwrap! (map-get? content-royalties content-id) err-content-not-found))

            ;; Get the original creator of the content from the royalty info
            (creator (get creator royalty-info))

            ;; Get the royalty percentage defined for this content
            (royalty-percentage (get royalty-percentage royalty-info))

            ;; Calculate the platform fee based on the current sale price
            (platform-fee (calculate-platform-fee sale-price))

            ;; Calculate the royalty amount based on the sale price and royalty percentage
            (royalty-amount (calculate-royalty sale-price royalty-percentage))

            ;; Calculate the amount that will be transferred to the owner after deducting fees and royalties
            (seller-amount (- sale-price (+ royalty-amount platform-fee)))
        )

            ;; Check if the token ID is valid 
            (asserts! (is-some (map-get? nft-marketplace-data token-id)) err-nft-not-found)

            ;; Check if the sale price is greater than u0
            (asserts! (> sale-price u0) err-invalid-sale-price)

            ;; Assert that the NFT is for sale; if not, throw an error
            (asserts! for-sale err-nft-not-for-sale)

            ;; Assert that the buyer is not the current owner of the NFT; prevent self-purchases
            (asserts! (not (is-eq tx-sender owner)) err-cannot-buy-own-nft)

            ;; Transfer the calculated amount to the owner
            (unwrap! (stx-transfer? seller-amount tx-sender owner) err-payment-to-seller-failed)

            ;; Pay the royalty amount to the original creator
            (unwrap! (stx-transfer? royalty-amount tx-sender creator) err-royalty-payment-failed)

            ;; Transfer the platform fee to the deployer of the contract
            (unwrap! (stx-transfer? platform-fee tx-sender deployer) err-platform-fee-failed)

            ;; Transfer the ownership of the NFT from the owner to the buyer
            (unwrap! (nft-transfer? vogue-nft token-id owner tx-sender) err-not-nft-owner)

            ;; Update the marketplace data to reflect that the NFT is no longer for sale and has been sold
            (map-set nft-marketplace-data token-id 
                (merge nft-data {
                for-sale: false,
                total-sales: (+ (get total-sales nft-data) u1) ;; Increment the total sales count
                })
            )

            ;; Update the royalty statistics to reflect the total royalties earned by the creator
            (map-set content-royalties content-id 
                (merge royalty-info {
                total-royalties-earned: (+ (get total-royalties-earned royalty-info) royalty-amount) ;; Increment total royalties earned
                })
            )

            ;; Return success
            (ok true)
    )
)

;; Unlist NFT from sale
;; Allow the owner to remove their NFT from sale
(define-public (unlist-nft (token-id uint))
    (let 
        (
            (current-nft-data (unwrap! (map-get? nft-marketplace-data token-id) err-nft-not-found))
            (nft-owner (unwrap! (nft-get-owner? vogue-nft token-id) err-nft-not-found))
        )
        
        ;; Assert caller owns the NFT
        (asserts! (is-eq tx-sender nft-owner) err-not-nft-owner)
        
        ;; Set NFT as not for sale
        (map-set nft-marketplace-data token-id (merge current-nft-data { for-sale: false }))
        (ok true)
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; User Management ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; @dsc
;; Creates a user profile for the sender. Ensures uniqueness of the profile, 
;; validates the username and display name, and requires a fee payment 
;; Returns true upon success, or an error if validation fails

;; @params
;;  username (string-ascii 32): Unique identifier for the profile, must be non-empty
;;  display-name (string-utf8 32): Public name for the user, must be non-empty
;;  bio (string-utf8 256): Short biography of the user, up to 256 characters
;;  avatar-hash (buff 32): Hash of the user's avatar image

;; Create user profile
(define-public (create-user-profile (username (string-ascii 32)) (display-name (string-utf8 32)) (bio (string-utf8 256)) (avatar-hash (buff 32)))
    (let
        (
            (current-total-fees (var-get total-platform-fees-earned))
        )

        ;; Asserts user doesn't already have a profile
        (asserts! (is-none (map-get? user-profiles tx-sender)) err-profile-already-exists)

        ;; Validate username and display name are not empty
        (asserts! (> (len username) u0) err-username-empty)
        (asserts! (> (len display-name) u0) err-display-name-empty)

        ;; Pay profile creation fee
        (unwrap! (stx-transfer? profile-creation-fee tx-sender deployer) err-profile-fee-failed)

        ;; Create profile record
        (map-set user-profiles tx-sender {
            username: username,
            display-name: display-name,
            bio: bio,
            avatar-hash: avatar-hash,
            website: u"",
            social-links: u"",
            verified: false,
            registration-date: stacks-block-height,
            total-content: u0,
            total-earnings: u0,
            follower-count: u0,
            following-count: u0,
            reputation-score: u100 ;; Every new user starts with a reputation of 100
        })

        ;; Update total users count
        (var-set total-users (+ (var-get total-users) u1))
        (var-set total-platform-fees-earned (+ current-total-fees profile-creation-fee))
        
        (ok true)
    )
)

;; @dsc
;; Updates the profile information of the sender. Only allows changes to display name, bio, avatar, and website

;; @params
;;  display-name (string-utf8 32): New display name for the user
;;  bio (string-utf8 256): Updated biography text
;;  avatar-hash (buff 32): New avatar image hash
;;  website (string-utf8 64): Updated website URL

;; Update user profile
(define-public (update-user-profile (display-name (string-utf8 32)) (bio (string-utf8 256)) (avatar-hash (buff 32)) (website (string-utf8 64)))
    (let
        (
            (current-profile (unwrap! (map-get? user-profiles tx-sender) err-profile-not-found))
        )

        ;; Update profile fields
        (map-set user-profiles tx-sender
            (merge current-profile {
                display-name: display-name,
                bio: bio,
                avatar-hash: avatar-hash,
                website: website
            })
        )
        (ok true)
    )
)

;; @dsc
;; Allows the sender to follow another user. Validates that both users have profiles, prevents self-following and duplicate follows,
;; then updates the follow relationship and follower/following counts

;; Follow another user
(define-public (follow-user (user-to-follow principal)) 
    (let
        (
            (follower-profile (unwrap! (map-get? user-profiles tx-sender) err-follower-profile-not-found))
            (following-profile (unwrap! (map-get? user-profiles user-to-follow) err-following-profile-not-found))
        )

        ;; Asserts not already following
        (asserts! (is-none (map-get? user-follows {follower: tx-sender, following: user-to-follow})) err-already-following)
        
        ;; Asserts not trying to follow self
        (asserts! (not (is-eq tx-sender user-to-follow)) err-cannot-follow-self)
        
        ;; Create follow relationship
        (map-set user-follows {follower: tx-sender, following: user-to-follow} {
            follow-date: stacks-block-height,
            active: true
        })
        
        ;; Update following count for follower
        (map-set user-profiles tx-sender 
            (merge follower-profile {
                following-count: (+ (get following-count follower-profile) u1)
            })
        )
        
        ;; Update follower count for followed user
        (map-set user-profiles user-to-follow 
            (merge following-profile {
                follower-count: (+ (get follower-count following-profile) u1)
            })
        )
        
        (ok true)
    )
)

;; Unfollow user
(define-public (unfollow-user (user-to-unfollow principal))
    (let
        (
            (follow-record (unwrap! (map-get? user-follows {follower: tx-sender, following: user-to-unfollow}) err-not-following))
            (follower-profile (unwrap! (map-get? user-profiles tx-sender) err-follower-profile-not-found))
            (following-profile (unwrap! (map-get? user-profiles user-to-unfollow) err-following-profile-not-found))
        )
        
        ;; Remove follow relationship
        (map-delete user-follows {follower: tx-sender, following: user-to-unfollow})
        
        ;; Update following count for follower
        (map-set user-profiles tx-sender 
            (merge follower-profile {
                following-count: (- (get following-count follower-profile) u1)
            })
        )
        
        ;; Update follower count for unfollowed user
        (map-set user-profiles user-to-unfollow 
            (merge following-profile {
                follower-count: (- (get follower-count following-profile) u1)
            })
        ) 
        
        (ok true)
    )
)

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Admin Functions ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; @dsc: Sets the platform's active status (active/inactive). Only callable by an admin
;; @params:
;;    active: bool - true to activate the platform, false to deactivate
;; Admin: Set platform active/inactive
(define-public (set-platform-active (active bool)) 
    ;; Begin the function definition for setting the platform's active status
    (begin
        ;; Assert that the caller is an admin; if not, return an error
        (asserts! (is-admin tx-sender) err-not-admin)

        ;; Set the platform's active status to the provided value (true or false)
        (var-set platform-active active)

        ;; Return the new active status as confirmation of the operation
        (ok active)
    )
)

;; @dsc: Enables or disables emergency pause for the platform. Only callable by an admin
;; @params:
;;    pause: bool - true to enable emergency pause, false to disable
;; Admin: Set emergency pause
(define-public (set-emergency-pause (pause bool))
    (begin
        ;; Assert that the caller is an admin; if not, return an error
        (asserts! (is-admin tx-sender) err-not-admin)

        ;; Set the emergency pause status to the provided value (true or false)
        (var-set emergency-pause pause)

        ;; Return the new pause status as confirmation of the operation
        (ok pause)
    )
)

;; @dsc: Adds a new admin to the platform. Only existing admins can add new admins
;; @params:
;;    new-admin: principal - the address of the user to be granted admin rights
(define-public (add-admin (new-admin principal))
    (let
        (
            (admins (var-get platform-admins))

            ;; Check if new-admin is already an admin
            (already-admin (is-some (index-of (var-get platform-admins) new-admin)))

            ;; Attempt to create the updated list of admins (will fail if over max)
            (updated-admins (as-max-len? (append (var-get platform-admins) new-admin) u10))
        )

            (begin
                ;; Ensure the caller is an admin
                (asserts! (is-admin tx-sender) err-not-admin)

                ;; Ensure new-admin is not already an admin
                (asserts! (not already-admin) err-already-admin)

                ;; Ensure admin list is not full and unwrap the result
                (var-set platform-admins (unwrap! updated-admins err-admin-list-full))

                ;; Return success
                (ok true)
            )
    )
)

(define-public (remove-admin (admin-to-remove principal))
    (let
        (
            ;; Retrieve the current list of admins
            (current-admins (var-get platform-admins))

            ;; Check if the caller is an admin
            (is-caller-admin (is-admin tx-sender))

            ;; Check if the admin to remove is actually in the admin list
            (is-admin-present (is-some (index-of current-admins admin-to-remove)))

            ;; Create a new admin list after filtering out the one to be removed
            (new-admin-list (fold filter-admin-helper current-admins (list)))
        )
    
            ;; Ensure the caller is an admin
            (asserts! is-caller-admin err-not-admin)

            ;; Ensure the admin to remove is actually in the admin list
            (asserts! is-admin-present err-not-admin)

            ;; Store the admin to remove temporarily
            (var-set admin-being-removed (some admin-to-remove))

            ;; Update the admin list with the new filtered list
            (var-set platform-admins new-admin-list)

            ;; Clear the temporary variable
            (var-set admin-being-removed none)

            ;; Return success
            (ok true)
    )
)

;; Check if a user is an admin
(define-read-only (is-user-admin (user principal))
    ;; Check if the provided user is in the list of platform administrators
    (is-some (index-of (var-get platform-admins) user))
)

