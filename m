Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.223
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721746;
	b=E1Ry12bgUpCQcc00cRApvbnnJklK1yReHY92nckzYPnAwAy2m2v9Pz8XIBi5s9Yu3NB4
	 fHv2W1wT1as6+nthF5OmtuhjPsM72aHHwDKhpNJfWJa4fj6rFwUFIxlvjE0cL8nWM/lKR
	 PqIJwCsbD/N4QvW/hI7cGjhQk2UJfIkyZiyjBdIswuCD5l3/oIeQvH4Nb6/tuA8UuvJtL
	 uue46/OjUaEr1wU4iI1gMtrhcsdVy3AbKZpwYj2MSnNRlwHJLUtAKTnofGBmS4kCzN1HN
	 9jY7sKgMqVf2RyKx0CcxfnmItV2/9hJPK+Tg6zulqfhlq4AqMI2gfWAkAfCQQpkUTUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q86p/Lc43LNAcywZAk8JkPjTbppU5BmEfLE4rsnRpXc=;
	b=zM/Ra3XYgMvPKELBFP/AVOzJBCnefgAtRgR9gJp1WugdU5JftOOIjowcBVUVkCj7G/AR
	 zJpc6iFsvoGsXy+LNsAudSyx/Kw2LdIww3hWSQmU6y1mH7OrBY15kWbfX714VDL737DWw
	 4/hqVJQhQCwm3N5DHg1JADecrPTG8y8iAuFCw/BnpGmiLsvpgso+17/y/tj/v2OVtGA+V
	 OJ4IX/mM86TYbReMzZFxUu6fpMF5v6EcVuU17c/llif4sWsQMDBKbDhi65m+9b+3Z56qY
	 SfnOULMpubLgUwsyysdfPJjWYwy2urkw+dz6584yOQpYb3OFneODo8TAzpb0U4hlycA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rp9uj+MO;
	arc=none smtp.remote-ip=95.215.58.223
Received: from mta1.migadu.com (out-223.mta1.migadu.com [95.215.58.223])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469CD606A333
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 09:22:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469CD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rp9uj+MO
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=63K1zJ4EBxp+VIzxBCJVK7sF/YnSGUwzSTNfapsfCYo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796721744; v=1; x=1797326544;
 b=rp9uj+MObnOLfQ7QMci4UBo/eoYMPi7ckkYCz9tngPatI2nr5sRj+AwwOZg0+JYEsOseKBqK
 4evWRnEmi+63Cw8oN89vxo/F9wTqyeS/Jh7r8suy6UH2QPU1WSDm/eINveg3RSV0/nOKm4XheWz
 z4s18ATABQtkf+y0nUT0Kk6s=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a106ade19a623335;
	Tue, 08 Dec 2026 09:22:24 +0000
X-Mizu-Trace-ID: a106ade19a623335
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Bart Van Assche <bvanassche@acm.org>,
	axboe@kernel.dk
Cc: hch@lst.de,
	Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
	cuitao@kylinos.cn,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cui.tao@linux.dev,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Subject: [PATCH v12 1/2] loop: defer the queue limits clear to a workqueue
Date: Tue,  8 Dec 2026 17:22:01 +0800
Message-ID: <20261208092202.618500-2-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208092202.618500-1-cui.tao@linux.dev>
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261208092202.618500-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

loop_clear_limits() calls queue_limits_commit_update() directly from
the loop workqueue that processes the request.  That does a non-atomic
struct assignment to q->limits without freezing the queue, which races
with lockless readers of q->limits on other CPUs, such as bio splitting
reading max_hw_sectors and the discard path reading
max_hw_discard_sectors, letting them observe torn values.  The trigger
is a discard or write-zeroes request on a loop device whose backing
file does not support the corresponding fallocate operation.

The code already has an XXX comment saying this should move to a
workqueue.  Do that: queue a dynamically allocated work item on a
workqueue shared by all loop devices.  The work item pins the backing
file and the disk with references, and holds lo->lo_mutex while it
checks the binding and updates the queue limits, so an unbind or a
rebind can not race with the update and the loop_device can not be
freed while the work item runs.  The work item skips the update when
the device is no longer bound to the pinned file, and uses the
lo_mutex -> limits_lock -> freeze order that loop_set_dio() and
loop_set_block_size() already use.

Tested with PROVE_LOCKING enabled: loop/011, the concurrency sweep and
the mkfs/unbind stress run clean, both standalone and as part of the
series.

