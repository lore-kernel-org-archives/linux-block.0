Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741404;
	b=Ja6lm3BQnKR4UHfv80BymZatnqTruO6q2L40u/ONis8IyRkvblVUT3P9zwpvF0ZbKNSi
	 C+zXmDCOV1t6+6B7TQsm5x7THeEUbjm22HxJ+wwMO++hXXbsjq2Ms6fGxkcZ8b50GQIqJ
	 z17QQvG93Q2vn9Dq7/Ei0cvADW3bNulPpme3GlCV+erq7ew7Xla1kcgI4//bl8pBnmN0l
	 wONXFAhrdVnwAqMZDsnzz/3osq9paqBbnFHYNVotr13zTVuH4/69JEALaIVc7E6TcLsHc
	 dwT+pMtKNwjIMUzxj7qnJoSvxZCMgzwZG7cAVYpk/Qql98EGbfwoUOzRO9RU5HJ2aig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741404;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id;
	bh=0Mozi6IrJExurP5tEMbkldiycxKSrJ2GTBpwIqVIqCA=;
	b=vegRCZxvB1LnazKd+sBKPcPrfHRyivGcg+YYc4j2c3BxnIF5tAxcnfBep7r+Okb2oMLz
	 izlrtaExAXmLp4kp5V2aSlI1nZEs37u5pjkFkJPO8B/C/Mor4xjiGrhjJd2mURrfo7dKv
	 Iv2f4LfhovLPAQZvgA1F+QbFNLgJZDg7mYhMFPIAg4xaSqySOwdQ1d3Jg9C5jqGOQwyg/
	 GxvFh7bshv2pi3M+G5ejJgoFf58w9neZ8GKuExShkBbwjyGl7HYeCgir2YyqCILjqKabc
	 vWHhZqIDd1OGmBqnj1FY7TL+RSWPPbWGimlJ51qGw9d/dCOyaovCH0Kb/h6MP6mR0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=listout.xyz;
	spf=pass smtp.mailfrom=listout.xyz;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70ED3606A31D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 14:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70ED3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=listout.xyz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=listout.xyz
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jkMM93MKTzMm3n;
	Tue, 08 Dec 2026 15:49:57 +0100 (CET)
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of listout@listout.xyz designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=listout@listout.xyz
From: Brahmajit Das <listout@listout.xyz>
To: syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com
Cc: linux-block@vger.kernel.org,
	syzkaller-bugs@googlegroups.com,
	Brahmajit Das <bdas@suse.de>
Subject: [PATCH] DEBUG: blk-mq: check freeze lockdep snapshot at unfreeze
Date: Tue,  8 Dec 2026 20:19:44 +0530
Message-ID: <20261208144944.4015775-1-listout@listout.xyz>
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
X-Rspamd-Queue-Id: 4jkMM93MKTzMm3n

From: Brahmajit Das <bdas@suse.de>

#syz test: git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git 822ba3a89c78

Not for merging. Debug patch for syzbot 0c1cc7a4dd90af186bc8.

Check whether q->mq_freeze_queue_dying / q->mq_freeze_disk_dead change
between the last owner unfreeze (under mq_freeze_lock) and the lockless
read in blk_unfreeze_release_lock(), e.g. because a concurrent
blk_mark_disk_dead() started a new freeze at depth 0 and overwrote the
snapshot.

Prepared with AI assistance (Claude). Build-tested only (block/blk-mq.o,
x86_64 defconfig + PROVE_LOCKING); not run.
---
 block/blk-mq.c | 41 ++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index 54ccfc43c27c..01a7704ac328 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -208,6 +208,32 @@ void blk_mq_freeze_queue_nomemsave(struct request_queue *q)
 }
 EXPORT_SYMBOL_GPL(blk_mq_freeze_queue_nomemsave);
 
+/* DEBUG syzbot 0c1cc7a4dd90af186bc8: snapshot as seen under mq_freeze_lock */
+static bool __blk_mq_unfreeze_queue_dbg(struct request_queue *q,
+					bool force_atomic, bool *disk_dead,
+					bool *queue_dying)
+{
+	bool unfreeze;
+
+	mutex_lock(&q->mq_freeze_lock);
+	if (force_atomic)
+		q->q_usage_counter.data->force_atomic = true;
+	q->mq_freeze_depth--;
+	WARN_ON_ONCE(q->mq_freeze_depth < 0);
+	if (!q->mq_freeze_depth) {
+		percpu_ref_resurrect(&q->q_usage_counter);
+		wake_up_all(&q->mq_freeze_wq);
+	}
+	unfreeze = blk_unfreeze_check_owner(q);
+#ifdef CONFIG_LOCKDEP
+	*disk_dead = q->mq_freeze_disk_dead;
+	*queue_dying = q->mq_freeze_queue_dying;
+#endif
+	mutex_unlock(&q->mq_freeze_lock);
+
+	return unfreeze;
+}
+
 bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
 {
 	bool unfreeze;
@@ -229,8 +255,21 @@ bool __blk_mq_unfreeze_queue(struct request_queue *q, bool force_atomic)
 
 void blk_mq_unfreeze_queue_nomemrestore(struct request_queue *q)
 {
-	if (__blk_mq_unfreeze_queue(q, false))
+	bool disk_dead = false, queue_dying = false;
+
+	if (__blk_mq_unfreeze_queue_dbg(q, false, &disk_dead, &queue_dying)) {
+#ifdef CONFIG_LOCKDEP
+		WARN(disk_dead != q->mq_freeze_disk_dead ||
+		     queue_dying != q->mq_freeze_queue_dying,
+		     "freeze snapshot changed before lockdep release: disk_dead %d->%d queue_dying %d->%d owner %s/%d depth %d\n",
+		     disk_dead, q->mq_freeze_disk_dead,
+		     queue_dying, q->mq_freeze_queue_dying,
+		     q->mq_freeze_owner ? q->mq_freeze_owner->comm : "(none)",
+		     q->mq_freeze_owner ? task_pid_nr(q->mq_freeze_owner) : -1,
+		     q->mq_freeze_depth);
+#endif
 		blk_unfreeze_release_lock(q);
+	}
 }
 EXPORT_SYMBOL_GPL(blk_mq_unfreeze_queue_nomemrestore);
 
-- 
2.56.1

