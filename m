Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338491;
	b=pjsW0G0FA9FkxKbeHCoQETiuYoE/1hLmAfbEbqmaFPptDx8LLnA8+ryLSIyOd+ynGeI3
	 CrQDFzvwLRAyTvyLyooMjCz2O+tIGHSXGff56a8VppyJHQiVbd8HdbyF9Z3o194Pxy7JE
	 NuoZ/+mLG8it3Bu+Rfd5qnxLtQ04dPUZkCHeeKXcfoJPEwhcH+RGZV+rxcJ4Lws7Dt+hZ
	 p/aGw1h/cWN4sQkfOyve+R/lC04UKvm1Hl9Bumgzw2qLEyRc6rcEQQ8RiDMkAOXhg1jVW
	 JWpKsRCUK8OkntzWLmw5ZFGXhe4Vspmv8YQAQvjILb3KzlqQ32SCGKKJ4Zy8hPiTwIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338491;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-SRS-Rewrite;
	bh=DCHbT7/EX04O/ztlos7/Swkna33FZRwTQCGu5xBEBVw=;
	b=Tygrsa98Rkux1bJZv2PKf6KocyZetz/hVc6QyY4APKrVZ9JrC0SR1yncj23D2tY9wIK2
	 rjyb8LHF/7atq+tN1aFD+w9Mq8ZfcTOvnDCS+nMa8aRt01wuFj2cEyQR4XMfGDdRVO5pd
	 qWAxEBiFCtH+EZdnFoJA0j//EAiym6HSSUYnHa0xoJUVy8JKdQWNQGF1SHcgeMKnioMnJ
	 hT8Fb+yy6/BdT9DHrC7LylacqCOvjj72MK10GfDSOaTQhik0I8PCbHLVC9jcDUxbBAuUV
	 AOJaztjwjoRZ6C4J+CgMJ1XmQzmlu2X2xaZlYJohU5mHJzL4TTlWBVf3Ee1oalA2/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=lst.de;
	spf=pass smtp.mailfrom=bombadil.srs.infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3nCOzF+2;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA36606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 12:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA36606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=lst.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bombadil.srs.infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3nCOzF+2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-Type:Content-ID:Content-Description;
	bh=DCHbT7/EX04O/ztlos7/Swkna33FZRwTQCGu5xBEBVw=; b=3nCOzF+2qeUc/uP3vprz1jmfho
	Mh1Sscvn7gtuCV9GhwUjup9bKojGcrJ0bIssSF7z0NnLSBVsG++nPy/GonmkSWsb2cioN5UsWXovD
	845hRtmVSWR8iywlSHHqc3kpt+cSPPG0LH32ZPuxbwLODFG9x/WhkpisLu28BNsyOUvol20ng5Q7e
	vC2jz6LA4EGVq+M7WcDyXC00ilYGr5/AFuwrGwriSqD1Iu6junEtF1PX5MpO4FGwvniqiC+tm68Z0
	vw8NriZdoGz2E4qKmPIpNMKdJrdNB702D6TnTKxQAbX1UDSylAHee9ICIDJRaifOMiDF4k7vkXqrz
	8wUxM+vQ==;
Received: from [185.104.138.131] (helo=localhost)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRqU-0000000AWuY-0BaW;
	Tue, 15 Dec 2026 12:41:30 +0000
From: Christoph Hellwig <hch@lst.de>
To: Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	linux-block@vger.kernel.org
Subject: [PATCH 2/2] block: allow injecting flush errors
Date: Tue, 15 Dec 2026 13:40:09 +0100
Message-ID: <20261215124046.686326-3-hch@lst.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215124046.686326-1-hch@lst.de>
References: <20261215124046.686326-1-hch@lst.de>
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
 block/error-injection.c | 33 ++++++++++++++++++++++-----------
 1 file changed, 22 insertions(+), 11 deletions(-)

diff --git a/block/error-injection.c b/block/error-injection.c
index aa8ca7808b5d..7b7baa4f0977 100644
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
 
@@ -123,21 +126,29 @@ bool __blk_error_inject(struct bio *bio)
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
@@ -153,7 +164,7 @@ bool __blk_error_inject(struct bio *bio)
 
 	rcu_read_lock();
 	list_for_each_entry_rcu(inj, &disk->error_injection_list, entry) {
-		if (bio_op(bio) != inj->op)
+		if (op != inj->op)
 			continue;
 		if (check_range && (start > inj->end || end <= inj->start))
 			continue;
@@ -172,7 +183,7 @@ bool __blk_error_inject(struct bio *bio)
 	if (status == BLK_STS_OK)
 		return false;
 
-	blk_error_inject_fail(bio, status);
+	blk_error_inject_fail(bio, op, status);
 	return true;
 }
 
-- 
2.53.0

