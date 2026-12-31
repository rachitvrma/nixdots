// Symlink this file into the default profile
// =========================================================================
// UI, Theming & New Tab Cleanup
// =========================================================================
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true); // Enable userChrome.css / userContent.css
user_pref("browser.urlbar.trimURLs", false);                            // Show full URLs including https://
user_pref("browser.tabs.loadBookmarksInTabs", true);                    // Open bookmarks in a new tab
user_pref("browser.tabs.unloadOnLowMemory", true);                      // Unload background tabs under RAM pressure
user_pref("browser.newtabpage.activity-stream.feeds.topsites", false);  // Hide sponsored/default top sites
user_pref("browser.newtabpage.activity-stream.feeds.section.topstories", false); // Hide Pocket/recommended stories
user_pref("browser.newtabpage.activity-stream.showSponsored", false);
user_pref("browser.newtabpage.activity-stream.showSponsoredTopSites", false);
user_pref("extensions.pocket.enabled", false);                          // Disable Pocket completely

// =========================================================================
// Telemetry, Studies & Experiments
// =========================================================================
user_pref("datareporting.healthreport.uploadEnabled", false);
user_pref("datareporting.policy.dataSubmissionEnabled", false);
user_pref("toolkit.telemetry.enabled", false);
user_pref("toolkit.telemetry.unified", false);
user_pref("toolkit.telemetry.archive.enabled", false);
user_pref("app.shield.optoutstudies.enabled", false);
user_pref("app.normandy.enabled", false);
user_pref("breakpad.reportURL", "");
user_pref("browser.tabs.crashReporting.sendReport", false);

// =========================================================================
// Network & Prefetching
// =========================================================================
user_pref("network.prefetch-next", false);                              // Stop preloading linked pages
user_pref("network.dns.disablePrefetch", true);                         // Stop prefetching DNS on hover
user_pref("network.predictor.enabled", false);                          // Disable network predictor
user_pref("network.http.speculative-parallel-limit", 0);                // No speculative connections on hover
user_pref("browser.places.speculativeConnect.enabled", false);
user_pref("browser.urlbar.speculativeConnect.enabled", false);
user_pref("network.IDN_show_punycode", true);                           // Show punycode to catch spoofing domains

// DNS-over-HTTPS: 5 = off (use system DNS), 2 = default with fallback, 3 = strict
user_pref("network.trr.mode", 5);

// =========================================================================
// Privacy & Security (Low Breakage)
// =========================================================================
user_pref("browser.contentblocking.category", "strict");                // Strict Enhanced Tracking Protection
user_pref("dom.security.https_only_mode", true);                        // Force HTTPS everywhere
user_pref("privacy.userContext.enabled", true);                         // Enable Multi-Account Containers UI
user_pref("privacy.userContext.ui.enabled", true);
user_pref("pdfjs.enableScripting", false);                              // Disable JS inside PDF viewer
user_pref("media.peerconnection.ice.default_address_only", true);       // Prevent WebRTC leaking local LAN IPs

// Disable built-in password manager & form autofill (useful if using Bitwarden/rbw/pass)
user_pref("signon.rememberSignons", false);
user_pref("signon.autofillForms", false);
user_pref("browser.formfill.enable", false);
user_pref("extensions.formautofill.addresses.enabled", false);
user_pref("extensions.formautofill.creditCards.enabled", false);

// Disable URL bar search suggestions & sponsored quick-suggest
user_pref("browser.search.suggest.enabled", false);
user_pref("browser.urlbar.suggest.searches", false);
user_pref("browser.urlbar.quicksuggest.enabled", false);
user_pref("browser.urlbar.suggest.quicksuggest.nonsponsored", false);
user_pref("browser.urlbar.suggest.quicksuggest.sponsored", false);

// =========================================================================
// Session & Cache
// =========================================================================
user_pref("browser.sessionstore.privacy_level", 2);                     // Don't save extra form/scroll data
user_pref("browser.pagethumbnails.capturing_disabled", true);           // Don't capture page thumbnails to disk
