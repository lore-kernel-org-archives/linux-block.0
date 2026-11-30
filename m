Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036703;
	b=3O+LBjGV+IC1XfDXX2lJv2kkoYucDhehjAsuBX7W7JwNdqLZM3FE/6MhPLdGDW79Ibol
	 d8t26oDx1lrCPBQAf8U+qzhO0+tkcuL3wlJKKLM+5a+zKSAl2aDyi7IQ+IDmhtRbw6mha
	 hdY26XFO/4/bFsJagseZUiGajTFSU1PZQumvgH/CfrNm8ndWSwtzjab18+dTazjahxY0T
	 dnxYaryzxoudvmkTen8DfH2d3SsMDh3DdB8RkmJ/Yfn3VcLKf+To2JX4wJHW7S8/PFpXZ
	 h/mjU/6H2ePGid/xv91B8V9BllZjmEgId+TcOTDATLnTu4f3gDpnktKSfEd+v6ytStw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T9wPiUUipeM4VQ8JH/cBSSqno2PmAf3Timh43xEkiyY=;
	b=Gc9xO4sUSpBfOpcgd3wdybl6rbmHrWkKXu2FZ5yZ7OKPsI4nm6NJ2CwWOwqfUjv2fabo
	 z29OI2Kq9jZvv+bYweLwSsoY0sa6iXpIhujGcUWljgbjH11pKLwYAfo49IYn7dSNVfN+u
	 SC7zythWD++u765qwj3326bgXj0iokDoAQ8uDteArq+smkUhwgYnbptSc+FCj13TVM/WP
	 4X7m2Sn65adV/usnDhPheHw0tv862l95GUvAt01/9M6+X/pebBmN+QF/f4uojSnG6wwbm
	 PrwRGSldyCJXXeUA2xrrjJsne4EjSyNLPgiFXRQJDAS9Sh4D0yLD19CbKe8dpgBmvqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1M7bVRQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E1C606A334;
	Mon, 30 Nov 2026 11:05:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n1M7bVRQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796036703;
	b=KjaG9Q3gj5nS/6jLSgzU5Mhglsjd8w6aXOQYOgVJOFQQnDbWqTjHxO+ARNyzhwFuvLCR
	 mh5YUxHkTstmAsfffLMn6xfZbB/hCeVfZ0iMPn7hmYkVagxUmmXMUHGzDB6dcAK7qcAKv
	 0GVRHdzZOaW4Ks3rUkIYiIsRk7ycNJhtxNOk7o6eA2BUwYiuIVInalarlBAXC6XSo2WSL
	 qCaVREIDED2CfDhPWSfedrcbQtQhYf8OIZSj7gu0BV7RROSfvuKMiGIG2UpIARKfLuD/E
	 iPvRK0CCv6y6uNyRLLYmfhE0eFkbSZLA2BLlkFJTVSWU6oDE3Opd9fnCdER8QbKLNlA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796036703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=T9wPiUUipeM4VQ8JH/cBSSqno2PmAf3Timh43xEkiyY=;
	b=t+N2vHTZzfQZK7lpKgkTuV+4nMwt4z22LWANjJ09VoCvmI8UwIAhXXX0MZK790ooFOFQ
	 /X+BtO7rNugWIcdfJ+3rDVKWAmDI9cADg3bi16qkF1cBPEDdXcmasnPDJM0/0yt7Sfj3u
	 4o2PYmf+DA2CPtzbcyeLJDmj9laMX8F9jDQQu9Xbe9sh82PnW4DbZnzxpm0B2Fx0gn4/S
	 FxYaiU/noeRKZo8yfoK1ED5DiDCWYdxsmMx9IEITyRAq9pZeNwgLh2JfEbbFb+/1b+J7z
	 oClOX/7t9WO+0Vfp0oOTY49W2EdaVBBFC9jJ94YOBuLkKDPWPP61x/zkC9FMEIR+jwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B78C01F00929;
	Mon, 30 Nov 2026 11:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036703;
	bh=T9wPiUUipeM4VQ8JH/cBSSqno2PmAf3Timh43xEkiyY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=n1M7bVRQdvvIDOKkMPRCSgu4I6uh5RvsL0vFuAStRWujL6jw8oYegWiAEb8EiPle6
	 8sUtk4SqNZlbEqr6A3v1OCOeJrCukRxvwA7M1kZDaHT2Kxb0KwMZyZJ5NoWfIZKFuc
	 BEXMILr2Ka/Iiyn9hpTdgA8qDCoJxbetL/GG+Ld1O2EWYaHv6rPc13beCjHfbjXLJ0
	 lb06xYd1jZaPdqHiuF98XTDgbssR4Jmku47BkPiV7oCLEmi4KJLyRFY45LsNEeogHU
	 5kZUeD1Yd+QvuMmKmge8wrS1TlO95taCSLZNIVslPjlubukXP+soUwtqMXGEzh2+dp
	 F0YPGepRiVwGQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4912B4E7CD;
	Mon, 30 Nov 2026 11:04:56 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 12:04:47 +0100
Subject: [PATCH RFC v2 1/2] block: rnull: stop zero-filling at the backing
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
Message-Id: <20261130-fix-rnull-memory-backed-correctness-v2-1-250755ece813@gmail.com>
References: <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
In-Reply-To: <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036695; l=2529;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=KRAlJYUX9NClhycgT/B75DPxqAC+Nkf+JHn37pCQwq4=;
 b=+6+mqhosO7pY6+Q5WLnlyqfzg+MfXI8/73MlDGW50lTPs+fL8nBZU7X9ldloKzVPXcaJekVt5
 gRI7Qw0JTNhApoSUYb4MqzxPKzhhzrqHkVPEDi1elWqxsTHlmcINRDJ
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


