Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.30.211.244
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381103;
	b=H7HFiR6GeYHLuwwVXh/MBsaXim6iFI7sy47FgbUVApmVosQFOs15ResMnBboMjpwOpTp
	 IKP8TgeljkwmedfdVeyvLU2hhyvkpaWDaK0QgpXtD/vDnCSp2rXvhgCbucycGc0kMSrF1
	 Ic3Gp7IYsu9AQqni80k3/Ichr4MTAHy0SaQptYttbTuisGrcK8/g3RozKjnOE56FtFBsC
	 WUILFEbw4HU7rKurE3KEju0zi5jYNCU2PWZ7uXUmWwydXEXkcplDw0fhmRPN4LoGHjrC3
	 +1cpy//wv8AYCxpIU2a2qNXZ+fCtgweIT3Qz7hqrCzv8NGqD3zj51To3dETJaJwER5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381103;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-HalOne-ID:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pAqqh6rz30EMFMb9AJZwllQo4U8JfFhPMa/PLu3nf90=;
	b=xGKyE2SLNc/1rFoEqWuJoEoDayHdhSwbcwLdcWvAEeNUvbp/0oSZYApy63VcmmMnIMix
	 kvxTcp863/5nCqLxdrkxR2nOzi5HTisGE1yThwM5QOnHz5cXpRc7DqVTyqH0N9l3OFA5v
	 WaO4COTTO8NzyWhO7wUx+OoMrybBHeWZgk4/tXXLcMdspC7lfnKsRO3BgSlRDguPV9q7Z
	 OZX7i+WdWNqeeceqT+nFY1P8wDnOyPzQokh+ASV85pzVeSCYhvEfmoY5S8SnVRZEgcXZ8
	 d8jkKJV2yT3MM59ZruZGsII/1pM+KEaoG7OwgmWF+KDscJMmD77i2fbAYcY6oQHj6bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=konsulko.se;
	spf=none smtp.mailfrom=konsulko.se;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=qMvY5Zi2;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=7i6SA0Gj;
	arc=none smtp.remote-ip=46.30.211.244
Received: from mailrelay-egress5.pub.mailoutpod3-cph3.one.com (mailrelay-egress5.pub.mailoutpod3-cph3.one.com [46.30.211.244])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A3CF606A332
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 10:45:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A3CF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=konsulko.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=konsulko.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=konsulko.se header.i=@konsulko.se header.a=rsa-sha256 header.s=rsa2 header.b=qMvY5Zi2;
	dkim=pass header.d=konsulko.se header.i=@konsulko.se header.a=ed25519-sha256 header.s=ed2 header.b=7i6SA0Gj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796381100; x=1796985900;
	d=konsulko.se; s=rsa2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=pAqqh6rz30EMFMb9AJZwllQo4U8JfFhPMa/PLu3nf90=;
	b=qMvY5Zi2kEHTq9ljIo2geOMDOY987BUm9Dg5T7U5uf6anEfIA8Gwq6V8qjKFQlzHKlvdCtSr3KcRa
	 sVOTKiRT+tf4w5m/Y00ukeIAUXUcs3BXcsUc9LkaOmygQeC2rNQNesFO6SZF5c92kRxVxTB82xGOPC
	 2tF9fY2CJETwHpY0yddLxefBBqIQ9SxNU+8eS1Qn8Rc5bDvTRZi5PQFI5MtwkiYEDyvp6y8ujU0+46
	 ZdF8VCbzvdFGcdyPBM2APUQ3QBMuiVNROkduBZF1X49KGyEFKb6KnsMCTDDDGZRUvTjKp3MYkVEh7a
	 +5K7pK7ePcSfKY8xQD4x0oryxccNK3A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796381100; x=1796985900;
	d=konsulko.se; s=ed2;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:
	 from;
	bh=pAqqh6rz30EMFMb9AJZwllQo4U8JfFhPMa/PLu3nf90=;
	b=7i6SA0Gjp4u01ERIDDpT0rqLMEdrS34fuEWAzau1O6/FOzTq7Kq6FhUwHzkLOo9mMbv0rXwjtM/pi
	 gvC4WjCAg==
