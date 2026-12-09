Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778752;
	b=JQ2pQGFuGiu7oGCp7uh2iD+HUey5iOCdf2HasLwVGvwbGBoTe5mE2BimnOv8DfsTKLzY
	 09rnEKDX0mBAQ2Vx26SshRtsyKPvJ0nCCDIyIRCR1n4WDEPQgkoArkWYQifKUc2S47dP2
	 WjeD3qgwkL+hu9H4cf05Q1FmUpQhNWq5kjdL2ogiCfgAPLEEJV7qEDkSRuhlqwTBAbWPh
	 d+R2ZCRLAZiHA8RGfZC/0Aw0DAE/qBTKSZw7d1mw9+3kvqKu7flgRpe90AcjfGS9xmMfs
	 koHFR7LrF/TQNdgFvtr7FMtZjL15fasNPDgntumOwSBneMsTTfkIwwSBxvf7AbtucoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778752;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=FJN6MkEAyhn1m3czEWkfThY3rya6yWa3tiI9D0WZVGs=;
	b=kIP9YC5AmPxGNd2k3i6bE23fZ3xR85ft/LxqRWaweU4OPxc9nsaOqbsI/Z2+aDEf96F6
	 aPCrWIry9aJGwdeQBiOq4vJlmgUBQ+fO5MAmF/iAigPZKK7tlAPHkVZKt9lwteS9oUAqk
	 tvQRy+QCTIq/8nAqc8wtKUqcOv2Crr/o18Mg01RNRnqQqaDGnkksV1MAs4eyh5Bza/WXx
	 HRIB6KxMHZo3HrUX9wAFMbCryjxRiXOTgBlyh/fQUoZkcIo0nlvDEFpAwnqnJ6pEwI20S
	 SdlqNg3Si6rkchkKvE4ynK7ctR6upNfDEvkIPpm2TzG4ayc6oXnE9KTPFJ+Mnsa/hGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C55A606A320;
	Wed,  9 Dec 2026 01:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C55A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jkd9R0PQWzKnCN;
	Wed, 09 Dec 2026 02:12:27 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: axboe@kernel.dk
Cc: ming.lei@redhat.com,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH] block: release freeze lockdep maps before the freeze state can change
Date: Wed,  9 Dec 2026 06:42:11 +0530
Message-ID: <20261209011211.670741-1-listout@listout.xyz>
X-Mailer: git-send-email 2.56.1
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
X-Rspamd-Queue-Id: 4jkd9R0PQWzKnCN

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
still holding mq_freeze_lock. In del_gendisk(), release them before
unfreezing a queue the disk doesn't own; a queue the disk owns stays
frozen, so its state can't change before the release.

The race has been there since commit f6661b1d0525 ("block: track queue
dying state automatically for modeling queue freeze lockdep") made the
dying state a field of the queue, and since the disk dead state became
one before that.

Reported-by: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=0c1cc7a4dd90af186bc8
Fixes: f6661b1d0525 ("block: track queue dying state automatically for modeling queue freeze lockdep")
---
This patch was prepared with AI assistance (Claude).

Testing: syzbot's reproducer did not trigger the warning locally in
~47 minutes, because its device names leak after the first iterations,
so I used a small C program that races DM_TABLE_LOAD (empty multipath
table) against DM_DEV_REMOVE in a loop. To make the window reliably
hittable, both test kernels add msleep(20) for dm queues on the owner
unfreeze path: between the unfreeze and the lockdep release before this
patch, and after mutex_unlock() with it. With syzbot's config:

 - unpatched (822ba3a89c78 + delay): "lock held when returning to user
   space" within seconds; a debug check showed queue_dying changing
   0->1 under the release, with the remover thread as the new freeze
   owner, 287 times
 - patched (+ same delay): ~16000 iterations over ~10 minutes, the race
   path was hit at least 2313 times, no lockdep warnings, debug_locks
   still 1

The del_gendisk() hunk is build-tested only; this reproducer doesn't
exercise a disk that doesn't own its queue.
---
 block/blk-mq.c | 19 ++++++++++++++++---
 block/genhd.c  | 21 +++++++++++++++------
 2 files changed, 31 insertions(+), 9 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c..015c2fdf78da 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -208,7 +208,8 @@ void blk_mq_freeze_queue_nomemsave(struct request_queue *q)
 }
 EXPORT_SYMBOL_GPL(blk_mq_freeze_queue_nomemsave);
 
-bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
+static bool blk_mq_do_unfreeze_queue(struct request_queue *q,
+				     bool force_atomic, bool release_lock)
 {
 	bool unfreeze;
 
@@ -222,15 +223,27 @@ bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
 		wake_up_all(&q->mq_freeze_wq);
 	}
 	unfreeze = blk_unfreeze_check_owner(q);
+	/*
+	 * Release the lockdep maps before dropping mq_freeze_lock. Once the
+	 * lock is dropped, the freeze depth may already be zero and a new
+	 * freezer can overwrite ->mq_freeze_disk_dead and
+	 * ->mq_freeze_queue_dying, which decide what has to be released.
+	 */
+	if (unfreeze && release_lock)
+		blk_unfreeze_release_lock(q);
 	mutex_unlock(&q->mq_freeze_lock);
 
 	return unfreeze;
 }
 
+bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
+{
+	return blk_mq_do_unfreeze_queue(q, force_atomic, false);
+}
+
 void blk_mq_unfreeze_queue_nomemrestore(struct request_queue *q)
 {
-	if (__blk_mq_unfreeze_queue(q, false))
-		blk_unfreeze_release_lock(q);
+	blk_mq_do_unfreeze_queue(q, false, true);
 }
 EXPORT_SYMBOL_GPL(blk_mq_unfreeze_queue_nomemrestore);
 
diff --git a/block/genhd.c b/block/genhd.c
index 69204d44adae..51fbc3bfbd7e 100644
--- a/block/genhd.c
+++ b/block/genhd.c
@@ -772,13 +772,22 @@ static void __del_gendisk(struct gendisk *disk)
 	 * If the disk does not own the queue, allow using passthrough requests
 	 * again.  Else leave the queue frozen to fail all I/O.
 	 */
-	if (!test_bit(GD_OWNS_QUEUE, &disk->state))
+	if (!test_bit(GD_OWNS_QUEUE, &disk->state)) {
+		/*
+		 * Release before unfreezing: once the queue is unfrozen, a new
+		 * freezer may overwrite the state blk_unfreeze_release_lock()
+		 * depends on.
+		 */
+		if (start_drain)
+			blk_unfreeze_release_lock(q);
 		__blk_mq_unfreeze_queue(q, true);
-	else if (queue_is_mq(q))
-		blk_mq_exit_queue(q);
-
-	if (start_drain)
-		blk_unfreeze_release_lock(q);
+	} else {
+		if (queue_is_mq(q))
+			blk_mq_exit_queue(q);
+		/* The queue stays frozen, so the freeze state can't change. */
+		if (start_drain)
+			blk_unfreeze_release_lock(q);
+	}
 }
 
 static void disable_elv_switch(struct request_queue *q)
-- 
2.56.1

