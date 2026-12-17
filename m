Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493272;
	b=fNsoZEiTTmVmHl42w2c/zpG3gFTvd6gJNR/Nieub4SBnz1oR2LALlqN4NJjD3uRI61EC
	 +TVjJbneEWepUr/89jtI2c4wnHmVW5aXzwL/UW0TUVcl4Tl+uK45BYpD6wMqdUQC3Ubz2
	 B/InyHHa8yGqdY7lu6qp92niE6LkOvPhUbI5Ea7yh9ZsUlxO2smSdtsxd+bVtHav/5cJO
	 F9WGHB2oJrBAwdu7iofaQ7jHudR48QcqiCTX4wecHSQn1rKWaL/z8trY5d77NGHm6qbZR
	 GshsJAaM7v7sD7jv/zBjAPA8E++9v43aShkHRgKAuvFZQmnPrQ71nUG8dJYA5bdiL8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:X-Mailer:Content-Transfer-Encoding;
	bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
	b=j2L+vhMf5c5aDTQPh23pQ6GjvPvymew0Lxt0p4hQDDY1Me+sONJ3LE/zpoW2zZ7Jxr76
	 Cyc89/ft5iC85Z0z3FbRmXGa8dNSPW1i94FoUcUwCc8RoQpP3OuCvClikOVFwww7ui0+G
	 hX7Vi3tc7g6fFRT0pvUy98mLnSSxMuL5pOj7B/a8jtQXCiHJ0DvyCInvS6qbN2Kfpihb6
	 cuqIX52MkAYoIzXJdHBroz2Hp2Usi7dpgp8DKk2d/rgLL4iBYI70EGKYRIZP+dTs4mtMu
	 ZfzFPpsN1CTMDjV+uhV2InJRAzjVWQwFhkX6kzbd2foZCF7jkOCYHxna8eZ29vQHRrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfxxzrtA;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A3F606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9A3F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JfxxzrtA
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso220155a12.0
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 23:41:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493271; x=1798098071; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
        b=JfxxzrtAq1R97AX2JLK8OcYdzZgTqg2AM6evs/72EiH26voJQMOoZniDRSwF0ca9iw
         w9KfOszRWwIIbg7g2O6DLfS3SVDCJPK87Fodf5rjsFGTyetsEZLrUKgk1jLSMmu9jmS7
         1Q2z2d9qB8j0O0fgfwPG7AW2NwSvcsVfwX1hUwTBC/GSaHeaFDBlIGWVBzVamLK7hZSq
         4w08vsteeNtV9eJUM2oCn8Mm9tKMg9jer34mwrkV4LUD08CRSORRW9xZaCS6EM2CwwT1
         eAxpl6GMqtKDx5aTaVouAZKR0U3q/JL0vLjOwPoYfNoNhktVMKOM06Zo2XpBuRr0nq3i
         Nwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493271; x=1798098071;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7r4RlCIyOLQAXtXCb8T6W0lb+KP1s7CRRZQu6IEfjTU=;
        b=JbPqzfKMHy6HcmZfW2Jlo6stXGB0fVOREWUriOKfj2D5fFk+IbG5/+Dmw/WF2IA+u+
         fXbnilWZMbiOo7JLRLQgYIBJF0Gf7gjUKDTSoDusnrczlyIL/54sGFJQqRVujHE7mh6H
         Ctablp1dQ5NbUeqjO6ncwalhQaJizHI+dJyeYa2y+VGQA9tzN948hDJZljdPpjwO6u82
         rNuAb/7SYnF/gzFUmhUXVfOLIPiaIlK20tzYfkxjL+gMmOFYBT6RzaT8I5vxfXtScqO3
         YIZYuNXX4hVG8ywFw011qzt8HNWXKDrZLPe7+gicVY9yZCRP7wS65Kb5dnuaFUPQ8aHF
         8Z4w==