Fixes: 5f75e081ab5c ("loop: Disable fallocate() zero and discard if not supported")
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 drivers/block/loop.c | 94 ++++++++++++++++++++++++++++++++++++--------
 1 file changed, 78 insertions(+), 16 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 194f51d9dab6..44eccc3df9fa 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -94,6 +94,7 @@ struct loop_cmd {
 static DEFINE_IDR(loop_index_idr);
 static DEFINE_MUTEX(loop_ctl_mutex);
 static DEFINE_MUTEX(loop_validate_mutex);
+static struct workqueue_struct *loop_clear_wq;
 
 /**
  * loop_global_lock_killable() - take locks for safe loop_validate_file() test
@@ -222,26 +223,79 @@ static void loop_set_size(struct loop_device *lo, loff_t size)
 		kobject_uevent(&disk_to_dev(lo->lo_disk)->kobj, KOBJ_CHANGE);
 }
 
-static void loop_clear_limits(struct loop_device *lo, int mode)
+/*
+ * Information passed from lo_fallocate() to loop_clear_limits_workfn().
+ * @lo_backing_file holds a reference to prevent that the backing file is
+ * freed and its address is reused by another backing file before
+ * loop_clear_limits_workfn() has finished.
+ */
+struct loop_clear_limits_work {
+	struct work_struct	clear_limits_work;
+	struct loop_device	*lo;
+	struct file		*lo_backing_file;
+	int			mode;
+};
+
+static void loop_clear_limits_workfn(struct work_struct *work)
 {
-	struct queue_limits lim = queue_limits_start_update(lo->lo_queue);
+	struct loop_clear_limits_work *w = container_of(work,
+				struct loop_clear_limits_work, clear_limits_work);
+	struct loop_device *lo = w->lo;
+	struct queue_limits lim;
+	bool changed = false;
 
-	if (mode & FALLOC_FL_ZERO_RANGE)
-		lim.max_write_zeroes_sectors = 0;
+	mutex_lock(&lo->lo_mutex);
 
-	if (mode & FALLOC_FL_PUNCH_HOLE) {
+	/* Skip the update if the device is no longer bound to that file. */
+	if (lo->lo_state != Lo_bound ||
+	    lo->lo_backing_file != w->lo_backing_file)
+		goto out;
+
+	lim = queue_limits_start_update(lo->lo_queue);
+	if ((w->mode & FALLOC_FL_ZERO_RANGE) && lim.max_write_zeroes_sectors) {
+		lim.max_write_zeroes_sectors = 0;
+		changed = true;
+	}
+	if ((w->mode & FALLOC_FL_PUNCH_HOLE) && lim.max_hw_discard_sectors) {
 		lim.max_hw_discard_sectors = 0;
 		lim.discard_granularity = 0;
+		changed = true;
 	}
+	if (!changed)
+		queue_limits_cancel_update(lo->lo_queue);
+	else
+		queue_limits_commit_update_frozen(lo->lo_queue, &lim);
 
-	/*
-	 * XXX: this updates the queue limits without freezing the queue, which
-	 * is against the locking protocol and dangerous.  But we can't just
-	 * freeze the queue as we're inside the ->queue_rq method here.  So this
-	 * should move out into a workqueue unless we get the file operations to
-	 * advertise if they support specific fallocate operations.
-	 */
-	queue_limits_commit_update(lo->lo_queue, &lim);
+out:
+	mutex_unlock(&lo->lo_mutex);
+	put_disk(w->lo->lo_disk);
+	fput(w->lo_backing_file);
+	kfree(w);
+}
+
+/*
+ * The queue limits can't be modified from inside lo_fallocate() since that
+ * would require freezing the queue while a request is being processed.
+ * Hence defer the queue limits update to a work item on loop_clear_wq.
+ * The work item holds references to the backing file and to the disk so
+ * that both stay alive if the device is unbound or removed while the work
+ * item is pending, and holds lo->lo_mutex while updating so that unbind
+ * and rebind can not race with it.
+ */
+static void loop_clear_limits(struct loop_device *lo, struct file *file,
+			      int mode)
+{
+	struct loop_clear_limits_work *w;
+
+	w = kmalloc_obj(*w, GFP_NOIO);
+	if (!w)
+		return;
+	w->lo = lo;
+	get_device(disk_to_dev(lo->lo_disk));
+	w->lo_backing_file = get_file(file);
+	w->mode = mode;
+	INIT_WORK(&w->clear_limits_work, loop_clear_limits_workfn);
+	queue_work(loop_clear_wq, &w->clear_limits_work);
 }
 
 static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
@@ -269,7 +323,7 @@ static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
 	 * supported and clear them here if that turns out not to be true.
 	 */
 	if (unlikely(ret == -EOPNOTSUPP))
-		loop_clear_limits(lo, mode);
+		loop_clear_limits(lo, file, mode);
 
 	return ret;
 }
@@ -2213,10 +2267,15 @@ static int __init loop_init(void)
 		goto err_out;
 	}
 
-	err = misc_register(&loop_misc);
-	if (err < 0)
+	loop_clear_wq = alloc_workqueue("loopc", WQ_UNBOUND, 0);
+	if (!loop_clear_wq) {
+		err = -ENOMEM;
 		goto err_out;
+	}
 
+	err = misc_register(&loop_misc);
+	if (err < 0)
+		goto wq_out;
 
 	if (__register_blkdev(LOOP_MAJOR, "loop", loop_probe)) {
 		err = -EIO;
@@ -2232,6 +2291,8 @@ static int __init loop_init(void)
 
 misc_out:
 	misc_deregister(&loop_misc);
+wq_out:
+	destroy_workqueue(loop_clear_wq);
 err_out:
 	return err;
 }
@@ -2254,6 +2315,7 @@ static void __exit loop_exit(void)
 		loop_remove(lo);
 
 	idr_destroy(&loop_index_idr);
+	destroy_workqueue(loop_clear_wq);
 }
 
 module_init(loop_init);
-- 
2.43.0

