Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429360;
	b=C/bEv4PyrlQnFxzCGsgmIuHddCl9wO2aJPz57LJQZQDkC1xKCaUfogMlN9s3Z6P84AW1
	 RwFhu3waRGL5wAp0ebx42i9Or+U4oIo+NmAvp2+qUgUQJC8Nsx8WP0PqOY5JP0j5ct0Tp
	 +yy6dJl340TsEsJehWkpo2ETR9u6P9KoqRLsGIsThSgH8iTWVhOrdjhtA6/IzLtJxpWoX
	 zBv3sxvxirp/uVYFYi+gMIwbuohhvLwsQ/bMAAcZ8TE5E1zhxiL/igq8R7e/Yjk2mMQ+b
	 HPTewDwGfRtP2SWSY82MNESnAyE2H29mZVN3xyfBvbG7U+ayXsLYV4+BvamLmeD71ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Did7M5YiEAJUUFUKSSvw0quD48Cy+pKEAL8+2iWKrVk=;
	b=n7zShNWi6yCBUIs9S8bGnmGFHtloVeNO70OIIAJa2N/SJNFc2FVFpcrd0BFDDwjqxJWE
	 Pasa7gjw4ksUgDs1R28nIWy1ww4UN4YsyyHaIZCKZvYVDRaVw3/54rEdp7t/H15UTSnyy
	 AmYlePzbEg/nt2E0eMwMotntuEyVhdPuY2ZfCmlwHvSLQO3tvwhK74fk6H34K5Xsc+J7T
	 V02aUiot49qA57JGdP9hQzseQSbRG2RZyNfVmcX+AZb4XPijHWeIiBMZuBfK/DZxNCXgq
	 G9L0HrEhzNGRgpqagG7x1mynEd0ATkbvZSVZ4bX0/zo5WM8YhgkFKQvkXbvffLrwggA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zG/VX+Ym";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91791606A320
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91791606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG/VX+Ym
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f02ec4e3c1so1843125ad.0
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:56:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797429360; x=1798034160; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Did7M5YiEAJUUFUKSSvw0quD48Cy+pKEAL8+2iWKrVk=;
        b=zG/VX+YmyzSfyNW77SnQMFI/DTq4QgVFGCATG6f4fmcX6Ld4KMeI9F+YbhojtOz88U
         dOSXBAnX4rmLTlO4XRGJlwG7diqtxiuSuliNaI3ao6uqVjsVyc919ySI5yHj3KFvKX/C
         +QvoLVr8Iv286nZ2wIx0HZRMdwT41jrQvhiw2ww3QC1NmsICGJR1zlriS6GAhJ9IJDSy
         VQXRkdp/J7Asne3cLO4VVxcR/EZ/fDsxJutr1mKFpEQkmJ0uIuwisZW05bKnzHOads9M
         9r2yEkFR47F1BjC0oRPgbqB+1FUAv3LV5E3EcJGHuMSQZQLDr/vS3L57jaSIrvjAdbnZ
         u/RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429360; x=1798034160;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Did7M5YiEAJUUFUKSSvw0quD48Cy+pKEAL8+2iWKrVk=;
        b=cmjE5OJs6jvcC08e0uGTeNiwkw4+4ajDN0e5ajWsaAOhfpBQFiQaNebIg/NgzfuhWL
         fd7yni0STJCou+J5tEnNUqR2x4V9hTa/V+j7cjkIWz9kpsFFr/OpxV5TjAgsDS1a3aLT
         dmV1XZ7PqFx1M/cbiaGpcske9euJ1DtVUMxJYo4t9QIVMlatDgtaXo7CiFE6g+hMIL24
         5YvboB8jO0mA0MYSXHKEyAv31f7aCwL20ljpuTe8ymxAjli+rdGJ2AG4RPiMyoIpRF8x
         hdNyaV4iJ76VgXrP87T01kijdr06mLRsJfUz/stdE7oWdNxM1nopujffLWZTyOpNUSou
         zi3A==
X-Forwarded-Encrypted: i=1; AL+hErEPnvlj7nHW2nVxs6BElDHW4HzT/rgCD8x4RrhU5OeV+L57uE598ioJky78VzKDCIOvaEblO0w2NK/Unw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgdyniyeg8ZMZfE1s7YHohfO/SYJsJaV2P+eLPIxo7/rwUIbWk
	iodzXROoMm2t8H3Pv5WEPfQNLrJvoq0R/Oev0RioTGayVABT6fXfFZUB
X-Gm-Gg: AZFdTZdJtgdv4hbz/16QBpUJ/FgjJiA/BlDMeh6UqSCXapCPv7IDE0ZLhbrLi0UXs1l
	VO55QVb4TYPJdaY8tht2mmCCBXRwvNT7hBZhSXYS8QuRNCs1Yn9T6nJpyiJuF2vrN4rXqKNL2Ov
	xn8SEMQe9lEOynkWTfpIYH0CPv28riEDVt4wbE5OsqvsryjkNHCcEx8vAS0KeYn/IZdx1GParH4
	i3F/StikRQTPYrZqlDIHyWBahU9BUEU3oFX5v/udsyJMHCbQ1c3xsXTMQpDh0W91n5nXkM0uUoV
	K7iOesdQxxKgBtp+sTuLG1rXocctgtSR5LydnO3SDxadNFvRNjFKnTsNPq3JvE7KHfDZ3UB/rC7
	/6skPq9iLXGxWXfzlAAd7goWfE4Iig90i+dwliL/8N5wbLwxWpuaFSTHzXWKZ7YVe3+RZ13mSmk
	mT956zCbNGE2oaxRnuRxhd1otyHIQeDG9+RZ/mJwuorzxfyRjsZt/InAhNCCsOhB3HlkQ6Uo9cf
	z3akLB9sB9uLq3rx77eEs2GgO1qNvnmHLs1aO9q/EypMOJ5PkvXLl1ioAuhrLAAjP6B/xIgKt7u
	z1Ak/ks81zl0tlLJUj8ypimIZpbvSp0XDowNWl5SUd+FhU87DOgbnaD0kGvlxen/wbisiNUJ8DI
	eZ+f7fA==
