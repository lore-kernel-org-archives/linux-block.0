Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798117280;
	b=jpeogFIu7RfZy8qSVjJyA1wGcJAe/C2Fk+6HLHrfvsUw9Ns6Lq78DRfOPACDj76Cvtqr
	 ZSBO8qzx32DLLNOjjXziYBkkIe32zL8F6aLb01RvAAfln/sogBVGYX0e0aROodCsZxW3e
	 Y5sQcV7EYM23GxA1C+ZcOjHNj0uXv+XvBn75ZKFWn31Iw0x+emHHIwhaDMZ2MFw1I3MCO
	 xc+K4fD8umGNKW2NHpagB7DkH170pYndkEeOBTNeX7fzTpJEoWOezummYvxP+FdQPIbDV
	 Y5EwDCTatVyHQqEuyITTFKb57JZVtbnqzKRZ7ZOkcldgBr9YBps2D/y5ZtJ2fJOyOcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798117280;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=//p1UkPnMB0Y6bUDxCjRpr610sSjAVDFoSzoYLlLoag=;
	b=NYJ6zTzb5+qZgmabYHRkSLFcCCIQrwf0xGNoZZWqysubvS7Y/5wY32cSTeTAog/3fyb7
	 FOWR4ooGJbN2ZTylzofoWvt5BcBbHFFSPkgMIrnYgavlauZV3iA9yQvRaFVB7v/qIhed2
	 qkUIHz1aTAkT38630FrfZ4nbjC3TzW7IrX7FYK7tR64IEBD1xVx4l0GYLW9t7yRKtqzR1
	 hObWvnWFoGSqGVlo0akmX3+kZOssh1LYPKN0/vTDkhpjg54XOs/kikvqzi5uz1Mao2aJl
	 4W14v2DtZxs44ice+D2s+A6ga9uk4Ed6K8CLZEyRov3DkqRP0wvzr6MrHIJVigVMzuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=iQ5djGP7;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 671FF606A336;
	Thu, 24 Dec 2026 13:01:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 671FF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=iQ5djGP7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798117278; x=1798376478;
	bh=//p1UkPnMB0Y6bUDxCjRpr610sSjAVDFoSzoYLlLoag=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iQ5djGP7mxBN/oEYWd402yphs5JsggOXAUyKSHthbyuDlkPdZRk8ndLqE/AtuBg6h
	 RXoq+hvfKpN6XbBGtAcCQMsGpwDsuZvGv4qQ7Ug8F82nhBM0QTrHWCaSy4pxKTmdtF
	 cWr/HnX2OAm/X9pKYXhPxR4972jKg2PdXHqPSkoKl6MAnTA6tNVbk2e5u2VVbBxUVG
	 r+ekKZ4yG1yPMv3LE8FVnwmvuZuuFvQxHHYGpNmCwnvPsEdBqHu0/9XbFfDKgVq9UH
	 DFKIHr/PVGiLM+FTjcrzcooaLWNMBnejqn5mWPpWZqa7FzAx3gsGnsgQjz1FgimrAs
	 feuCgeoqoINvQ==
X-Pm-Submission-Id: 4jw8BN0jHGz2ScWR
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: Naohiro Aota <naohiro.aota@wdc.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	David Sterba <dsterba@suse.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/3] block: handle zone write plug errors when the bio fails
Date: Thu, 24 Dec 2026 13:01:01 +0000
Message-ID: <20261224130101.599720-4-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261224130101.599720-1-mc@raidlab.org>
References: <20261224130101.599720-1-mc@raidlab.org>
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

A failed zone write aborts the plugged bios and sets
BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends. On a blk-mq
device, the zone is already unplugged when the request ends. If the
failed bio still waits for other work, the plugged bios are sent to the
device after the failure, and the device rejects them.

This happens with btrfs in two cases:
- With RAID1, because the original bio waits for its clone.
- On a single device that needs zone append emulation, because the bio
  waits for its data checksum.

With RAID1 on two zoned null_blk devices, 12 more writes were sent to
the zone after the failed one.

Handle the failure in blk_update_request(), before the request unplugs
the next bio. Keep handling it at the end of the bio only for bio-based
devices, which have no request.

If the plug rejects a bio, do not set the flag. The bio never reaches
the device, so the write pointer does not change.

