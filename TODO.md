# NOTES

---
Dec 1 is the deadline for people to contact and get their info updated (we've overwhelmingly got the most important contributors, I'd guess over 90% in terms of royalty $$ owed)
Dec 1 we switch all revenue streams from the CIC to the LLC
Over the month of December we send out royalties. I'm thinking I can script up their delivery so that it isn't 200 manual transactions
The CIC donates any money leftover to charity (probably based on the charities we have worked with before) at which point the CIC can cease operations
Anyone wanting royalties or credit corrections after Jan 1 talks to the LLC

== NOVEMBER ==
  - ✅ Add Expansion credits
  - ✅ start trying to update payment info to see if there's blockers
  - ✅ Make paypal account for LLC
  - Recompute splits/chits and figure out how much is actually owed
    - ✅ tracks
    - ✅ albums
    - ✅ merch
  - ✅ Gut check calculations with one or two artists, looking at revenue for product, split, and payed out
  - ✅ look at how bad overpayments sit
  - mark beacon as paid up
  - ✅ compare aggregate revenues to aggregate royalties

== DEC 1 ==
  - ✅ issue payouts for any outstanding money: Bandcamp, DistroKid, Patreon
  - ✅ update bank account: Bandcamp, DistroKid, Patreon
  - ✅ Generate latest sales reports and update
  - ✅ Recompute all chits
  - $20K in paypal, $6K on the way
  - How much do we owe:
      $29,970.63 outstanding to artists
      $6,869.26 outstanding to charities
      $27,822.62 outstanding to artists with a paypal account
      $23,845.98 excluding Beacon as negotiated
      $20,534.61 outstanding to artists with a paypal account that has been confirmed during the contacting process

== EARLY DEC ==
  - ✅ Script to update/confirm data with spreadsheet
  - ✅ code script to generate payments



== EARLY NEXT YEAR ==
  - ✅ remove promises of tapes and shirts from patreon
  - ✅ Reach out to patreon members, confirming they want to continue to donate
  - set up meeting with admin + community teams to talk about future
  - Do taxes for LLC
  - wind down CIC
----


Deadline, Timeline


