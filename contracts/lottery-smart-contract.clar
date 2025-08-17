;; NFT Lottery Ticket Contract
;; Represent lottery entries as NFTs where winners are drawn later

;; Define the NFT
(define-non-fungible-token lottery-ticket uint)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))
(define-constant err-lottery-ended (err u102))
(define-constant err-invalid-ticket (err u103))
(define-constant err-insufficient-payment (err u104))

;; Contract variables
(define-data-var ticket-counter uint u0)
(define-data-var ticket-price uint u1000000) ;; 1 STX in microSTX
(define-data-var lottery-active bool true)
(define-data-var winner-ticket-id uint u0)

;; Maps
(define-map ticket-metadata uint {owner: principal, purchase-block: uint, is-winner: bool})

;; Users can buy NFT lottery tickets by paying STX
(define-public (purchase-ticket)
  (let ((current-ticket-id (+ (var-get ticket-counter) u1))
        (ticket-cost (var-get ticket-price)))
    (begin
      ;; Check if lottery is still active
      (asserts! (var-get lottery-active) err-lottery-ended)
      
      ;; Transfer STX payment to contract
      (try! (stx-transfer? ticket-cost tx-sender (as-contract tx-sender)))
      
      ;; Mint NFT ticket to buyer
      (try! (nft-mint? lottery-ticket current-ticket-id tx-sender))
      
      ;; Store ticket metadata
      (map-set ticket-metadata current-ticket-id 
               {owner: tx-sender, 
                purchase-block: stacks-block-height, 
                is-winner: false})
      
      ;; Update ticket counter
      (var-set ticket-counter current-ticket-id)
      
      (ok current-ticket-id))))

;; Contract owner can draw a random winner from all sold tickets
(define-public (draw-winner)
  (let ((total-tickets (var-get ticket-counter))
        ;; Simple randomization using block height and total tickets
        (random-seed (mod (+ stacks-block-height total-tickets) total-tickets))
        (winning-ticket-id (+ random-seed u1)))
    (begin
      ;; Only contract owner can draw winner
      (asserts! (is-eq tx-sender contract-owner) err-owner-only)
      
      ;; Check if lottery is still active
      (asserts! (var-get lottery-active) err-lottery-ended)
      
      ;; Ensure there are tickets sold
      (asserts! (> total-tickets u0) err-invalid-ticket)
      
      ;; Mark the winning ticket
      (match (map-get? ticket-metadata winning-ticket-id)
        ticket-data 
        (begin
          (map-set ticket-metadata winning-ticket-id 
                   (merge ticket-data {is-winner: true}))
          (var-set winner-ticket-id winning-ticket-id)
          (var-set lottery-active false)
          (ok winning-ticket-id))
        err-invalid-ticket))))

;; Read-only functions for querying contract state

;; Get ticket information
(define-read-only (get-ticket-info (ticket-id uint))
  (map-get? ticket-metadata ticket-id))

;; Get total tickets sold
(define-read-only (get-total-tickets)
  (ok (var-get ticket-counter)))

;; Get ticket price
(define-read-only (get-ticket-price)
  (ok (var-get ticket-price)))

;; Check if lottery is active
(define-read-only (is-lottery-active)
  (ok (var-get lottery-active)))

;; Get winner ticket ID
(define-read-only (get-winner-ticket)
  (ok (var-get winner-ticket-id)))

;; Get ticket owner
(define-read-only (get-ticket-owner (ticket-id uint))
  (nft-get-owner? lottery-ticket ticket-id))

;; Check if specific ticket is winner
(define-read-only (is-winning-ticket (ticket-id uint))
  (match (map-get? ticket-metadata ticket-id)
    ticket-data (ok (get is-winner ticket-data))
    (ok false)))