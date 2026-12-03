Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299078;
	b=N+eKZmA7OVBZZsp0tNDqM7yXF2rrwFtrqvjKmWEfvtu8p3htdr15p2er6wwbk19g3KZS
	 BlSUu73haWBv09rQE1ciZaLY1xXAiLmadNmBQXB6xN+McthVbJUYu1xBO+FQ3bo0lJFiB
	 Wiz+2VcHvQjaZQPJE+TruLg419JwxucBOTn0IytBLyxnMLrToqIrNEgnkQodWQ1ihrXgs
	 cwmeOdihxcqLQDpZPT+yeM6sHEZWUEvfiPRAP/pp01KOxzGGp3S+4+h5/xCwlNxLQvyas
	 QzxLgEoa3rPg36bVCrx1KI/oraWqfW5rWyKqT/u7L7gCnpAr8SwK/PYyF8+WJfvfnnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=izwiBWMWgoKNFIYq3WXZR60ZX29re34P+oxSHyqfTQI=;
	b=WLzInVtpcGoaadrjHfIcjI8W7NsGCVd/c5PLcUjUNQN/Oxe5hDnP1piVth6xMMVEQFOW
	 CuUTQP6uxWY21FNDRU4HVtCn1QXBELU2PjoZWMY3/Rl9YEmM83OuhN/QvbS+9pgfUiPvU
	 0rzyq9fVlslDt+OARlZN1pmyQTo+RHIYatZos5BKF5bXqu4yGdxa7vM3JTZRrCGBjzjFz
	 Thuwd5XiEt41QRNJ2xZ+BXVzrGrNDwaUHvbRk4qZBScMx48WI7o54sqViegSQEj0onAu8
	 L4r3GTA9j96CwNJUIyWX1gvwPeRk4HWFqjvciarag9jEOE38fLxdQrrxT993QkVCBDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqM3syOg;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9516E606A336
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 11:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9516E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sqM3syOg
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-cde4b4e936fso458236a12.1
        for <linux-block@vger.kernel.org>; Thu, 03 Dec 2026 03:57:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299078; x=1796903878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=izwiBWMWgoKNFIYq3WXZR60ZX29re34P+oxSHyqfTQI=;
        b=sqM3syOgyEH4Rp5eBK7POrWQVcwNhLMbJOe0hqqlYd0r/uK8HFiiokLS5D03D+Dart
         duJRg+IF9JCOiXmGOOY6T7J/364NzkkVMN6UrH0OIYHWxXCz7kaKWlA0sIKQZW6CelS2
         GHzdB971eZkyNxLl6lgdi9k0AyCJJHtxOsQFQrvsc0yRIRnWcZIAlI0o6WfZSD+25pWr
         r3fkMFRGpZVfZog8vrZ8QIHfQX+MSpDxVcGYuswpB8aZp9zuM8ypAG6eQNKPoONJUph7
         kq4swCgWzK3KqT4als+aGYQVeHYJn9MxkRVACDA83rq+lieWB8kORvigzcl+0f5ENF2O
         6nHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299078; x=1796903878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=izwiBWMWgoKNFIYq3WXZR60ZX29re34P+oxSHyqfTQI=;
        b=0f9JFHaEFlQi9XSxqyy6VfAA68sUzYLgAxqND0wbJEafO8DxhjTpujWEx2JLgByh3k
         kgZ1199ivPWNfBvUyu+S2IcTpQBjO5/di4KwG68bJITlEncaDaEjEuvqv6DVfCSM82Uq
         XlMMJqqXRdMrXGyGhvGvba6FYLzPOzyr9JXf457RfFbjo327TRahdwkQSOj+xsP1mLXQ
         ymbMU4xFS9pm5uDLEgLxknLpqnI8rQOt2pHxkYnA3ij57tpvsN6apuwYKnueT1RrF0iQ
         ygLkmDaQMEBg33y52Ts0fjJNVgSa7dWCk8u9tjE9/Y/lE44PPFwA0S6KxnzB4k+DQz00
         Ylmw==
X-Forwarded-Encrypted: i=1; AL+hErEzw5NIvlcCYSW7yOj6xreRB8ksroSsWiGrwezga3DJeAf4ErS65mHts94geBdaMaX511CjbtKS/CQWiQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9D5o8ZNQoozCmEto9y82ZIPsGS+ixTXDoUm8XO7LYkZh/iDJz8
	PSZOGaaGW+wd2iJOYIaSZTZ9L3ofrz6WyLvCvQT0JA+d41Cdrmb/gFBI
X-Gm-Gg: AZFdTZeBJpaR7mEfyRhiA1uAmEoc1mN/RqD6p0DqfPwVdYKCgdKzHBeIFWIhA/idHSO
	MBFAjvBlim3ehcLkBCwY557d5736cPQjCH1VAY521tFZYk8FEyJMi1i9zyLf5eFMlsiat3Z3Ifj
	WihY6Fh8z6VFw1bmOPP9Dr7HhIqheQvR1apbNx2usO4uVNxAViw0/7p8nb01HoB4sSlCIR2EGuS
	i3d/l0nGjSTg4Tbcr3Ok5fX7i/jCmg62Lf+mySBY0FzT9Zobhe5xmr2hd5vXXsT8Wg5AiG+PnrG
	9djw3CHD9p+vrCZyyoIbktAr9S9IgOLqZl8yorAjKBniZEAs8QsR2AL5FItiF5sU04PCpHa++eO
	pwn62KEqklqtZSQCWiCAyfqJd4bCQ8YCGalIzVDYWHaW6q/OZrPgnzo95ORm92zpr3sepiRFCfr
	G0dkDiOUoxREaNs7HWnMiP7YKxpGjDEbYUQHYpNjk91Sr6bRPkY6cNFGrnQei08khmcebVg33D9
	3IstwrlUp1SMLfE7cpKkp8sMuX1+nY7O0FqTMoDjbRIQTBNPGD61v84PrxQWNhWbj4t92TPQu8Y
	3L9tHLIrJ3YYFVnjSMffF1ka23rPx51tutnT/DlUIVBuRZQhgxCeqfT52AHIqkB+625V5LPnzMg
	tB541PkzMrYOFi/Rd4YguNjXZ