Contract: if we don't make at least X in a year, we won't do payouts < $10
Payments less transaction fees
Clarify songwriter/contributor/associated credits in contract (or separate policy doc)
After going through song credits:
  - look for places where splits don’t match any contributors, songwriters != splits
  - properly assign album/merch credits (don't blind copy! art, no gang vocals, etc)
  - update discord for all artists
  - regenerate chits and look at financial situation
  - update credits on bandcamp and app as requested

Compute donated royalties from date of last payout

Rework charities to be independent of splits - hard-coded amount per release (computed from first 3 months), then org


- Finalize contract
  - reach out to Bertie
- Blast out
  - write up
  - discord, email
- Confirm info
  - need discord access?
  - show just the list
    - songwriter
    - album contributions
      - which songs?
    - no money
    - historical and current:
      - paypal
      - name/credits
      - discord handles
- Fundraiser
  - talk to the community
    - album, live show, merch, gofundme

TODO:
- Artist access
  - Setup permissions to allow artists to see their contributions but hide accounting
  - ensure artists can edit their own profiles and paypal info
  - audit non-admin access to data
- remove Patreon except "signed artists"
- revisit `redo-payouts` and `rework-donations` branches, is it worth merging
- revisit Patreon. Might be best to drop completely and say patreon is all 
- Migrate to heroku - (requires postgres)
- rails 8
- Re-think donations
  - how do charities work?
  - how does donating your royalties work if you've already been paid?
  - you should still be able to see your earnings even if donating
  - forwarding to another payee? jen/rolo?
  - Lamb/L@L/SigFigs?
- Separate credits table (copy from splits)


- CIC can't just give debts and money over to LLC due to asset lock. Only another UK CIC/charity could do that
- However, we could create a business contract between CIC and LLC for LLC to manage payments
- IP shouldn't be a problem to write off as $0 value, very common
- Merch we'll need to write off, donate, or sell (garage sale anyone??)
- CIC needs to not be trading for 3 months before shutting down
- Any leftover money will go to designated charity (Equality Scotland) by default, can send it to a different charity with one form
- Accounting year ends July 31st, can apply for one extension (up to September?) every 5 years
- Possible for non-UK citizens to become directors

# TODO

- Calculate artist royalties owed to July 31 2025
- shut down unneeded gmail accounts to save money
- allow artists to join, view contributions, add artist profiles, update payment info, sign contract
- LLC taxes
- re-work donated royalties: track payouts but pay to org instead
- re-work charity payouts to be a one-time fixed amount (determined retroactively after a specified date)
- cache is not scalable, find better solution
- Rails 8 upgrade
- mobile friendly for tables
- Patreon
- Check that can access all accounts without phone number, so we can turn that off
- Get rid of merch
- income: Twitch, YouTube? (probably via DistroKid)
      Twitch is like 40GBP a year, not meaningful. Can send to org

[Phase 4 - additional features]
- better parsing of credits: instead of markdown, links to twitter,etc
- allow artist to see their own payee info
- allow payees to forward their contributions to another payee (rebuild opt-out around this using forwards to FS-000)
- Alternate display currencies (still paid out in single currency)
- artist contributions outside of splits
- artist images
- Allow Artist to edit their own profile and see their payouts
- Public content: view Projects, Tracks, Artist profile
- Bandcamp integration - auto-import sales (or button to upload report)
- Distrokid integration - auto-import sales (or button to upload report)
- Paypal integration - issue payments (after manual review)

-----


# weird exceptions

skip splits
      - ron monstera (fundamentals)
      - Unnamed Gender Chores Release
      - ashes
      - My Baby Wouldn't Pass a Turing Test

limiter-released - >2 tracks limiter released and in the feedback. added manually
ron monstera (fundamentals) -> track by ethan geller 

mike townsend trilogy remapped to quintilogy

skip bandcamp
    - https://garlicbreadandroses.bandcamp.com/album/take-care-of-yourself 12 sales


two internal merch orders of #14 cassette have no payee??


discogs count doesn't line up 40 vs 39 (limiter?)

expenses only from album sales, not streaming? else how to divide?

expenses can come after payments have come in, causing the possibility of over-paying royalties

org takes loss on returns (very small, ~$3 distrokid, unable to identify in bandcamp)
skipping return of Back for Good (-1.0e-06)
skipping return of Burn Towns Get Money (-0.7000772)
skipping return of Boyfriend (-0.70022442)
skipping return of Dial Tone (-0.70022442)
skipping return of we are the garages (vol 4) (-0.76203553)
skipping return of bones to ohio (anyone else) (-0.01097669)


skus on home sheet don't align with bandcamp. remap document created, preferring home sheet skus


missing from bandcamp: 
https://fourth-strike.bandcamp.com/merch/fourth-strike-sticker
FSR-FSS
added manually


no exact indication of what the feb tape for patreon was.
patreon says:
2021-02-19: our cassettes for the month are in the printing process right now (no spoilers, but it's a long overdue tape)
2021-04-20: Thanks for bearing with us while we got cassette tape production under control - we caught up on February's tapes, which will be available to everyone very shortly, and have March and April's on the way.

Thus it must be one that wasn't available for sale before Feb 2020, was "long overdue" at said point, couldn't have been sold on bandcamp
until around April of 2020, and wasn't sold as one of the other months. Based on these clues, my best guess is it was away games, which
was released in Oct 2020 but wasn't for sale as a tape until April 2021.

      C-WTB-001 sept 2020
      C-WTB-002 dec 2020
      C-REV-001 dec 2020
      C-ENC-001 sept 2020
      C-ENC-002 
C-AWY-001 april 2021 :thinking:
      C-STM-001 sold in dec 2020
      C-DEI-001 sold in oct 2020
      C-LVB-001 [march]
      C-BOB-001 sold in nov 2020
      C-NEO-001 [jan]
      C-14+-001 [april]
      C-BTM-001 was a CD, not a tape
      C-CON-001 [may]
      C-TPH-001 [june]


(no spoilers, but it's a long overdue tape),

How to handle forwards, e.g. rolo -> jen, INOM -> fs? Just paypal info, or explicit feature?


    # TG-PCBO: C-BOB-001 # CASSETTE, ''BLATTLE OF THE BLANDS''
    # TG-NF-PCN0: C-NEO-001 # neon fakes
    # C-14+: C-14+-001 # #14
    # TG-WATB: T-WTB # We are the band tee
    # TG-D8T: T-DEI-80 # DEICIDE - 80s TEE
    # TG-KTG8: T-KTG-80 # KILL THE GODS - 80s TEE
    # CON-001: C-CON-001 # CONSUMED – CASSETTE, CON-001 
    # C-WTB-001: C-WTB-002
    # T-UNDG: TG-UTP
    # P-UNDG: P-UND
    # T-DB22: FSR-DB22
    # T-LADB: TG-LDBF # LIVE @ DESERT BUS FOR HOPE
    # T-SGL: TG-SGLT # SEATTLE GARAGES LOGO TEE
    # T-GEC: T-GCR # ''gender chores'' - rainbow logo tee
    # FSR-002: FSR-FSS # FOURTH STRIKE STICKER # TODO: confirm
    # # BtM has weird skus on bandcamp
    # T-DST: BTM-TDOS-S # ''THE DEATHS OF SEBASTIAN TELEPHONE'' TEE
    # T-KFP: BTM-KFTP   # ''KILLER FOR THE PIES'' TEE
    # T-BHH: BTM-BHHS   # ''BRUSHED HIS HAND'' SWEATSHIRT
    # P-DST: BTM-TDOS-1 # The Deaths of Sebastian Telephone [12x12]
    # M-INE: BTM-ISNE   # ''IT'S NOT EASY'' - COLOR-CHANGING MUG
    # # same splits for both variants
    # T-GVD: [T-GVD-FIT, T-GVD-UNI]
