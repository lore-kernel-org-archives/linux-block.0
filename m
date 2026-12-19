Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680824;
	b=A6s1UeA2CDeLF1Kw/Bm9lZWpPwzd4dz5X1OJtBKph3kvXpuJDe85DIbjJEEhiYjOuaFM
	 oy7x16Nxrr6YSGvUnj04z15rY0uShFo4PWAWxMTLHN3yZn9wfFebE9bjGwdQgbuiKczD2
	 AL/rjpkQpo+CZjay3JqMT4jPGSkdBby8N91FRdidWfMbbB/VIvPPSHT6ayKTm3LfC4RkN
	 fe0tlzEx2RW6pKDcLOEppODXRm+8gZNJJMCdgvBO5iMK8dCKFxf4cqCrlOBGFeEbMP4eo
	 V1brBMTXRDY/fS/GiBaa4r/LVy4Vc8E2rnPhSp2C3Th+x6Z+85Fsrrm2FoZMPKQCZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5kGJFXB9GXjCj0kTZm1jgLujxPNdBClvgLqK1uKIrjY=;
	b=fMf3T/JV441KEwViclbDjvbX4v1kmqoMuE7v+4iQOgmP/StaB6WQvZLM7xjiro8Ag1Ea
	 KWT9Udy5wD+8lkwTTcdiP309s9lWSMuNBoc7p0pfl06kIIvB69y+acNNyu08IdMXVbsOt
	 l0jD6r8ILs3s0a84TPewkXLKL4/h0shP2WwvPQ8NANHingJV/T2CfeRJZLu10dFD5KfIp
	 bzZ7lRVcGXL86EGgmO4KN2s5ZVb9mOtxw1AcXSxFyufCEzqgeTiAQl0gOVIEiicAhdOPS
	 r1mkF67r9h2YyoVt5IXj61sPqxL53iWAIIgvFFUQ1bFNu5/N5iIQ1x4z+Kbe942F/JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPIOaqfz;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFB7C606A32F
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 11:47:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFB7C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iPIOaqfz
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b812ca755cso325635a91.3
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 03:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797680823; x=1798285623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kGJFXB9GXjCj0kTZm1jgLujxPNdBClvgLqK1uKIrjY=;
        b=iPIOaqfzxDXiJDGklgU7HR6a2kWScC0iN3SOl+q+shd+ZVLgiIqRKUmWofYXPkmBvA
         lGxfhFwBs3HEtr32X7UT1lh+n2HJg9On3YwOABLdERO7HEepXiq4Y1K6m/JJXURuOv6w
         O35hGXXI2dItMU/6z2dkpkTz3i6THsSfOR7FO4oDSWblGhzqKNTilEG16LMneTqXaeX0
         yQclrYPFokj9u3L52kt73XEvQ06/s7ysLA/i8LGK2JrRTcH/3l9kGQjP/4nYiMwlIfuL
         CFQXP5PUuG+bzb6wS6X+pJE828V6L8xP+NJKy9xH66tfIThNwLyXC2Zs9wQAkuEvVhG2
         Lj1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680823; x=1798285623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kGJFXB9GXjCj0kTZm1jgLujxPNdBClvgLqK1uKIrjY=;
        b=fFL5ci31fQvNdRdPXMcJtfaTvkAJYwWjfpxPsLgDDSLR0KrDN4RNNIrELPknzq2a5v
         PCoFkpc9yQFsB3iWBWx6B/mauFMfspOZKN8MAkOA1rTI0HHXVaXJZYuTI3WOVm3xzSCD
         Q2gNfg8OiMQjz0MWY+7ucVOSVQ1xpddAo1mHJKhnjYvVcjZsBYPZSShMkFEwDzFi+Dzd
         s/yMt+U46PGyzHL7emYuFHTwytHSIGpeqtmcDcQkUH2znBvWgnv1L0E3L4PdyKwFWmks
         76HFAP4yn95IPIG9loNZFvLx/otY2XbvPZmHgTdO0aGx9P99prX5MLBnrkQwN9aiZiui
         323Q==
X-Forwarded-Encrypted: i=1; AL+hErG+PXpBhcJAXF3fVQFriJ23luQcwKDW1EdmlFn369Gldqi9OgzI7OVEsXtIx4UUHfslvFViMMWLnyrkmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFxdYRdornHwNR9iAE/Se4E9rZdyWJngFm29Alex5yjYyCykLq9
	oKhRPKWLiPiLXFIkKBN/OZNu4STUnDqw4DGKNEfLNmLrmXi7nEmCH/ea
