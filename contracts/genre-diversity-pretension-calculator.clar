;; Genre Diversity Pretension Calculator
;; Tracks how you curate playlists to look cooler for next year's Wrapped

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u200))
(define-constant err-not-found (err u201))
(define-constant err-already-exists (err u202))
(define-constant err-invalid-input (err u203))
(define-constant err-unauthorized (err u204))

;; Pretension thresholds
(define-constant low-pretension-threshold u30)
(define-constant medium-pretension-threshold u60)
(define-constant high-pretension-threshold u85)

;; Data Variables
(define-data-var total-playlists-tracked uint u0)
(define-data-var total-genre-additions uint u0)
(define-data-var global-pretension-average uint u0)

;; Data Maps
(define-map user-playlist-data
  principal
  {
    total-playlists: uint,
    total-genres: uint,
    pretension-score: uint,
    authenticity-rating: uint,
    last-curation-block: uint,
    strategic-additions: uint,
    wrapped-readiness: uint,
    performance-ratio: uint
  }
)

(define-map playlist-entries
  { user: principal, playlist-id: uint }
  {
    playlist-name: (string-ascii 100),
    genre-count: uint,
    obscure-artist-count: uint,
    mainstream-artist-count: uint,
    pretension-level: uint,
    created-block: uint,
    last-modified: uint
  }
)

(define-map genre-tracking
  { user: principal, genre: (string-ascii 50) }
  {
    added-block: uint,
    artist-count: uint,
    is-strategic: bool,
    obscurity-score: uint,
    contribution-to-pretension: uint
  }
)

(define-map curation-behavior
  { user: principal, timestamp: uint }
  {
    action-type: (string-ascii 50),
    motivation: (string-ascii 100),
    authenticity-delta: int,
    pretension-delta: int
  }
)

(define-map wrapped-preparation
  { user: principal, season: uint }
  {
    preparation-start: uint,
    additions-made: uint,
    removals-made: uint,
    final-pretension: uint,
    target-image: (string-ascii 100)
  }
)

;; Private Functions
(define-private (calculate-pretension-score 
    (genre-count uint) 
    (obscure-count uint) 
    (mainstream-count uint))
  (let
    (
      (diversity-factor (if (> genre-count u10) u30 (* genre-count u3)))
      (obscurity-bonus (* obscure-count u5))
      (mainstream-penalty (/ mainstream-count u2))
      (raw-score (+ diversity-factor obscurity-bonus))
    )
    (if (> raw-score mainstream-penalty)
      (- raw-score mainstream-penalty)
      u0
    )
  )
)

(define-private (calculate-authenticity
    (pretension uint)
    (strategic-count uint))
  (let
    (
      (strategic-penalty (* strategic-count u10))
      (base-authenticity u100)
    )
    (if (> base-authenticity (+ pretension strategic-penalty))
      (- base-authenticity (+ (/ pretension u2) strategic-penalty))
      u10
    )
  )
)

(define-private (determine-wrapped-readiness (pretension uint) (genre-count uint))
  (if (and (>= pretension medium-pretension-threshold) (>= genre-count u8))
    u90
    (if (>= pretension low-pretension-threshold)
      u60
      u30
    )
  )
)

;; Public Functions
(define-public (initialize-user-tracking)
  (let
    (
      (caller tx-sender)
    )
    (asserts! (is-none (map-get? user-playlist-data caller)) err-already-exists)
    (map-set user-playlist-data caller
      {
        total-playlists: u0,
        total-genres: u0,
        pretension-score: u0,
        authenticity-rating: u100,
        last-curation-block: stacks-block-height,
        strategic-additions: u0,
        wrapped-readiness: u0,
        performance-ratio: u0
      }
    )
    (ok true)
  )
)

(define-public (add-playlist-entry 
    (playlist-name (string-ascii 100))
    (genre-count uint)
    (obscure-count uint)
    (mainstream-count uint))
  (let
    (
      (caller tx-sender)
      (user-data (unwrap! (map-get? user-playlist-data caller) err-not-found))
      (playlist-id (get total-playlists user-data))
      (pretension (calculate-pretension-score genre-count obscure-count mainstream-count))
    )
    (map-set playlist-entries
      { user: caller, playlist-id: playlist-id }
      {
        playlist-name: playlist-name,
        genre-count: genre-count,
        obscure-artist-count: obscure-count,
        mainstream-artist-count: mainstream-count,
        pretension-level: pretension,
        created-block: stacks-block-height,
        last-modified: stacks-block-height
      }
    )
    (map-set user-playlist-data caller
      (merge user-data {
        total-playlists: (+ playlist-id u1),
        last-curation-block: stacks-block-height
      })
    )
    (var-set total-playlists-tracked (+ (var-get total-playlists-tracked) u1))
    (ok pretension)
  )
)