An emulated zone append that the device completes in parts still ends
with an error, but on blk-mq the next writes to the zone no longer fail.
All its data was written, so the write pointer offset is correct.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: dd291d77cc90 ("block: Introduce zone write plugging")
Suggested-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 block/blk-mq.c    |  5 ++++-
 block/blk-zoned.c | 45 ++++++++++++++++++++++++++++++++++++++++-----
 block/blk.h       |  4 ++++
 3 files changed, 48 insertions(+), 6 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index b6b5012a644b..7e574514eaf3 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -1064,8 +1064,11 @@ bool blk_update_request(struct request *req, blk_status_t error,
 		struct bio *bio = req->bio;
 		unsigned bio_bytes = min(bio->bi_iter.bi_size, nr_bytes);
 
-		if (unlikely(error))
+		if (unlikely(error)) {
 			bio->bi_status = error;
+			if (bio_zone_write_plugging(bio))
+				blk_zone_write_plug_bio_failed(bio);
+		}
 
 		if (bio_bytes == bio->bi_iter.bi_size) {
 			req->bio = bio->bi_next;
diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index ea3a46d42c11..00f691fb79f9 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -942,6 +942,18 @@ static void disk_zone_wplug_update_cond(struct gendisk *disk,
 		zwplug->cond = BLK_ZONE_COND_ACTIVE;
 }
 
+/*
+ * After a failed write, abort all plugged BIOs of a zone write plug and mark
+ * the plug as needing a write pointer update.
+ */
+static void disk_mark_zone_wplug_need_wp_update(struct blk_zone_wplug *zwplug)
+{
+	lockdep_assert_held(&zwplug->lock);
+
+	disk_zone_wplug_abort(zwplug);
+	zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
+}
+
 /*
  * Set a zone write plug write pointer offset to the specified value.
  * This aborts all plugged BIOs, which is fine as this function is called for
@@ -1698,7 +1710,9 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
 		goto queue_bio;
 
 	if (!blk_zone_wplug_prepare_bio(zwplug, bio)) {
+		bio_clear_flag(bio, BIO_ZONE_WRITE_PLUGGING);
 		spin_unlock_irqrestore(&zwplug->lock, flags);
+		disk_put_zone_wplug(zwplug);
 		bio_io_error(bio);
 		return true;
 	}
@@ -1869,6 +1883,26 @@ void blk_zone_append_update_request_bio(struct request *rq, struct bio *bio)
 	trace_blk_zone_append_update_request_bio(rq);
 }
 
+/*
+ * Handle a failed write before its request unplugs the next BIO. The failed BIO
+ * may end much later, so blk_zone_write_plug_bio_endio() is too late for this.
+ */
+void blk_zone_write_plug_bio_failed(struct bio *bio)
+{
+	struct gendisk *disk = bio->bi_bdev->bd_disk;
+	struct blk_zone_wplug *zwplug =
+		disk_get_zone_wplug(disk, bio->bi_iter.bi_sector);
+	unsigned long flags;
+
+	if (WARN_ON_ONCE(!zwplug))
+		return;
+
+	spin_lock_irqsave(&zwplug->lock, flags);
+	disk_mark_zone_wplug_need_wp_update(zwplug);
+	spin_unlock_irqrestore(&zwplug->lock, flags);
+	disk_put_zone_wplug(zwplug);
+}
+
 void blk_zone_write_plug_bio_endio(struct bio *bio)
 {
 	struct gendisk *disk = bio->bi_bdev->bd_disk;
@@ -1893,13 +1927,14 @@ void blk_zone_write_plug_bio_endio(struct bio *bio)
 	}
 
 	/*
-	 * If the BIO failed, abort all plugged BIOs and mark the plug as
-	 * needing a write pointer update.
+	 * BIO-based devices have no request, so handle a failed write here. For
+	 * blk-mq devices, blk_update_request() already handled it with
+	 * blk_zone_write_plug_bio_failed().
 	 */
-	if (bio->bi_status != BLK_STS_OK) {
+	if (bio->bi_status != BLK_STS_OK &&
+	    bdev_test_flag(bio->bi_bdev, BD_HAS_SUBMIT_BIO)) {
 		spin_lock_irqsave(&zwplug->lock, flags);
-		disk_zone_wplug_abort(zwplug);
-		zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
+		disk_mark_zone_wplug_need_wp_update(zwplug);
 		spin_unlock_irqrestore(&zwplug->lock, flags);
 	}
 
diff --git a/block/blk.h b/block/blk.h
index 851a1baf902b..6bdfe98a2721 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -556,6 +556,7 @@ static inline bool blk_req_bio_is_zone_append(struct request *rq,
 	       bio_flagged(bio, BIO_EMULATES_ZONE_APPEND);
 }
 void blk_zone_write_plug_bio_merged(struct bio *bio);
+void blk_zone_write_plug_bio_failed(struct bio *bio);
 void blk_zone_write_plug_init_request(struct request *rq);
 void blk_zone_append_update_request_bio(struct request *rq, struct bio *bio);
 void blk_zone_mgmt_bio_endio(struct bio *bio);
@@ -620,6 +621,9 @@ static inline bool blk_req_bio_is_zone_append(struct request *req,
 static inline void blk_zone_write_plug_bio_merged(struct bio *bio)
 {
 }
+static inline void blk_zone_write_plug_bio_failed(struct bio *bio)
+{
+}
 static inline void blk_zone_write_plug_init_request(struct request *rq)
 {
 }
-- 
2.53.0

