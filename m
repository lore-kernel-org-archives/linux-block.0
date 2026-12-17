Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540854;
	b=KCSMALT6LjlUsaCYGUhTznDIT7XKtJTFCTQ4Mx2WAtyH5b/tzCWnwBtMnKw2Egq9Y78D
	 ia2PpompZVw0zKSH3DT1wPx+knv8C+1MBaWG/ICCEip9pVvnsECPTpxzd0okBVYnFrtzW
	 zyg04m/Wo8No2A7b/jnZ4HGaPfTZsX+KbJe/6LbbQYtPLdVKPR9abxUlLVQoAyC4qxyiw
	 6fpyGa4QBr6l5hYjqjCqrgR153OwJpAqiYJxm57wAudSHb9RZcJ9SeX5D+8H9cj/tdN69
	 E/GiN6hkERa6SDdsMiB7S1O+sE1kddTear8kKYsr+HG3yWCMm0BXwHi/IjzXAoUGleg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=VaYHZhgVXOeuXmu7DFzJKtuYHAPrvedJlbl7N+gtFiw=;
	b=QD4pKZCwgArbV4uYzz2/3DDJJytfy6gU9pOz8HtrAUpOAO3kx7KSePtFxnkjK43Up7sq
	 qn/DuWd6QZ+Xw6IODlguWXTttZiKV6re8OqFqD3uWM45EdPlwjN+/RXQd3gYBLAn/EFcw
	 q5LXQF6GzvUzJHmGBe1aYyQL7iQvq8fworMfVDgzIDrQM6ZUv2sn4hSreFWgk1LyaKe9z
	 BDGxjThElsl6NBIXL8m+ZqFoq5OUYbSfoDCI7dwoalMPmjXCZkZLQC7FvvhkYW3n701SF
	 hBPSUg6CaFFTJXz2JCw0oW2q0PImL093T/dMJ0b2lOnZ2Rs1e8EgISdjyoCpH/7cyoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=xFOyb+lV;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E643F606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E643F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=xFOyb+lV
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr31K4hs7zlfhPv;
	Thu, 17 Dec 2026 20:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540843; x=1800132844; bh=VaYHZ
	hgVXOeuXmu7DFzJKtuYHAPrvedJlbl7N+gtFiw=; b=xFOyb+lVJsEYADqW0Rl4j
	CZWGOnChOldNazbIfm2boYSye1phjw+QglDUJcVr7hJMxop1rwaPze7rwjN+8FD0
	2i5shBj95Fn9rBgTF1GTCXBxxR/VrLxRAFhTCwUzYRj8iPodUuSCkQYTzvjfcvva
	Dr94J18N4T+eAbugEigUIsC46wiOUe/1tB/Z1I0zzSOdHMO5VS6/IMstxm3qxUKs
	ZjT1KUBZ2APpicQpyyW9ZUh3IoGVlHExtE7ufWJeVTj8TWRRtLY82/U2VxlzCGgE
	A05yrZvs5usce66Hsqb+o3gwuzBHWmYM1z/0jM8j/nvA6OyvoVMn3gNbAauY6gbT
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id aX03NwOW3fb2; Thu, 17 Dec 2026 20:54:03 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr30z3lbQzlfcsP;
	Thu, 17 Dec 2026 20:53:55 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Yu Kuai <yukuai3@huawei.com>,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH 5/8] block: Guard q->disk teardown and GD_DEAD bio entry across rebind
Date: Thu, 17 Dec 2026 12:53:17 -0800
Message-ID: <bd50fdb7de7a35ef049e56d56199191fa7a71c79.1797540420.git.bvanassche@acm.org>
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

Drivers that allocate a gendisk for an existing request_queue (such as
SCSI sd and sr, which do not set GD_OWNS_QUEUE) can unbind and rebind
while an opener still holds a reference to the old gendisk.  When a new
gendisk is allocated on the shared request_queue before the old
gendisk's disk_release() runs, the old disk_release() previously:

  - Unconditionally called blk_trace_remove(disk->queue), tearing down a
    blk_trace belonging to the newly bound disk.
  - Unconditionally cleared disk->queue->disk =3D NULL, clobbering the
    pointer to the newly bound disk.

Furthermore, a newly bound gendisk and its blk_trace can be set up once
sd_probe() fails and drops device_lock while another reference (such as
bsg_register_queue()) delays disk_release() on the failed disk, so
checking q->disk unlocked before acquiring q->debugfs_mutex leaves a
TOCTOU window.

In addition, because __del_gendisk() unfreezes a shared queue so
passthrough commands can continue, bios submitted on an open handle to a
dead disk could enter the unfrozen queue while q->disk is NULL or detache=
d.

