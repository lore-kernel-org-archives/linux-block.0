Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031101;
	b=X0eQsctabXHuS4LcfJHR7LS4/wBuNwVYMXnrK9VrbQh+pzsHKLVLZf8UtmBU2H18APKl
	 WE430kw3iSHmtx6XXjetGTJSfvCAk7BVHWqqj/ZXP8G+G/505m9juW93oKmlq85Oy/PwP
	 YTt4J+X4IPBJrZjYk6edE9yb47nwr+QXASzezEGijqqkCG1ZSekG7D3O/9K9gZAtmXi4U
	 ep5Ml44cHRNdJSn7FI+BNCNbaYgzqiLxUrZni+g3ScDC30UC868jPfxF1FdbyuywJapKT
	 K+ehMt0c87T1yxUWb+44e+bulXEtJV2y6H0GhOtKj2PS31BiJjOkm6Fyc6ksovQpcyg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031101;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T9wPiUUipeM4VQ8JH/cBSSqno2PmAf3Timh43xEkiyY=;
	b=lq1KK6+p0ynGxVMN3T7o+R0JPdLMEwzIa+fu6VMKkneV9I+4nmTUgWZNzV94rVm387EV
	 oIu9nmuhQwhB/8EKDk1VshHYKFry1+nbs3pK27hDrQrhpGjaAppYQuetpOGVQVIOjKwVy
	 rhvqWnzLNtCjtOHkxDld+1TnPeOW9kEhu1/7UUq4cpbZcK2KWQbifrgJLeexyr7uRS+FS
	 I6ttBzr4QEowgnSlG3fuPv7YagxBhIXer0CBFyqII7li0P9SRRdpJ+QW/tkhn8Fu7UY9P
	 HmPg++PZd2JGmtkQaV4kqzhkfG2DAVr62tjde+m8MK/fZdUWm1UEWY8/5NeLDcjUaxw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsqOqJqO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97BC0606A335;
	Mon, 30 Nov 2026 09:31:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsqOqJqO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031101;
	b=LtfyQueeaT4aGWLZkGVBujk90XnR6Dn7SezucVguLPf6vhQSo6OSO0uslP187yiUZqXF
	 uMlHop8edBC1rIW6llQq3/ZJRSz8MBANjseUlSc6vcYPJ3UBAAol7C2KA/cTF56+aV/o5
	 Unt40/ufL10P9IQoRoTE4m19KmmbZJZGlpZQRGmZFDpjjKEDl2brqXU7W6qBdhemsSbnA
	 5JjsRKGjq08u0vONhLo5flNJxfe5T3VRBjFLzTUaos0rP1VL1l4vt7aY+sYDCPOyV3ML0
	 Gu2onMXaNv4UuE8Vw8kCvJQpZtCj7T9BS86h9GaSHLN6d5gbULEksqUPsknIH/zA74A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031101;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T9wPiUUipeM4VQ8JH/cBSSqno2PmAf3Timh43xEkiyY=;
	b=hDHrr6IxkD9Vx8l2wOaWQlqIJYyx9DLrQhh36QbgPzndsQ86hCQh/Io7/ChsWy2Ea6mv
	 itIBGQ7wG0sVPadhRB/G6vDtYQM1eygCixMivs2IJ7FDbxfBCpPGIagwgoZ6wgFw3jE6/
	 fX9Uk7i1FU1c+YsrK6n6+BfjIyZccWSQspbvulK23UNXs4F3q9QTch8qHEKkqlNAnZy96
	 uyDBR+MC9bHyGkGeQu++sGhGeDObVHelWs5WyfikgvR4Pz9CoOy+DUkChYMwBCInPlsc8
	 PwSFz8UtQPWUN7f/nZdIP444jDnWDgYm99hAHGFd8vf+Kcl4wW2k1c3TB1jUES3vZsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9398E1F00899;
	Mon, 30 Nov 2026 09:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031101;
	bh=T9wPiUUipeM4VQ8JH/cBSSqno2PmAf3Timh43xEkiyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HsqOqJqOKYabhI7IVgQOQzaU/yH3FWo4SS+qqhm5JiCzrMzKlO+ZFMiPAz60H1dwA
	 JfIfJPu8WaeEjA93+AYN9ebg8PNptN/jLB8hhKVfrdOfvp11Yq+vTcZ5C+CpaIY835
	 Cdf/Z0d0zw2TgYQBzkEwt+fuH/klNmpcKn4LDQYqokD8lYqkTs1rR5ofdq7UqXlsgU
	 brnyw7j28ZKEBbW8y/JQ4m195xNX8vVZLoRcOAFfIXu0g9LqDDGMu9p8kJ28hu75lv
	 hmWjU2KamgTEMbp0acLmBgWKExCWrSGHd3GqXZjw+E7uN+zFRr1pYWT6en8oAHQdyQ
	 knRUtRzBt01Eg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D9D924E773;
	Mon, 30 Nov 2026 09:31:36 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 10:31:33 +0100
