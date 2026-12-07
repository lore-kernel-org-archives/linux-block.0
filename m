Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637249;
	b=tTeAWBB+ezmWytGpbhbDccT0FZOklMuSvh6ZK6pDTGkLYi/Nmd2KERJxVhfVsiHhQeUB
	 aQ2tjDOqnrqvZYERfBmYEFaBhuTC3bDf0NQsgW586lCjVWmM8xUXYPI2Uwrwnueia4xnF
	 /EWblvMnGFmWhOSS90/luUctawbR8FACP2iY+NjDfpZFjUSTX2oaLmHZD8HQPeLTuj9Wv
	 8NS5+yOSmcbitm8LQeO1gwKrMQRv0VOJlg0pANWb+jtuAqD4FCcwEWlTpfhYDuU4FMEWG
	 aARHQmKeb3WZmyvPLJsPrqkI0YeHR6fVDzZcQi1fYQBxVKl8yRVrDNOiKmy3uQWM2Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637249;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6AV6VnmB14B4xIZg2YataaGbh3uCrdw0y+kSJvY8slI=;
	b=UNm4WRL5+ekMdHCq2KXZM7GfbCFf1Kw8pMLPPR/L1TQTPVyWJTNCCg9L9vacSU+LT86+
	 +TR8dWHlse9Stw3TfsaQIlMYRobfW7W+qoe4Uq8r/GYv64pFjtEsc8NUda6xC1c/pMsEQ
	 L+WNyGL1oD7tCuqBCrh/7GKaxew6kIzPWAbTqXbPYPJvaEn4P1q6C2emZgmi0uAUcJVi8
	 tsWC8URq/7O56z5W/Ho27zBhs0bCoceOZGdbR26Caug4B3AoyVZLZQFO4pHR0mpHYQhJ1
	 UDhS4W9RdoMRAvOhb5f6B5O9fwEhW28uylmh9gszQRPKoOCfL+2CM3Uw6ZK32ucBS1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oFbtWL7U;
	arc=none smtp.remote-ip=95.215.58.118
Received: from mta1.migadu.com (out-118.mta1.migadu.com [95.215.58.118])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848F9606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:54:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 848F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oFbtWL7U
X-Envelope-To: linux-block@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Yfdumzq5rlndcFFEw3+nl4a3gG4HFEf5v616ADfpvhI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796637246; v=1; x=1797242046;
 b=oFbtWL7UngaDVP+3F33y1JgCMWcIfvuwydpk6MFN0q7VaacaNbSRPKxUZzGb8wzILYnqhhs/
 SD5hOI9fBsW2Qx62Cfy4en4eKv2zyPV4tUffSmay0IxssKlXjSOVJhlmqfLsiEhs9qpR6ya53H4
 bX988GPSXENXnW9mwM/Ew01I=
X-Envelope-To: linux-block@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5042a0bed566df5e;
	Mon, 07 Dec 2026 09:54:06 +0000
X-Mizu-Trace-ID: 5042a0bed566df5e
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
Subject: [PATCH v11 2/2] loop: report only the first unsupported-fallocate failure of each mode
Date: Mon,  7 Dec 2026 17:53:41 +0800
Message-ID: <20261207095341.479013-3-cui.tao@linux.dev>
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

A fallocate failure that the backing file does not support is reported
by the block layer when the request completes.  The limits clear is
now deferred to a work item, so concurrent failures can all report
before the first clear commits, while loop/011 expects exactly one
console report.  Make loop_clear_limits() report whether the work item
was queued, and count the first failure of each mode as reported:
repeats of that mode are completed quietly and the report state resets
when the backing file is detached.  A failure whose work item could
not be allocated is not counted as reported, so later failures stay
audible.

Tested with PROVE_LOCKING enabled: loop/011 stays at exactly one
console report, and the concurrency sweep and the mkfs/unbind stress
run clean.

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---

Changes since v10:
- split out of the main patch (Bart)
- report the first failure of each mode separately instead of one bit
  per binding, matching the per-mode limits handling
 drivers/block/loop.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index cbf29f903b85..60343e214469 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -67,6 +67,7 @@ struct loop_device {
 	struct list_head        rootcg_cmd_list;
 	struct list_head        idle_worker_list;
 	struct rb_root          worker_tree;
+	unsigned long		clear_limits_reported;
 	struct timer_list       timer;
 	bool			sysfs_inited;
 
@@ -298,19 +299,19 @@ static void loop_clear_limits_workfn(struct work_struct *work)
  * the backing file and the request queue so that both stay alive if the
  * device is unbound or removed while the work item is pending, and
  * lo_free_disk() drains the clear workqueue before freeing the
- * loop_device.
+ * loop_device.  Returns true if a work item was queued.
  */
-static void loop_clear_limits(struct loop_device *lo, struct file *file,
+static bool loop_clear_limits(struct loop_device *lo, struct file *file,
 			      int mode)
 {
 	struct loop_clear_limits_work *w;
 
 	w = kmalloc_obj(*w, GFP_NOIO);
 	if (!w)
-		return;
+		return false;
 	if (!blk_get_queue(lo->lo_queue)) {
 		kfree(w);
-		return;
+		return false;
 	}
 	w->lo = lo;
 	w->q = lo->lo_queue;
@@ -319,6 +320,7 @@ static void loop_clear_limits(struct loop_device *lo, struct file *file,
 	w->mode = mode;
 	INIT_WORK(&w->clear_limits_work, loop_clear_limits_workfn);
 	queue_work(loop_clear_wq, &w->clear_limits_work);
+	return true;
 }
 
 static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
@@ -345,8 +347,16 @@ static int lo_fallocate(struct loop_device *lo, struct request *rq, loff_t pos,
 	 * We initially configure the limits in a hope that fallocate is
 	 * supported and clear them here if that turns out not to be true.
 	 */
-	if (unlikely(ret == -EOPNOTSUPP))
-		loop_clear_limits(lo, file, mode);
+	if (unlikely(ret == -EOPNOTSUPP)) {
+		/*
+		 * Silence repeats only once a work item is actually queued,
+		 * so that allocation failure keeps later failures audible.
+		 */
+		if (loop_clear_limits(lo, file, mode) &&
+		    test_and_set_bit(mode & FALLOC_FL_ZERO_RANGE ? 0 : 1,
+				     &lo->clear_limits_reported))
+			rq->rq_flags |= RQF_QUIET;
+	}
 
 	return ret;
 }
@@ -1111,6 +1121,8 @@ static void __loop_clr_fd(struct loop_device *lo)
 	filp = lo->lo_backing_file;
 	lo->lo_backing_file = NULL;
 	spin_unlock_irq(&lo->lo_lock);
+	clear_bit(0, &lo->clear_limits_reported);
+	clear_bit(1, &lo->clear_limits_reported);
 
 	lo->lo_device = NULL;
 	lo->lo_offset = 0;
-- 
2.43.0

