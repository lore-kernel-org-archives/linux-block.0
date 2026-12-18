Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797581053;
	b=jOA2LSBb18ftyobbsVMia5hoU7m+o95ztbF5e5XM7oXjRrz24izTrBxLoBPTIVS7sgQQ
	 dpzBTQdd1iHbaVm0wEx2s8awc8se7NlYrQoWolvnfK/UEc7+K7VY3qibCITXtViEqDzoI
	 1nvvFgkD99vM5jisTGd+RZ4aVjabNsStyOIKsR55oei2SVRxCwYCgqkcsLzNlxJ4XyXZq
	 Z4QFqkP1vNsKPS7BuikszJ3RBgqRylBpNnopGOYckkOIUHSsCtO/XxMKNCGu0HcGIxi5O
	 DiZWZmzvgQmxEpSvU/6ZsGyVf+rBp1VuovJYI0Ixeoihzywi3lkUWljgNbmIW1PpSIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797581053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
	b=NV300k0CapNJnea5QZih5PBVkLD9lvq4eIkjwYsjFlPwBj3m0cMBJ2R9woaO1W7I9PNJ
	 sg3EBOV5op4YQzADTYH2YYbpd/vm6wuheshmOzy/9/HPHBRvpMIuoz8QiNVPGY+cNfZge
	 AnOL0xauoa8Sgtf7sjPlinWvQ+n35YnpwaaNIXnfF4dnnx371XoQth1Ah+aqNgOI1u32R
	 IMBwiLVuPcqWQez0nEt8Snx295OEFKnFnN6E32SECvqpmu0ptlHaXddeTKdAWLD+XaMZP
	 mcEiDBGen2QXittYT3ShNuQKd039NyuNjCQIoFlRx1Re9Xv49w4S1tRVv1h2XRo+oiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zhywg4SU;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB450606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 08:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB450606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Zhywg4SU
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso248243f8f.1
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 00:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797581051; x=1798185851; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
        b=Zhywg4SUmNDb4+pQiSr7TN7xLYZoMXmmjLSoUdtKOvJ4n0tQdRzMQIB9S2E41HoHuV
         98hxphiSsoeoY0Dw6d1NcEPZbwGesL7V7j7W9nEir+cdn1f2tqsttJ8GZ2N4DKHq/RHi
         lssfi6quObCYPnZXuuWrmhpqkvgLSNqwkK5359RDduzKrU4XlDRCGKy3PUawwGp0a9FC
         JvoET8Zj8aoWQQ7w+0UOQOAQOsM1uJMIIz74j/bSBnCrEhHtbyulVtRYPbsveQjYGfvq
         +viJZx4z/GJAaTcCZ7Bmc87T0SH/fENaTY0+03DDyGa3vTHuEzcB49XuBFKKm6pQyTZk
         z0CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797581051; x=1798185851;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fipnbuDJES53aRh0SQfz7IrutDcSGuC7zyvAPqFUF9Y=;
        b=M61rzvSdf6s3wWP3n9953y+2jDDLsE6zOTbCULTWNSi8WoEWdeSnwB6LBy4tvXsWcU
         C9DkR8lnMIDGDA1Y6O6BX41uqB/7L+xcf6KZyBatLYLJvfqkKyAVc5DA49WOoeu6dBhS
         NKRlfoWLBQZsDHuPiLLjWYHRqtEK/+t6TZeb+JqvbDLmh3yY714hNpYtquRN2G3u6N7h
         nfga7EsK2X0AIpfPMND8rMx33/D1sjkpWZXoGR5mwwqU0wZNGFldnebqOx7eLthEVVoW
         zLGDcwbAuWcqREHS2Gug48C5/tCOFHUs4Hptdl81wpeRTve6I223aQVFjFKOdbu1E4uz
         MQ0Q==
X-Gm-Message-State: AB4q+uFCXr05tm0jnMvv8l3rQ4iWLepjJ1X5iiN2pHOj16s1lA8e7amR
	vz2zjfQjlnZW63rLaDAI3l7gKawbOvYs8mDY2m3JSQ0PukP9RbYzZPQeiE4HNpPpyjo=