X-Received: by 2002:a17:90a:da8e:b0:3b3:bcc2:6f8a with SMTP id 98e67ed59e1d1-3b5cb75e82bmr1154778a91.35.1796299077711;
        Thu, 03 Dec 2026 03:57:57 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.134.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm33668607a91.4.2026.12.03.03.57.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:57:57 -0800 (PST)
From: Poil Zero <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Yingjie Wang <x-professor@outlook.com>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] rnull: reject device size overflow
Date: Thu,  3 Dec 2026 19:57:42 +0800
Message-ID: <20261203115742.384873-1-poilandgginchi@gmail.com>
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

The configfs size attribute accepts any u64 value in MiB.
NullBlkDevice::new() converts it to a count of 512-byte sectors with
capacity_mib << (20 - SECTOR_SHIFT). Bits shifted out of the u64 are
silently discarded, so 2^53 MiB becomes zero sectors and 2^53 + 1 MiB
becomes 2048 sectors. Smaller values can also exceed
BLK_DEV_MAX_SECTORS and are clamped by set_capacity().

Reject sizes above BLK_DEV_MAX_SECTORS / SECTORS_PER_MIB in the
configfs store before updating the saved size. Also use checked_mul()
and check the resulting sector count in NullBlkDevice::new(),
returning -EINVAL if either limit is exceeded. Validate capacity before
allocating the tag set or queue data. This prevents a device from being
created with a wrapped or clamped capacity.

Apply the same overflow and capacity bounds proposed for C null_blk
in the linked patch by Yingjie Wang.

Fixes: d969d504bc13 ("rnull: enable configuration via `configfs`")
Link: https://lore.kernel.org/all/20261201140214.346038-1-x-professor@outlook.com/
Signed-off-by: Poil Zero <poilandgginchi@gmail.com>
---
Applied with git am --whitespace=error on v7.4-rc5 (fe6ff8d5d675).
Build-tested drivers/block/rnull/rnull.o on x86_64 with LLVM=1,
CONFIG_RUST=y and CONFIG_BLK_DEV_RUST_NULL=y. The standalone capacity
conversion model passes all nine tests, including the block-layer
limit and u64 overflow boundaries.

 drivers/block/rnull/configfs.rs |  9 +++++++++
 drivers/block/rnull/rnull.rs    | 20 +++++++++++++++++++-
 2 files changed, 28 insertions(+), 1 deletion(-)

diff --git a/drivers/block/rnull/configfs.rs b/drivers/block/rnull/configfs.rs
index 34ef96fa125f..65bf87f96b1a 100644
--- a/drivers/block/rnull/configfs.rs
+++ b/drivers/block/rnull/configfs.rs
@@ -247,6 +247,15 @@ impl configfs::AttributeOperations<3> for DeviceConfig {
         let text = core::str::from_utf8(page)?.trim();
         let value = text.parse::<u64>().map_err(|_| EINVAL)?;
 
+        // `NullBlkDevice::new()` converts MiB to 512-byte sectors by
+        // multiplying by `SECTORS_PER_MIB`. Reject values that would overflow
+        // that conversion, or that exceed the maximum block device capacity,
+        // instead of letting the device be created with a silently truncated
+        // or clamped capacity.
+        if value > super::MAX_CAPACITY_MIB {
+            return Err(EINVAL);
+        }
+
         guard.capacity_mib = value;
         Ok(())
     }
diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..6e8b524f7296 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -51,6 +51,15 @@ impl kernel::InPlaceModule for NullBlkModule {
 
 struct NullBlkDevice;
 
+/// Number of 512-byte sectors in one MiB.
+const SECTORS_PER_MIB: u64 = 1 << (20 - block::SECTOR_SHIFT);
+
+/// Maximum sector count accepted by the block layer.
+const MAX_SECTORS: u64 = (i64::MAX as u64) >> block::SECTOR_SHIFT;
+
+/// Maximum capacity in MiB that does not exceed `MAX_SECTORS`.
+pub(crate) const MAX_CAPACITY_MIB: u64 = MAX_SECTORS / SECTORS_PER_MIB;
+
 impl NullBlkDevice {
     fn new(
         name: &CStr,
@@ -59,12 +68,21 @@ impl NullBlkDevice {
         capacity_mib: u64,
         irq_mode: IRQMode,
     ) -> Result<GenDisk<Self>> {
+        // Reject capacities that cannot be represented as a 512-byte sector
+        // count instead of silently truncating the shifted-out bits, and
+        // reject capacities that the block layer would have to clamp to
+        // `BLK_DEV_MAX_SECTORS`.
+        let capacity_sectors = capacity_mib
+            .checked_mul(SECTORS_PER_MIB)
+            .filter(|sectors| *sectors <= MAX_SECTORS)
+            .ok_or(EINVAL)?;
+
         let tagset = Arc::pin_init(TagSet::new(1, 256, 1), GFP_KERNEL)?;
 
         let queue_data = Box::new(QueueData { irq_mode }, GFP_KERNEL)?;
 
         gen_disk::GenDiskBuilder::new()
-            .capacity_sectors(capacity_mib << (20 - block::SECTOR_SHIFT))
+            .capacity_sectors(capacity_sectors)
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
-- 
2.43.0