Subject: [PATCH RFC 1/2] block: rnull: stop zero-filling at the backing
 page boundary
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-fix-rnull-memory-backed-correctness-v1-1-ff16977610c0@gmail.com>
References: <20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com>
In-Reply-To: <20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796031096; l=2529;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=KRAlJYUX9NClhycgT/B75DPxqAC+Nkf+JHn37pCQwq4=;
 b=JxZyuwD2DJja3fKiNiGaGiyDFVyMKXkrB5tf0O+NOVDtk8r+8Fw3op+IZL2vkz73sQML+f1r1
 yRGD0sQXIkGD/UO6WpMW7nWbBFXLdGKJx3NOEbCHIZ0dI/N/sVYJaVQ
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

A sector-aligned read can start in an unwritten backing page and
continue into a resident page within the same bio segment. Filling
the segment page with zeroes can overwrite the part of the read
that should have come from the resident page.

Limit zero-filling to the current backing page, then look up the
next page. Advance the storage position by the sectors copied.

Fixes: 15484843cc92 ("block: rnull: add memory backing")
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/rnull/rnull.rs | 27 +++++++++++++--------------
 1 file changed, 13 insertions(+), 14 deletions(-)

diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 9f99fe46826a1..0ce1c27b53db6 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -705,21 +705,20 @@ fn read<'a, 'b, 'c>(
         let access = self.storage.access(tree_guard, None);
 
         while !segment.at_end() {
-            let page = access.get_read_page(sector);
-
-            match page {
-                Some(page) => {
-                    // CAST: Page offset always fits in 32 bits.
-                    let page_offset = ((sector & u64::from(block::PAGE_SECTOR_MASK))
-                        << block::SECTOR_SHIFT) as usize;
-
-                    // CAST: Casting from `usize` to `u64` never overflows.
-                    sector += segment.write(&page.page().as_slice()[page_offset..]) as u64
-                        >> block::SECTOR_SHIFT;
+            // CAST: Page offset always fits in 32 bits.
+            let page_offset =
+                ((sector & u64::from(block::PAGE_SECTOR_MASK)) << SECTOR_SHIFT) as usize;
+            let page_remaining = PAGE_SIZE - page_offset;
+            let copied = match access.get_read_page(sector) {
+                Some(page) => segment.write(&page.page().as_slice()[page_offset..]),
+                None if segment.len() as usize > page_remaining => {
+                    static ZEROES: [u8; PAGE_SIZE] = [0; PAGE_SIZE];
+                    segment.write(&ZEROES[..page_remaining])
                 }
-                // CAST: Casting from `usize` to `u64` never overflows.
-                None => sector += bytes_to_sectors(segment.zero_page() as u64),
-            }
+                None => segment.zero_page(),
+            };
+            // CAST: A segment copy is no larger than a page.
+            sector += (copied as u64) >> SECTOR_SHIFT;
         }
 
         Ok(())

-- 
2.56.1