Clear q->disk with WRITE_ONCE(q->disk, NULL) in __del_gendisk() while
frozen for disks that do not own their queue, read q->disk with
READ_ONCE() under rcu_read_lock() in queue_limits_commit_update() and
blk_freeze_set_owner(), serialize clearing q->disk (via try_cmpxchg())
and calling __blk_trace_remove() under blk_debugfs_lock(q) in
disk_release() via a new blk_trace_remove_disk() helper, and reject
GD_DEAD bios in submit_bio_noacct(), bio_queue_enter(),
__bio_queue_enter(), and blk_mq_submit_bio().

Fixes: dd7de3704af9 ("block: fix blktrace debugfs entries leakage")
Fixes: d152c682f03c ("block: add an explicit ->disk backpointer to the re=
quest_queue")
Fixes: 6f8191fdf41d ("block: simplify disk shutdown")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-core.c             | 12 ++++++++++--
 block/blk-mq.c               | 12 ++++++++++--
 block/blk-settings.c         |  8 ++++++--
 block/blk.h                  |  5 +++++
 block/genhd.c                | 14 ++++++++------
 include/linux/blktrace_api.h |  8 ++++++++
 kernel/trace/blktrace.c      | 12 ++++++++++++
 7 files changed, 59 insertions(+), 12 deletions(-)

diff --git a/block/blk-core.c b/block/blk-core.c
index 7f74d76ce0c7..1804517c314b 100644
--- a/block/blk-core.c
+++ b/block/blk-core.c
@@ -375,9 +375,9 @@ int blk_queue_enter(struct request_queue *q, blk_mq_r=
eq_flags_t flags)
=20
 int __bio_queue_enter(struct request_queue *q, struct bio *bio)
 {
-	while (!blk_try_enter_queue(q, false)) {
-		struct gendisk *disk =3D bio->bi_bdev->bd_disk;
+	struct gendisk *disk =3D bio->bi_bdev->bd_disk;
=20
+	while (!blk_try_enter_queue(q, false)) {
 		if (bio->bi_opf & REQ_NOWAIT) {
 			if (test_bit(GD_DEAD, &disk->state))
 				goto dead;
@@ -401,6 +401,11 @@ int __bio_queue_enter(struct request_queue *q, struc=
t bio *bio)
 			goto dead;
 	}
=20
+	if (unlikely(test_bit(GD_DEAD, &disk->state))) {
+		blk_queue_exit(q);
+		goto dead;
+	}
+
 	rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
 	rwsem_release(&q->io_lockdep_map, _RET_IP_);
 	return 0;
@@ -822,6 +827,9 @@ void submit_bio_noacct(struct bio *bio)
=20
 	might_sleep();
=20
+	if (unlikely(test_bit(GD_DEAD, &bdev->bd_disk->state)))
+		goto end_io;
+
 	/*
 	 * For a REQ_NOWAIT based request, return -EOPNOTSUPP
 	 * if queue does not support NOWAIT.
diff --git a/block/blk-mq.c b/block/blk-mq.c
index d0d8a778df89..da96bdaf3868 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -120,11 +120,16 @@ static bool blk_freeze_set_owner(struct request_que=
ue *q,
 		return false;
=20
 	if (!q->mq_freeze_depth) {
+		struct gendisk *disk;
+
 		q->mq_freeze_owner =3D owner;
 		q->mq_freeze_owner_depth =3D 1;
-		q->mq_freeze_disk_dead =3D !q->disk ||
-			test_bit(GD_DEAD, &q->disk->state) ||
+		rcu_read_lock();
+		disk =3D READ_ONCE(q->disk);
+		q->mq_freeze_disk_dead =3D !disk ||
+			test_bit(GD_DEAD, &disk->state) ||
 			!blk_queue_registered(q);
+		rcu_read_unlock();
 		q->mq_freeze_queue_dying =3D blk_queue_dying(q);
 		return true;
 	}
@@ -3221,6 +3226,9 @@ void blk_mq_submit_bio(struct bio *bio)
 	if (!rq) {
 		if (unlikely(bio_queue_enter(bio)))
 			return;
+	} else if (unlikely(test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state))) =
{
+		bio_io_error(bio);
+		goto queue_exit;
 	}
=20
 	/*
diff --git a/block/blk-settings.c b/block/blk-settings.c
index 1f5ee2453269..e21f8ea4fd40 100644
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -553,6 +553,7 @@ int blk_set_default_limits(struct queue_limits *lim)
 int queue_limits_commit_update(struct request_queue *q,
 		struct queue_limits *lim)
 {
+	struct gendisk *disk;
 	int error;
=20
 	lockdep_assert_held(&q->limits_lock);
@@ -570,8 +571,11 @@ int queue_limits_commit_update(struct request_queue =
*q,
 #endif
=20
 	q->limits =3D *lim;
-	if (q->disk)
-		blk_apply_bdi_limits(q->disk->bdi, lim);
+	rcu_read_lock();
+	disk =3D READ_ONCE(q->disk);
+	if (disk)
+		blk_apply_bdi_limits(disk->bdi, lim);
+	rcu_read_unlock();
 out_unlock:
 	mutex_unlock(&q->limits_lock);
 	return error;
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135..cd68f515f28c 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -91,6 +91,11 @@ static inline int bio_queue_enter(struct bio *bio)
 	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
=20
 	if (blk_try_enter_queue(q, false)) {
+		if (unlikely(test_bit(GD_DEAD, &bio->bi_bdev->bd_disk->state))) {
+			blk_queue_exit(q);
+			bio_io_error(bio);
+			return -ENODEV;
+		}
 		rwsem_acquire_read(&q->io_lockdep_map, 0, 0, _RET_IP_);
 		rwsem_release(&q->io_lockdep_map, _RET_IP_);
 		return 0;
diff --git a/block/genhd.c b/block/genhd.c
index abf76bc53864..0bfe881bf350 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -776,13 +776,16 @@ static void __del_gendisk(struct gendisk *disk)
 	rq_qos_exit(q);
=20
 	/*
-	 * If the disk does not own the queue, allow using passthrough requests
-	 * again.  Else leave the queue frozen to fail all I/O.
+	 * If the disk does not own the queue, detach it from the shared queue
+	 * while frozen and allow using passthrough requests again.  Else leave
+	 * the queue frozen to fail all I/O.
 	 */
-	if (!test_bit(GD_OWNS_QUEUE, &disk->state))
+	if (!test_bit(GD_OWNS_QUEUE, &disk->state)) {
+		WRITE_ONCE(q->disk, NULL);
 		__blk_mq_unfreeze_queue(q, true);
-	else if (queue_is_mq(q))
+	} else if (queue_is_mq(q)) {
 		blk_mq_exit_queue(q);
+	}
=20
 	if (start_drain)
 		blk_unfreeze_release_lock(q);
@@ -1291,7 +1294,7 @@ static void disk_release(struct device *dev)
 	might_sleep();
 	WARN_ON_ONCE(disk_live(disk));
=20
-	blk_trace_remove(disk->queue);
+	blk_trace_remove_disk(disk);
=20
 	/*
 	 * To undo the all initialization from blk_mq_init_allocated_queue in
@@ -1317,7 +1320,6 @@ static void disk_release(struct device *dev)
 	disk_release_zone_resources(disk);
 	xa_destroy(&disk->part_tbl);
=20
-	disk->queue->disk =3D NULL;
 	blk_put_queue(disk->queue);
=20
 	if (test_bit(GD_ADDED, &disk->state) && disk->fops->free_disk)
diff --git a/include/linux/blktrace_api.h b/include/linux/blktrace_api.h
index 63d76a176e9a..146723f5ab41 100644
--- a/include/linux/blktrace_api.h
+++ b/include/linux/blktrace_api.h
@@ -80,6 +80,7 @@ extern int blk_trace_setup(struct request_queue *q, cha=
r *name, dev_t dev,
 			   char __user *arg);
 extern int blk_trace_startstop(struct request_queue *q, int start);
 extern int blk_trace_remove(struct request_queue *q);
+void blk_trace_remove_disk(struct gendisk *disk);
=20
 #else /* !CONFIG_BLK_DEV_IO_TRACE */
 # define blk_trace_ioctl(bdev, cmd, arg)		(-ENOTTY)
@@ -95,6 +96,13 @@ static inline int blk_trace_remove(struct request_queu=
e *q)
 {
 	return -ENOTTY;
 }
+
+static inline void blk_trace_remove_disk(struct gendisk *disk)
+{
+	struct gendisk *expected =3D disk;
+
+	try_cmpxchg(&disk->queue->disk, &expected, NULL);
+}
 #endif /* CONFIG_BLK_DEV_IO_TRACE */
=20
 #ifdef CONFIG_COMPAT
diff --git a/kernel/trace/blktrace.c b/kernel/trace/blktrace.c
index 4dd6ccc625d7..09d6c50f4f76 100644
--- a/kernel/trace/blktrace.c
+++ b/kernel/trace/blktrace.c
@@ -586,6 +586,18 @@ int blk_trace_remove(struct request_queue *q)
 }
 EXPORT_SYMBOL_GPL(blk_trace_remove);
=20
+void blk_trace_remove_disk(struct gendisk *disk)
+{
+	struct request_queue *q =3D disk->queue;
+	struct gendisk *expected =3D disk;
+	unsigned int memflags;
+
+	memflags =3D blk_debugfs_lock(q);
+	if (try_cmpxchg(&q->disk, &expected, NULL))
+		__blk_trace_remove(q);
+	blk_debugfs_unlock(q, memflags);
+}
+
 static ssize_t blk_dropped_read(struct file *filp, char __user *buffer,
 				size_t count, loff_t *ppos)
 {