X-Gm-Gg: AZFdTZeGCixmlJv+4yLyP/hgRlfMu+7x47rQH8navU5Sfto55adBBnPE0euAa4xefu8
	5ezRJ+JECFLPGC8y1h60g9Hgnaj8rVGKykXpVEREiU7Mk5Zuo4xLR/IpWEG210Nnqc0tyCJd1so
	tvHrtSBZOpBGIThClkQHlx8vlWVYIBADynjiL2CnzOLXlBT0dJPSF92yiQilXRlAw92mnqzZ0ot
	D1iPoOHcD9bqoBypJI1kx4yPiknJfw3pRHK7WRbGTf92zy01/LDmtjF4ai62tO3qlT+6i7hUFFp
	ofMx0v0HQeOTgi+e9tFmFXXYomjRTN8UD176o1XEpHQSkxwFzY0U68KToWuZkeGjKr7iSQ78YWE
	VIFpYw2Z5APDVjVSzRljsLiyssR9HoueY2SJ8CdSmgO8aKp7xLnlnSoNBp8Q9NMdJBNHbTN7eiH
	HkU20UuKNKPdn9PZ9QHHc5rA5OmF4MKyFyEJI4WP+wer6eydWxhEEOqPh7gLy78k7zH5c6yXBGb
	S5FYIevZHGVoD0QZNdCSG65d4HhyPOpZL1e9NwntyooavW0beEa1k+RYS8+Yxvnh+Akl0mOCLx7
	6NPUeEWanO7K5JDxT9hrLiC3eOgy//NYCoGjQDfgEfhY78Sn010lEFa09P8RNWNKimFIC5JMRwC
	16SKCKkB1dtsKjoIiwOL27fXaapNFOwGMWmoC
X-Received: by 2002:a17:90b:52cc:b0:3b9:b654:34a4 with SMTP id 98e67ed59e1d1-3b9b654368amr1875956a91.4.1797680822897;
        Sat, 19 Dec 2026 03:47:02 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm1339267a12.24.2026.12.19.03.47.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:47:02 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Keith Busch <kbusch@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bin Luo <luob87709@gmail.com>,
	Peder Bergan <peder.bergan@gmail.com>,
	linux-block@vger.kernel.org
Subject: [PATCH] null_blk: keep each copy within one logical block
Date: Sat, 19 Dec 2026 19:46:50 +0800
Message-ID: <20261219114650.118780-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The memory backing marks the data in a page with one bit per logical
block, the bit of the block's first sector: discard clears that bit,
and a cache flush copies the blocks whose bit is set. But
copy_to_nullb() and copy_from_nullb() use the bit of the sector where
each copy starts, and end a copy after the logical block size or at
the end of a page, not at the end of a block.

