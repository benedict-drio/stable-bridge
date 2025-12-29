(use-trait ft-trait .sip-010-trait-ft-standard.sip-010-trait)
(use-trait nft-trait .nft-trait.nft-trait)
;; ... rest of your contract code ...
;; Define listing errors
(define-constant ERR_EXPIRY_IN_PAST (err u1000))
(define-constant ERR_PRICE_ZERO (err u1001))

;; Define cancelling and fulfilling errors
(define-constant ERR_UNKNOWN_LISTING (err u2000))
(define-constant ERR_UNAUTHORISED (err u2001))
(define-constant ERR_LISTING_EXPIRED (err u2002))
(define-constant ERR_NFT_ASSET_MISMATCH (err u2003))
(define-constant ERR_PAYMENT_ASSET_MISMATCH (err u2004))
(define-constant ERR_MAKER_TAKER_EQUAL (err u2005))
(define-constant ERR_UNINTENDED_TAKER (err u2006))
(define-constant ERR_ASSET_CONTRACT_NOT_WHITELISTED (err u2007))
(define-constant ERR_PAYMENT_CONTRACT_NOT_WHITELISTED (err u2008))
(define-constant ERR_PAYMENT_CONTRACT_MISMATCH (err u101)) ;; Define the missing error constant

;; Define contract owner
(define-constant contract-owner tx-sender)

;; Define error constants
(define-constant ERR_ASSET_CONTRACT_MISMATCH (err u1002))
(define-constant ERR_INVALID_TOKEN_ID (err u1003))
(define-constant ERR_INVALID_PRICE (err u1004))

;; Define a map data structure for the asset listings
(define-map listings
  uint
  {
    maker: principal,
    taker: (optional principal),
    token-id: uint,
    nft-asset-contract: principal,
    expiry: uint,
    price: uint,
    payment-asset-contract: (optional principal)
  }
)