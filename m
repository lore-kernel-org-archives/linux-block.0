Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263274;
	b=xcKQXQYYCHwRWpHNoiMDhZY8LlIW2zCjLHZAlqHxgqQtkM7kw91qAREjEXsoZT+11qVR
	 oryvizrff2JL5DFP39+YWRlel1opTdk0C4z/bBW/cuizmkCvLz1ii0VYaDaDEzHM16CaW
	 25j6mdPSLn9JIxMVx2SC0gMxgy0ZtcdT4Xfc01ZvXiLiawLVodRPAWDryomWCSYNAQZ4d
	 Kik/mAoIT/8iS2YmBGI7Kr1KypKj6QehIGSEia2DHT8FkYBKGQppflc32OpyQVyEpEgEd
	 OVS5vioCQhgrDRoigVZF+7htufjUj/F4nSRRlfjlOxFzHdMvmZOXKY/C52kCGWC3dKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=twCVo+tPangnW5tI+O7NqIJXHZc2ETQt3ZVGJE7QRPk=;
	b=zQB511MHGqQlc0hkmmyFxyCD2WJWRNs/eULWg1mu1sun5vLEzlfDQDpZRoBoo+mdP+Jh
	 dCXxxiR+C0eEz3J2nDJdWQsx/UAugiRtyVITjfNpi73gbxCbO3vk1Imn31vKF+5aaJZoN
	 Am2Ofxf3DmxOPyxZCr1QJ2yln6qoGXX1Sm+umyH+MFZ18ScwRmNNadl4CLZKWOVV9DixA
	 uMoLD3h/bnDyzbLm+ePsWytjetyxt9Z79K1H3NzCVEz7sRloa4N5prc4AZMFERncX9Db9
	 xfKjwcCE+SxUioryrvp3xOubFRUU631ioeakMCYznHMOWkpWz6qNazFkClziamoq2+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DW7X30eA;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0B3606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0B3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=DW7X30eA
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXV077qzlfl8L;
	Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263270; x=1798855271; bh=twCVo
	+tPangnW5tI+O7NqIJXHZc2ETQt3ZVGJE7QRPk=; b=DW7X30eAxW5q8I/tE+Gw3
	wS32zHzWoLOI9geFg6h508321WYvWNKBeOkDwGAODV9bJjF4eKr0MoH4mkmkFDBj
	6xVPCS7qEe9TNEHroPQTGq62l6qGbGXUBCwIcGikMKnSwVUKLJBtA8y079M8+o3N
	zNJtEhq3i9JbmRMVuvvYKfHVPz5Gd8qmjr1t0H6eJo5FZ1pVOxsKBUUvTCY1ym2M
	nkRpaFsQ1DL1zd4dlm9ZdsI7lUxoEqZnz9EDWftPrfnW/gF3vTDDzVrO6M0cmEAd
	3XKxhe4oQWRLKfsv/gHQFpMbMJswuFOxk9AAa90CzIei1LZio00uSk2Cg/EShq7X
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3-JsRLLxrebe; Thu,  3 Dec 2026 02:01:10 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXQ1p3TzlfvqD;
	Thu,  3 Dec 2026 02:01:10 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 29/52] blk-zoned: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:52 -0800
Message-ID: <700c5117bd2401b4c60fc1f9293dca58550498e3.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Annotate the zone write plug functions that are called with
zwplug->lock held with __must_hold(&zwplug->lock):
- disk_zone_wplug_abort()
- disk_mark_zone_wplug_dead()
- disk_check_zone_wplug_dead()
- disk_zone_wplug_update_cond()
- disk_zone_wplug_set_wp_offset()
- disk_zone_wplug_schedule_work()
- disk_zone_wplug_add_bio()
- blk_zone_wplug_prepare_bio()

