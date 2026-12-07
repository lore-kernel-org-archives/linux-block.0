Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637243;
	b=mfF4IxiBUaE4JutBeqFQ2cD/SekrEVp0JYdK8VBvpIt7wKO0Wwgr5kGL9LLaIBo+etsu
	 4TZhNkBnhGLN/rzHrsbIzW8VJKO7QWdJsAoSnJ4OfVbXW1j+ms4nFB8zA4NmHA/Za4Qku
	 3pwxyZTgriehvQuqrVTyErbnSnXUuumaSzTcKnAkqqyGn5+0kfPHdEtEfB838cjmKkCME
	 xq//QGMUAZkonTwxmvIexmfnjFb8NxNd6Ps8YCEnJrI1ILBdXisbrmdRZ8moeAyJSNobE
	 7SeD9o8UA4yX7yXdnp4E78OZVwVjskIE5y0PP+lVEplwiXyVfREE58SZwbBpNAuVm4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637243;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xYlP7VoE6R49YXo72aobp5FcB1VIZ8SHbRAevJRdJx0=;
	b=yJRGOwHNivUV7lGlol+w40BEyj/k8UYlaACyXS2yO1aas8d+AHrkYRcGMvIugzNqjMgB
	 DASNVGoy379iErg4XgYnBjcMkp3QBMb/Gr4fQPhVnha7e/7jPbdoxK9XT30HIvWuZuZae
	 /TTTzPjCwvN36Ld0yNv5aV78Qek52jrqTd9rg5P6QJEVCoE7GemElH4N8bIkgfq7Ant61
	 /u7PjPw1g6h3qG+71EC5qzKhAMnVF8fYgg4eLbQDoG9p7mCHQNLzhySkrzweB0z8Jwhgm
	 DWpv12MmSHVSnXPzjTPo2Qu9tVTzJBIAQPruyKpwEqyxd9EOOV8x/9Nebu9Ify35AOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SwUz1y9y;
	arc=none smtp.remote-ip=91.218.175.209
Received: from mta0.migadu.com (out-209.mta0.migadu.com [91.218.175.209])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11E9606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SwUz1y9y
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=b8GeOei7nsNod/a8FgRwL5WCoWtvbJUzdRBoKgJgRIE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796637240; v=1; x=1797242040;
 b=SwUz1y9y35IeJPaCk5Ct/kDFZRLo/GfceCK6BgJt7QtDbqp7iJs2WQ5pG5Kr0Cpvpdr0A6Ia
 H0Ro2RinDW4yjIPpWdsqeF2XaQCPGTLLzhPeb25MNC4qSdx8eJStHC7YDdFzkIdKRQE+fTQF4g/
 k6S98RvYqgryeMRUpGFsx/wM=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id c321ce670fe8e42e;
	Mon, 07 Dec 2026 09:54:00 +0000
X-Mizu-Trace-ID: c321ce670fe8e42e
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
Subject: [PATCH v11 1/2] loop: defer the queue limits clear to a workqueue
Date: Mon,  7 Dec 2026 17:53:40 +0800
Message-ID: <20261207095341.479013-2-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207095341.479013-1-cui.tao@linux.dev>
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261207095341.479013-1-cui.tao@linux.dev>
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
workqueue shared by all loop devices, holding references to the
backing file, the request queue and the loop device so it can detect
unbind and rebind by identity and skip the update when the device is
no longer bound to that file.  The device reference is also what keeps
the loop_device alive until the work item is done, because a shared
queue is not drained at device teardown.  The work item takes the
queue limits lock before freezing, matching the order used by
loop_set_dio() and loop_set_block_size(), and commits only when a mode
actually needs clearing.

Tested with PROVE_LOCKING enabled: loop/011, the concurrency sweep and
the mkfs/unbind stress run clean, both standalone and as part of the
series.

Fixes: 5f75e081ab5c ("loop: Disable fallocate() zero and discard if not supported")
Suggested-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---

Changes since v10:
- switch to a single clear workqueue shared by all loop devices
  instead of a per-device queue (Bart): the work item now holds a
  reference on the loop device because a shared queue is not drained
  at device teardown.  Against the per-device queue it measured the
  same on the regression suite, the 16-device concurrent clear
  convergence and 4-worker parallel churn, and ~5% faster on serial
  create/configure/unbind/remove cycles
- drop WQ_MEM_RECLAIM (Bart): the sibling loop%d workqueue, which runs
  the request path itself, does not use it either; this also removes
  one rescuer thread per loop device
- remove the dead !file check (Bart): lo_fallocate() has already
  dereferenced the file
- remove the queue_work() error path (Bart): a freshly initialized
  work item cannot fail to queue
