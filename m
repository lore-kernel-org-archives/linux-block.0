Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802671;
	b=39O0pM9QDJYsT4MFpJRrJ+ac+h3klVI/n7m05pnDLG7/Qp5C5psSCE+u9TZ43M2/siX2
	 YTenQsjemYCI8SZNeg6Wu6MIeKJ1/7yu9G7mvy3tYt+ZMuoFBkXATRdMSo7Z5+XPLcl50
	 gchn58+6MqtmzhKWxJ2MZN0kph2e8Hzin19s8Z3GpHCkrZ43rcs9JFr51JCzY1LtjV8dB
	 c0fh7ZPbbYZiuNDu5MhXzFx02B26DAZu45Lyh8oiNrsrHBvMrDA+r4cKXpjZ+VM2uwUtQ
	 SwUYP9fCCPcSAsXKLjEY6ubcC1GqXOllwBFfhx/IpT38jbbQCnaAEzC0LEyklR/yFEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802671;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jrnWltUKKG+043bm1Ms1W5a+FRx671VQDwFpslLgY7k=;
	b=0fJ5wxRneGbVXe68ZVYT4pcmxbaZaJlbSxrORZneCqKJfa+rrWxljHzahsl1lfOef9Gd
	 JKKJQiRFqdYAtyNYFectBbbYqcC2r2CMjv4/0oUsvKuXEEzWXEFcPAh+BMYKoIEe8Q/Uj
	 f1kPwXb1gX9O7rPs8P3qZJBmnJYLPUJpJldKJpPvkZ5PYWKHCIgjr3TmB8oFnUyIhwmid
	 bkV4kGrZ7MJrRchFgWZlvtu0j+9tPpUGtQgDmcmfeQxlW1kXKpiFuhagB8I8as15oSEsG
	 CLhQRVENwAmRH73iKb+WiuqKXCzbsHaFShtiDJF8nXKyLY3A97QMJpehdg0ZEo9vB5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=krBllgB9;
	arc=none smtp.remote-ip=185.70.43.172
Received: from mail-43172.protonmail.ch (mail-43172.protonmail.ch [185.70.43.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE64A606A31A
	for <linux-block@vger.kernel.org>; Sun, 20 Dec 2026 21:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE64A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=krBllgB9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1797802666; x=1798061866;
	bh=jrnWltUKKG+043bm1Ms1W5a+FRx671VQDwFpslLgY7k=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=krBllgB9wH1DVjJZym0gIcEu+5VrY8Yie/rC1CYfFcY7lshiD2qzZlzXLbyCmbH28
	 6Z9Ni3QdXQS7pm5k3tDMvIe+9hKDwhSTti5O1h8J5hv5/c7S2iY+EcEkQDYNPIwtxZ
	 OOeGX3u8tMLOlnofj4IWSM7jqn/awlarscfoDzBBXfMSx4qJFdf6wr73FxyXjTmscf
	 TMMX49SgZ7gOpNPh1SlKXV+EAGX2wUijgw4qsREvLAtmR18kmSKHYlxR6KkunOBeom
	 6udrgjoM7ycunq41+Ib+THdAJZVVvOCb6+y5fP33D47lkKNwrlpSMDmPBaBFLGwl7L
	 aKMLxLDyS9BXQ==
X-Pm-Submission-Id: 4jsvr44QyDz2ScNS
From: Miroslav Cimerman <mc@raidlab.org>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>,
	Hannes Reinecke <hare@suse.de>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] block: handle a failed zone write in blk_update_request()
Date: Sun, 20 Dec 2026 21:37:24 +0000
Message-ID: <20261220213724.168533-1-mc@raidlab.org>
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
BLK_ZONE_WPLUG_NEED_WP_UPDATE only when its bio ends, in
blk_zone_write_plug_bio_endio(). A situation can happen in which a bio
with raised remaining count fails, and until its end, the next plugged
bios are sent to the device, even though the zone's write pointer is no
longer known. This happens for example in the case of the original bio
of a btrfs mirrored write while its clone to the other mirror is in
flight.

Abort the plugged bios and set BLK_ZONE_WPLUG_NEED_WP_UPDATE in
blk_update_request() when a plugged zone write request fails.

Found with FuzzyRAID, a fault injection tester for RAID.

Fixes: dd291d77cc90 ("block: Introduce zone write plugging")
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 block/blk-mq.c    |  3 +++
 block/blk-zoned.c | 24 ++++++++++++++++++++++++
 block/blk.h       |  9 +++++++++
 3 files changed, 36 insertions(+)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index b6b5012a644b..772fbd122604 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -1057,6 +1057,9 @@ bool blk_update_request(struct request *req, blk_status_t error,
 		trace_block_rq_error(req, error, nr_bytes);
 	}
 
+	if (unlikely(error))
+		blk_zone_fail_request(req);
+
 	blk_account_io_completion(req, nr_bytes);
 
 	total_bytes = 0;
diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 587b07997585..3c55569f0fe4 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -1907,6 +1907,30 @@ void blk_zone_write_plug_bio_endio(struct bio *bio)
 	disk_put_zone_wplug(zwplug);
 }
 
+/*
+ * A request does not end a bio with a raised remaining count. If that
+ * request fails, the next plugged bios would be sent before
+ * blk_zone_write_plug_bio_endio() runs. Abort them and set
+ * BLK_ZONE_WPLUG_NEED_WP_UPDATE.
+ */
+void blk_zone_write_plug_fail_request(struct request *req)
+{
+	struct gendisk *disk = req->q->disk;
+	struct blk_zone_wplug *zwplug;
+	unsigned long flags;
+
+	zwplug = disk_get_zone_wplug(disk, req->__sector);
+	if (WARN_ON_ONCE(!zwplug))
+		return;
+
+	spin_lock_irqsave(&zwplug->lock, flags);
+	disk_zone_wplug_abort(zwplug);
+	zwplug->flags |= BLK_ZONE_WPLUG_NEED_WP_UPDATE;
+	spin_unlock_irqrestore(&zwplug->lock, flags);
+
+	disk_put_zone_wplug(zwplug);
+}
+
 void blk_zone_write_plug_finish_request(struct request *req)
 {
 	struct gendisk *disk = req->q->disk;
diff --git a/block/blk.h b/block/blk.h
index 851a1baf902b..197bc85aeefe 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -589,6 +589,12 @@ static inline void blk_zone_finish_request(struct request *rq)
 	if (rq->rq_flags & RQF_ZONE_WRITE_PLUGGING)
 		blk_zone_write_plug_finish_request(rq);
 }
+void blk_zone_write_plug_fail_request(struct request *rq);
+static inline void blk_zone_fail_request(struct request *rq)
+{
+	if (rq->rq_flags & RQF_ZONE_WRITE_PLUGGING)
+		blk_zone_write_plug_fail_request(rq);
+}
 int blkdev_report_zones_ioctl(struct block_device *bdev, unsigned int cmd,
 		unsigned long arg);
 int blkdev_zone_mgmt_ioctl(struct block_device *bdev, blk_mode_t mode,
@@ -633,6 +639,9 @@ static inline void blk_zone_bio_endio(struct bio *bio)
 static inline void blk_zone_finish_request(struct request *rq)
 {
 }
+static inline void blk_zone_fail_request(struct request *rq)
+{
+}
 static inline int blkdev_report_zones_ioctl(struct block_device *bdev,
 		unsigned int cmd, unsigned long arg)
 {

base-commit: b4157e095cd34c055d821541deaec9dab2d71209
-- 
2.53.0

