Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796036708;
	b=SID/lVJLaHBCROo+BI8rbw1hzNEbms8YrZxxbIpRXi85sy0qu4tuovWg6fQHsK+eQj3K
	 RJl0X/ptq1D7lbqzCPqy/j9NpRtDmzvTQzyt9P08ffwPdqDVejqdifRYRXwbUw4m+9KRG
	 /UxkpdbcQCk1EpBBuL91+EWhZYZ5Q0mJNA18q+aq9Zlaqcj5RxL7KSaXis/8w8Jo5Uau+
	 tqdgnqht9TrxP+XqM90vGDHCNFUVe3LsvZkilC0F6BV2Vx10TLQq6f07zCsd20r5yb/Lu
	 9L1Z3z2witmX7oLXQCWtnBTcYyfd64FlDAnJatxV8TtJNgW21msaIfZZR1g9+Hi+obA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036708;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GZe+CfwG4xb4jQHUhWKxYRGOT7J8cvZ9e8jVx9JjtBc=;
	b=l48FP0TTVOzDuSAJmNO55D9sRRjoxVe1fMMIJWPrLo4jQVZbyfH4joiOm1F8oUqffTqs
	 SZwGkoanh5jG81iwrNH5ToMJtnB2hXqtDPTaUCLMiDiIfv70VJp7Ldgp+6yHQsdr7IZlk
	 fYkxeY2/7fZo54Bs5f2SHUkkEdJn/cVTEvJhAUeC++GibVqFlCbmCr7+EQSySdl1ipgbT
	 lC4xNFWiEOjRwasw267UFunP2Rsf/S6N/to4kpFQeN8dUd80fkaHwHo+efr5Ezv0WgUgM
	 LBw0HuLb/Aq7FyVAYMRDVlsDP7UOqKuAtB/0dGt5RKeeGT9vyAaEk8563jgNijv5fjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBcfljNh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95928606A331;
	Mon, 30 Nov 2026 11:05:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBcfljNh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796036708;
	b=uFAncdo7/s0t9pNLZiTe9IJMXGaoYpTgb3qjWogw8nUYNIZsM0M0MJ5MHf/TI3SsBs4i
	 Njkryxb6yUZm+dRMvI/o/ELkaVguXhYXCL4F9VwQgpZUmwg7poeLa0WMoktz16XLCdzcP
	 tsaJYlALZdUTohIz1osvK7mPqjAS45JY9/JgPwxDAB2YSe3DkNmR+s+ADIG0oIsae4yvF
	 VYd/jmeeljlyGwh99Ws4Cm8blLlxP/2Je/7lXBJxjfWsPELl5TbRDKYTy8NgO+fgnK/61
	 kohvLb31D/L8iS4q/On5n2yxZ/N1jPm5TYWKRaRDK6zNyj1XeWCyuKs0IloGfFroLEQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796036708;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GZe+CfwG4xb4jQHUhWKxYRGOT7J8cvZ9e8jVx9JjtBc=;
	b=Jj4qFTN4JPvqKc0/g9pnjz3A3X5pjHGWfHsaESQ2zFwWswm6DOv8QDlE2tAgVs7E01VH
	 L51ids1X2vRjIt68MlAbJcokrNfYdhH3MpqHxnURvXgrpwJMkl/s1pB7KN++pB711kXIT
	 ph7Vg4WRrJdbq+PJ0HRAPonxnv9gou4JPSlMLVbtJfaOLLGPl4R/LsMMa66SRZhw1/ifU
	 CdHIVHP5VdngpahviatjyhNYAxziLODux8y/af8I2KQn6RuCbGIw8uhYW1lE/caIsSlon
	 Sn72+iX6greAyh/2jpx6aly7fpaXqHIWCPjlT7rgmndyBuM6myPpi7Bo/2oTr1oIHjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DB8761F0089C;
	Mon, 30 Nov 2026 11:04:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796036708;
	bh=GZe+CfwG4xb4jQHUhWKxYRGOT7J8cvZ9e8jVx9JjtBc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FBcfljNhjXnxqjxTB6JQ/yACjPKovMyW9T0ErHsmPK8ASnwhtoYDRJHe4daiWBBZ7
	 3mT1A4Tli99xEkDXheSAaB5zWB609akYEPTaMWY8C1MBwyotDe6LMA32uhuP8UlJa2
	 42fM2uFav5S1UX0dxh1wp5y6tFISGrW4RNozlWf1V+sww7idP8gc72hQ/PEuRyUlq1
	 fi3u+XWc0UKklatppzlLvOOjdT4PelOlDS/h2Pwuq0r5NJi+wkEnfIkBH0csmco852
	 rMPDn35hCdyueLswKu25sbNAdxib6vnOngzgJa7nQnBc1WygI9Yi94ZoeuLXS1UlDh
	 zEWBf+fpmilYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6A8614E7D7;
	Mon, 30 Nov 2026 11:04:56 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 12:04:48 +0100