- destroy lo->workqueue first in lo_free_disk(): works running on it
  can queue more clear work (Bart)
 drivers/block/loop.c | 114 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 100 insertions(+), 14 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 194f51d9dab6..cbf29f903b85 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -94,6 +94,7 @@ struct loop_cmd {
 static DEFINE_IDR(loop_index_idr);
 static DEFINE_MUTEX(loop_ctl_mutex);
 static DEFINE_MUTEX(loop_validate_mutex);
+static struct workqueue_struct *loop_clear_wq;
 
 /**
  * loop_global_lock_killable() - take locks for safe loop_validate_file() test
@@ -222,26 +223,102 @@ static void loop_set_size(struct loop_device *lo, loff_t size)
 		kobject_uevent(&disk_to_dev(lo->lo_disk)->kobj, KOBJ_CHANGE);
 }
 
-static void loop_clear_limits(struct loop_device *lo, int mode)
+/*
+ * Information passed from lo_fallocate() to loop_clear_limits_workfn().
+ * @lo_backing_file holds a reference to prevent that the backing file is
+ * freed and its address is reused by another backing file before
+ * loop_clear_limits_workfn() has finished; @q keeps the request queue
+ * alive if the disk is removed while the work item is pending.
+ */
+struct loop_clear_limits_work {
+	struct work_struct	clear_limits_work;
+	struct loop_device	*lo;
+	struct request_queue	*q;
+	struct device		*disk_dev;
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
+	unsigned int memflags;
+	bool changed = false;
 
-	if (mode & FALLOC_FL_ZERO_RANGE)
-		lim.max_write_zeroes_sectors = 0;
+	/* Fast skip without holding lo_mutex across the freeze below. */
+	if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||	/* unlocked */
+	    data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file)
+		goto out;
 
-	if (mode & FALLOC_FL_PUNCH_HOLE) {
+	lim = queue_limits_start_update(w->q);
+	if ((w->mode & FALLOC_FL_ZERO_RANGE) && lim.max_write_zeroes_sectors) {
+		lim.max_write_zeroes_sectors = 0;
+		changed = true;
+	}
+	if ((w->mode & FALLOC_FL_PUNCH_HOLE) && lim.max_hw_discard_sectors) {
 		lim.max_hw_discard_sectors = 0;
 		lim.discard_granularity = 0;
+		changed = true;
+	}
+	if (!changed) {
+		queue_limits_cancel_update(w->q);
+		goto out;
 	}
+	memflags = blk_mq_freeze_queue(w->q);
 
 	/*
-	 * XXX: this updates the queue limits without freezing the queue, which
-	 * is against the locking protocol and dangerous.  But we can't just
-	 * freeze the queue as we're inside the ->queue_rq method here.  So this
-	 * should move out into a workqueue unless we get the file operations to
-	 * advertise if they support specific fallocate operations.
+	 * Re-validate after the freeze: the device may have been unbound
+	 * or rebound while the drain was running.  The pinned reference
+	 * keeps the comparison stable.
 	 */
-	queue_limits_commit_update(lo->lo_queue, &lim);
+	if (data_race(READ_ONCE(lo->lo_state)) != Lo_bound ||	/* unlocked */
+	    data_race(READ_ONCE(lo->lo_backing_file)) != w->lo_backing_file) {
+		queue_limits_cancel_update(w->q);
+		blk_mq_unfreeze_queue(w->q, memflags);
+		goto out;
+	}
+
+	queue_limits_commit_update(w->q, &lim);
+	blk_mq_unfreeze_queue(w->q, memflags);
+
+out:
+	blk_put_queue(w->q);
+	put_device(w->disk_dev);
+	fput(w->lo_backing_file);
+	kfree(w);
+}
+
+/*
+ * The queue limits can't be modified from inside lo_fallocate() since that
+ * would require freezing the queue while a request is being processed.
+ * Hence defer the queue limits update to a work item.  The work item pins
+ * the backing file and the request queue so that both stay alive if the
+ * device is unbound or removed while the work item is pending, and
+ * lo_free_disk() drains the clear workqueue before freeing the
+ * loop_device.
+ */
+static void loop_clear_limits(struct loop_device *lo, struct file *file,
+			      int mode)
+{
+	struct loop_clear_limits_work *w;
+
+	w = kmalloc_obj(*w, GFP_NOIO);
+	if (!w)
+		return;
+	if (!blk_get_queue(lo->lo_queue)) {
+		kfree(w);
+		return;
+	}
+	w->lo = lo;
+	w->q = lo->lo_queue;
+	w->disk_dev = get_device(disk_to_dev(lo->lo_disk));
+	w->lo_backing_file = get_file(file);
+	w->mode = mode;
+	INIT_WORK(&w->clear_limits_work, loop_clear_limits_workfn);
+	queue_work(loop_clear_wq, &w->clear_limits_work);
 }
 
 static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
@@ -269,7 +346,7 @@ static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
 	 * supported and clear them here if that turns out not to be true.
 	 */
 	if (unlikely(ret == -EOPNOTSUPP))
-		loop_clear_limits(lo, mode);
+		loop_clear_limits(lo, file, mode);
 
 	return ret;
 }
@@ -1695,6 +1772,7 @@ static void lo_free_disk(struct gendisk *disk)
 {
 	struct loop_device *lo = disk->private_data;
 
+	/* Works on lo->workqueue can queue more clear work. */
 	if (lo->workqueue)
 		destroy_workqueue(lo->workqueue);
 	loop_free_idle_workers(lo, true);
@@ -2213,10 +2291,15 @@ static int __init loop_init(void)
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
@@ -2232,6 +2315,8 @@ static int __init loop_init(void)
 
 misc_out:
 	misc_deregister(&loop_misc);
+wq_out:
+	destroy_workqueue(loop_clear_wq);
 err_out:
 	return err;
 }
@@ -2241,6 +2326,7 @@ static void __exit loop_exit(void)
 	struct loop_device *lo;
 	int id;
 
+	destroy_workqueue(loop_clear_wq);
 	unregister_blkdev(LOOP_MAJOR, "loop");
 	misc_deregister(&loop_misc);
 
-- 
2.43.0