X-Forwarded-Encrypted: i=1; AL+hErF3VO4rWmDM0vVHk0+xnJ75yDEGAsqwJsykiIr2z3sKz4bp+yde+zCnAe+dE4EDxaAaNEzkCC6OEfNEow==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2K/FPFdIaxJ12HZDSx+awtixH4w1+leJTLQFW6A++iQPKDyzp
	kyVoq2kqyPB5kvepEYQq4gVqUZ0OaZrWgSdBF5u2MhB6PvZmu2xwaFhD
X-Gm-Gg: AZFdTZcWiCs4DMRPP1FZwj9Z1QUTWmQhzA8+l86hbDWU4Uwn/v2S8ukDhQAohMLygFk
	NjUystVqwdTh7bn0/UMivGfd45/us5bdxxXATSw4XbD+JCzvq3TVvaNgxetGe7CYwm5gYTr7UfJ
	UBB2wS5Q+FN1RRsJduay1K8txgxTqW8uW6rVVjaIsLBsCQCrmULG0eTWz6XJ69XeSk6Fzle4+5a
	y7bYJoVjyubmCWTYaGDqgDOcJAgv1YuodFsWK+VXYFBbmV0bqaJ7Yd7RiWhWK8LR4js1FoU4B0x
	UHRPfni3Yjc2oyguZ0aKb+z7l6mTj6OCIzNqWDjIFCdSnl8E5ozNTGY9pmghH+AcxpyPTdK8ons
	hIVp3U1EiQqcgfZkyCkmbWRAAoMq70XJe2w5Jk7I7i+4Q0G+nx48enHLEyqXkBeyOKyAyIs5uHM
	JWTSLrny0DBGDAYRwezJPl9QaHCJyVq5B9pz2QJlM4I35ZZ7SprTSqOuDP6G5NCsXDXvRvzpE0v
	R0WOwLEHYdjfBHz8Ntalg5J6vCsuEJVTbHZ4GhTIz5+qBnVYWVUVU+Aa4nvKMhzpCP0urgppxOZ
	h1o0XBTXTXaMj/p/xsl4dD7HrZgGJgkV6adADEmPKhd0+fVMPn0RE/IUyfQWLD/6A/XJgDchEeZ
	Z7pb2eyhyPkwQXTE0v0qzYDt7vEJPUAuLRrevNW17k6F1Dmo=
X-Received: by 2002:a17:902:f687:b0:2f5:5920:f69a with SMTP id d9443c01a7336-2f55920f7b2mr1222415ad.34.1797493271182;
        Wed, 16 Dec 2026 23:41:11 -0800 (PST)
Received: from poil-B760M-AORUS-ELITE-AX-DDR4.. ([223.104.132.233])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cf900esm66905135ad.69.2026.12.16.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:41:10 -0800 (PST)
From: Shengqiang Zeng <poilandgginchi@gmail.com>
To: Andreas Hindborg <a.hindborg@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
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
	Justin Stitt <justinstitt@google.com>
Cc: Vitaly Wool <vitaly.wool@konsulko.se>,
	linux-block@vger.kernel.org,
	rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH] rust: block: allow configuring DMA alignment in GenDiskBuilder
Date: Thu, 17 Dec 2026 15:40:45 +0800
Message-ID: <20261217-batch4-work-v1-1-9a7bcd818619@gmail.com>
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
and drivers/block/rnull/rnull.o. Source-derived host checks passed
valid and invalid alignment masks and verified the queue-limit wiring.
The exported patch email passes git am --whitespace=error on a clean
v7.4-rc5 base.
---
 drivers/block/rnull/rnull.rs     |  2 ++
 rust/kernel/block/mq/gen_disk.rs | 23 +++++++++++++++++++++++
 2 files changed, 25 insertions(+)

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
index 0fe640f3aec6..dde9c5a5ccbb 100644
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
@@ -106,6 +108,26 @@ pub fn capacity_sectors(mut self, capacity: u64) -> Self {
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
@@ -123,6 +145,7 @@ pub fn build<T: Operations>(
 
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