Annotate the zone revalidation functions that are called with
disk->zone_revalidate_mutex held with
__must_hold(&disk->zone_revalidate_mutex):
- disk_revalidate_capacity()
- disk_alloc_zone_resources()
- disk_init_revalidate_args()
- disk_revalidate_zone_resources()
- disk_revalidate_zones()

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-zoned.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/block/blk-zoned.c b/block/blk-zoned.c
index 587b07997585..f19ad4816d12 100644
--- a/block/blk-zoned.c
+++ b/block/blk-zoned.c
@@ -789,6 +789,7 @@ static inline void blk_zone_wplug_bio_io_error(struct=
 blk_zone_wplug *zwplug,
  * Abort (fail) all plugged BIOs of a zone write plug.
  */
 static void disk_zone_wplug_abort(struct blk_zone_wplug *zwplug)
+	__must_hold(&zwplug->lock)
 {
 	struct gendisk *disk =3D zwplug->disk;
 	struct bio *bio;
@@ -826,6 +827,7 @@ static void disk_zone_wplug_abort(struct blk_zone_wpl=
ug *zwplug)
  * unhashed when its last reference is dropped.
  */
 static void disk_mark_zone_wplug_dead(struct blk_zone_wplug *zwplug)
+	__must_hold(&zwplug->lock)
 {
 	lockdep_assert_held(&zwplug->lock);
=20
@@ -836,6 +838,7 @@ static void disk_mark_zone_wplug_dead(struct blk_zone=
_wplug *zwplug)
 }
=20
 static inline bool disk_check_zone_wplug_dead(struct blk_zone_wplug *zwp=
lug)
+	__must_hold(&zwplug->lock)
 {
 	if (disk_zone_wplug_is_offline_or_readonly(zwplug)) {
 		disk_zone_wplug_abort(zwplug);
@@ -931,6 +934,7 @@ static struct blk_zone_wplug *disk_get_or_alloc_zone_=
wplug(struct gendisk *disk,
  */
 static void disk_zone_wplug_update_cond(struct gendisk *disk,
 					struct blk_zone_wplug *zwplug)
+	__must_hold(&zwplug->lock)
 {
 	lockdep_assert_held(&zwplug->lock);
=20
@@ -951,6 +955,7 @@ static void disk_zone_wplug_update_cond(struct gendis=
k *disk,
 static void disk_zone_wplug_set_wp_offset(struct gendisk *disk,
 					  struct blk_zone_wplug *zwplug,
 					  unsigned int wp_offset)
+	__must_hold(&zwplug->lock)
 {
 	lockdep_assert_held(&zwplug->lock);
=20
@@ -1373,6 +1378,7 @@ void blk_zone_mgmt_bio_endio(struct bio *bio)
=20
 static void disk_zone_wplug_schedule_work(struct gendisk *disk,
 					  struct blk_zone_wplug *zwplug)
+	__must_hold(&zwplug->lock)
 {
 	lockdep_assert_held(&zwplug->lock);
=20
@@ -1394,6 +1400,7 @@ static void disk_zone_wplug_schedule_work(struct ge=
ndisk *disk,
 static inline void disk_zone_wplug_add_bio(struct gendisk *disk,
 				struct blk_zone_wplug *zwplug,
 				struct bio *bio, unsigned int nr_segs)
+	__must_hold(&zwplug->lock)
 {
 	/*
 	 * Grab an extra reference on the BIO request queue usage counter.
@@ -1549,6 +1556,7 @@ void blk_zone_write_plug_init_request(struct reques=
t *req)
  */
 static bool blk_zone_wplug_prepare_bio(struct blk_zone_wplug *zwplug,
 				       struct bio *bio)
+	__must_hold(&zwplug->lock)
 {
 	struct gendisk *disk =3D bio->bi_bdev->bd_disk;
=20
@@ -2081,6 +2089,7 @@ static unsigned int disk_get_nr_zones(struct gendis=
k *disk, sector_t capacity)
 #define BLK_ZONE_WPLUG_DEFAULT_POOL_SIZE	128
=20
 static int disk_alloc_zone_resources(struct gendisk *disk, sector_t capa=
city)
+	__must_hold(&disk->zone_revalidate_mutex)
 {
 	struct queue_limits *lim =3D &disk->queue->limits;
 	unsigned int nr_zones, pool_size, i;
@@ -2227,6 +2236,7 @@ struct blk_revalidate_zone_args {
=20
 static int disk_init_revalidate_args(struct gendisk *disk,
 				     struct blk_revalidate_zone_args *args)
+	__must_hold(&disk->zone_revalidate_mutex)
 {
 	args->disk =3D disk;
 	args->nr_zones =3D disk_get_nr_zones(disk, args->capacity);
@@ -2247,6 +2257,7 @@ static int disk_init_revalidate_args(struct gendisk=
 *disk,
  */
 static int disk_revalidate_zone_resources(struct gendisk *disk,
 					  struct blk_revalidate_zone_args *args)
+	__must_hold(&disk->zone_revalidate_mutex)
 {
 	struct request_queue *q =3D disk->queue;
 	unsigned int nr_seq_zones;
@@ -2354,6 +2365,7 @@ static void disk_drop_zone_wplug(struct blk_zone_wp=
lug *zwplug, void *data)
=20
 static int disk_revalidate_capacity(struct gendisk *disk,
 				    struct blk_revalidate_zone_args *args)
+	__must_hold(&disk->zone_revalidate_mutex)
 {
 	struct queue_limits *lim =3D &disk->queue->limits;
 	sector_t zone_sectors =3D lim->chunk_sectors;
@@ -2561,6 +2573,7 @@ static int blk_revalidate_zone_cb(struct blk_zone *=
zone, unsigned int idx,
 }
=20
 static int disk_revalidate_zones(struct gendisk *disk, bool drop_all_zwp=
lugs)
+	__must_hold(&disk->zone_revalidate_mutex)
 {
 	struct blk_revalidate_zone_args args =3D { };
 	struct blk_report_zones_args rep_args =3D {
