;; title: 
;; author:
;; Description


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

;; Social Features Errors
(define-constant err-already-following (err u71))
(define-constant err-cannot-follow-self (err u72))
(define-constant err-not-following (err u73))

;; Admin & Authorization Errors
(define-constant err-not-admin (err u81))
(define-constant err-already-admin (err u82))
(define-constant err-admin-list-full (err u83))
(define-constant err-not-an-admin (err u84))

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

;; NFT Ownership Map
;; Tracks each NFT by a unique number (uint)

(define-map nft-tokens uint {
    owner: principal,                   ;; Who owns the NFT
    content-id: uint,                   ;; The content this NFT is linked to
    mint-date: uint,                    ;; When the NFT was created
    price: uint,                        ;; Original price when first sold
    royalty-percentage: uint,           ;; How much the creator earns on resales
    total-sales: uint,                  ;; How many times this NFT has been sold
    current-price: uint,                ;; Price if listed for sale now
    for-sale: bool                      ;; True if it's currently for sale
})

;; Creator Royalties Map
;; Keeps track of royalty settings and earnings for each content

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

;; Get NFT details by token ID
(define-read-only (get-nft-details (token-id uint))
    (map-get? nft-tokens token-id)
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

;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Private Functions ;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Check if platform is active and not paused
(define-private (platform-operational) 
    (and (var-get platform-active) (not (var-get emergency-pause)))
)

;; Calculate platform fee amount
;; Calculates the platform's fee as a percentage of the given amount
;; (u100 is the unsigned integer 100, used for percentage calculation)
(define-private (calculate-platform-fee (amount uint))
    (/ (* amount platform-tip-percentage) u100)
)

;; Validate content category
(define-private (valid-category (category uint))
    (and (>= category category-fashion-show) (<= category category-review))
)
;; The function checks that category is greater than or equal to category-fashion-show (u1), and
;; category is less than or equal to category-review (u5)
;; So, only values u1, u2, u3, u4, and u5 pass this check which matches all defined categories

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
        (asserts! (platform-operational) err-platform-not-operational)

        ;; Asserts platform is not on emergency pause
        (asserts! (not (var-get emergency-pause)) err-emergency-pause-active)

        ;; Asserts user has profile registered
        (asserts! (is-some (map-get? user-profiles tx-sender)) err-no-user-profile)

        ;; Asserts category is valid
        (asserts! (valid-category category) err-invalid-category)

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
        )

        ;; Asserts content exists and belongs to tx-sender
        (asserts! (is-eq tx-sender (get creator current-content)) err-not-content-creator)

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

