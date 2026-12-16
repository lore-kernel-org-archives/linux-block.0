Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426060;
	b=WCIHYQSlwMibNEM2MLhjeq58kZXRJ+hb1CjMmg3nbpVcO3p0kfDlw2Gg+eYLDc2xXWuI
	 3QcBxq2ZKhQNiy64i3uAgoYkWLrGRjb/MXBiFBVd+UhCiZpf7w7EFipgrm8iiajdrWkWM
	 CoXP4T86qV09fy2//j7oMD7iBU3Zj+mYo/P/12o9Old6DsnhsNjTiwh498WUxlwsXVIqo
	 dfcnK0zkxverporSu7FI+5tkonevHORXzdbTlal1xj8RRQ40Sr5okth0mu6AYm4bOgn+j
	 BWTjoRSSnyci3HXf+ahTrwMoiwkbuny5SyYSKlOH8eMMqr9iLihX5sniHVFGzohdPtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426060;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=3XzRlS/WDSfQpTrMg7jtA6DlACV6o+mGUpgK8AyYVpQ=;
	b=4eV96qI0xxikhVZ2dQAXui/X883T9ruetkC8zhDPWe55W7tK2qVW78pRI5hKdgipW+1a
	 vYs3bZRdya/PRvYfLsOWK+scfkp3Bu9ugzp2NCfR/rYgudXM0nhz7BZwFu0tL2U4f4hNE
	 2dLsE8wVJyYbqIb4P+0e9T+vwcDzdpvtHbN+mN4SapPDzUT6fzNN4cghGNF8wd+MBAlwb
	 S+74yQOlVdt+w2BkwIiPNR3ZJ3PhKtO25HBzooXKxUGk5z/Dt0R8tGkvyDupMU+Wd6f4m
	 d5ebRJZw6KUUNQ+fRadjUcxlYHiHEMeqEHL8rtQ27yubys3iP4QLIjvC0CDENzVMz0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwkeTf2j;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64382606A31D
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SwkeTf2j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=3XzRlS/WDSfQpTrMg7jtA6DlACV6o+mGUpgK8AyYVpQ=; b=SwkeTf2j3CWMBEM/GAvJXDiclB
	Xnb40esaRmZN2KFxcz++huNFu1ecycu1IFEPAgjvyUepZtGRyfixTIORdIyrWOpAzyrlbJUteNNAp
	E8KeSuDp71SCprRdjlT/j4OEsvfx9K0JfLPVoOOwDX7xH9mE3tKUEwqFU0Z5R7ws4vCKwCjLP6e8i
	+eBmUBsFPhBVwZfp4dRUvQuMzoNqRCjmkc3efutTnDh6NQlHGkHNKinzmzW9LdAdOQWMdj3BBCqXq
	bJLhFvyDwm4pv/oSaDQ5wzdp1gy+7Mg5N5aq7cmohi8sHw10iww1mXPU+QAlTeA/wvuMQQLoUeuwy
	RO6BZWHg==;
Received: from [2a02:8108:9781:7300:7c08:be4b:c4cc:c822] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoct-0000000DnVl-2RbX;
	Wed, 16 Dec 2026 13:00:59 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: [PATCH 2/2] block: allow injecting flush errors
Date: Wed, 16 Dec 2026 14:00:44 +0100
Message-ID: <20261216130050.826558-3-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216130050.826558-1-hch@lst.de>
References: <20261216130050.826558-1-hch@lst.de>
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
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html

Add a bit of magic for the overloaded way flushes are passed through
bios to allow injecting flush errors.

Signed-off-by: Christoph Hellwig <hch@lst.de>
---
 block/error-injection.c | 44 ++++++++++++++++++++++++++---------------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/block/error-injection.c b/block/error-injection.c
index aa8ca7808b5d..3ab455f01b32 100644
--- a/block/error-injection.c
+++ b/block/error-injection.c
@@ -41,6 +41,7 @@ struct blk_error_inject {
 struct blk_error_inject_delay {
 	struct delayed_work		dwork;
 	struct bio			*bio;
+	enum req_op			op;
 	blk_status_t			status;
 };
 
@@ -48,11 +49,12 @@ static struct workqueue_struct *blk_error_inject_wq;
 
 DEFINE_STATIC_KEY_FALSE(blk_error_injection_enabled);
 
-static void blk_error_inject_fail(struct bio *bio, blk_status_t status)
+static void blk_error_inject_fail(struct bio *bio, enum req_op op,
+		blk_status_t status)
 {
 	pr_info_ratelimited("%pg: injecting %s error for %s at sector %llu:%u\n",
 			bio->bi_bdev->bd_disk->part0, blk_status_to_str(status),
-			blk_op_str(bio_op(bio)), bio->bi_iter.bi_sector,
+			blk_op_str(op), bio->bi_iter.bi_sector,
 			bio_sectors(bio));
 	bio_endio_status(bio, status);
 }
@@ -63,6 +65,7 @@ static void blk_error_inject_delay_work(struct work_struct *work)
 			struct blk_error_inject_delay, dwork);
 	struct bio *bio = d->bio;
 	blk_status_t status = d->status;
