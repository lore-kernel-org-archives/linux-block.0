Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795975321;
	b=L8JRPWlNEpb18dsFqZ9gZvHJ596Ecx2Lcor3rJVFUvTE6R9suyAFaBZXLnrX5U6UXo5j
	 0wFS+SDQO0DU4m+MrlPshm7sbCDzxtY92PyI+Y/xxHYkDJEnfdHTCIqOyPA5UFxjRRi84
	 iGDeK292V4cPAEHi1AcLb/GbFr3J0qhARWWAKGEyrpP3VThf1xF2jbUJPP28KvccluttE
	 HFo60DpCldA6ajhevqwdvVKIxP6zUglI0o+5mVyDpXDbPo0l0SVK8ws3ijADb2tnRK8Js
	 vq2Om6cJvkIXjcnEa6kHtd8DLi9Ftacno8U6brHfFIZ+zckcjtFFSulmth+F7rC6yPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975321;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IM7O56S5CjsMxY35kOp1rfHHPhnj88vJWaRK+mFZ1RY=;
	b=OPeB3mXjd+TVYjwRY+pX2oo8km3wK4FRvfQHQAngwBmuR7GejCSt5V4N1LZTt3xcA7EQ
	 5/0IX27MTOV/ClcmqIK8h7tJJMZTOH7y+u6ft4976wHmOiMoKi/PWSsBKTLiT9iTQZPOG
	 dOFh1GvL/ZVRmUxWEZ4WZmZvzIl9+UHFihxbM57uLYrVeWzD8ObfAqQQS2sUZJIJ+SK42
	 NtssTwGF/pwxfMOWDT5UcnGNVrBlH81Mn4s2usWOLbm7dNkN/qKAplR+BG9qGRgwNARNW
	 1viSRTJyF/7HRukiIo4bnV0mxL5NGD4b3TEKeVSkprm33JQMSzqSGjjQ9gJuLZYq5CA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHT0zgwt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F1DC606A33D;
	Sun, 29 Nov 2026 18:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LHT0zgwt
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795975320;
	b=O8ulGtOHj2j3OqsZdthtTh7AIV0tnQnF98hCd5EaGXjpd1ij0GqzYpFRAxdNSELvkzer
	 fgNbuxcT9f98mNv3uj/8wGLpwpAflm9IcRQlM4fvd5rPiivn3Dvi9qMMJluqr+6aM39q8
	 PgnyjsOMHWJFPRjfwiRC5KRDmsSVgk9Ncu2tst6dKoNoO5j2ZI/z7u4IjJCYKBaQ443Ac
	 v8N22dkoIjDZKn+Q+okcwHvKoLrg5PE6nAosVlvIbF5jIW9kwTjy+v5Q+i7uL5/SDoiTK
	 tZVpEZ5jQVD0fC5udEkLaoQiD4/qPEIHk3anbNRXkhAkw187Mvk2ro7Harxe7aOlBZw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795975320;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IM7O56S5CjsMxY35kOp1rfHHPhnj88vJWaRK+mFZ1RY=;
	b=WSCsBggrA+ARVJQsjuBP7GGOQNWYc/FUQMezAzR36/LJMeVPRGmb5aaUHNPRIkB1l6gD
	 Ajiq26aUR3qXVxkZ0Sl2sdigWgpEAHbWIDyCGsuH5lIf8imHPs2P6zMcCmrjjd/omJ/KW
	 5X8nnAt8w/7OVJBtKDswyD7ote6lepaghpS0WYUIVZlToTaymRuUHOt2841NEpYy8o/GU
	 r6kpD6Np+O0X3qMdsillgYYbpJed8Vbmb1DTWZLav84yTpKyZ+HnCbMOhHUzYiALTt3UL
	 /b0+NVh4xzBBoMQvoMlaoWmj9wYFaExFTLC6++goowTDZF6IAJfnHRbuSVu3BzeMSiw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B78451F000C1;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795975320;
	bh=IM7O56S5CjsMxY35kOp1rfHHPhnj88vJWaRK+mFZ1RY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=LHT0zgwtRRnSs24IxsA+xpzVia4RCi8zx5rNcqpSC2CXXCNpkKyHUDuu8iAS9LPWb
	 mD/U41kRbN6Zyic9NE5bSVrTSfFEahD1ICMQFTnGzJzNtq0MqzbyQzhn34BOxLj+Xe
	 vsr9Suv7OuDx3g2lxs3ctRoXYttV+5qSeKYc11XMKhC4zujFc2suQOvlW6JYzLIdHw
	 XJI9xc3A0Iba9gpoTJOKp4O8DF70waogwGKs3B3H5hWM9p14xQmzv61hvaveklgTA3
	 cNoA8enBdU8nu1RiDwCczGRmOyRhVebCJZrkoN4eriiszUvCpf0oxGG63Ci5V0TKP/
	 L2kc7K0EQ8cGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3C82C4E531;
	Sun, 29 Nov 2026 18:01:55 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 17:58:40 +0000
