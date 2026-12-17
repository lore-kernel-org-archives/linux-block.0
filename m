Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499984;
	b=jJqqNyUGxLn72eBDB62VclI+o+X8VWG2McKvWVqFypE5o7EUBRRxx9h7SHyaxvZt7OFp
	 1xqvpYD72A58a8h27qQK/2TUJ/H/gJg4g1YMNv/s96CkEB+KzDNEmfWmiJ21Pe0ezFYE1
	 DIylP2aFJeqTVaQyTInTBGi9iaMiS8NqB1OhT+smPF5px+P1X7LeD9NjiYVWaOnxoPbkM
	 52qV5PxMOS8+McqQ72pCmfZyyaH1uTmya2Gp86lpPZK+vXB5FFE0AbKd/efl4B8RqZZF2
	 Yc9kGQkR10mHlStE2Le3XuV6iXPxadvnNqhLyWNiNB7opmzpJYp7H7m83mys9pDicdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=2ka7J8GEGmipu7oaV09gekShKmpyJ3GXYw1S0T2e8J0=;
	b=jFRWO9ItvYvD9VPenYNqEB1v8f6Lr17i+JJyu+DMs2I4xkxYXJicE9Rywjqw/3XnJY6X
	 Nt29XyBjl3KeMG6P2GTkJ7G5j7MqWJ/zkf171az0rmOmu/MTXEHW/+z8fRz7bfiJHVhGZ
	 anVsWhYZXoTMRcFGBdBIsNKWIGRCUWZwrSUFLZsk9y4Z32D2rOjOHRLuB+OB7BUpfR4Mm
	 we4tZtNBumpLsYzPrOlqpQFjQVUwjlN9SkUsL/ty/cRUOM7qxkenOPc7hLZhHxYiJoWqC
	 S4Dwfaj55CuYE8XJeeeffUHSgA/0MRrZLD+gYHduF8nPZMAWRKmGRLcmXuHof8zM+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U66+rK5R;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35A4F606A32D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 09:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35A4F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U66+rK5R
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1d18fbb98so3927845ad.3
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 01:33:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499983; x=1798104783; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2ka7J8GEGmipu7oaV09gekShKmpyJ3GXYw1S0T2e8J0=;
        b=U66+rK5RjbJgJz3C6KdDPC9ok/S5vR/QecpH088AcuEJDNgkWrUT/YZlFnJbeUz5Uo
         sWO9gU4J5cch1m1+4s7Py4QNLZCQSaDH7+dbzTv6fLZkPVcibeqwJFnWEKWeN52BX6I8
         4I/AtWfHsXWk1fD5MrT/d9ZmoFcy3pPPzxUQ2JdlFgrWjjdAZz6UkthQSTFevb2pBzcG
         x7sMJ3D+5j3a0URwheDAfT7NJX9IV5boKNnUzMICD71YO4lhoVZ59tWypSGKcCd+Rvq/
         f23qXe6gQd0hG1oRpjF9Bi8Ueb3Ys8Bj6tu9xev9G3PpZjc8NRHTxQB/1msIwbei+ppT
         JlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499983; x=1798104783;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2ka7J8GEGmipu7oaV09gekShKmpyJ3GXYw1S0T2e8J0=;
        b=2PQTNh5WKYJCuy5W/jsOE4bEMXvFgKVQ//yKLklaea4QqsoFuN8nkZoBORjZH3WLG5
         rjOEGw1bS94yRt39HwZWtL6zcix0BOk1mlKyOc344sO4AyjvCLEA0sMEtWQkx4wb512A
         XasqWkq2K8aMbZoIed0XLpa+aMaoYI4B5b+4nq7pKb3bUT+fh+pIrJqzu7FOdG+I5Drd
         oBvJwUVr+pemgmuL2Lclr35PsrFNknbxoBy2hMDdvlXBkA6hCvJfy3pffcynUFm8dk5I
         I92mcPTW7IvGhxGCNWpnszbZaj/aOLJsjVzJQPwlwgHTWkS/NWhA7v2uRUpyrIE8BWUG
         //nQ==
X-Forwarded-Encrypted: i=1; AL+hErE5L7bHhpB7hON7IjLixsWfF2NUQ5FLvj8dgmY+2eqICm8HPMEE/bp7q/ZI3wgWgkk+KNDjEqRxJcmBzQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGsI6yoptOtepMVzNV3k6T1CxeLKUb4WPNZhD2UVRjkryK/iFPQ
	WH1IYfOv6vRKVpXvf+xf2jAtgg2+xiNA0ycGunISXEVK/pAP/scQAl4W
X-Gm-Gg: AZFdTZd7a/sEvRZFN/aPT+qdStcMYJzqx4YzOdYQDMBy0yV34irILeHfk5+EEE3972g
	ZTGzcvW4LBswS+hGVlgU8R0ART1AbtVjDSNrAKvmrD/osRmjJyp45Kf+r+zihbfmKGwkOzRbgD5
	QdAwhf1uknreVCwpHfvsTz8NRQccmUbuGNVH++tSwLad0JCBveAU/x7aXH9sHssbcULV0d+cclO
	e64npLL2kHU41UuZeaFgcSfntfEU/uIMpGoyY4gMzu00CrJUCm59RtFLoRFk8j7/l+8uAf01w8l
	4+PfSfM9CLtmOIZ3QWmCtFgLHLB0E4El2VpQiQmv+8nAL5YkYa/btsmyQrLNulRGEJc808WoD5V
	4Ro/4uS7soEX2LzRt1bHE4Tgn9BEEpEIH11vyRTugM+ZaICfBy7sOt90ORDPUhcpzfnyBGkuuuF
	dfbeUqF1JrkfzgqhDVpXT+4H7s+p6T6LiLPJW3/L581Aq77mAVI2gx4A1uZ0u45SWCvj8CrALsR
	kZzvHenNvzq/3M+s8vZ78OH+zBajshdRBiwqL0kUqWNZmcYeY9aPUfnTmWLj3xOaBXwH/K1l5k4
	2cknfrcw2144w4oiHODODAxaWAo0dA+1cc3M0njFbfL9A13zp4swdWgRck1RqYERLVU7eGJhWZc
	qJIhIlMS030agz+93UIiPcXZHQQJ1NgE0Y0s8HO2tfHtx7vyLkLS3jKFbOK+kUcUclwN7