X-HalOne-ID: b1804f2a-efcf-11f1-9465-bf243b326965
Received: from vitaly-vul-HP-EliteBook.. (m90-129-126-114.cust.tele2.se [90.129.126.114])
	by mailrelay2.pub.mailoutpod3-cph3.one.com (Halon) with ESMTPSA
	id b1804f2a-efcf-11f1-9465-bf243b326965;
	Fri, 04 Dec 2026 10:44:59 +0000 (UTC)
From: Vitaly Wool <vitaly.wool@konsulko.se>
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	Bjorn Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur Ozkan <work@onurozkan.dev>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vitaly Wool <vitaly.wool@konsulko.se>
Subject: [PATCH] rnull: do not zero past the backing page
Date: Fri,  4 Dec 2026 11:44:34 +0100
Message-ID: <20261204104434.234417-1-vitaly.wool@konsulko.se>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When a read hits a backing page that was never written, rnull fills the
segment with zeroes up to the end of the segment's current page, which
is a page of the bio, not of the backing store. If the read does not
start at the beginning of the backing page, the zeroes run on into the
next backing page, which may hold data, and the read returns zeroes for
it. For instance, with 512 byte blocks, a direct read of 4K at sector 7
into a page aligned buffer, where only sector 8 was written, returns
zeroes for sector 8. Fix this.

Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>
Assisted-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 drivers/block/rnull/rnull.rs | 26 +++++++++++++-------------
 rust/kernel/block/bio/vec.rs | 10 +++++-----
 2 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 9f99fe46826a..88bbd97845ee 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -707,19 +707,19 @@ fn read<'a, 'b, 'c>(
         while !segment.at_end() {
             let page = access.get_read_page(sector);
 
-            match page {
-                Some(page) => {
-                    // CAST: Page offset always fits in 32 bits.
-                    let page_offset = ((sector & u64::from(block::PAGE_SECTOR_MASK))
-                        << block::SECTOR_SHIFT) as usize;
-
-                    // CAST: Casting from `usize` to `u64` never overflows.
-                    sector += segment.write(&page.page().as_slice()[page_offset..]) as u64
-                        >> block::SECTOR_SHIFT;
-                }
-                // CAST: Casting from `usize` to `u64` never overflows.
-                None => sector += bytes_to_sectors(segment.zero_page() as u64),
-            }
+            // CAST: Page offset always fits in 32 bits.
+            let page_offset =
+                ((sector & u64::from(block::PAGE_SECTOR_MASK)) << block::SECTOR_SHIFT) as usize;
+
+            // Copy at most up to the end of the backing page: the next one may hold data even if
+            // this one does not.
+            let copied = match page {
+                Some(page) => segment.write(&page.page().as_slice()[page_offset..]),
+                None => segment.zero_page(PAGE_SIZE - page_offset),
+            };
+
+            // CAST: Casting from `usize` to `u64` never overflows.
+            sector += copied as u64 >> block::SECTOR_SHIFT;
         }
 
         Ok(())
diff --git a/rust/kernel/block/bio/vec.rs b/rust/kernel/block/bio/vec.rs
index 4d84d07b2cf2..b5bd2d0a461e 100644
--- a/rust/kernel/block/bio/vec.rs
+++ b/rust/kernel/block/bio/vec.rs
@@ -174,15 +174,15 @@ pub fn write(&mut self, src: &[u8]) -> usize {
 
     /// Copy zeroes to the current page of this segment.
     ///
-    /// Copies  `PAGE_SIZE - (self.offset() % PAGE_SIZE` bytes of data to this
-    /// segment starting at `self.offset()`. This call will advance offset and reduce length of
-    /// `self`.
+    /// Copies at most `max_len` zero bytes to this segment starting at `self.offset()`, and never
+    /// past the end of the current page, i.e. at most `PAGE_SIZE - (self.offset() % PAGE_SIZE)`
+    /// bytes. This call will advance offset and reduce length of `self`.
     ///
     /// Returns the number of bytes written to this segment.
     #[inline]
-    pub fn zero_page(&mut self) -> usize {
+    pub fn zero_page(&mut self, max_len: usize) -> usize {
         let offset = self.offset() % PAGE_SIZE;
-        let length = (PAGE_SIZE - offset).min(self.len() as usize);
+        let length = (PAGE_SIZE - offset).min(self.len() as usize).min(max_len);
         let page_idx = self.offset() / PAGE_SIZE;
 
         let dst_page = self.page(page_idx);
-- 
2.39.5

