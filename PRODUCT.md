# Product

<!-- impeccable:product-schema 1 -->

## Platform

adaptive

## Users

Customers in Islamabad and Rawalpindi who need a household service and want to compare verified independent providers before booking. Providers who manage a profile, offerings, and incoming requests. An administrator who verifies providers and monitors the platform from a desktop browser.

Inferred from the accepted SRS and SDD because this pass was asked to proceed without questions.

## Product Purpose

Homease lets a customer search verified providers by service type and area, compare fixed PKR prices and ratings, and request a timed booking. Success is a completed booking with a saved agreed price, a clear status timeline, and a review after the job.

## Positioning

Homease is a comparison marketplace for independent, admin-verified providers. It is not a company-managed dispatch service. Verification means an admin has seen one CNIC front image. It is not a skill test.

## Operating Context

Customers and providers use a Flutter Android app. The administrator uses a Flutter Web portal. Payment is cash on service. Times are Asia/Karachi. The first version covers Islamabad and Rawalpindi using the frozen area list.

## Capabilities and Constraints

Confirmed capabilities are those in SRS version 1.2: registration and login, provider profiles and offerings, CNIC verification, search, the five-status booking lifecycle, Pending address and phone redaction, overlap prevention, reviews, issues, no-shows, strikes, suspension, in-app notifications, and the admin portal.

Out of scope: online payment, maps, chat, AI matching, push and email notifications, quotations, a customer website, and iOS.

Screen designs are documentation artifacts. Application coding is not part of this pass.

## Brand Commitments

Product name: Homease. Interface language: English. The requested feel is calm, trustworthy, modern, and easy to scan.

## Evidence on Hand

Accepted documents: `docs/srs/Homease-SRS.md` version 1.2 and `docs/sdd/Homease-SDD.md` version 1.0. No real provider photos, CNIC images, or customer personal data are on hand. Demonstration names and prices in the screen designs are labeled as demonstration content.

## Product Principles

- Show only verified providers in the public catalogue.
- Keep full address and phone hidden from the provider until Accept.
- Keep booking rules visible: status, agreed price, and allowed actions.
- Prefer scanable task screens over decoration.
