Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258082;
	b=hP5GlfZARR3mtDEih41I0HqiIZICU2RM9AQ/MJwgdEXgXO0V5h/DUnHc3mbTI6nIbhcQ
	 qguMW9aPOC6mRm+J7JPYSDEtDESx/IDqJvD8GVrk9DEKNFa4qccUQGI1pt7mdClOT50kQ
	 Xn8pA5VkNvNofHdFO9MDbnGahunhJMr/lGxrrGvmZ1DNp5BDcdRcwW8Nnnqn4CXGiRdbB
	 enyKGmkEtDELvJPLupmHk6esGidf9i+rHJ/GIG5SDq3uvqP5j3bcdsDazjsGAtFxuK3IU
	 fFYpnNQqlAB5DdQ92WMccv9iZjFwFsaW20ehS7X7CqJToof+cOE+yIIVDhzVenvN43A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258082;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=Cs+vw80mE6z367R+prvIL3EAT4LjLBIDlPnwNykHV1Q=;
	b=JVTr8IqNtbN+JnO8lAkcWFN/tAv5Ie2H69mzpmPEBlGAlX6FC49rVLCT1NeHLZFUbiyp
	 KRWRoQtyZMO2Dt4FuvuwgHnWW1ELNQ0raxzDCWa5TBQ9BXQSnkhHs+lNsg063dH8i1Vfz
	 953AawHbA9Xag/5g3j7ufZHLik0GRMPyXfpEDqjjHwznDbw+fQrWw0J40hZqrdhzhwyc+
	 AeF3tL90/5m58PXdObDyZHqEHl3pgXDEfdtEV8m7zE3NP2FbmcmdwTpYv9QBQbjAG3PHq
	 iLqY0RbyVzCXI874KELTkFCMLGLK+JESXmg+RRXHuAhHBf0z9yByqsCA1tHhFjLK5PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=47a0+xyb;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3384606A327
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 14:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3384606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=47a0+xyb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=Cs+vw80mE6z367R+prvIL3EAT4LjLBIDlPnwNykHV1Q=; b=47a0+xybjd0CS8UdMLqHjFmJ84
	y6D3JlqNBcxA6EZH3gleCaA5MHzSmdyFTXVP3VPFicwVfni9WEkfVXIvUttuTIhYRjRKmbEb+9v/F
	KfN3oGbiQkklWVNF5jiNDPhyT/WmRc9U5U15rjOVcE7qVP9nCiWvs90k0ONF3ZfbAjJfGWc4p2CKT
	69o+oCpfUId4xszmgiDfRqBAzJrH5hGL9DruhT4R6RbSW06ZIWZWFWv0SfAf93mTxoGTydfmc5Dkd
	GeueVQufuK7MyVhnD7+xspBx/K55lofSI/wjw8sEnERE9hH15sjgTDyXJgyKNZ7SEhWpfz1zUOVI5
	siMxGqug==;
Received: from 2a02-8389-2301-9f00-31e8-efb6-e973-61ca.cable.dynamic.v6.surfer.at ([2a02:8389:2301:9f00:31e8:efb6:e973:61ca] helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd6vZ-00000007oOd-0Rxe;
	Mon, 14 Dec 2026 14:21:21 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: [PATCH 2/2] block: allow injecting flush errors
Date: Mon, 14 Dec 2026 15:20:58 +0100
Message-ID: <20261214142111.405613-3-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214142111.405613-1-hch@lst.de>
References: <20261214142111.405613-1-hch@lst.de>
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
 block/error-injection.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/block/error-injection.c b/block/error-injection.c
index 2a027aefc09e..4abd165f278e 100644
--- a/block/error-injection.c
+++ b/block/error-injection.c
@@ -48,11 +48,12 @@ static struct workqueue_struct *blk_error_inject_wq;
 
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
@@ -73,7 +74,7 @@ static void blk_error_inject_delay_work(struct work_struct *work)
 	}
 
 	if (status != BLK_STS_OK) {
-		blk_error_inject_fail(bio, status);
+		blk_error_inject_fail(bio, bio_op(bio), status);
 		return;
 	}
 
@@ -123,20 +124,29 @@ bool __blk_error_inject(struct bio *bio)
 	struct blk_error_inject *inj;
 	blk_status_t status = BLK_STS_OK;
 	unsigned int delay_us = 0;
+	enum req_op op = bio_op(bio);
 	sector_t start = bio->bi_iter.bi_sector;
 	sector_t end = bio_end_sector(bio);
 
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
+		if (bio->bi_opf & REQ_PREFLUSH) {
+			op = REQ_OP_FLUSH;
+			start = 0;
+			end = (sector_t)-1;
+		}
+		break;
 	case REQ_OP_ZONE_RESET_ALL:
 		start = 0;
 		end = (sector_t)-1;
@@ -153,7 +163,7 @@ bool __blk_error_inject(struct bio *bio)
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(inj, &disk->error_injection_list, entry) {
-		if (bio_op(bio) != inj->op)
+		if (op != inj->op)
 			continue;
 		if (start > inj->end || end <= inj->start)
 			continue;
@@ -172,7 +182,7 @@ bool __blk_error_inject(struct bio *bio)
 	if (status == BLK_STS_OK)
 		return false;
 
-	blk_error_inject_fail(bio, status);
+	blk_error_inject_fail(bio, op, status);
 	return true;
 }
 
-- 
2.53.0

