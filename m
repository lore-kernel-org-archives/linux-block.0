Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796031105;
	b=W8ZMA7/r8S7rxXueZxGwnkujvVKK1ATlZP5AKyvT5Al9hxNNpseKKfbKewHp4SXy3Bj6
	 LM4GvEFfaEMoNDX8Z6zEpGx3+gJg8IOdsoDnkKUxk3mJqs/XmWGMZGVxRp2D3BKrynk6a
	 rOJE/p6NjT3qcRCiIWF6Umyz/5Sa8jBe2NgQji+rSogoINHaNO2Ac/J6onuYnqRctedcW
	 ma6ds6z206zAioU4B7LatCv4xsH/3Pjir/nkUc4IpETDGP6Jet2BVyuK5Ui/7ezR8MzLo
	 nitzK/hTwRJas61cWaTUoo8F42b4fn3ACHPpzJNuOdVC22HGu/Lq6WFncrcYEcMYUTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031105;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ra9RU8atROAQPbC3eksSbt/1W4ur4uhfOzOAFr0o1EM=;
	b=2us+jouDh8KxPpj1D0GA48fMEdB2gG7wYhtwgmFU0lwC/zuAMNTgKQzSyWnoJZzqiSQa
	 FZavmzBpKyHHMql2as/3XdXlhnVV1rNuZKRIHEGuHfLbsGJcoMiyhwFG1IJ9i4CVDLHGI
	 t2sl6bEAf9F3REiEaHq9ieaS78myuyNXttorA0FpguFcATxAQlQXHz+UbbBIajlNMrv91
	 66zrh7XKNnoDZn+W7/hoUbk7zyHnYwZVZhNm7vYPtZwGMVK5WE1TabYovPRIDPf2EBEbD
	 z8QReIx61dgV3GxI87beFcxzAWPMkioc0QUHoxPcdx6e8QIN96wuaPPtlJBGrZENhTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpKHZhIC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFFA606A689;
	Mon, 30 Nov 2026 09:31:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpKHZhIC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796031105;
	b=fiuYEgEn2QxLX0Mtg8MDiaHEa04BjA3AmBLFAohzPqLGfWZriOFo1pHCEZSFQTZCupfW
	 1P/ixEX8wIMofhV1gSXoxqcHO9lf26N+poomM10Zg5fK+e8UnVN5qgaPmbYz35mmz+siQ
	 7IevyG/gUeN1GoHr+7q9MbBbUb1A2bFJCi3E/GS1Vo/xR1TOQOua9hxO8nApRgAsiMBuj
	 zvQ2Gdxx1lSxTg7dPCx4B9daz2h7SXZ+F3+hRFxK+yL1W4UBQbRSGEVotVPPj3wlJPw2x
	 t+a4PADKlKFfiYh8VEOe7rRL2SANdtag8YWb9IXkoUQ1xI3iFC46y+NVxlT2pAHJlqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796031105;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ra9RU8atROAQPbC3eksSbt/1W4ur4uhfOzOAFr0o1EM=;
	b=oBTGFH5EpurlSOj6SZywFx+NhKVi1XTFb7EVO+e23F8BVL/XDMBl8BjX5DxwXTdc2QTg
	 XsdgQPT3hcD7Tu6zeu+fsXgYKuxxoR5OcBvLWZ5NKz06rzXJxsg7urYxUBi4FishJZfVs
	 him0VKofROjLYNg9YrPpzSf+L0Y0pB1XyRJVa0ufwtFbNeYgnxlCwzCDM3K+jRLaW6/q4
	 Km/ifMZhun5omUlteGxv0ORMY9ezCeVttvMq9D5JgGHEJPtDz//pgZyJgh3RXGh4x9g5a
	 wLfkuFGXbgyDmIyuhxLcN5ltebZjA7+CdTauY8VYns4NhBQar4r9HvPSla9kRWZ4Hyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9395C1F00898;
	Mon, 30 Nov 2026 09:31:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031105;
	bh=ra9RU8atROAQPbC3eksSbt/1W4ur4uhfOzOAFr0o1EM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=dpKHZhICkyJXQfLk0N1gCb/bUhECEBAPOZl5KnDJSU+iFLSXGvTV6MSLT3UwV4D5u
	 9vdnuVKi5hrZNtXj3ajsY+4WG43fPhp8aAhaxQR15j1HLu1GGUV7Zz2NZGzNgn81mI
	 L9NFQu3jZGFtdsogeBsgSOVWk6iP/2Q0iIpKGCQCSe0zF8CZolUz01lR3SXPn8LHY0
	 TfafhGBpp25go7AUJNdtoYGqmIqc5pBLY/ynaKElrL8taxlhD/RrM5BegZUchGsLHD
	 IekWw4+ddBTUVR+7Kd+AU4xmAuO1KNqPjQF1+paCSqvw82n519Z7qfemMAIHaeSOgD
	 wKiRkvTKOZvhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0645C4E78F;
	Mon, 30 Nov 2026 09:31:37 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 30 Nov 2026 10:31:34 +0100