;; Mint NFT from registered content
;; @dsc Mints an NFT from registered content, setting its initial price and royalty percentage
;; @params
;;  content-id (uint): The unique identifier for the content being minted as an NFT
;;  initial-price (uint): The initial price set for the NFT
;;  royalty-percentage (uint): The percentage of sales that will be paid as royalties to the content creator
(define-public (mint-content-nft (content-id uint) (initial-price uint) (royalty-percentage uint)) 
    (let
        (
            (current-content (unwrap! (map-get? content-registry content-id) err-content-not-found))
            (nft-id content-id) ;; Using content-id as NFT token-id
            (current-total-fees (var-get total-platform-fees-earned))    
        )

        ;; Asserts content exists and belongs to the tx-sender
        (asserts! (is-eq tx-sender (get creator current-content)) err-not-content-creator)
        
        ;; Asserts content not already minted as NFT
        (asserts! (not (get is-nft current-content)) err-already-minted)
        
        ;; Asserts royalty percentage is valid (max 20%)
        (asserts! (<= royalty-percentage max-royalty-percentage) err-royalty-too-high)
        
        ;; Pay NFT minting fee
        (unwrap! (stx-transfer? nft-minting-fee tx-sender deployer) err-minting-fee-failed)
        
        ;; Create NFT record
        (map-set nft-tokens nft-id {
            owner: tx-sender,
            content-id: content-id,
            mint-date: stacks-block-height,
            price: initial-price,
            royalty-percentage: royalty-percentage,
            total-sales: u0,
            current-price: initial-price,
            for-sale: false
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
        
        ;; Update platform NFT count
        (var-set total-nfts-minted (+ (var-get total-nfts-minted) u1))
        (var-set total-platform-fees-earned (+ current-total-fees nft-minting-fee))
        
        (ok nft-id)
    )
)

;; List NFT for sale
;; @dsc Lists an existing NFT for sale at a specified asking price
;; @params 
;;  token-id (uint): The unique identifier of the NFT being listed for sale
;;  listing-price (uint): The price at which the NFT is being offered for sale
(define-public (list-nft-for-sale (token-id uint) (listing-price uint))
    (let
        (
            (current-nft (unwrap! (map-get? nft-tokens token-id) err-nft-not-found))
        )

        ;; Asserts NFT exists and is owned by tx-sender
        (asserts! (is-eq tx-sender (get owner current-nft)) err-not-nft-owner)

        ;; Set NFT as for-sale with asking price
        (map-set nft-tokens token-id
            (merge current-nft {
                for-sale: true,
                current-price: listing-price
            })
        )

        (ok true)
    )
)

;; Purchase NFT from marketplace
;; @dsc Facilitates the purchase of an NFT from the marketplace, transferring payment to the seller and managing royalties
;; @params token-id (uint): The unique identifier of the NFT being purchased
(define-public (purchase-nft (token-id uint))
    (let
        (
            (current-nft (unwrap! (map-get? nft-tokens token-id) err-nft-not-found))
            (seller (get owner current-nft))
            (sale-price (get current-price current-nft))
            (royalty-info (map-get? content-royalties (get content-id current-nft)))
            (royalty-amount (if (is-some royalty-info)
                (calculate-royalty sale-price (get royalty-percentage (unwrap-panic royalty-info)))
                u0
            ))
            (platform-fee (calculate-platform-fee sale-price))
            (seller-amount (- (- sale-price royalty-amount) platform-fee))
        )

        ;; Asserts NFT exists and is for sale
        (asserts! (get for-sale current-nft) err-nft-not-for-sale)
        
        ;; Asserts buyer is not the current owner
        (asserts! (not (is-eq tx-sender seller)) err-cannot-buy-own-nft)
        
        ;; Transfer payment to seller
        (unwrap! (stx-transfer? seller-amount tx-sender seller) err-payment-to-seller-failed)
        
        ;; Pay royalty to original creator (if applicable)
        (if (> royalty-amount u0)
            (let ((creator (get creator (unwrap-panic royalty-info))))
                (unwrap! (stx-transfer? royalty-amount tx-sender creator) err-royalty-payment-failed)
                ;; Update royalty earnings
                (map-set content-royalties (get content-id current-nft)
                    (merge (unwrap-panic royalty-info) {
                        total-royalties-earned: (+ (get total-royalties-earned (unwrap-panic royalty-info)) royalty-amount)
                    })
                )
            )
            
            true
        )

        ;; Pay platform fee
        (unwrap! (stx-transfer? platform-fee tx-sender deployer) err-platform-fee-failed)

        ;; Transfer NFT ownership
        (map-set nft-tokens token-id 
            (merge current-nft {
                owner: tx-sender,
                for-sale: false,
                total-sales: (+ (get total-sales current-nft) u1)
            })
        )

        (ok true)
    )
)

;; Unlist NFT from sale
;; @dsc Removes an NFT from sale, making it no longer available for purchase
;; @params token-id (uint): The unique identifier of the NFT being unlisted from sale
(define-public (unlist-nft (token-id uint))
    (let ((current-nft (unwrap! (map-get? nft-tokens token-id) err-nft-not-found)))
        (begin
            (map-set nft-tokens token-id (merge current-nft { for-sale: false }))
            (ok true)
        )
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
    (begin
        ;; Ensure the caller is an admin
        (asserts! (is-admin tx-sender) err-not-admin)

        ;; Retrieve the current list of admins and check if new-admin is already present
        (let 
            (
                (admins (var-get platform-admins))
                (already-admin (is-some (index-of admins new-admin)))
            )
            ;; Ensure new-admin is not already an admin
            (asserts! (not already-admin) err-already-admin)

            ;; Create an updated list of admins including the new admin
            ;; Use append with the element directly, not wrapped in a list
            (let 
                (
                    (updated-admins (unwrap! (as-max-len? (append admins new-admin) u10) err-admin-list-full))
                )
                ;; Update the admin list
                (var-set platform-admins updated-admins)
                (ok true)
            )
        )
    )
)

;; Store the admin to remove temporarily
(define-data-var admin-being-removed (optional principal) none)

;; @dsc: Removes an admin from the platform. Only existing admins can remove other admins
;; @params:
;;    admin-to-remove: principal - the address of the admin to be removed
(define-public (remove-admin (admin-to-remove principal))
    (let ((current-admins (var-get platform-admins)))
        ;; Ensure the caller is an admin
        (asserts! (is-admin tx-sender) err-not-admin)
        
        ;; Ensure the admin to remove is actually in the admin list
        (asserts! (is-some (index-of current-admins admin-to-remove)) err-not-an-admin)
        
        ;; Store the admin to remove temporarily
        (var-set admin-being-removed (some admin-to-remove))
        
        ;; Rebuild the list without the admin to remove
        (let ((new-admin-list (fold filter-admin-helper current-admins (list))))
            (var-set platform-admins new-admin-list)
            ;; Clear the temporary variable
            (var-set admin-being-removed none)
            (ok true)
        )
    )
)

;; Helper function that adds admins to new list, excluding the one being removed
(define-private (filter-admin-helper (admin principal) (acc (list 10 principal)))
    (let ((admin-to-exclude (var-get admin-being-removed)))
        (if (and (is-some admin-to-exclude) (is-eq admin (unwrap-panic admin-to-exclude)))
            acc  ;; Skip this admin
            (unwrap-panic (as-max-len? (append acc admin) u10))  ;; Add to list
        )
    )
)

;; Check if a user is an admin
(define-read-only (is-user-admin (user principal))
    ;; Check if the provided user is in the list of platform administrators
    (is-some (index-of (var-get platform-admins) user))
)
