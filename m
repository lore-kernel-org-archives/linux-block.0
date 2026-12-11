Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977570;
	b=OB+MueQfbJndC6e2iVD077/IwCzBJGOpMu3Vo6Oq+a363NdlmU4cYdvt5nQfbvQrrxld
	 pjW+cKomz3pNW7Z7Xtm/NzU6yc7nEVlaXGGaGJ9qMWyGSN6y+G91Sk18d7e/E9/AR41gc
	 ZtC0TxxdjH95In5zq9vOcjNhR3MDa2apb6xnF9EdwPpCKIjVFVOHjgg9bapyx4kmfvkzz
	 S0JifRCD6e20JjQxJ0wXf1NpP26kU7UdrvtiPDdCUEQ1DT3HjG3TIszIc409kn06pJSlG
	 n+5YOa8NzuA4SME/hb+44+0XdFcSPlIRRFq/jSUeW8LP3CfUexIhl8z59uLM+W1QYAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977570;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=vnzMW/NXRxjvox0X8xdcAWpkPVJfbiH8OEi/VEU0q/Y=;
	b=s/y6aBJkLm8aO3GV93DHloQc8at+CWWbX+rp0FIQ9jw23NYb7G0e/h7I2OxpWo+VLKwR
	 9uxJvIZYIdgc5ogZOTmgiVIB5dmOIlyjyT/VSyBtSZ4i1cILeS0d5UN/XnXLhKqUk1g/A
	 bX5jW5QMl8le/FOSuwUUyb3fZuxYH0ajhz/5RhT71pgqLB1VBdFJgjx79I6aP062ZTj/o
	 Rmk9cej/FYpYeAq+qEIKTva/1rcRjZjCQxoRtW7Hd0xeK2b31GoRho/hHPFk/NN2DbFvu
	 mdvAbiq5sOpx6qozVtOEfg2fv/JEX3znr+p/YC+r8mpT3WgJTqTpWupLRrVWVU8LZVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9952606A31A;
	Fri, 11 Dec 2026 08:26:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9952606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jm2hk6HbrzKtwg;
	Fri, 11 Dec 2026 09:25:58 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: axboe@kernel.dk
Cc: bvanassche@acm.org,
	ming.lei@redhat.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v2] block: release freeze lockdep maps before the freeze state can change
Date: Fri, 11 Dec 2026 13:55:47 +0530
Message-ID: <20261211082547.447493-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1f56fb2e-345f-4cc6-beaa-c78eeebfbb93@acm.org>
References: <1f56fb2e-345f-4cc6-beaa-c78eeebfbb93@acm.org>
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
X-Rspamd-Queue-Id: 4jm2hk6HbrzKtwg

From: Brahmajit Das <bdas@suse.de>

blk_unfreeze_release_lock() decides which lockdep maps to release from
q->mq_freeze_disk_dead and q->mq_freeze_queue_dying. They are recorded
by blk_freeze_set_owner() when a freeze starts at depth zero.

blk_mq_unfreeze_queue_nomemrestore() reads them after
__blk_mq_unfreeze_queue() has dropped mq_freeze_lock, when the freeze
depth may already be zero. A concurrent freezer can then start a new
freeze and overwrite both fields, so the release no longer matches the
acquire. syzbot hit this with device-mapper: TABLE_LOAD froze the queue
of a not yet registered disk (only q_lockdep_map is acquired), and a
concurrent DEV_REMOVE ran blk_mark_disk_dead(), which set
QUEUE_FLAG_DYING and started a new freeze before TABLE_LOAD released
q_lockdep_map:

  TABLE_LOAD                           DEV_REMOVE
  blk_mq_freeze_queue()
    depth 0 -> 1, queue_dying = false
    acquire q_lockdep_map
  blk_mq_unfreeze_queue()
    depth 1 -> 0, owner cleared
    mutex_unlock(mq_freeze_lock)
                                       blk_mark_disk_dead()
                                         set QUEUE_FLAG_DYING
                                         depth 0 -> 1, queue_dying = true
    blk_unfreeze_release_lock()
      queue_dying, skip release
  return to user space holding q_lockdep_map

Release the lockdep maps in blk_mq_unfreeze_queue_nomemrestore() while
still holding mq_freeze_lock. In del_gendisk(), release them before the
queue can be unfrozen. With that, no caller uses the return value of
__blk_mq_unfreeze_queue() anymore, so make it return void.

