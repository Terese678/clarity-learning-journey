
;; title: clarity-basics-1b

;; Day 25: Introduction to maps 
;; Function reviewed: (define-map), map-get?, map-set 
;; maps are hash storages that help store values associated to a key for efficient tracking
;; maps have key values that help track a data value (or multiple data values ) tied to unique entities or users 

;; (define-map) is the function for defining the properties of a map function
;; (map-get?) helps us retrieve values from a map
;;(map-set) helps us update a map
;; (map-insert) helps us update a map with values that you cannot afford to override 


;; EXAMPLE
;; Define a voter-map that tracks the username, age and voter-id of a voter by associating it with the user's principal (user's address on the blockchain)
;; @params: the user's principal is key value
;; data values include: 
;; username: (string-ascii 34), 
;; age: uint, 
;; voter-id: uint 
(define-map voter-map principal {
    username: (string-ascii 34),
    voter-age: uint,
    voter-id: uint
 })

;; Retrieve the voter map data
(define-read-only (get-voter-map (who principal)) 
    (map-get? voter-map tx-sender)
)


;; We need to hardcode some new values into the voter-map
;; Public function (Update-voter-map)
;; @desc: updates the voter-map
;; @param: It takes in the following arguments
;; 1. username
;; 2. age
;;Constants
(define-constant ERR_ALREADY_REGISTERED (err 401))

(define-public (update-voter-map (new_username (string-ascii 34)) (new_age uint) (new_voter-id uint))
(begin 
;; fail if this user already has a voter ID in the map
    (asserts! (is-none (map-get? voter-map tx-sender)) ERR_ALREADY_REGISTERED)

;; update (map-set) the voter-map with new details of a new voter that cannot be overridden by any new update
    (ok (map-set voter-map tx-sender {
        username: new_username,
        voter-age: new_age,
        voter-id: new_voter-id
        }))
        

))

;; Day 25 b Intro to map Part 2 -
;; function reviewed: 
;; (get key-name tuple)
;; This helps you "get" or retrieve a value that is associated with a key from a map or tuple

;; Write a read-only function to retrieve username 
(define-read-only (get-username) 
    ;; get or retrieve username from a map-get? voter-map
    ;; In simple English, GRAB the voter-map first using map-get?, 
    ;; then GRAB the username from your GRABBED voter-map
    (get username ;; it grabs username from grabbed voter-map below
        (map-get? voter-map tx-sender) ;; it grabs voter-map here
    )
)


;; Write a read-only function to retrieve age
(define-read-only (get-voter-age)
    (get voter-age (map-get? voter-map tx-sender)) 
)




;; Day 26: Merge
;; Merge is used to update define-map function with data that was/were not originally in the original map, but needed to give additional 
;; information

;; Day 27:  Let 
;; Let is used to declare local variables for use within a function. They only work inside the function, and not for other functions.

(let 
        ;; here we declare our local vars
    (   
        ;;
    )
        ;; here we write the body of our function

        (ok true)
    )




;; ASSIGNMENT

;; Expand on the school voters system 
;; create a map tracking non-teaching staff
;; go back to the kids-cast-votes and assert also that new-teaching-staff is found in the teaching-staff map, but not in the non-teaching-staff
   ;; clue: (asserts new-teacher (map-get? teaching-staff {}) (not (some new-teacher non-teaching-staff))
    ;; if thenew-teaching-staff is found in the former, then let student cast their vote 

    ;; NOTE, you might be needing to use some or all of the following: "get", unwrap!" or "default-to"