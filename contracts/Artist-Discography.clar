;; Artist Discograhpy
;; Contract that models an artist discogarphy
;; Written by dredge

;; Discography
;; An artists disscography is a  list of albums
;; The artist or an admin can start a discography & can add/remove albums

;; Albums
;; An album is a list of track + some adsditional info (such as when it was published)
;; The artist or an admin can start an album & and can add/remove tracks

;; Track 
;; A track is made up of a name, a duration (in seconds), & a possible feature (optional feature)
;; The artist or an admin can start a track & can add\remove tracks

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Cons, Vars, & Maps;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Admin list of principal
(define-data-var admins (list 10 principal) (list tx-sender))

;; Maps that keep track of a single track
(define-map track { artist: principal, album-id: uint, track-id: uint } { 
    title: (string-ascii 24),
    duration: uint,
    featured: (optional principal)
})

;; Maps that keep track of a single album
(define-map album { artist: principal, album-id: uint } {
     title: (string-ascii 24),
     tracks: (list 20 uint),
     height-published: uint
})

;; Map that keeps track of a discography
(define-map discography principal (list 10 uint))


;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Read Functions ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Get track data
;; To read data from "track" which is a map we need the following keys
(define-read-only (get-track-data (artist principal) (album-id uint) (track-id uint))
    (map-get? track {artist: artist, album-id: album-id, track-id: track-id})
)

;; Get featured artist
;; Let's ge the data of a featured artist using the "get" function
(define-read-only (get-featured-artist (artist principal) (album-id uint) (track-id uint))
    (get featured (map-get? track {artist: artist, album-id: album-id, track-id: track-id}))
)

;; Get album data
;; Let's try to read data from the album-map
(define-read-only (get-album-data (artist principal) (album-id uint))
        (map-get? album {artist: artist, album-id: album-id})
)
;; Get published
;; Let get just one property from the album map using "get" height-published
(define-read-only (get-album-height-published (artist principal) (album-id uint))
    (get height-published (map-get? album { artist: artist, album-id: album-id}))
)

;; Get discography
;; Let's read the artist discography-map
(define-read-only (get-discography (artist principal))
    (map-get? discography artist)
)

;; Get albums published

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Write Functions ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Add a track
;; @desc - function that allows a user/add to add a track.

;; We know that a track lives inside an album which lives inside a discography, we need to check if this artist have a discography.
;; if they want to add a track and they don't have a discograpy album just error out. But if they want to add an album and they don't
;; have a discography they can go ahead and add that

;; what if we are trying to add a track to an album does not exist, should it reject the track or allow it to create an album.
;; We need to tell the track what album we are writing to and to do that we need to write in the album-id
;; @params - title (string-ascii 24), duration (unit), featured (optional principal), album-id (uint),

(define-public (add-a-track (artist  principal) (title (string-ascii 24)) (duration uint) (featured (optional principal)) (album-id uint))
    (let ;; in our let variable let's check if there's an existing discography
        (
            (current-discography (unwrap! (map-get? discography artist) (err u0))) ;; if the artist does not have a discography "error out" this function
            (current-album (unwrap! (index-of current-discography album-id) (err u2))) ;; if the current album doen't exist error out
            (current-album-data (unwrap! (map-get? album {artist: artist, album-id: album-id}) (err u3))) ;; We have to unwrap this as well to make sure it exits
            (current-album-tracks (get tracks current-album-data)) ;; We get the list of tracks that map "current-album-data"
            (current-album-track-id (len current-album-tracks)) ;; Get the lenght of "current-album-tracks"
            (next-album-track-id (+ u1 current-album-track-id))
        )
        ;; We can go ahead and map-set the new track on 'line 112'
    
        ;; Assert that tx-sender is either artist or admin
        (asserts! (or (is-eq tx-sender artist) (is-some (index-of (var-get admins) tx-sender))) (err u1))

        ;; Assert that duration is less than 600 (10 mins)
        (asserts! (< duration u600) (err u3))
        
        ;;(map-set track {artist: artist, album-id: album-id, track-id: u0} { 
          ;;  title: title,
            ;;duration: duration,
            ;;featured: featured
            ;;}
        ;;)
 
        ;; We can go ahead and map-set the new track instead of doing u0, we do

        ;; Map-set new track
        (map-set track {artist: artist, album-id: album-id, track-id: next-album-track-id} { 
            title: title,
            duration: duration,
            featured: featured
            })

        ;; Map set album map by appending new track to album
        ;; The album map has 3 properties we just want to change the "track" 
        ;; We merge the key-value-pair that we care about which is "tracks:"
        ;; The merge function overwrites the track key by appending the new track
        (ok (map-set album {artist: artist, album-id: album-id}
            (merge
                current-album-data
                {tracks: (unwrap! (as-max-len? (append current-album-tracks next-album-track-id) u10) (err u4))}
            )
        ))
    ) 
)

;; We have "optional" in the params since we "Assert that tx-sender is either artist or admin"
;; When we get the discography for an artist, if it doesn't exist it will return "none" but we don't want it to exit out but create a new album

;; Add an Album

;; @desc - function that allows artist or admin to add a new album
;; @params - function that allows an artist or admin to add a new album or start a new discography, then add album

         ;;SUMMARY
                ;; Check whether discography exist, if it's an empty discograhpy we start a discography with current-album-id
                    ;; and then we set a new album with the same current-album-id 
                ;; If the discography exist then we use next-album-id
                    ;; 1. updating the discography by adding an album 
                    ;; 2. in the album map creating this new-album

;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;; Admin Functions ;;;;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;

;; Add admin
;; @dsc - Function that an existing admin can add another admin
;; @params - New admin (principal)
(define-public (add-admin (new-admin principal))
    (let
        (
            (test u0)
        )

        ;; Assert that tx-sender is an existing admin

        ;; Assert that new admin does not exist in the admin list

        ;; Append new admin to admin list

        (ok test)
    )
)

;; Remove admin
;; @desc -  function removes an existing admin
;; @params - Removed admin (principal)
(define-public (remove-admin (removed-admin principal))
    (let
        (
            (test u0)
        )
        
        ;; Assert that tx-sender is an existing admin

        ;; Assert that removed admin is an existing admin

        ;; Remove admin from admin list

        (ok test)
    )
)


;; Question
;; They're both the same type of error which is a list overfloww..
