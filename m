Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797529818;
	b=mTF/WFYUawQixlIyrwtcTWG5XnRcBJxqA5CJJN5gpFo7/7vzDh98jFqmODbbWWTH6zkD
	 59enibgs81JkfK5b8Q51a0jy1MqwRrJCTwNSFINug/jEmZr0dL0NVvxXPFGS892vgjiY+
	 44zh2ys7x5CoYickVj6SblJy7xmpGB2exIO6Yl4/MFPVAhpFX2whod+SYUMwPAcwLLEdo
	 T9QHe2QK94DisRKPol7TGq+QFe579BgIZFgRYkwOENyJ6wWtKVuzLIVuB+SBbzfw/rh8F
	 y09f0JOEyb1PG52JiUZCqXLaVAeDOyXMicbGZo/8iLaRYA1Q1JQ4MZkviRFJLYzvleg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797529818;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Kv1vT6zf64Hfmf5jGmQpeyutR9TcryT0YrU5W6LcfV4=;
	b=M+mSUtu9flkVLcBy910BQC3SgUdePen0AlWwazb4Ys1wSMZ03dqn8XQ0fgETP1RrvkXx
	 BCKWIAoParr7J20ikFdWfUafO4nhTU0RZWi+BcOB93ZzzlTftK0tfrmHObsJPzawE+TYe
	 78Ka9YtcTIsadL6VHEbqbue6JOoI4h3CGiv7rlb1Sk24Ey3XeMWSXcaGm36pDwfg1bi4f
	 3WWkfyDhgFZuJMOblMLST01jCX/KAW16u122Ppp/QtE59TSzjYAx6LHp04uIyb06J9d+Y
	 xpak8DomScPivo7s9e27WTx1M7Jqk1HedYDyBNNT7ZyK4HIfxKwuZC3JX5wzFkHWv3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6432606A334;
	Thu, 17 Dec 2026 17:50:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6432606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=Kv1vT6zf64
	Hfmf5jGmQpeyutR9TcryT0YrU5W6LcfV4=; b=oeziVPkrtIhM7qhZdZOuKB+sSj
	TA4VVgWVjbAef24g1B6RHvOF8NohwbKinLWoXVVb3gl/P2es0fL4zy0cyXT7072m
	jC3psFx3ZYus9cH0NI9FjrmSa7zybJRt4xm/RAZTLsCUll22qhx6aWx42Jq9PaPD
	hq4VMl+lcnoVGGIUA=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:4410:2581:ada3:73bc:bdef:7644])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkDW3jPFICRrf8IDAA--.10793S2;
	Fri, 18 Dec 2026 01:49:58 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: yukuai@fygo.io,
	axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v2] block, bfq: hold queue refs while updating insert stats
Date: Fri, 18 Dec 2026 01:49:55 +0800
Message-Id: <20261217174955.580554-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:BLQMCkDW3jPFICRrf8IDAA--.10793S2
X-Coremail-Antispam: 1UD129KBjvJXoWxury8JFyDXrW5KrW5Wr48JFb_yoW5ur45pr
	W3Ca15WF40qFs0qF47Gw4UXw1qyan3ury7K34Iq347Gr9rAw1fZ3Zaqr4FqF4fZr95Ar42
	qF1qg3ykuFW8ZFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBvb7Iv0xC_KF4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWUJVW8JwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	F7I21c0EjII2zVCS5cI20VAGYxC7MxkF7I0En4kS14v26r126r1DMxkIecxEwVAC3wCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x0zR2Nt7UUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUKEWsj9+EeHgAAsC

The request can be dispatched and completed after bfq_insert_request()
releases bfqd->lock, while bfq_update_insert_stats() still uses bfqq.
Completion drops the request's queue reference, allowing queue freezing
and elevator teardown to free bfqq and bfqd before the statistics update
finishes.

Take a temporary reference on both bfqq and the request queue before
dropping bfqd->lock. Track the bfqq reference separately so it is not
counted as a process reference by bfqq_process_refs(). Drop both
references after the statistics update.

Fixes: 24bfd19bb789 ("block, bfq: update blkio stats outside the scheduler lock")
Reported-by: syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1aa50774379f0420d8f9
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
 block/bfq-iosched.c | 24 +++++++++++++++++++++++-
 block/bfq-iosched.h |  2 ++
 2 files changed, 25 insertions(+), 1 deletions(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -1201,9 +1201,10 @@
 static int bfqq_process_refs(struct bfq_queue *bfqq)
 {
 	return bfqq->ref - bfqq->entity.allocated -
 		bfqq->entity.on_st_or_in_serv -
-		(bfqq->weight_counter != NULL) - bfqq->stable_ref;
+		!!bfqq->weight_counter - bfqq->stable_ref -
+		bfqq->stats_ref;
 }
 
 /* Empty burst list and add just bfqq (see comments on bfq_handle_burst) */
 static void bfq_reset_burst_list(struct bfq_data *bfqd, struct bfq_queue *bfqq)
@@ -5600,8 +5601,9 @@
 	INIT_HLIST_NODE(&bfqq->woken_list_node);
 	INIT_HLIST_HEAD(&bfqq->woken_list);
 
 	bfqq->ref = 0;
+	bfqq->stats_ref = 0;
 	bfqq->bfqd = bfqd;
 
 	if (bic)
 		bfq_set_next_ioprio_data(bfqq, bic);
@@ -6283,12 +6285,32 @@
 	 * may disappear afterwards (for example, because of a request
 	 * merge).
 	 */
 	cmd_flags = rq->cmd_flags;
+#ifdef CONFIG_BFQ_CGROUP_DEBUG
+	if (bfqq) {
+		/*
+		 * The request may complete as soon as the scheduler lock is
+		 * released. Keep the queue and bfqq alive while updating stats.
+		 */
+		bfqq->ref++;
+		bfqq->stats_ref++;
+		percpu_ref_get(&q->q_usage_counter);
+	}
+#endif
 	spin_unlock_irq(&bfqd->lock);
 
 	bfq_update_insert_stats(q, bfqq, idle_timer_disabled,
 				cmd_flags);
+#ifdef CONFIG_BFQ_CGROUP_DEBUG
+	if (bfqq) {
+		spin_lock_irq(&bfqd->lock);
+		bfqq->stats_ref--;
+		bfq_put_queue(bfqq);
+		spin_unlock_irq(&bfqd->lock);
+		blk_queue_exit(q);
+	}
+#endif
 }
 
 static void bfq_insert_requests(struct blk_mq_hw_ctx *hctx,
 				struct list_head *list,
diff --git a/block/bfq-iosched.h b/block/bfq-iosched.h
--- a/block/bfq-iosched.h
+++ b/block/bfq-iosched.h
@@ -247,8 +247,10 @@
 	/* reference counter */
 	int ref;
 	/* counter of references from other queues for delayed stable merge */
 	int stable_ref;
+	/* counter of temporary references held during stats updates */
+	int stats_ref;
 	/* parent bfq_data */
 	struct bfq_data *bfqd;
 
 	/* current ioprio and ioprio class */