Subject: [PATCH RFC 2/2] block: rnull: track uncached discard coverage by
 sector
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
Message-Id: <20261130-fix-rnull-memory-backed-correctness-v1-2-ff16977610c0@gmail.com>
References: <20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com>
In-Reply-To: <20261130-fix-rnull-memory-backed-correctness-v1-0-ff16977610c0@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, linux-block@vger.kernel.org, 
 rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796031096; l=6799;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=rjv5/rW5JZKQDbFKZhS5F/ZVtTTmjZiB/auqZW8iToc=;
 b=VaFkz1zUbfqhTSOB/2mIwer04xU8mnOqPpXMZbqL/oPTgzeNKVL6oOhSKbZ2T6DwrllnZwVyw
 NKjtMddq7n0BlJilbaXTXpvchIsDchlLD+iNFT6tsyWj5Sk3mBFmiCe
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
a discard covers. A partial discard can drop a page with data
outside the requested range, or leave a fully discarded page
allocated.

Mark the sectors actually written to uncached pages. Step through
uncached discard ranges by backing page and free a page when
its final occupied sector is discarded.

Keep block-based occupancy for cached storage. Iterate cached
discard ranges in sectors, fixing a byte-to-sector conversion
that shifted in the wrong direction.

Fixes: b2e667324057 ("block: rnull: add volatile cache emulation")
Fixes: 7b0bda2a523b ("block: rnull: add zoned storage support")
Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
 drivers/block/rnull/disk_storage.rs      | 36 +++++++++++++++++++++++---------
 drivers/block/rnull/disk_storage/page.rs | 16 ++++++++++++++
 drivers/block/rnull/rnull.rs             | 12 ++++++++---
 drivers/block/rnull/util.rs              |  7 -------
 4 files changed, 51 insertions(+), 20 deletions(-)

diff --git a/drivers/block/rnull/disk_storage.rs b/drivers/block/rnull/disk_storage.rs
index bb50a1c6cb9ee..2e71500cf26ac 100644
--- a/drivers/block/rnull/disk_storage.rs
+++ b/drivers/block/rnull/disk_storage.rs
@@ -1,6 +1,5 @@
 // SPDX-License-Identifier: GPL-2.0
 
-use crate::util::*;
 use core::pin::Pin;
 use kernel::{
     block,
@@ -63,18 +62,35 @@ pub(crate) fn lock(&self) -> SpinLockGuard<'_, Pin<KBox<TreeContainer>>> {
         self.trees.lock()
     }
 
-    pub(crate) fn discard(&self, mut sector: u64, sectors: u32) {
+    pub(crate) fn discard(&self, sector: u64, sectors: u32) {
+        let end = sector + u64::from(sectors);
         let tree_guard = self.lock();
-        let mut cache_guard = tree_guard.cache_tree.lock();
-        let mut disk_guard = tree_guard.disk_tree.lock();
 
-        let mut remaining_bytes = sectors_to_bytes(sectors);
+        if self.cache_enabled() {
+            let mut cache_guard = tree_guard.cache_tree.lock();
+            let mut disk_guard = tree_guard.disk_tree.lock();
+            let stride = (self.block_size >> block::SECTOR_SHIFT) as usize;
+            for sector in (sector..end).step_by(stride) {
+                self.free_sector(&mut cache_guard, &mut disk_guard, sector);
+            }
+        } else {
+            let mut disk_guard = tree_guard.disk_tree.lock();
+            Self::discard_uncached(&mut disk_guard, sector, end);
+        }
+    }
 
-        while remaining_bytes > 0 {
-            self.free_sector(&mut cache_guard, &mut disk_guard, sector);
-            let processed = remaining_bytes.min(self.block_size);
-            sector += Into::<u64>::into(bytes_to_sectors(processed));
-            remaining_bytes -= processed;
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
diff --git a/drivers/block/rnull/util.rs b/drivers/block/rnull/util.rs
index 044926c8e2840..49f8c9cbaed7a 100644
--- a/drivers/block/rnull/util.rs
+++ b/drivers/block/rnull/util.rs
@@ -50,13 +50,6 @@ pub(crate) fn mib_to_sectors<T>(mib: T) -> T
     mib << (20 - kernel::block::SECTOR_SHIFT)
 }
 
-pub(crate) fn sectors_to_bytes<T>(sectors: T) -> T
-where
-    T: core::ops::Shl<u32, Output = T>,
-{
-    sectors << kernel::block::SECTOR_SHIFT
-}
-
 pub(crate) fn bytes_to_sectors<T>(bytes: T) -> T
 where
     T: core::ops::Shl<u32, Output = T>,

-- 
2.56.1