Subject: [PATCH 6.1.y 1/3] zram: fix synchronous reads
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-zram-sync-61c-v1-1-01e080d45ad1@certik.com>
References: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
In-Reply-To: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
To: stable@vger.kernel.org
Cc: hch@lst.de, akpm@linux-foundation.org, senozhatsky@chromium.org, 
 minchan@kernel.org, ngupta@vflare.org, linux-block@vger.kernel.org, 
 axboe@kernel.dk, shenxiaogll@gmail.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795975119; l=3659;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=p3dIw7UXJirdtTUA7ivh9R7s9jJAzLhzBiv3eA2yjWc=;
 b=zMoqnysHmUGc2x4HGeD7WIS4QF+M8ea4pl5gezouofMr+0I63EBURu+0X6lxeEf26JoTlOzgM
 I8jUlWxl6V8A2XdPVfECKjSYknTdoq8BbXsso/dPqZWLeKjA1rR2wxk
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Christoph Hellwig <hch@lst.de>

commit 4e3c87b9421df497d849ae61aab9762de7f66afb upstream.

Currently nothing waits for the synchronous reads before accessing the
data.  Switch them to an on-stack bio and submit_bio_wait to make sure the
I/O has actually completed when the work item has been flushed.  This also
removes the call to page_endio that would unlock a page that has never
been locked.

Drop the partial_io/sync flag, as chaining only makes sense for the
asynchronous reads of the entire page.

Link: https://lkml.kernel.org/r/20230411171459.567614-17-hch@lst.de
Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>
Acked-by: Minchan Kim <minchan@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
[ adapted to 6.1.y: keep partial_io and wait on the worker's stack bio ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
6.1 still picks the sync path by partial_io, so this keeps that and
only changes the worker to submit its own bio and wait for it, as
upstream does.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

 drivers/block/zram/zram_drv.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index b8a2cb2f901c..ab9d1626d660 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -818,19 +818,20 @@ struct zram_work {
 	struct work_struct work;
 	struct zram *zram;
 	unsigned long entry;
-	struct bio *bio;
-	struct bio_vec bvec;
+	struct page *page;
 };
 
 #if PAGE_SIZE != 4096
 static void zram_sync_read(struct work_struct *work)
 {
 	struct zram_work *zw = container_of(work, struct zram_work, work);
-	struct zram *zram = zw->zram;
-	unsigned long entry = zw->entry;
-	struct bio *bio = zw->bio;
+	struct bio_vec bv;
+	struct bio bio;
 
-	read_from_bdev_async(zram, &zw->bvec, entry, bio);
+	bio_init(&bio, zw->zram->bdev, &bv, 1, REQ_OP_READ);
+	bio.bi_iter.bi_sector = zw->entry * (PAGE_SIZE >> 9);
+	__bio_add_page(&bio, zw->page, PAGE_SIZE, 0);
+	submit_bio_wait(&bio);
 }
 
 /*
@@ -838,15 +839,14 @@ static void zram_sync_read(struct work_struct *work)
  * chained IO with parent IO in same context, it's a deadlock. To avoid that,
  * use a worker thread context.
  */
-static int read_from_bdev_sync(struct zram *zram, struct bio_vec *bvec,
-				unsigned long entry, struct bio *bio)
+static int read_from_bdev_sync(struct zram *zram, struct page *page,
+				unsigned long entry)
 {
 	struct zram_work work;
 
-	work.bvec = *bvec;
+	work.page = page;
 	work.zram = zram;
 	work.entry = entry;
-	work.bio = bio;
 
 	INIT_WORK_ONSTACK(&work.work, zram_sync_read);
 	queue_work(system_unbound_wq, &work.work);
@@ -856,8 +856,8 @@ static int read_from_bdev_sync(struct zram *zram, struct bio_vec *bvec,
 	return 1;
 }
 #else
-static int read_from_bdev_sync(struct zram *zram, struct bio_vec *bvec,
-				unsigned long entry, struct bio *bio)
+static int read_from_bdev_sync(struct zram *zram, struct page *page,
+				unsigned long entry)
 {
 	WARN_ON(1);
 	return -EIO;
@@ -869,7 +869,7 @@ static int read_from_bdev(struct zram *zram, struct bio_vec *bvec,
 {
 	atomic64_inc(&zram->stats.bd_reads);
 	if (sync)
-		return read_from_bdev_sync(zram, bvec, entry, parent);
+		return read_from_bdev_sync(zram, bvec->bv_page, entry);
 	else
 		return read_from_bdev_async(zram, bvec, entry, parent);
 }

-- 
2.43.0