The race for ->mq_freeze_disk_dead started with
commit 6f491a8d4b92 ("block: track disk DEAD state automatically for
modeling queue freeze lockdep"), and
commit f6661b1d0525 ("block: track queue dying state automatically for
modeling queue freeze lockdep") extended it to ->mq_freeze_queue_dying.

Reported-by: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0c1cc7a4dd90af186bc8
Fixes: 6f491a8d4b92 ("block: track disk DEAD state automatically for modeling queue freeze lockdep")
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")
Signed-off-by: Brahmajit Das <bdas@suse.de>
---

Notes:
    This patch was prepared with AI assistance (Claude).
    
    Changes in v2 (Bart Van Assche):
     - add Fixes: 6f491a8d4b92, where the race on ->mq_freeze_disk_dead began
     - make blk_mq_do_unfreeze_queue() and __blk_mq_unfreeze_queue() return
       void, since no caller uses the return value anymore
     - __del_gendisk(): release the lockdep maps once, before the
       GD_OWNS_QUEUE check, instead of in both branches
     - fix the misplaced Signed-off-by (v1 had it below the --- line)
    
    v1: https://lore.kernel.org/all/20261209011211.670741-1-listout@listout.xyz/
    
    Testing: syzbot's reproducer did not trigger the warning locally in
    ~47 minutes, because its device names leak after the first iterations,
    so I used a small C program that races DM_TABLE_LOAD (empty multipath
    table) against DM_DEV_REMOVE in a loop. To make the window reliably
    hittable, both test kernels add msleep(20) for dm queues on the owner
    unfreeze path: between the unfreeze and the lockdep release before this
    patch, and after mutex_unlock() with it. With syzbot's config (v1):
    
     - unpatched (822ba3a89c78 + delay): "lock held when returning to user
       space" within seconds; a debug check showed queue_dying changing
       0->1 under the release, with the remover thread as the new freeze
       owner, 287 times
     - patched (+ same delay): ~16000 iterations over ~10 minutes, the race
       path was hit at least 2313 times, no lockdep warnings, debug_locks
       still 1
    
    v2 is build-tested only; the blk-mq.c change from v1 is functionally
    the same. The del_gendisk() hunk is build-tested only; this reproducer
    doesn't exercise a disk that doesn't own its queue.

 block/blk-mq.c | 22 +++++++++++++++-------
 block/blk.h    |  2 +-
 block/genhd.c  | 10 +++++++---
 3 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c..54cf3cc53e30 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -208,10 +208,9 @@ void blk_mq_freeze_queue_nomemsave(struct request_queue *q)
 }
 EXPORT_SYMBOL_GPL(blk_mq_freeze_queue_nomemsave);
 
-bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
+static void blk_mq_do_unfreeze_queue(struct request_queue *q,
+				     bool force_atomic, bool release_lock)
 {
-	bool unfreeze;
-
 	mutex_lock(&q->mq_freeze_lock);
 	if (force_atomic)
 		q->q_usage_counter.data->force_atomic = true;
@@ -221,16 +220,25 @@ bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
 		percpu_ref_resurrect(&q->q_usage_counter);
 		wake_up_all(&q->mq_freeze_wq);
 	}
-	unfreeze = blk_unfreeze_check_owner(q);
+	/*
+	 * Release the lockdep maps before dropping mq_freeze_lock. Once the
+	 * lock is dropped, the freeze depth may already be zero and a new
+	 * freezer can overwrite ->mq_freeze_disk_dead and
+	 * ->mq_freeze_queue_dying, which decide what has to be released.
+	 */
+	if (blk_unfreeze_check_owner(q) && release_lock)
+		blk_unfreeze_release_lock(q);
 	mutex_unlock(&q->mq_freeze_lock);
+}
 
-	return unfreeze;
+void __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
+{
+	blk_mq_do_unfreeze_queue(q, force_atomic, false);
 }
 
 void blk_mq_unfreeze_queue_nomemrestore(struct request_queue *q)
 {
-	if (__blk_mq_unfreeze_queue(q, false))
-		blk_unfreeze_release_lock(q);
+	blk_mq_do_unfreeze_queue(q, false, true);
 }
 EXPORT_SYMBOL_GPL(blk_mq_unfreeze_queue_nomemrestore);
 
diff --git a/block/blk.h b/block/blk.h
index 105fff157bfb..13648d348393 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -55,7 +55,7 @@ const char *blk_status_to_tag(blk_status_t status);
 bool tag_to_blk_status(const char *tag, blk_status_t *status);
 enum req_op str_to_blk_op(const char *op);
 
-bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic);
+void __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic);
 bool blk_queue_start_drain(struct request_queue *q);
 bool __blk_freeze_queue_start(struct request_queue *q,
 			      struct task_struct *owner);
diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae..e679fc4600f4 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -768,6 +768,13 @@ static void __del_gendisk(struct gendisk *disk)
 
 	rq_qos_exit(q);
 
+	/*
+	 * Release before the queue can be unfrozen: once it is, a new freezer
+	 * may overwrite the state blk_unfreeze_release_lock() depends on.
+	 */
+	if (start_drain)
+		blk_unfreeze_release_lock(q);
+
 	/*
 	 * If the disk does not own the queue, allow using passthrough requests
 	 * again.  Else leave the queue frozen to fail all I/O.
@@ -776,9 +783,6 @@ static void __del_gendisk(struct gendisk *disk)
 		__blk_mq_unfreeze_queue(q, true);
 	else if (queue_is_mq(q))
 		blk_mq_exit_queue(q);
-
-	if (start_drain)
-		blk_unfreeze_release_lock(q);
 }
 
 static void disable_elv_switch(struct request_queue *q)
-- 
2.56.1

