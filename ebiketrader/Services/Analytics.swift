//
//  Analytics.swift
//  ebiketrader
//

import FirebaseAnalytics

/// Mirrors ebiketrader.net's src/lib/analytics.ts so the same event names show
/// up in GA4 whichever platform a seller uses. Google Ads counts app
/// conversions by importing these Firebase events, which is why there is no
/// Ads-specific call here.
enum AppAnalytics {
    /// Fired once a brand-new listing has been written (see
    /// ListingFormView's save) — not on edits, so they never double-count.
    static func listingPosted(listingId: String) {
        Analytics.logEvent("listing_posted", parameters: ["listing_id": listingId])
    }
}