X-Received: by 2002:a17:902:ced0:b0:2f1:950d:f7de with SMTP id d9443c01a7336-2f5488e0745mr13061135ad.3.1797499982925;
        Thu, 17 Dec 2026 01:33:02 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e39sm69185635ad.23.2026.12.17.01.32.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:33:02 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v2] rust: block: allow configuring DMA alignment in GenDiskBuilder
Date: Thu, 17 Dec 2026 17:32:27 +0800
Message-ID: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com>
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
Content-Type: text/plain; charset="utf-8"
X-Change-ID: 20261217-batch4-work-c6c764f75819
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit

GenDiskBuilder leaves dma_alignment at zero, which the block layer
replaces with SECTOR_SIZE - 1. Rust null block devices consequently impose
sector alignment on direct-I/O buffers even though they do not perform
DMA. The C null_blk driver uses a mask of one, permitting two-byte-aligned
buffers.

Add a DMA alignment mask setter and use the same value for rnull. Preserve
the existing default for other users. Validate that the mask describes a
power-of-two alignment smaller than or equal to PAGE_SIZE before passing
it to the block layer, avoiding invalid queue limits and the block-layer
warning for excessive alignment.

Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
---
Build-tested on x86_64 with LLVM=1 and CLIPPY=1 for rust/kernel.o
and drivers/block/rnull/rnull.o. The source-derived setter test passed
8,193 valid and invalid mask inputs. The exported patch email passes
git am --whitespace=error on a clean v7.4-rc5 base.

Changes in v2:
- Mark the DMA alignment setter inline for cross-crate driver callers.

v1: https://lore.kernel.org/all/20261217-batch4-work-v1-1-9a7bcd818619@gmail.com/
---
 drivers/block/rnull/rnull.rs     |  2 ++
 rust/kernel/block/mq/gen_disk.rs | 24 ++++++++++++++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/drivers/block/rnull/rnull.rs b/drivers/block/rnull/rnull.rs
index 13048cea8bb0..fca642238468 100644
--- a/drivers/block/rnull/rnull.rs
+++ b/drivers/block/rnull/rnull.rs
@@ -68,6 +68,8 @@ fn new(
             .logical_block_size(block_size)?
             .physical_block_size(block_size)?
             .rotational(rotational)
+            // Match the C null_blk driver's two-byte alignment requirement.
+            .dma_alignment(1)?
             .build(fmt!("{}", name.to_str()?), tagset, queue_data)
     }
 }
diff --git a/rust/kernel/block/mq/gen_disk.rs b/rust/kernel/block/mq/gen_disk.rs
index 0fe640f3aec6..40f658f8bc67 100644
--- a/rust/kernel/block/mq/gen_disk.rs
+++ b/rust/kernel/block/mq/gen_disk.rs
@@ -37,6 +37,7 @@ pub struct GenDiskBuilder {
     logical_block_size: u32,
     physical_block_size: u32,
     capacity_sectors: u64,
+    dma_alignment: u32,
 }
 
 impl Default for GenDiskBuilder {
@@ -46,6 +47,7 @@ fn default() -> Self {
             logical_block_size: bindings::PAGE_SIZE as u32,
             physical_block_size: bindings::PAGE_SIZE as u32,
             capacity_sectors: 0,
+            dma_alignment: 0,
         }
     }
 }
@@ -106,6 +108,27 @@ pub fn capacity_sectors(mut self, capacity: u64) -> Self {
         self
     }
 
+    /// Set the DMA alignment mask for the device to be built.
+    ///
+    /// The mask contains the address bits that must be zero for a user buffer
+    /// to be accepted by the block layer. For example, `SECTOR_SIZE - 1`
+    /// requires sector-aligned buffers, while `1` only requires two-byte
+    /// alignment. A value of zero leaves the block layer default of
+    /// `SECTOR_SIZE - 1`.
+    ///
+    /// The mask must be one less than a power of two and smaller than `PAGE_SIZE`.
+    /// An invalid mask returns `EINVAL`.
+    #[inline]
+    pub fn dma_alignment(mut self, dma_alignment: u32) -> Result<Self> {
+        if dma_alignment >= bindings::PAGE_SIZE as u32
+            || !dma_alignment.wrapping_add(1).is_power_of_two()
+        {
+            return Err(EINVAL);
+        }
+        self.dma_alignment = dma_alignment;
+        Ok(self)
+    }
+
     /// Build a new `GenDisk` and add it to the VFS.
     pub fn build<T: Operations>(
         self,
@@ -123,6 +146,7 @@ pub fn build<T: Operations>(
 
         lim.logical_block_size = self.logical_block_size;
         lim.physical_block_size = self.physical_block_size;
+        lim.dma_alignment = self.dma_alignment;
         if self.rotational {
             lim.features = bindings::BLK_FEAT_ROTATIONAL;
         }

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261217-batch4-work-c6c764f75819

Best regards,
--  
Shengqiang Zeng <poilandgginchi@gmail.com>

