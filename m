Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351235;
	b=akEYopJqkLrzYY6zB/eqwP4zy6ypI9C9YqOKzU+eDBABYwlXz4bmLalUIfyUtoTziogd
	 aCxtjO3Ty/qIKfgBQDzgeyFcbRU0uBeCCNVi9SUXg6PzJW/mc/yA5d/xRdzkxS++hYVzX
	 45mDLmdRo5zvgXh7SG3AOQYCVFHbs64RsnT1OuqzpVaBV0CTLgj3cgZWEA5kjh1ELiWMH
	 GdkZu1JfgtXslBKAIHTAaQWyYEY3cV/gJ83PPRJvf1aaqTpim0xs+J68Ir7LwJzudrUxP
	 TJm+Dyfqngl79iyeD90KkLVDozggHloEDZSqU3MvFoCYTvFmDB+16enAn387//BWoxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351235;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=T/wlX5kazAiRCuLWOPWgyx3iGuEKDHRxKj3hIzxXk0A=;
	b=TytSUcl4FPHhKjSjuD7YSWh5eKt/u5V+2VpX1yq+GLdk2hW+AcusSuZAAbyCurVlbnUv
	 J5KM/Qznzy47Br7KQmgvRpUk7ehbbsJDYIETMps8Tmw017j9BHYb1iJhgPaIS5QY7YUIP
	 eCV1eHYuuncuVQkGB0IMEsme2ITqTlEEviWwF1fn7QzVC7TdwUyIwXXAfjr4P/dC1kY/x
	 kBDjVyRcfDtyobzpklGIIGtpqss8YyqUNO9aboGQXOpZHMdN4dXeOmgbCvsuuaKJuEekG
	 G7gXRhUbTQulyfqdVXUDwGRMm9Bqy6VZBSXGDl0P9IKHeEkAOwH1CotlmLWxF/b5mgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FE2606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 06:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jxpjM113RzMlW4;
	Sun, 27 Dec 2026 07:00:23 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	ming.lei@redhat.com,
	bvanassche@acm.org,
	syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH v4] block: release freeze lockdep maps before the freeze state can change
Date: Sun, 27 Dec 2026 11:29:59 +0530
Message-ID: <20261227055959.1032359-1-listout@listout.xyz>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <6b09fccc.15291bde.1a1328.0230.GAE@google.com>
References: <6b09fccc.15291bde.1a1328.0230.GAE@google.com>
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
X-Rspamd-Queue-Id: 4jxpjM113RzMlW4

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

This patch was prepared and tested with AI assistance (Claude).

Reported-by: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0c1cc7a4dd90af186bc8
Fixes: 6f491a8d4b92 ("block: track disk DEAD state automatically for modeling queue freeze lockdep")
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Brahmajit Das <bdas@suse.de>
---

Notes:
    Changes in v4:
     - rebase onto block-7.5 (v3 does not apply there, because of the
       tag_to_blk_status() prototype in block/blk.h); no code changes
     - add Bart's Reviewed-by from v2, which v3 dropped by mistake
     - move the AI assistance disclosure into the changelog
     - redo the runtime testing on the new base
    
    Changes in v3:
     - rebase onto for-7.5/block (v2 was based on v7.4-rc6 and didn't apply
       because of the tag_to_blk_status() prototype change in block/blk.h);
       no code changes
    
    Changes in v2 (Bart Van Assche):
     - add Fixes: 6f491a8d4b92, where the race on ->mq_freeze_disk_dead began
     - make blk_mq_do_unfreeze_queue() and __blk_mq_unfreeze_queue() return
       void, since no caller uses the return value anymore
     - __del_gendisk(): release the lockdep maps once, before the
       GD_OWNS_QUEUE check, instead of in both branches
     - fix the misplaced Signed-off-by (v1 had it below the --- line)
    
    v3: https://lore.kernel.org/all/20261211185623.994444-1-listout@listout.xyz/
    v2: https://lore.kernel.org/all/20261211082547.447493-1-listout@listout.xyz/
    v1: https://lore.kernel.org/all/20261209011211.670741-1-listout@listout.xyz/
    
    Testing (block-7.5, 09c6a57ac580, config from syzbot's reproducer report
    without debug info, KCOV and BLK_WBT, in QEMU): both kernels add
    msleep(20) for dm queues on the owner unfreeze path, between the unfreeze
    and the lockdep release without this patch, and after mutex_unlock() with
    it. A small C program racing DM_TABLE_LOAD (empty multipath table) against
    DM_DEV_REMOVE gave:
    
     - unpatched + delay: "lock held when returning to user space" 3.6s after
       boot
     - patched + delay: 830 iterations in 5 minutes, no lockdep warning,
       debug_locks still 1
    
    syzbot's new C reproducer did not trigger on this base, with or without
    the patch (5 delayed unpatched runs of 10 minutes). On for-7.5/block
    (b4157e095cd3) with the same delay, it triggered the warning once after
    51s without the patch, and not in a 10 minute run with v3.
    
    The del_gendisk() hunk is build-tested only; neither program exercises a
    disk that does not own its queue.

 block/blk-mq.c | 22 +++++++++++++++-------
 block/blk.h    |  2 +-
 block/genhd.c  | 10 +++++++---
 3 files changed, 23 insertions(+), 11 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 7fc29ee5e1ec..3f2f83e78338 100644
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
index a2395c26a02b..acb16cabfa1a 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -54,7 +54,7 @@ const char *blk_status_to_tag(blk_status_t status);
 bool tag_to_blk_status(const char *tag, blk_status_t *status);
 enum req_op str_to_blk_op(const char *op);
 
-bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic);
+void __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic);
 bool blk_queue_start_drain(struct request_queue *q);
 bool __blk_freeze_queue_start(struct request_queue *q,
 			      struct task_struct *owner);
diff --git a/block/genhd.c b/block/genhd.c
index d167e8c7e6d9..a3480958283c 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -781,6 +781,13 @@ static void __del_gendisk(struct gendisk *disk)
 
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
@@ -789,9 +796,6 @@ static void __del_gendisk(struct gendisk *disk)
 		__blk_mq_unfreeze_queue(q, true);
 	else if (queue_is_mq(q))
 		blk_mq_exit_queue(q);
-
-	if (start_drain)
-		blk_unfreeze_release_lock(q);
 }
 
 static void disable_elv_switch(struct request_queue *q)

base-commit: 09c6a57ac580dd4af6bcfb46911f120db68167d3
-- 
2.98.0

