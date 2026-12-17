Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540844;
	b=xYNyqvqJKOMrnZmh55SeVB7FZdYOsHTGkcQ4o1BiK7K7cZYQDi3d0eKxoY9mi69Vuih9
	 QKnVGwaX/AYebl8sCjUlYqS2Z88GI+FQ4G/DB16EBMPu4RKqqSJpNrTQngDHHmNzvGFlg
	 aobmu9Oy5h5pqNWiY8hf5wlAO1niRYi+3BNbOmVGsurONJKO1/YYiT1l3T+FBwSefUHUL
	 picpdPX3aFVVAUfx7tqL+Ahd4YoB/PQ2m2R5iqXNFPFsGF8j6+TXdJiVA/NB9faH+4m2/
	 noE/K8oEd2cMPiMpHEFLXwjnzNIP+jUEnSk+2RI8NinGl8z/n0NjBqIBfrn3wWREM8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jEutzmphB8ZuLodX+FETAE5i8QyjIp2dg4rtXvLxL00=;
	b=s7sY1NTWgnojOm85QJAU90fPhk0n91OghUwQqilXH7+dqMcMNHBB9fglO1k4+5wlTJ39
	 ENtPNN0TsJ8IEstZ7P3s0A5cJel3BB0Q6hr3RqwFzELdVVZ39hYbnfU1+CDsPTauVgBEI
	 5jy5qECLXXuOMY+s+98UKyb2bphNUQlEHhcfApOFJLDIWKvNkWPq6GsVMicrFqlyJpC3t
	 k0ZftEALmx5xRzZX3Euvgot5kguHx7v8f7nTxT+YzYsK1iK6R9xwr5K7seaV2ATIc6r7E
	 IgRF5W6JkVp0LeDF+XAKAZ9/pkKCySxsm9TJeU1O24Gpdog8G2wwVeFUHkO4CKaVVbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=oGLCdM0C;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FBC606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33FBC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=oGLCdM0C
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr3175Rrvzlgqqp;
	Thu, 17 Dec 2026 20:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540832; x=1800132833; bh=jEutz
	mphB8ZuLodX+FETAE5i8QyjIp2dg4rtXvLxL00=; b=oGLCdM0CD9BrpYcMPz1Nh
	EEaUPYyRUOeMjJ+q1VCND6y7gRdy05fI17sJpGhMMlbysNvbup/kDpsEp6coFBeU
	j8I9OudowpnSmIDDAHhfnMs+J0BFIf58iZV3jvfyJ1RgqImhs++9kDe5E3SzI76B
	zh395e4TGJFzeYOzzufAt4fFD4Ac2FgO1SisAdt8aqF/5HXtCimePmDU2a+28kpY
	dCpJq36xYXhEW1yda7dKA99ZPg1k8M+obUplEOY58L/HAyJVOA6CzVBeBMRWyDjJ
	yWz9QIDS4dBPy9ZqubD8mFKsp/ykxzKdR+uIbofg5s/w3iFfUE3LjD1Wo92EBtpB
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Jj1VpuNX4Zyc; Thu, 17 Dec 2026 20:53:52 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr30v3VRLzlfpMf;
	Thu, 17 Dec 2026 20:53:51 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Tao Cui <cuitao@kylinos.cn>,
	Damien Le Moal <dlemoal@kernel.org>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 1/8] block: Protect core q->disk readers and defer freeing disk->random
Date: Thu, 17 Dec 2026 12:53:13 -0800
Message-ID: <9546ef64636de5b98a1fb14d9f4859d7e6c0c960.1797540420.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <cover.1797540420.git.bvanassche@acm.org>
References: <cover.1797540420.git.bvanassche@acm.org>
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

On shared request_queues, passthrough requests, block tracepoints, and
error logging can read q->disk concurrently with probe-abort
disk_release() clearing q->disk and dropping disk->part0.  In
particular, freeing disk->random in disk_release() before clearing
q->disk and before an RCU grace period exposes concurrent completions
calling add_disk_randomness() to use-after-free.

Defer freeing disk->random until bdev_free_inode() after the RCU grace
period, add a blk_queue_disk_devt() helper reading READ_ONCE(q->disk)
with RCU_LOCKDEP_WARN() for block tracepoints and
blk_add_trace_rq_remap(), protect passthrough and error-logging q->disk
readers in block/blk-mq.c (blk_rq_disk_name() and
blk_insert_cloned_request()) with rcu_read_lock() + READ_ONCE(), and guar=
d
blk_rq_map_bio_alloc() with rcu_read_lock() + READ_ONCE() while checking
GD_OWNS_QUEUE or GD_ADDED before attaching disk->part0 so GD_OWNS_QUEUE
callers keep bio->bi_bdev before device_add_disk() while shared-queue
probe aborts do not attach an unreferenced disk->part0.