+	enum req_op op = d->op;
 
 	kfree(d);
 
@@ -73,7 +76,7 @@ static void blk_error_inject_delay_work(struct work_struct *work)
 	}
 
 	if (status != BLK_STS_OK) {
-		blk_error_inject_fail(bio, status);
+		blk_error_inject_fail(bio, op, status);
 		return;
 	}
 
@@ -86,7 +89,7 @@ static void blk_error_inject_delay_work(struct work_struct *work)
 }
 
 static bool blk_error_inject_delay(struct gendisk *disk, struct bio *bio,
-		blk_status_t status, unsigned int delay_us)
+		enum req_op op, blk_status_t status, unsigned int delay_us)
 {
 	struct blk_error_inject_delay *d;
 
@@ -99,16 +102,17 @@ static bool blk_error_inject_delay(struct gendisk *disk, struct bio *bio,
 	d = kmalloc_obj(*d, GFP_NOIO);
 	if (!d) {
 		pr_warn_ratelimited("%pg: failed to delay %s at sector %llu:%u\n",
-				disk->part0, blk_op_str(bio_op(bio)),
+				disk->part0, blk_op_str(op),
 				bio->bi_iter.bi_sector, bio_sectors(bio));
 		return false;
 	}
 
 	pr_info_ratelimited("%pg: delaying %s at sector %llu:%u by %uus\n",
-			disk->part0, blk_op_str(bio_op(bio)),
-			bio->bi_iter.bi_sector, bio_sectors(bio), delay_us);
+			disk->part0, blk_op_str(op), bio->bi_iter.bi_sector,
+			bio_sectors(bio), delay_us);
 
 	d->bio = bio;
+	d->op = op;
 	d->status = status;
 	INIT_DELAYED_WORK(&d->dwork, blk_error_inject_delay_work);
 
@@ -123,21 +127,29 @@ bool __blk_error_inject(struct bio *bio)
 	struct blk_error_inject *inj;
 	blk_status_t status = BLK_STS_OK;
 	unsigned int delay_us = 0;
+	enum req_op op = bio_op(bio);
 	sector_t start = bio->bi_iter.bi_sector;
 	sector_t end = bio_end_sector(bio);
 	bool check_range = true;
 
 	/*
+	 * Cache flushes masquerade as zero-sized writes with REQ_PREFLUSH and
+	 * only get translated to REQ_OP_FLUSH by blk-mq.  Fake a similar
+	 * translation here to allow flush error injection.  Note that this
+	 * will not match REQ_PREFLUSH on non-empty writes, which get sequenced
+	 * into a flush and a write by blk-mq.
+	 *
 	 * Zone management operations are always 0-sized, but act on the zone
 	 * starting at bi_sector, so match them on that single sector.
 	 * ZONE_RESET_ALL acts on the entire device and thus matches any range.
-	 *
-	 * This can't be generalized to all 0-sized bios: an empty WRITE is a
-	 * pure REQ_PREFLUSH, and a WRITE rule must not trigger for flushes.
-	 * To make that work we'd first have to use REQ_OP_FLUSH for pure
-	 * flushes at the bio level like we already do in blk-mq.
 	 */
-	switch (bio_op(bio)) {
+	switch (op) {
+	case REQ_OP_WRITE:
+		if (!bio->bi_iter.bi_size && (bio->bi_opf & REQ_PREFLUSH)) {
+			op = REQ_OP_FLUSH;
+			check_range = false;
+		}
+		break;
 	case REQ_OP_ZONE_RESET_ALL:
 		check_range = false;
 		break;
@@ -153,7 +165,7 @@ bool __blk_error_inject(struct bio *bio)
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(inj, &disk->error_injection_list, entry) {
-		if (bio_op(bio) != inj->op)
+		if (op != inj->op)
 			continue;
 		if (check_range && (start > inj->end || end <= inj->start))
 			continue;
@@ -167,12 +179,12 @@ bool __blk_error_inject(struct bio *bio)
 	}
 	rcu_read_unlock();
 
-	if (delay_us && blk_error_inject_delay(disk, bio, status, delay_us))
+	if (delay_us && blk_error_inject_delay(disk, bio, op, status, delay_us))
 		return true;
 	if (status == BLK_STS_OK)
 		return false;
 
-	blk_error_inject_fail(bio, status);
+	blk_error_inject_fail(bio, op, status);
 	return true;
 }
 
-- 
2.53.0

