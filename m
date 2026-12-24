Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080190;
	b=EPWgfpBVmy7TGZsnJLQbcAVe2XnUp8xUejfoMF6OFWnCvUuOueOsKx2O4hKhh0VIydFS
	 j5ZzoDdgyjWsZSwsvJmztAUTa8RYVm/McOaQ6gi6NG5WqIGF0N5g1g7WYbRXCp96kPLCz
	 09c9Vf/ba7WJhaAZs7NzybrXvoOMQR1eUwRq5xe9vkVxhU9Ypj9Q8ho2/im8aEfv2w0Kq
	 0t3dMQDz+UsvkE5IKQ3s6af6wc5zqKBKjzETkh4D9ASMK2GYR8vkmu55XVVG5nc1rVU6y
	 DQz2aodhCl1hcUdKkWBULOlaoMa+n5FwyMVNOw9wHzaq9TiUmqIPYF0+F5ZO0OFBrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080190;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:Sender:X-CM-SenderInfo;
	bh=m5gc5Pncmb/TiwLOhMcIwzTgPyWhCOdEds+Tm6+dwPc=;
	b=GX7sGBu54L+BrhSFV77AkBUFHqbQzEV9pGgLnkNd43Y1K38q5Crh+SPqEuxl+kvSmzSm
	 Du9zkpB5Y8cjA0za9Jmd2nA/po97MHsvVgAe6IU/sOHU8aOYnd2URz+a0mYjhES4lDvB9
	 kIufgGG8Pmc682ZYJhyvmJ3NxkjpmK1J+l0o8+HebVY5sZPsmqfu9X04vNvwkBNLyuDyk
	 SAJzTw8gN//U9j/i3wqPvDGsKXIYYnlvxWy9f6YvEAz+8kO9zaOk0x9l4uoILPZpP8IDu
	 WIsEcMHCYtPp8B+zrhQNLdXDwSWFHAUVM/IFSo9McF5j3b3f/cPVwHVmtjXB+9zE3mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GY9yQmuj;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56684606A333
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 02:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56684606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GY9yQmuj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=m5
	gc5Pncmb/TiwLOhMcIwzTgPyWhCOdEds+Tm6+dwPc=; b=GY9yQmujIZoQ7nRzck
	uOagHrdj71wsgUryoMqCZx//31mFXmrEvVlImwiuBoOcfnVnNISKMSZ6mO+0DZ+v
	ql+sfXRTkxDj1uTCjL/MpNyn8GNSQafyEI7YaytyjV0g4o4+VGwtCoDoZSciBkk2
	FTklYePw2bOPce7L/wogllA8U=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wA3JjilhixrgxWtRA--.35388S2;
	Thu, 24 Dec 2026 10:42:46 +0800 (CST)
From: Yang Xiuwei <yangxiuwei@kylinos.cn>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	hch@lst.de,
	Yang Xiuwei <yangxiuwei@kylinos.cn>
Subject: [PATCH] block: allow polled dio with user PI metadata
Date: Thu, 24 Dec 2026 10:42:38 +0800
Message-Id: <20261224024238.4123964-1-yangxiuwei@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wA3JjilhixrgxWtRA--.35388S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCry3XFykJFWxXF47Cr15Arb_yoW5Ary5pr
	4fJa4a9F1xZF47ZF4fJrsruw4FkFWxJ3yrKay2va1rAwnrJwn2g3WxJF90gF1fJF95uF12
	grsYv3Z8Cr4UZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jj89NUUUUU=
Sender: yangxiuwei2025@163.com
X-CM-SenderInfo: p1dqw55lxzvxisqskqqrwthudrp/xtbC6QawQWsshqZrIAAA3y

HIPRI with user integrity metadata is rejected because iocb->private
stays a uio_meta, while polling needs the bio.

Map the metadata on the async path, clear private, and publish the
bio when the request fits in a single bio. Sync, larger and atomic
PI requests with HIPRI still return -EOPNOTSUPP.

Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
---
Tested with fio io_uring PI on scsi_debug: 4K HIPRI passed,
4M HIPRI still returns -EOPNOTSUPP as expected.

blktests block/049 will be updated separately.

 block/fops.c | 32 +++++++++++++++++++++++++++-----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/block/fops.c b/block/fops.c
index c55cd2ce4733..690ec81d2652 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -321,6 +321,9 @@ static void blkdev_bio_end_io_async(struct bio *bio)
 
 	WRITE_ONCE(iocb->private, NULL);
 
+	if (bio_integrity(bio))
+		bio_integrity_unmap_user(bio);
+
 	if (likely(!bio->bi_status)) {
 		ret = dio->size;
 		iocb->ki_pos += ret;
@@ -380,6 +383,15 @@ static ssize_t __blkdev_direct_IO_async(struct kiocb *iocb,
 	}
 	dio->size = bio->bi_iter.bi_size;
 
+	if (iocb->ki_flags & IOCB_HAS_METADATA) {
+		ret = bio_integrity_map_iter(bio, iocb->private);
+		WRITE_ONCE(iocb->private, NULL);
+		if (unlikely(ret)) {
+			bio_release_pages(bio, false);
+			goto out_bio_put;
+		}
+	}
+
 	if (is_read) {
 		if (user_backed_iter(iter)) {
 			dio->flags |= DIO_SHOULD_DIRTY;
@@ -414,11 +426,6 @@ static ssize_t blkdev_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 	if (blkdev_dio_invalid(bdev, iocb, iter))
 		return -EINVAL;
 
-	/* HIPRI needs private as bio; HAS_METADATA keeps it as uio_meta */
-	if ((iocb->ki_flags & IOCB_HIPRI) &&
-	    (iocb->ki_flags & IOCB_HAS_METADATA))
-		return -EOPNOTSUPP;
-
 	if (iov_iter_rw(iter) == WRITE) {
 		u16 max_write_streams = bdev_max_write_streams(bdev);
 
@@ -440,12 +447,27 @@ static ssize_t blkdev_direct_IO(struct kiocb *iocb, struct iov_iter *iter)
 	}
 
 	nr_pages = bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS + 1);
+
+	/*
+	 * Polling needs the bio in iocb->private. Only async I/O that fits
+	 * in a single bio publishes that after mapping user PI.
+	 */
+	if ((iocb->ki_flags & IOCB_HIPRI) &&
+	    (iocb->ki_flags & IOCB_HAS_METADATA) &&
+	    (is_sync_kiocb(iocb) || nr_pages > BIO_MAX_VECS ||
+	     (iocb->ki_flags & IOCB_ATOMIC)))
+		return -EOPNOTSUPP;
+
 	if (likely(nr_pages <= BIO_MAX_VECS &&
 		   !(iocb->ki_flags & IOCB_HAS_METADATA))) {
 		if (is_sync_kiocb(iocb))
 			return __blkdev_direct_IO_simple(iocb, iter, bdev,
 							nr_pages);
 		return __blkdev_direct_IO_async(iocb, iter, bdev, nr_pages);
+	} else if (!is_sync_kiocb(iocb) && nr_pages <= BIO_MAX_VECS &&
+		   (iocb->ki_flags & IOCB_HAS_METADATA) &&
+		   !(iocb->ki_flags & IOCB_ATOMIC)) {
+		return __blkdev_direct_IO_async(iocb, iter, bdev, nr_pages);
 	} else if (iocb->ki_flags & IOCB_ATOMIC) {
 		return -EINVAL;
 	}
-- 
2.25.1