(define-public (track-genre-addition
    (genre (string-ascii 50))
    (artist-count uint)
    (is-strategic bool)
    (obscurity uint))
  (let
    (
      (caller tx-sender)
      (user-data (unwrap! (map-get? user-playlist-data caller) err-not-found))
      (contribution (/ (* obscurity (if is-strategic u2 u1)) u10))
    )
    (asserts! (<= obscurity u100) err-invalid-input)
    (map-set genre-tracking
      { user: caller, genre: genre }
      {
        added-block: stacks-block-height,
        artist-count: artist-count,
        is-strategic: is-strategic,
        obscurity-score: obscurity,
        contribution-to-pretension: contribution
      }
    )
    (map-set user-playlist-data caller
      (merge user-data {
        total-genres: (+ (get total-genres user-data) u1),
        strategic-additions: (if is-strategic 
          (+ (get strategic-additions user-data) u1)
          (get strategic-additions user-data)
        )
      })
    )
    (var-set total-genre-additions (+ (var-get total-genre-additions) u1))
    (ok contribution)
  )
)

(define-public (calculate-current-pretension-score)
  (let
    (
      (caller tx-sender)
      (user-data (unwrap! (map-get? user-playlist-data caller) err-not-found))
      (total-genres (get total-genres user-data))
      (strategic-count (get strategic-additions user-data))
      (base-pretension (* total-genres u5))
      (strategic-bonus (* strategic-count u8))
      (final-pretension (+ base-pretension strategic-bonus))
      (authenticity (calculate-authenticity final-pretension strategic-count))
      (readiness (determine-wrapped-readiness final-pretension total-genres))
    )
    (map-set user-playlist-data caller
      (merge user-data {
        pretension-score: final-pretension,
        authenticity-rating: authenticity,
        wrapped-readiness: readiness,
        performance-ratio: (if (> authenticity u0) (/ (* final-pretension u100) authenticity) u100)
      })
    )
    (ok final-pretension)
  )
)

(define-public (log-curation-behavior
    (action (string-ascii 50))
    (motivation (string-ascii 100))
    (auth-delta int)
    (pret-delta int))
  (let
    (
      (caller tx-sender)
      (user-data (unwrap! (map-get? user-playlist-data caller) err-not-found))
    )
    (map-set curation-behavior
      { user: caller, timestamp: stacks-block-height }
      {
        action-type: action,
        motivation: motivation,
        authenticity-delta: auth-delta,
        pretension-delta: pret-delta
      }
    )
    (ok true)
  )
)

(define-public (start-wrapped-preparation
    (season uint)
    (target-image (string-ascii 100)))
  (let
    (
      (caller tx-sender)
      (user-data (unwrap! (map-get? user-playlist-data caller) err-not-found))
    )
    (map-set wrapped-preparation
      { user: caller, season: season }
      {
        preparation-start: stacks-block-height,
        additions-made: u0,
        removals-made: u0,
        final-pretension: (get pretension-score user-data),
        target-image: target-image
      }
    )
    (ok true)
  )
)

;; Read-only Functions
(define-read-only (get-user-data (user principal))
  (ok (map-get? user-playlist-data user))
)

(define-read-only (get-pretension-score (user principal))
  (ok (get pretension-score (unwrap! (map-get? user-playlist-data user) err-not-found)))
)

(define-read-only (get-authenticity-rating (user principal))
  (ok (get authenticity-rating (unwrap! (map-get? user-playlist-data user) err-not-found)))
)

(define-read-only (get-wrapped-readiness (user principal))
  (ok (get wrapped-readiness (unwrap! (map-get? user-playlist-data user) err-not-found)))
)

(define-read-only (get-playlist-entry (user principal) (playlist-id uint))
  (ok (map-get? playlist-entries { user: user, playlist-id: playlist-id }))
)

(define-read-only (get-genre-info (user principal) (genre (string-ascii 50)))
  (ok (map-get? genre-tracking { user: user, genre: genre }))
)

(define-read-only (get-curation-behavior (user principal) (timestamp uint))
  (ok (map-get? curation-behavior { user: user, timestamp: timestamp }))
)

(define-read-only (get-wrapped-prep (user principal) (season uint))
  (ok (map-get? wrapped-preparation { user: user, season: season }))
)

(define-read-only (get-global-stats)
  (ok {
    total-playlists: (var-get total-playlists-tracked),
    total-genres: (var-get total-genre-additions),
    avg-pretension: (var-get global-pretension-average)
  })
)

(define-read-only (assess-pretension-level (score uint))
  (ok 
    (if (>= score high-pretension-threshold)
      "Extremely Pretentious"
      (if (>= score medium-pretension-threshold)
        "Moderately Pretentious"
        (if (>= score low-pretension-threshold)
          "Slightly Pretentious"
          "Authentic"
        )
      )
    )
  )
)

;; title: genre-diversity-pretension-calculator
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

