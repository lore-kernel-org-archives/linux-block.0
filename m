Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485089;
	b=eev6Gq+pZuPryTa3CqgMaHCHGEJ9/g2lNkIViLqWWPc6adWX0xKnV6gKka2tNQWe6ocU
	 2mxm+teKiW4qO0yUOT77Zo6kgEeBdMFQWhvt3efPUoHY6FdUnljQmNiNFPj4F2cNqIiXu
	 VEwoUYPQruvrYY6XTtkVUi8cyNxXDvJ9tD91zk12J+9MegsztwRoJ9Q8aHAUraqsUk1jf
	 ItWI3Eyss7YCUDvm2ft0u4sGJ6gurMO6N7x58Z5CTw+BlSIFhsBRQafZVMuPtlSaXRcx1
	 alMNe1OKmnOm7gTOe7Mc3/5NvaYdAF5fyWJuUeKg8Azg7ERCi603uJD0ysQ/lhplIHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
	b=wP+tBrOdzXAMrj18+ZWeTUAbZgnt6ZA+2HDg8mrFyxSdlZc84NQAVDb1xFe31v26eJyA
	 i/XJIwbCukJdGiSEv9FJkS/E3HlNXD2Jeou9nrWcKYzD8pJXrrCB3J3dTNXxOEQzwDwhp
	 /mp6dWi4Hq/thydF0WL4e3CG9bGHyXlXz3Xmk4E+iCcI9LDLeFkZl4YsmPAIzJ7nyjUgc
	 6d9ZBYi+40K6cOrlK2+PQWwU8BNOCLNH1XnGuhU5boGe3cPFKrPdGqqAdDT8Q195K+rgt
	 n2Ziv2iPBIt9gkSYEcnHbNb3NC+tIGSeg8ElbEcg5rOc1/fuEt8ncNyQ9hVT1SFzXmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcXzyU1h;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A7C606A322
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 05:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A7C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qcXzyU1h
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so129436c88.1
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 21:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485088; x=1798089888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
        b=qcXzyU1hA1E2yTBo1lvBi6bFoiT02HxsmlhrUeSzCKdgcfEc7XPtVLLam16Bj51fR8
         f9peKoDY3awTrxHAUdIYdPkkWoDPlzvwZ8pgBnIe/z2OIBly2Q0wCQ8xseFOKtPBu4Hx
         C9s9w6rsCenQGODpRgrAY0AFJUJiQzyVGzD9EAwpWdG8PF5P8vOxrIzI4S5LsvOtyecS
         XDYy5hf4Xo3UuDH99JTta0uMKzj9bdi3hKu0N/8SVSibx8ZxIGCyjOJpD7EA0VBtwUou
         RA+XTjIasGkg4MvvovRzAZ8PbabZUfkOLum39RQPDzATrf6MU5X6RIgHZNg/tRcbiL5D
         ZWfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485088; x=1798089888;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OzM8Lj2w+7t3T/YvJjBXxmdzDgXxiVua1duTNwT0HBA=;
        b=zd1Ixdi8PQNDMDZ1al3ng2Fej2vsvrbgVWE3dYb90L51VtT4mCHxgyrpX8NJq1EIOx
         +PvJSlGab0UHBZqb/xCBSXXvJUlrjVxTj8ffxmzHq2mz4c6pw1bA0S60CMe8OKKIQv7j
         1p/TKWBanpFY+mbBHth8XUqspsgkVBnYN/QFN+N1iIMwXnrUYQdy/w0TXYQ39XoTUz8G
         JUzr3Rzu+8ZbUZHsSq8GnvyrAgKkZ/wgUjYHm2rWrOUOFsEJskMDAfMaod1ea5mc7iVk
         t78yTGb6+XS3ALqCjKg3U5n1o5Bw3PMcAI5Y5arfeyCmNYIGsU3uKPq4du0pKjo7I3r9
         gELA==
X-Forwarded-Encrypted: i=1; AL+hErE1At6Mf8LUMjYSGmkJlhDP2ER8NZlyHG729//jfLcDo3xGLJeKCWCysa1y4HgH1WUWky3pShH2p/aIhg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGliiiOVzXI9BsQJSFfQ3xSaRsjUSe8xvAcnh5vS2EIKGyF2QDv
	/oRA5XCqYXo7L0aKIZ6jOGNmqd0mJ59LtN/6CmTe7W9X7kME++8fI1IB
X-Gm-Gg: AZFdTZcX8Y8wkPlVD+XU63+hRGfqoO2rvV4zUjc63/h74+S0DsgL11e8U+Zx03FlPto
	VU9tMmo8A4+GKo8rRHcEzk0SYbSJMbD1Zu3o1PtS1/OEJtKHaFpMdWex0NP8M9J9+tDTGlruetj
	s1iETfOpP/AnOz3JKXlltflYiXdOQqgl399O3+FvOjeP+kjEYIh9W5JByG7/FjehyAajtlhVT+m
	vxvuoRqiXA28srhte62IzFG4FNR0VTu9/JDXTkvo7WUj3L++zoFbl9ivouAJAKz5iJK2aCYCkAE
	L/FfLn6j51eTOjMseQQ/ZSUVbyDGUgT2RasPV/HvJ855NrzS135zgIBAaTdzLfSsjoHgj2pkurN
	iCJCj6Hm7irKDK92dy+vegNxVSu+cd0dkiB9qV1wbAwKg0wr4pf1+bDlaxpv56XCyFgD8/zPly8
	/cCzj7XSX6Oi0Hy0qGEv/aja+9xjBTzHBNoBw/7UVWqCkjDI8L0qhZ7reG3Oc5lycNy+tyX5ycB
	tvEby1uKCa5uuAkUtarKCgpC9Lg9AZWYM5CQ83AhuXzy6xR4YbM3joYK4br7YtK1dBVSgnzsvGF
	3zZZLUZGT/s++npd35VdjJ4Dga9Jb01ToyJLazmosbgkAHVeadkVD2bBtowaJw==