Fixes: f3fa33acca9f ("block: remove the ->rq_disk field in struct request=
")
Fixes: d0d1d522316e ("blk-map: provide the bdev to bio if one exists")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bdev.c                 |  9 ++++++---
 block/blk-map.c              | 11 ++++++++++-
 block/blk-mq.c               | 29 ++++++++++++++++++++++++++---
 block/genhd.c                |  1 -
 include/linux/blkdev.h       |  9 +++++++++
 include/trace/events/block.h | 12 ++++++------
 kernel/trace/blktrace.c      |  2 +-
 7 files changed, 58 insertions(+), 15 deletions(-)

diff --git a/block/bdev.c b/block/bdev.c
index c9a3d7832c42..d711972b0102 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -441,9 +441,12 @@ static void bdev_free_inode(struct inode *inode)
 	security_bdev_free(bdev);
=20
 	if (!bdev_is_partition(bdev)) {
-		if (bdev->bd_disk && bdev->bd_disk->bdi)
-			bdi_put(bdev->bd_disk->bdi);
-		kfree(bdev->bd_disk);
+		if (bdev->bd_disk) {
+			if (bdev->bd_disk->bdi)
+				bdi_put(bdev->bd_disk->bdi);
+			kfree(bdev->bd_disk->random);
+			kfree(bdev->bd_disk);
+		}
 	}
=20
 	if (MAJOR(bdev->bd_dev) =3D=3D BLOCK_EXT_MAJOR)
diff --git a/block/blk-map.c b/block/blk-map.c
index 7369aba74771..5e6f03c5093f 100644
--- a/block/blk-map.c
+++ b/block/blk-map.c
@@ -7,6 +7,7 @@
 #include <linux/module.h>
 #include <linux/bio.h>
 #include <linux/blkdev.h>
+#include <linux/rcupdate.h>
 #include <linux/uio.h>
=20
 #include "blk.h"
@@ -45,9 +46,17 @@ static inline void blk_mq_map_bio_put(struct bio *bio)
 static struct bio *blk_rq_map_bio_alloc(struct request *rq,
 		unsigned int nr_vecs, gfp_t gfp_mask)
 {
-	struct block_device *bdev =3D rq->q->disk ? rq->q->disk->part0 : NULL;
+	struct block_device *bdev =3D NULL;
+	struct gendisk *disk;
 	struct bio *bio;
=20
+	rcu_read_lock();
+	disk =3D READ_ONCE(rq->q->disk);
+	if (disk && (test_bit(GD_OWNS_QUEUE, &disk->state) ||
+		     test_bit(GD_ADDED, &disk->state)))
+		bdev =3D disk->part0;
+	rcu_read_unlock();
+
 	bio =3D bio_alloc_bioset(bdev, nr_vecs, rq->cmd_flags, gfp_mask,
 				&fs_bio_set);
 	if (!bio)
diff --git a/block/blk-mq.c b/block/blk-mq.c
index e6b2a4bc0926..d0d8a778df89 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -916,10 +916,23 @@ void blk_mq_free_plug_rqs(struct blk_plug *plug)
 		blk_mq_free_request(rq);
 }
=20
+static void blk_rq_disk_name(const struct request *rq, char *buf, size_t=
 size)
+{
+	struct gendisk *disk;
+
+	rcu_read_lock();
+	disk =3D READ_ONCE(rq->q->disk);
+	strscpy(buf, disk ? disk->disk_name : "?", size);
+	rcu_read_unlock();
+}
+
 void blk_dump_rq_flags(struct request *rq, char *msg)
 {
+	char disk_name[DISK_NAME_LEN];
+
+	blk_rq_disk_name(rq, disk_name, sizeof(disk_name));
 	printk(KERN_INFO "%s: dev %s: flags=3D%llx\n", msg,
-		rq->q->disk ? rq->q->disk->disk_name : "?",
+		disk_name,
 		(__force unsigned long long) rq->cmd_flags);
=20
 	printk(KERN_INFO "  sector %llu, nr/cnr %u/%u\n",
@@ -943,11 +956,14 @@ static void blk_account_io_completion(struct reques=
t *req, unsigned int bytes)
=20
 static void blk_print_req_error(struct request *req, blk_status_t status=
)
 {
+	char disk_name[DISK_NAME_LEN];
+
+	blk_rq_disk_name(req, disk_name, sizeof(disk_name));
 	printk_ratelimited(KERN_ERR
 		"%s error, dev %s, sector %llu op 0x%x:(%s) flags 0x%x "
 		"phys_seg %u prio class %u\n",
 		blk_status_to_str(status),
-		req->q->disk ? req->q->disk->disk_name : "?",
+		disk_name,
 		blk_rq_pos(req), (__force u32)req_op(req),
 		blk_op_str(req_op(req)),
 		(__force u32)(req->cmd_flags & ~REQ_OP_MASK),
@@ -3368,8 +3384,15 @@ blk_status_t blk_insert_cloned_request(struct requ=
est *rq)
 		}
 	}
=20
-	if (q->disk && should_fail_request(q->disk->part0, blk_rq_bytes(rq)))
+	struct gendisk *disk;
+
+	rcu_read_lock();
+	disk =3D READ_ONCE(q->disk);
+	if (disk && should_fail_request(disk->part0, blk_rq_bytes(rq))) {
+		rcu_read_unlock();
 		return BLK_STS_IOERR;
+	}
+	rcu_read_unlock();
=20
 	ret =3D blk_crypto_rq_get_keyslot(rq);
 	if (ret !=3D BLK_STS_OK)
diff --git a/block/genhd.c b/block/genhd.c
index b1a5c69fa1b5..abf76bc53864 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -1314,7 +1314,6 @@ static void disk_release(struct device *dev)
 	bioset_exit(&disk->bio_split);
=20
 	disk_release_events(disk);
-	kfree(disk->random);
 	disk_release_zone_resources(disk);
 	xa_destroy(&disk->part_tbl);
=20
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 43cc675f2450..f14aa97211ee 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -741,6 +741,15 @@ static inline bool queue_is_mq(struct request_queue =
*q)
 	return q->mq_ops;
 }
=20
+static inline dev_t blk_queue_disk_devt(const struct request_queue *q)
+{
+	struct gendisk *disk =3D READ_ONCE(q->disk);
+
+	RCU_LOCKDEP_WARN(!rcu_read_lock_any_held(),
+			 "suspicious q->disk read without RCU lock");
+	return disk ? disk_devt(disk) : 0;
+}
+
 #ifdef CONFIG_PM
 static inline enum rpm_status queue_rpm_status(struct request_queue *q)
 {
diff --git a/include/trace/events/block.h b/include/trace/events/block.h
index bc55e4893331..c15ba7e82753 100644
--- a/include/trace/events/block.h
+++ b/include/trace/events/block.h
@@ -96,7 +96,7 @@ TRACE_EVENT(block_rq_requeue,
 	),
=20
 	TP_fast_assign(
-		__entry->dev	   =3D rq->q->disk ? disk_devt(rq->q->disk) : 0;
+		__entry->dev	   =3D blk_queue_disk_devt(rq->q);
 		__entry->sector    =3D blk_rq_trace_sector(rq);
 		__entry->nr_sector =3D blk_rq_trace_nr_sectors(rq);
 		__entry->ioprio    =3D req_get_ioprio(rq);
@@ -132,7 +132,7 @@ DECLARE_EVENT_CLASS(block_rq_completion,
 	),
=20
 	TP_fast_assign(
-		__entry->dev	   =3D rq->q->disk ? disk_devt(rq->q->disk) : 0;
+		__entry->dev	   =3D blk_queue_disk_devt(rq->q);
 		__entry->sector    =3D blk_rq_pos(rq);
 		__entry->nr_sector =3D nr_bytes >> 9;
 		__entry->error     =3D blk_status_to_errno(error);
@@ -205,7 +205,7 @@ DECLARE_EVENT_CLASS(block_rq,
 	),
=20
 	TP_fast_assign(
-		__entry->dev	   =3D rq->q->disk ? disk_devt(rq->q->disk) : 0;
+		__entry->dev	   =3D blk_queue_disk_devt(rq->q);
 		__entry->sector    =3D blk_rq_trace_sector(rq);
 		__entry->nr_sector =3D blk_rq_trace_nr_sectors(rq);
 		__entry->bytes     =3D blk_rq_bytes(rq);
@@ -257,7 +257,7 @@ TRACE_EVENT(block_rq_tag_wait,
 	),
=20
 	TP_fast_assign(
-		__entry->dev		=3D q->disk ? disk_devt(q->disk) : 0;
+		__entry->dev		=3D blk_queue_disk_devt(q);
 		__entry->hctx_id	=3D hctx->queue_num;
 		__entry->is_sched_tag	=3D is_sched_tag;
 		__entry->is_reserved	=3D alloc_flags & BLK_MQ_REQ_RESERVED;
@@ -668,7 +668,7 @@ TRACE_EVENT(block_rq_remap,
 	),
=20
 	TP_fast_assign(
-		__entry->dev		=3D disk_devt(rq->q->disk);
+		__entry->dev		=3D blk_queue_disk_devt(rq->q);
 		__entry->sector		=3D blk_rq_pos(rq);
 		__entry->nr_sector	=3D blk_rq_sectors(rq);
 		__entry->old_dev	=3D dev;
@@ -740,7 +740,7 @@ DECLARE_EVENT_CLASS(block_zwplug,
 	),
=20
 	TP_fast_assign(
-		__entry->dev		=3D disk_devt(q->disk);
+		__entry->dev		=3D blk_queue_disk_devt(q);
 		__entry->zno		=3D zno;
 		__entry->sector		=3D sector;
 		__entry->nr_sectors	=3D nr_sectors;
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 36dead7ece4d..e7acdaf33f85 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -1310,7 +1310,7 @@ static void blk_add_trace_rq_remap(void *ignore, st=
ruct request *rq, dev_t dev,
 	}
=20
 	r.device_from =3D cpu_to_be32(dev);
-	r.device_to   =3D cpu_to_be32(disk_devt(rq->q->disk));
+	r.device_to   =3D cpu_to_be32(blk_queue_disk_devt(rq->q));
 	r.sector_from =3D cpu_to_be64(from);
=20
 	__blk_add_trace(bt, blk_rq_pos(rq), blk_rq_bytes(rq),
