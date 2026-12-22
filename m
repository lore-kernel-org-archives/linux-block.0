Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797900832;
	b=kvZISf1yPoREjSO4HoMGFlpnHRUw3iyNO40M6XeUHKG3fi6AUNbC8y1Nhx1iyRgOYGyl
	 7CgLFYUlsxft4D4VF6jj8XJEANHv4mwk0pgyHYodmybfEbAcxfKKcq04yuGWFdtGJ72ji
	 x3pAhuR6aGiNilXlsFWdIZcP3waglxUeLCDz9L6c24yIEU3xWsBuUSDT8D5Qots/iZLfi
	 nNbO4Ahx8MxVVEb/IYwmJF0u2BYIroG6xI2UcEp5udtpKsVO5RbjePJZZsZgYNHZy8Yyn
	 NRZr/6LTP0eqcoWPop9e1eWlyHsbKZ7SVjk8XWuOJ8F0YSEopA2VkXhFSSihA1ND50w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797900832;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7HLA4NXa8oPG+czia+AxeiQmH6Tw3VjI/wl2fTOi7Kg=;
	b=BKQfHieGF5XdwPEI0YzIDItXbmWNNPL6Islw8nPdeNksD4n28jXhmAibynZUzDoNpVdV
	 srw3XXjIX0SLm4q5UVIEypSRKPGQ1I2x+6TQS14Xnlosgk33fgcen+7vuYbpqJ5kT4eez
	 wEvYDkAqmPSZUUrzt8y2P/vKdhAVy5nNQGktCHk2z/6kLUvGRlqLVVK6Iw8WQ9dpjvNQR
	 4P1aA2I9As6n+UpypstqGcl0EjpL70zpNf0XhTefsVpqXAbLVFSvwsXPOFfzD4uzqKnqe
	 VhUue56epMTfcrjPC44lk0UNXeQ0EAcaymXIBIeuO8OF181VPQtgVF4hqM7ODyF3k0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=zQQSAvNh;
	arc=none smtp.remote-ip=109.224.244.108