Subject: [PATCH RFC v2 2/2] block: rnull: track uncached discard coverage
 by sector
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
Message-Id: <20261130-fix-rnull-memory-backed-correctness-v2-2-250755ece813@gmail.com>
References: <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
In-Reply-To: <20261130-fix-rnull-memory-backed-correctness-v2-0-250755ece813@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036695; l=6089;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=Yjl4yiEaR6WIqIaUp2BrG2rnr5BhxWlE4U92bypewWE=;
 b=GD9Ir+Nfm5Tg/PRGS/EOLYORsypN+DJ5PP+n5bMl4OalC+Pd7KXAeG1RfK6gSYjMQnr3cso/y
 71r+BmSpZxqDbX9+bMCp6P4RNNMNHuseZNf5PF1enaG2LrySkRwtyMD
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit

From: Peder Bergan <peder.bergan@gmail.com>

A configfs device can retain its backing storage when it is
powered off and brought back with a different logical block
size. Block-based occupancy cannot then describe which sectors
an uncached discard covers. A partial discard can drop a page
with data outside the requested range, or leave a fully discarded
page allocated.

Mark the sectors actually written to uncached pages. Step through
uncached discard ranges by backing page and free a page when its
final occupied sector is discarded.

Fixes: b2e667324057 ("block: rnull: add volatile cache emulation")
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/rnull/disk_storage.rs      | 40 +++++++++++++++++++++++++-------
 drivers/block/rnull/disk_storage/page.rs | 16 +++++++++++++
 drivers/block/rnull/rnull.rs             | 12 +++++++---
 3 files changed, 56 insertions(+), 12 deletions(-)