X-Received: by 2002:a17:903:2cf:b0:2dd:b95a:e1db with SMTP id d9443c01a7336-2f51f245806mr40250575ad.3.1797429359774;
        Wed, 16 Dec 2026 05:55:59 -0800 (PST)
Received: from lima-ssd.hitronhub.home ([104.28.255.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28e50sm48601555ad.26.2026.12.16.05.55.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:55:59 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Jens Axboe <axboe@kernel.dk>,
	Keith Busch <kbusch@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] zram: set dma alignment to page size without partial I/O
Date: Wed, 16 Dec 2026 21:55:48 +0800
Message-ID: <20261216135548.226368-1-zwwe1f@gmail.com>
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

With 4K pages, zram has no partial I/O: it reads and writes each
bio_vec as a whole page. A write stores all of bv_page, and a read
fills all of it, whatever bv_offset and bv_len are. The queue limits
don't say so. The DMA alignment is the default of 511, so direct I/O
from a buffer that starts 512 bytes into a page passes the block layer
checks and reaches zram as bio_vecs that start or end inside a page.
The write then succeeds and stores the wrong data, and the read
changes memory before and after the buffer.

Set the DMA alignment to the page size when there is no partial I/O,
so that the block layer rejects such buffers.

Fixes: bf8d08532bc1 ("iomap: add support for dma aligned direct-io")
Fixes: b1a000d3b8ec ("block: relax direct io memory alignment")
Cc: stable@vger.kernel.org
Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
Reproducer, on a kernel with 4K pages:

  echo 64M > /sys/block/zram0/disksize
  fio --name=zram --filename=/dev/zram0 --rw=write --bs=4k --size=1M \
      --direct=1 --ioengine=psync --verify=crc32c --mem_align=512 \
      --do_verify=0
  fio --name=zram --filename=/dev/zram0 --rw=write --bs=4k --size=1M \
      --direct=1 --ioengine=psync --verify=crc32c --verify_only

Before: the write succeeds, and the check fails on the first block:
"verify: bad magic header 9f3c, wanted acca at file /dev/zram0
offset 0, length 4096". After: the write fails with EINVAL.

Tested on arm64 with 4K pages, in a virtme-ng guest, on Linus' master:

- zram0 reports a dma_alignment of 511 before and 4095 after.
- The fio test above with psync, libaio and io_uring: wrong data
  before, EINVAL after.
- O_DIRECT of 64 KiB from buffers 0, 4, 512 and 2048 bytes into a
  page, written and read back. Before: 512 and 2048 write wrong data,
  and a read into such a buffer also changes the bytes before the
  buffer and right after it. After: 512 and 2048 get EINVAL. 0 works
  and 4 gets EINVAL, before and after.
- ext4 on zram: a 32 MiB buffered copy and 32 MiB of page-aligned
  O_DIRECT read back the same, before and after.

io_uring with registered buffers still gets through:
__blkdev_direct_IO_async() sets a bvec iterator on the bio without
the alignment check that bio_iov_iter_get_pages() does. That is a
block layer issue and not part of this patch.

With 64K pages ZRAM_PARTIAL_IO is defined, and the new initializer
is compiled out (checked in the preprocessed zram_drv.c).

Mike Snitzer posted a patch that makes zram handle such bio_vecs
itself [1]. This one only declares the limit zram has today, as
commit 0d92a3eaa672 ("null_blk: set dma alignment to logical block
size") did for null_blk.

[1] https://lore.kernel.org/r/20260908163448.30841-3-snitzer@kernel.org

W=1 builds of drivers/block/zram/zram_drv.o with gcc for arm64 (4K
and 64K pages) and with clang for x86_64 have no warnings.

Claude Code (Claude Opus 5.5, an AI coding assistant) found this
while looking into an nvmet bug for me, wrote this patch and this
changelog, and ran the tests above. I reviewed them.

 drivers/block/zram/zram_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..d8ac7c1489d7 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3069,6 +3069,13 @@ static int zram_add(void)
 		.physical_block_size		= PAGE_SIZE,
 		.io_min				= PAGE_SIZE,
 		.io_opt				= PAGE_SIZE,
+#ifndef ZRAM_PARTIAL_IO
+		/*
+		 * Without partial I/O, zram reads and writes each bio_vec as a
+		 * whole page, so its memory has to be page aligned.
+		 */
+		.dma_alignment			= PAGE_SIZE - 1,
+#endif
 		.max_hw_discard_sectors		= UINT_MAX,
 		/*
 		 * zram_bio_discard() will clear all logical blocks if logical

base-commit: d74658b96e25068f71203c4be3d2c2c827f8b10c
-- 
2.53.0