Received: from mail-244108.protonmail.ch (mail-244108.protonmail.ch [109.224.244.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF89606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 00:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FF89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=zQQSAvNh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797900828; x=1798160028;
	bh=7HLA4NXa8oPG+czia+AxeiQmH6Tw3VjI/wl2fTOi7Kg=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zQQSAvNhW0lkWwHJhWPrvuTt33up+ewoiiLe+RrqaXQZNTns0nqXodXn+CbAXGrWP
	 JKnFBzEtikwjkakyF/G3JiJ02HlJAjRdNsgRcZVeK5OCq1t0Iz3l1wZAScMCZ/P/Em
	 KmpXtsOPBOz349ge40Spb03UtCfJjby8C0blshxJOLXE5MDIKJj8BBgaEX3TPwawXS
	 G+Y0WLbdT6Hus75GcDJ2KGTqQUrXQwK4cbeDEklawoviCPtiqjDvpoFal/Ryv7t8Ra
	 46veeUgqKNTjRbt5fCwlXAj5Qa0k8pULEB5JY/01gSI+4cuP4vvXcvtb2/ldE1dikn
	 Ozi9Bp/C/OKdw==
X-Pm-Submission-Id: 4jtc7q5plDz2ScQD
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Bart Van Assche <bvanassche@acm.org>,
	Christoph Hellwig <hch@lst.de>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] block: handle zone write plug errors when the bio fails
Date: Tue, 22 Dec 2026 00:53:26 +0000
Message-ID: <20261222005327.375214-1-mc@raidlab.org>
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

A failed zone write aborts the plugged bios and sets
BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends. That can be long
after the failure. For example, the original bio of a btrfs mirrored
write also waits for its clones.

On a blk-mq device, the next plugged bio is sent before the failed bio
ends, even though the zone's write pointer is no longer known. If the
zone is recovered before the failed bio ends, the late abort fails the
bios plugged since then, and the zone refuses new writes again.

Handle the failure when it happens: in blk_update_request(), or in
blk_zone_wplug_handle_write() if the plug refuses the bio. Keep the
abort at the end of the bio only for bio-based devices, which have no
request.

On a blk-mq device, two failures no longer abort the plugged bios or
make the zone refuse new writes, because the zone write plug still has
the correct write pointer:
- an emulated zone append that completes partly without an error, if
  the rest is then written
- a failed postflush

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: dd291d77cc90 ("block: Introduce zone write plugging")
Suggested-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Changes in v4:
- Split the error handling out of blk_zone_write_plug_bio_endio() into
  the new blk_zone_write_plug_bio_failed(), based on Christoph's idea.
- Handle a bio that the plug refuses in blk_zone_wplug_handle_write().
  v3 handled it only when the bio ended.
- On a blk-mq device, do not abort for a partial completion of an
  emulated zone append without an error, or for a failed postflush.
- New subject.
- Dropped Reviewed-by from Bart.

Changes in v3:
- New subject (Bart).

Changes in v2:
- Call blk_zone_write_plug_bio_endio() when the request completes the
  bio, instead of a new function in blk_update_request().

v3: https://lore.kernel.org/linux-block/20261221023009.393071-1-mc@raidlab.org/
v2: https://lore.kernel.org/linux-block/20261221001533.375825-1-mc@raidlab.org/
v1: https://lore.kernel.org/linux-block/20261220213724.168533-1-mc@raidlab.org/

 block/blk-mq.c    | 10 ++++++++-
 block/blk-zoned.c | 53 ++++++++++++++++++++++++++++++++++++++++++-----
 block/blk.h       |  4 ++++
 3 files changed, 61 insertions(+), 6 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index b6b5012a644b..d507fbda01ec 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -1064,8 +1064,16 @@ bool blk_update_request(struct request *req, blk_status_t error,
 		struct bio *bio = req->bio;
 		unsigned bio_bytes = min(bio->bi_iter.bi_size, nr_bytes);
 
-		if (unlikely(error))
+		if (unlikely(error)) {
 			bio->bi_status = error;
+			/*
+			 * After the data write of a flush sequence, no bytes
+			 * are left. Its failure was already handled, and a
+			 * failed postflush does not change the write pointer.
+			 */
+			if (bio_bytes && bio_zone_write_plugging(bio))
+				blk_zone_write_plug_bio_failed(bio);
+		}
 
 		if (bio_bytes == bio->bi_iter.bi_size) {
 			req->bio = bio->bi_next;
diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 587b07997585..d7e3bbc15ab2 100644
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
@@ -1687,7 +1699,15 @@ static bool blk_zone_wplug_handle_write(struct bio *bio, unsigned int nr_segs)
 		goto queue_bio;
 
 	if (!blk_zone_wplug_prepare_bio(zwplug, bio)) {
+		/*
+		 * The BIO may end late, after a recovery of the write pointer.
+		 * Handle the failure now. The BIO did not plug the zone, so
+		 * detach it from the zone write plug.
+		 */
+		disk_mark_zone_wplug_need_wp_update(zwplug);
+		bio_clear_flag(bio, BIO_ZONE_WRITE_PLUGGING);
 		spin_unlock_irqrestore(&zwplug->lock, flags);
+		disk_put_zone_wplug(zwplug);
 		bio_io_error(bio);
 		return true;
 	}
@@ -1858,6 +1878,27 @@ void blk_zone_append_update_request_bio(struct request *rq, struct bio *bio)
 	trace_blk_zone_append_update_request_bio(rq);
 }
 
+/*
+ * Handle a write error of a zone write plugged BIO before its request unplugs
+ * the next BIO. The BIO may still wait for other I/O and end later, so leave it
+ * unchanged.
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
@@ -1882,13 +1923,15 @@ void blk_zone_write_plug_bio_endio(struct bio *bio)
 	}
 
 	/*
-	 * If the BIO failed, abort all plugged BIOs and mark the plug as
-	 * needing a write pointer update.
+	 * BIO-based devices have no request, so handle a failure here. For
+	 * blk-mq devices, blk_update_request() already handled write errors.
+	 * Handling them again here could abort BIOs that were plugged after a
+	 * recovery of the write pointer.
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

base-commit: b4157e095cd34c055d821541deaec9dab2d71209
-- 
2.53.0