diff --git a/drivers/block/rnull/disk_storage.rs b/drivers/block/rnull/disk_storage.rs
index bb50a1c6cb9ee..5cdef47ee1c78 100644
--- a/drivers/block/rnull/disk_storage.rs
+++ b/drivers/block/rnull/disk_storage.rs
@@ -1,6 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 
-use crate::util::*;
+use crate::util::{bytes_to_sectors, sectors_to_bytes};
 use core::pin::Pin;
 use kernel::{
     block,
@@ -65,16 +65,38 @@ pub(crate) fn lock(&self) -> SpinLockGuard<'_, Pin<KBox<TreeContainer>>> {
 
     pub(crate) fn discard(&self, mut sector: u64, sectors: u32) {
         let tree_guard = self.lock();
-        let mut cache_guard = tree_guard.cache_tree.lock();
-        let mut disk_guard = tree_guard.disk_tree.lock();
 
-        let mut remaining_bytes = sectors_to_bytes(sectors);
+        if self.cache_enabled() {
+            let mut cache_guard = tree_guard.cache_tree.lock();
+            let mut disk_guard = tree_guard.disk_tree.lock();
 
-        while remaining_bytes > 0 {
-            self.free_sector(&mut cache_guard, &mut disk_guard, sector);
-            let processed = remaining_bytes.min(self.block_size);
-            sector += Into::<u64>::into(bytes_to_sectors(processed));
-            remaining_bytes -= processed;
+            let mut remaining_bytes = sectors_to_bytes(sectors);
+
+            while remaining_bytes > 0 {
+                self.free_sector(&mut cache_guard, &mut disk_guard, sector);
+                let processed = remaining_bytes.min(self.block_size);
+                sector += Into::<u64>::into(bytes_to_sectors(processed));
+                remaining_bytes -= processed;
+            }
+        } else {
+            let mut disk_guard = tree_guard.disk_tree.lock();
+            let end = sector + u64::from(sectors);
+            Self::discard_uncached(&mut disk_guard, sector, end);
+        }
+    }
+
+    fn discard_uncached(tree: &mut xarray::MutGuard<'_, TreeNode>, mut sector: u64, end: u64) {
+        while sector < end {
+            let offset = sector & u64::from(block::PAGE_SECTOR_MASK);
+            let count = (end - sector).min(u64::from(PAGE_SECTORS) - offset) as u32;
+            let index = DiskStorageAccess::to_index(sector);
+            if let Some(page) = tree.get_mut(index) {
+                page.free_sectors(sector, count);
+                if page.is_empty() {
+                    tree.remove(index);
+                }
+            }
+            sector += u64::from(count);
         }
     }
 
diff --git a/drivers/block/rnull/disk_storage/page.rs b/drivers/block/rnull/disk_storage/page.rs
index 1b21b44dd2a37..091573e602db7 100644
--- a/drivers/block/rnull/disk_storage/page.rs
+++ b/drivers/block/rnull/disk_storage/page.rs
@@ -47,6 +47,22 @@ pub(crate) fn set_occupied(&mut self, sector: u64) {
         self.status |= 1 << idx;
     }
 
+    fn sector_mask(sector: u64, count: u32) -> u64 {
+        if count == 0 {
+            return 0;
+        }
+        let offset = sector & u64::from(PAGE_SECTOR_MASK);
+        (u64::MAX >> (u64::BITS - count)) << offset
+    }
+
+    pub(crate) fn set_occupied_sectors(&mut self, sector: u64, count: u32) {
+        self.status |= Self::sector_mask(sector, count);
+    }
+
+    pub(crate) fn free_sectors(&mut self, sector: u64, count: u32) {
+        self.status &= !Self::sector_mask(sector, count);
+    }
+
     pub(crate) fn set_free(&mut self, sector: u64) {
         let idx = sector & u64::from(PAGE_SECTOR_MASK);
         self.status &= !(1 << idx);
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 0ce1c27b53db6..39484b9286a46 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -653,6 +653,7 @@ fn write<'a, 'b, 'c>(
         bypass_cache: bool,
     ) -> Result {
         let mut sheaf: Option<XArraySheaf<'_>> = None;
+        let cached = self.storage.cache_enabled();
 
         while !segment.at_end() {
             // TODO: Maybe try the write without a sheaf. If it fails, allocate and fill a sheaf and retry.
@@ -668,7 +669,6 @@ fn write<'a, 'b, 'c>(
             }
 
             let page = access.get_write_page(sector, bypass_cache)?;
-            page.set_occupied(sector);
 
             // TODO: use utility functions instead of shifting.
             // CAST: Page offset always fits in 32 bits.
@@ -680,8 +680,14 @@ fn write<'a, 'b, 'c>(
             let page_end = (page_offset + block_size).min(PAGE_SIZE);
             let dst = &mut page.page_mut().as_pin_mut().as_mut_slice()[page_offset..page_end];
 
-            // CAST: Casting from `usize` to `u64` never overflows.
-            sector += segment.read(dst) as u64 >> block::SECTOR_SHIFT;
+            // CAST: A segment copy is no larger than a page.
+            let written = (segment.read(dst) as u32) >> SECTOR_SHIFT;
+            if cached {
+                page.set_occupied(sector);
+            } else {
+                page.set_occupied_sectors(sector, written);
+            }
+            sector += u64::from(written);
 
             sheaf = access.sheaf;
         }

-- 
2.56.1