X-Received: by 2002:a05:701b:54:10b0:1bb:4ee3:95d2 with SMTP id a92af1059eb24-1bc0948e6e6mr704629c88.21.1797485087841;
        Wed, 16 Dec 2026 21:24:47 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm15636140c88.13.2026.12.16.21.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:24:47 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	Brian Geffon <bgeffon@google.com>,
	Richard Chang <richardycc@google.com>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] zram: fix bitmap size truncation for large backing devices
Date: Thu, 17 Dec 2026 13:24:42 +0800
Message-ID: <20261217052442.223608-1-flashhhhha@gmail.com>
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

backing_dev_store() computes the size of the writeback bitmap in an
unsigned int, but keeps the full page count in zram->nr_pages, which
zram_reserve_bdev_block() later passes to find_next_zero_bit().

With 4 KiB pages, a backing device of about 128 TiB or more needs a
bitmap of 4 GiB or more, so bitmap_sz wraps and a much smaller bitmap
can be allocated.  Once the bits that fit in the allocation are used
up, find_next_zero_bit() scans past its end and set_bit() can then
write there.  With a 128 TiB + 1 MiB null_blk device as the backing
device the bitmap is 32 bytes, and writing back 2048 pages triggers:

  BUG: KASAN: slab-out-of-bounds in _find_next_zero_bit+0xe4/0x110
  Read of size 8 at addr ffff8880100871a0 by task zram_bitmap_tes/310
  Call Trace:
   _find_next_zero_bit+0xe4/0x110
   zram_writeback_slots+0x5e0/0xee0
   writeback_store+0x785/0xdf0
   dev_attr_store+0x58/0x80
   ...
  The buggy address is located 0 bytes to the right of
   allocated 32-byte region [ffff888010087180, ffff8880100871a0)

On 32-bit, BITS_TO_LONGS(nr_pages) itself overflows when nr_pages is
above ULONG_MAX - 31, for example with a 16 TiB - 4 KiB backing device,
and the computed size is 0.  When the size is 0 (also a 128 TiB device
on 64-bit), kvzalloc() returns ZERO_SIZE_PTR, which is accepted as the
bitmap and dereferenced on writeback.

Compute the size in 64-bit arithmetic and keep it in a size_t.  On
64-bit such a bitmap exceeds INT_MAX, which kvmalloc() refuses with a
WARN_ON_ONCE().  The size depends only on the backing device chosen by
the administrator, so pass __GFP_NOWARN and let the store fail with
-ENOMEM when the bitmap cannot be allocated.  This also removes the
warning already hit by devices between 64 TiB and 128 TiB, whose
bitmap size fits in an unsigned int but exceeds INT_MAX.

Fixes: 1363d4662a0d ("zram: add free space management in backing device")
Cc: stable@vger.kernel.org
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
Tested on mainline db76e4b3b62c (v7.4-rc7+), before and after this
patch, in QEMU.  Each case writes 8 MiB to zram0 and writes back pages
0-2047.

x86_64 with KASAN, null_blk devices created through configfs:

  backing device         before                       after
  64 MiB, memory_backed  writeback, read-back match   same
  4 TiB                  writeback of 2048 pages      same
  64 TiB + 1 MiB         -ENOMEM, WARN in kvmalloc    -ENOMEM, no warning
  128 TiB                GPF on ZERO_SIZE_PTR bitmap  -ENOMEM, no warning
  128 TiB + 1 MiB        KASAN slab-out-of-bounds     -ENOMEM, no warning

i386, loop devices on sparse tmpfs files:

  64 MiB                 writeback, read-back match   same
  16 TiB - 4 KiB         NULL dereference at 0x10     -ENOMEM, no warning

The (u64) cast does not change the x86_64 code of backing_dev_store().
The patch also applies to mm-stable and mm-unstable, on top of "zram:
fix quadratic writeback bitmap search", with line offsets only.

 drivers/block/zram/zram_drv.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index ab064c84b092..743234176b9a 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -729,7 +729,7 @@ static ssize_t backing_dev_store(struct device *dev,
 	size_t sz;
 	struct file *backing_dev = NULL;
 	struct inode *inode;
-	unsigned int bitmap_sz;
+	size_t bitmap_sz;
 	unsigned long nr_pages, *bitmap = NULL;
 	int err;
 	struct zram *zram = dev_to_zram(dev);
@@ -773,8 +773,8 @@ static ssize_t backing_dev_store(struct device *dev,
 		goto out;
 	}
 
-	bitmap_sz = BITS_TO_LONGS(nr_pages) * sizeof(long);
-	bitmap = kvzalloc(bitmap_sz, GFP_KERNEL);
+	bitmap_sz = BITS_TO_LONGS((u64)nr_pages) * sizeof(long);
+	bitmap = kvzalloc(bitmap_sz, GFP_KERNEL | __GFP_NOWARN);
 	if (!bitmap) {
 		err = -ENOMEM;
 		goto out;

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