Since commit 3451cf34f51b ("null_blk: allow byte aligned memory
offsets"), a bio_vec can start and end anywhere in a logical block, so
a copy can start inside a block or run on into the next one. A read
then checks the wrong bit: it returns zeros instead of the data, or
the old data of a part that was discarded. A write sets a bit that
discard never clears, and a write that runs on into the next block
doesn't mark that block, so its data reads back as zeros. A FUA write
goes past the cache and clears the block's bit there, but there too it
uses the bit of the sector where the copy starts: the cache keeps the
old data, and reads return it, also after a flush.

For example, with 1024-byte blocks, 16 KiB written with O_DIRECT from
a buffer that starts 3584 bytes into a page reads back with 12 KiB of
zeros. With 4096-byte blocks, a read into a buffer that starts 512
bytes into a page returns zeros for the last 512 bytes of each block.

End each copy at the end of its logical block, and use the bit of the
block's first sector. A block larger than a page, which configfs
allows, has a bit in each of its pages: there, do the same per page.

Fixes: 3451cf34f51b ("null_blk: allow byte aligned memory offsets")
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
I mentioned this in the statx series [1]: on null_blk with 4096-byte
blocks, O_DIRECT reads on nilfs2 returned zeros in the last 2 bytes of
each 4 KiB.

Tested on arm64 (4K pages) in a virtme-ng guest with KASAN and
lockdep, on for-7.5/block (af99002452cb): one kernel, with the null_blk
module built without and with this patch. On memory backed devices
(dma_alignment 1), 16 KiB of O_DIRECT I/O with buffers that start 2,
512, 1000, 3584 and 4000 bytes into a page:

  A: write from an aligned buffer, read into one at the offset
  B: write from a buffer at the offset, read into an aligned one
  C: write 4 KiB, discard all but its first block, read into a buffer
     at the offset
  D: write from a buffer at the offset, discard it all, read into a
     buffer at the offset and into an aligned one
  E: with a cache: write, then write other data from a buffer at the
     offset with RWF_DSYNC (FUA), read before and after a flush

With a cache, a flush follows each write and discard in A to D.
Offsets that fail, out of 5, before / after this patch:

  block size  cache    A    B    C    D    E
     512      none    0/0  0/0  1/0  0/0   -
     512      1 MiB   0/0  0/0  1/0  0/0  0/0
    1024      none    3/0  1/0  2/0  3/0   -
    1024      1 MiB   3/0  1/0  2/0  0/0  1/0
    2048      none    4/0  1/0  2/0  4/0   -
    2048      1 MiB   4/0  1/0  2/0  0/0  1/0
    4096      none    4/0  0/0   -   4/0   -
    4096      1 MiB   4/0  0/0   -   0/0  0/0
    8192      none    4/0  0/0   -    -    -

dmesg has no KASAN or lockdep reports, before and after.

blktests block/042 (3b78362) passes on memory backed devices with 512
to 4096-byte blocks, before and after. It reads back into the same
buffer layout it writes from, so each read checks the bits its write
set.

Blocks larger than a page: only A and B, without a cache. There a
cache flush and a discard don't work per page, before and after this
patch. Bin Luo's patch [2] fixes those two, with the same
min(blocksize, PAGE_SIZE) unit as this one. Peder Bergan's series [3]
rewrites the same two functions, so whichever goes in second needs a
rebase.

Zoned devices and 64K pages are not tested.

[1] https://lore.kernel.org/r/20261218101202.241119-1-zwwe1f@gmail.com
[2] https://lore.kernel.org/r/20261216052451.482-1-luob87709@gmail.com
[3] https://lore.kernel.org/r/20261209-submit-null-blk-storage-efficiency-v1-0-fca6d77d843f@gmail.com

W=1 builds of drivers/block/null_blk/ have no warnings with gcc 15.2
for arm64 and clang 21.1 for x86_64.

Claude Code (Claude Opus 5.5, an AI coding assistant) found this while
testing the statx series, wrote this patch and this changelog, and ran
the tests above. I reviewed them.

 drivers/block/null_blk/main.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..d439f29e5210 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1134,6 +1134,23 @@ static int null_make_cache_space(struct nullb *nullb, unsigned long n)
 	return 0;
 }
 
+/*
+ * A backing page has a bit for each logical block in it: the bit of the
+ * block's first sector.  A block larger than a page has a bit in each of its
+ * pages, for the first sector of the page.  With a dma_alignment of 1, a
+ * bio_vec can start and end anywhere in a block.  Return how many of the @len
+ * bytes at @pos are in the block (or page) at @pos, and in @sector the sector
+ * whose bit marks it.
+ */
+static size_t null_block_span(struct nullb_device *dev, loff_t pos, size_t len,
+			      sector_t *sector)
+{
+	unsigned int bs = min_t(unsigned int, dev->blocksize, PAGE_SIZE);
+
+	*sector = round_down(pos, bs) >> SECTOR_SHIFT;
+	return min_t(size_t, bs - (pos & (bs - 1)), len);
+}
+
 static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 				  loff_t pos, size_t n, bool is_fua)
 {
@@ -1142,9 +1159,7 @@ static blk_status_t copy_to_nullb(struct nullb *nullb, void *source,
 	sector_t sector;
 
 	while (count < n) {
-		temp = min3(nullb->dev->blocksize, n - count,
-			    PAGE_SIZE - offset_in_page(pos));
-		sector = pos >> SECTOR_SHIFT;
+		temp = null_block_span(nullb->dev, pos, n - count, &sector);
 
 		if (null_cache_active(nullb) && !is_fua)
 			null_make_cache_space(nullb, PAGE_SIZE);
@@ -1176,9 +1191,7 @@ static void copy_from_nullb(struct nullb *nullb, void *dest, loff_t pos,
 	sector_t sector;
 
 	while (count < n) {
-		temp = min3(nullb->dev->blocksize, n - count,
-			    PAGE_SIZE - offset_in_page(pos));
-		sector = pos >> SECTOR_SHIFT;
+		temp = null_block_span(nullb->dev, pos, n - count, &sector);
 
 		t_page = null_lookup_page(nullb, sector, false,
 			!null_cache_active(nullb));

base-commit: af99002452cb66ecddb6d348c5718c9b04598e8a
-- 
2.53.0