X-Gm-Gg: AZFdTZcX2YzkuXSc70uVERK1koPS9qv8I10lS/nYxfRUwTZjY1jI61kpqCRJ2c6a8ZH
	I+pvlekU6PhEPp0ef3+zsREqSy4I2jP3d2m95U8LqsCvWzZr2Ng0ooSkrvY9fbApkPGHVSlN5Rf
	Zlq2CqSogfRRwgsamTGwjOdOaMoBu/DJY9wRju+j+bjO/Q6JxLM687OFX5qy/VDDbEcNWAajNLT
	i6SpGgJDRh2RVhHHT3GkBv7aImwfclAhBMI9P3lCBw2isErAg7NB0PB6F8tVLH+FuWiErqU76+G
	bgfagRaUUg6RaT/h0HJwP0cgQdEZcwVww6P9TLYQg5v5gtmCyv4g0duEn8GsSxQnM2mze1YJKh0
	y58CrUcd16oYPKOlDXAdpCUMYOfqiB7qdV8lWH0/fma3ogzAbFkpuc+HLTD2kfM+SXp29Pm04gP
	IJx6mhopJtE+cKcSRQ8z18DCrs7gKx9NTT9AU6tN/rx6h/8D7fSzH8EZq/NyUdiLjgFLuWMQSTi
	k7aFa5z6zSOux4cPPfN1KXQ8qZc8N+E6RtKYCT0U4+rd1QK4cSgFmtrcoOe2xAeyBj6qytelR5a
	oBXBAM6mPjRrdFOJCmz8HGjUfe3dIP80hqQ2O8lyqN1IPxQ27vZKLLlXOdUq2fWYUUqmXHmwTl2
	EB1Vf4L36KWg3iaQwbPJUb0rAk9rRddp6S4qAj0r8ekLm+FsOWZ/OFvZ2xfIpk3QVzytoMD3vnT
	CJgzecqlMjyxM7M2Vzm9A4cQrdC5Moaa8rvh3hHSg=
X-Received: by 2002:a05:600c:4e8a:b0:4bd:95ad:c44a with SMTP id 5b1f17b1804b1-4bd9e0f30a4mr73156615e9.5.1797581049375;
        Fri, 18 Dec 2026 00:04:09 -0800 (PST)
Received: from localhost.localdomain (90.52.65.37.rev.sfr.net. [37.65.52.90])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec982a2dcbsm7332785f8f.57.2026.12.18.00.04.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 00:04:09 -0800 (PST)
From: =?UTF-8?q?Fr=C3=A9d=C3=A9ric=20Nass?= <frederic.nass@clyso.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Tal Zussman <tz2294@columbia.edu>,
	Ng Tian Xun <luckilystar08@gmail.com>,
	=?UTF-8?q?Th=C3=A9ophile=20Bastian?= <contact@tobast.fr>,
	Ilya Dryomov <idryomov@gmail.com>,
	ceph-devel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] block: don't take i_rwsem in blkdev_llseek()
