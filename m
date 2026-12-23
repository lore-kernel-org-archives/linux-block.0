Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798060533;
	b=VEXU07mlEluTDo/GLx2yPWtIqByHut+HAvovmK3cUrWxe+XjWFSwOFEvapCwBZmuCBbd
	 oo24vQoaomaJ8qxWYzbNNR6G/fcBVznBmhFyR6DKbabpbZOlpJJpRq+r8fOIfdTEEE8Hv
	 S3xSbqkUQQWNT/rNat2hyqKROjeU2HL1z7kTgtp1BtuswCQ4vV5FmfBh/kFVpeD1R/aCy
	 NjidfXpGRZEHAbyVqo86B9bcotgFsNqyC4FQ+r03eBjv42GxeDPucC0PcHLcIJ0fUAieV
	 pf/4hferi/V8Ak48JW7hJ1iMk/qqlz0nNRoayC+NjeCuiutaom3/UbF0cdOGBRDnZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798060533;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dxD7T1s/l3fjnEvxXCTnXG2Q+sYfbdVmensi1qUOi88=;
	b=oOGvceCo1mFnDNqJdreSQbT37O9vnnGITi2RetukQmuUekMu7gZhxwoFuB5Fq36fRMOW
	 R7JgP7qUCA6eQFuvEMeF/Fy5Hz6gzaJEQtGL38qhWqPwiFMbEjsc/ugrqwjky+1MQIfhM
	 9oBbAgaw42KRGK0jwKoEpdVdm0zqtWTEyLmRPm17MThlhCAJqOay+IPQChhkWhfcQLHqI
	 B2R1tiYJPbB1iG1sWbhIqormUoPpOV8xGtJh5eAgMy+i29cW9ymKq+gKBYtDNICWrmUPl
	 kPvMQSotuitRpRwRCAh7qz+1nezOjSUfskw+eYAwd6DXwEoWc3gMY6vjvfIizR3Wzvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=MoyiE3KO;
	arc=none smtp.remote-ip=79.135.106.112
Received: from mail-106112.protonmail.ch (mail-106112.protonmail.ch [79.135.106.112])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC354606A68D
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 21:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC354606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=MoyiE3KO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798060530; x=1798319730;
	bh=dxD7T1s/l3fjnEvxXCTnXG2Q+sYfbdVmensi1qUOi88=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=MoyiE3KOMF/rUGgHReRJ/G4cyiCemnGJBpxC3QwMZjaiiVBDvx5gBlD/B+PNThxk/
	 4EE/L543KNiVEQc8s1Y/laS8WwQfGFIJ3MbaRG5F4v2EdK7zq4rowTQnfv8WTmIcjk
	 bZvH6/8dGOh2jTgNand+Ix9Pg8Nx/kDHbhHmk6/7Uvh+XlAzAdhBadHUzmeght/evv
	 7WmkTBmBtWQ9mhOlEm06VQOnlkUWhR3qKNhEr/2n/DuvqCUOdigd3ebAW1UYOow6PN
	 DNfLmwYcz5BsISnJDCe2P2RUtcMJ92ooq46wPPTkOYBysveO9ttveOIVwPm8En/9Gt
	 Y9Z9R4KX4TJDw==
X-Pm-Submission-Id: 4jvlC41hlyz1DDLP
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/2] block: handle zone write plug errors when the bio fails
Date: Wed, 23 Dec 2026 21:15:16 +0000
Message-ID: <20261223211516.2422186-3-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261223211516.2422186-1-mc@raidlab.org>
References: <20261223211516.2422186-1-mc@raidlab.org>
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
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 block/blk-mq.c    |  5 ++++-
 block/blk-zoned.c | 44 +++++++++++++++++++++++++++++++++++++++-----
 block/blk.h       |  4 ++++
 3 files changed, 47 insertions(+), 6 deletions(-)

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
index df5eb3ec26d1..8247a946a41e 100644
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
@@ -1893,13 +1927,13 @@ void blk_zone_write_plug_bio_endio(struct bio *bio)
 	}
 
 	/*
-	 * If the BIO failed, abort all plugged BIOs and mark the plug as
-	 * needing a write pointer update.
+	 * BIO-based devices have no request, so handle a failed write here. For
+	 * blk-mq devices, blk_update_request() already handled it.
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