Date: Fri, 18 Dec 2026 09:03:59 +0100
Message-ID: <20261218080359.19123-1-frederic.nass@clyso.com>
X-Mailer: git-send-email 2.49.0
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit c0e473a0d226 ("block: fix race between set_blocksize and
read paths"), buffered reads and writes on a block device hold the bdev
inode's i_rwsem in shared mode across the whole I/O, while
blkdev_llseek() takes it in exclusive mode.  lseek() on a block device
therefore has to wait for the buffered reads in flight on that device
to complete, and readers arriving behind a waiting lseek() have to wait
in turn.  Processes doing lseek() + read() on the same block device end
up running one at a time.

This is visible on any device with noticeable read latency.  With a
dm-delay target adding 100ms to each read, and N processes each doing
20 times "dd bs=100k skip=<random> count=1" on it, each process takes:

  N    before this patch    after this patch
  1          2.1s                 2.1s
  4          8.3s                 2.1s
  8         17.3s                 2.2s

While this runs, all but one of the dd processes are blocked in:

  blkdev_llseek
  ksys_lseek
  do_syscall_64

pread() and O_DIRECT reads are not affected.  The problem was first
reported on an RBD device backed by a slow HDD cluster, after the
commit was backported to 6.1.y.

blkdev_llseek() does not need the lock.  It only passes the device size
to fixed_size_llseek().  i_size_read() is safe without i_rwsem, and the
size of a block device is updated under bd_size_lock rather than
i_rwsem, so the lock never made the size stable in the first place.
The file position is handled by generic_file_llseek_size(), which takes
f_lock for SEEK_CUR where needed.  The lock is a leftover from the time
block_llseek() open coded the f_pos update under i_mutex: commit
5d48f3a2de56 ("block_dev: switch to fixed_size_llseek()") removed the
open coded update but kept the mutex.

Remove it.

The regression was root-caused, and this patch and its tests were
prepared, with the help of an AI coding assistant (Claude Code).

Fixes: c0e473a0d226 ("block: fix race between set_blocksize and read paths")
Cc: stable@vger.kernel.org
Reported-by: Théophile Bastian <contact@tobast.fr>
Closes: https://lists.ceph.io/hyperkitty/list/ceph-users@ceph.io/thread/P3YST27UQPQ7KREREY6OZUHWADOLIGFX/
Link: https://lore.kernel.org/linux-block/CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com/
Signed-off-by: Frédéric Nass <frederic.nass@clyso.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
---
This is the formal submission of the diff from the regression report
linked above, as Ming asked there.  The code change is the same.  Ming's
Reviewed-by was given in that thread.  Ng Tian Xun also reported testing
it there on x86-64 and arm64.

My own tests were done in a KVM guest on v7.4-rc7 (741be8d29b7e) and on
v6.1.187, the stable release the problem was reported against.

Reproducer (dm-delay adding 100ms to each read, over a sparse loop file):

	truncate -s 2400M /tmp/loop.img
	L=$(losetup -f --show /tmp/loop.img)
	dmsetup create slow --table "0 $(blockdev --getsz $L) delay $L 0 100"
	D=/dev/mapper/slow
	loop() {
		RANDOM=$1
		for _ in $(seq 20); do
			dd if=$D bs=100k skip=$((RANDOM % 22500)) count=1 \
				of=/dev/null 2>/dev/null
		done
	}
	time loop 1
	time (for i in 1 2 3 4; do loop $i & done; wait)

Time per process, before -> after:

	            1 process      4 processes     8 processes
	v7.4-rc7    2.1s -> 2.1s   8.3s -> 2.1s    17.3s -> 2.2s
	v6.1.187    2.1s -> 2.1s   8.3s -> 2.1s    19.7s -> 2.2s

Also checked:
- lseek() results on a loop device for SEEK_SET/SEEK_CUR/SEEK_END with
  in-range and out-of-range offsets, SEEK_DATA/SEEK_HOLE, and SEEK_END
  after growing and shrinking the device: identical before and after.
- 90s of lseek()/read() from 8 threads plus buffered writes, racing with
  BLKBSZSET, loop device resizes and BLKDISCARD, on a PROVE_LOCKING +
  KASAN build of the patched v7.4-rc7: no warning, no lockdep or KASAN
  report.
- The patch applies as is to linux-6.1.y, linux-6.6.y, linux-6.12.y and
  linux-6.18.y.

Not tested: blktests, xfstests, 32-bit, architectures other than x86_64.

 block/fops.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index 084379778..acc60a0b5 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -587,12 +587,8 @@ const struct address_space_operations def_blk_aops = {
 static loff_t blkdev_llseek(struct file *file, loff_t offset, int whence)
 {
 	struct inode *bd_inode = bdev_file_inode(file);
-	loff_t retval;
 
-	inode_lock(bd_inode);
-	retval = fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
-	inode_unlock(bd_inode);
-	return retval;
+	return fixed_size_llseek(file, offset, whence, i_size_read(bd_inode));
 }
 
 static int blkdev_fsync(struct file *filp, loff_t start, loff_t end,

base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
-- 
2.39.5

