Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583204;
	b=doo2Vk9ySgc8dpBIncvUUzPWY6jAUZhMUGKeW77WJg3zYpvAlWM3k/im1L3Lno5eYWTF
	 QZcz4RU0LIi6SOoObzS9jXjtVL1erpI5QI+hVxmJz9t4mtZHpE2ZGObUi3sDLULeyEcW+
	 mKQSzHv/4/pzLFFVWNthhhX7BBrD5bYfHzNymEWz69AAL8wSOwSdg7hxD+44wVxwMHGo2
	 uxw2hxEWt29pSStCUtjDqe/8+Lup5gg5lOj8e7lM1ThoG1jmxLOQVSPIivp8Z+FHnikMb
	 yRDukf35ay2eAAmjjNi+jnPPm3ssKhtLlhJtSp530vNCXeJuQNwRv/62lhF5prgnElQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583204;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=uX1fiFCaaycdBTZozZ8tmYoH0dqBU5oy2HwDh2+SNlw=;
	b=Wdj+NhzkZXMHfsrBoYch3yT2jZJTXMiFTeOefX3v1+9Myh0HYbt8aXINDUzoyHzqEhHs
	 ata+Ls0XY7AOgYH6Ov9Cyky7b38uNhu9r7gLD7uYUvRE+3yxLke2D7PwmaXOw3BsJOZzb
	 ehyZR+Qx752QeVo7XkmM6jnrW91NBmNzx6cMDv97nHhueoTrDuEw5D0tDbk6/ULOXJRh9
	 Oj/9OJz2OsP+8B3Co0+8BR+j/ulGspQoK12OKRDefRQIvYtfgJMCeeJROnZHf99jIdmEK
	 +NTEZjRak3e8yWysF0pF3Hxz6ADF+mVMsL5PnURBFikg4cSgjzT9uDebWRsbcLP2Idg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82E7C606A683;
	Fri, 18 Dec 2026 08:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E7C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=uX1fiFCaay
	cdBTZozZ8tmYoH0dqBU5oy2HwDh2+SNlw=; b=BnJG8ysPAn//ivaY0zL0IKqCYX
	RmJuRJvgRgLDVgxiOQuEef9C3wXQosPhEnJow85y555MKqci7jtELhpn8EpRWc1L
	y7BUnn0yPyWi1/Xj3Ag7ZBCOk0TX63rCIbOEQ0dilL8kPDnxWgmkhgIRFSa2HYwu
	qdORQSDaone21x9tQ=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [2409:8970:1073:2d9f:ada3:73bc:bdef:7644])
	by hzbj-edu-front-2.icoremail.net (Coremail) with UTF8SMTPA id BLQMCkA2OS5F8SRrElkJAA--.7246S2;
	Fri, 18 Dec 2026 16:39:39 +0800 (CST)
From: Haoli Zhang <26031212468@stu.xidian.edu.cn>
To: yukuai@fygo.io,
	axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bvanassche@acm.org,
	lucmiccio@gmail.com,
	paolo.valente@linaro.org,
	syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com,
	25031212117@stu.xidian.edu.cn,
	byu@xidian.edu.cn
Subject: [PATCH v3] block, bfq: serialize debug stats with scheduler lock
Date: Fri, 18 Dec 2026 16:39:10 +0800
Message-Id: <20261218083910.590780-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BLQMCkA2OS5F8SRrElkJAA--.7246S2
X-Coremail-Antispam: 1UD129KBjvJXoW3XF4rtr1rZr15CFWrWF1xXwb_yoWxJw1Upa
	y3Ka1Iya10qr1YqF18Jw4UX3y3Kr4fC3srtrZ7K3y8JFs7trn3XF1vyr18ZFWfZr95urnr
	XF1qq3ykuF4jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUm0b7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Gr0_Xr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r
	18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vI
	r41lF7I21c0EjII2zVCS5cI20VAGYxC7M4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4
	kS14v26r1q6r43MxkIecxEwVAC3wCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWU
	JVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67
	kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY
	6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07jfcTdUUUUU=
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgULEWsj9+GJzAAAsG

bfq_insert_request() updates debug statistics after dropping bfqd->lock.
The request may be dispatched and completed, and bfqq may be freed or moved
before bfq_update_insert_stats() dereferences it. q->queue_lock does not
serialize all BFQ state read by the helper: bfqq->entity.parent,
bfqd->in_service_queue, and the group's state flags are protected by
bfqd->lock.

Move both bfq_update_insert_stats() and bfq_update_dispatch_stats() back
under bfqd->lock, and remove q->queue_lock from the helpers. Moving both
together serializes their updates to the shared group flags and start-time
fields. The helpers also read queue-to-group associations protected by
bfqd->lock.

The helpers are only active with CONFIG_BFQ_CGROUP_DEBUG, so the longer
critical sections affect debug-stat configurations only.

Fixes: 24bfd19bb789 ("block, bfq: update blkio stats outside the scheduler lock")
Reported-by: syzbot+1aa50774379f0420d8f9@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=1aa50774379f0420d8f9
Co-developed-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Signed-off-by: Jinning Zhang <25031212117@stu.xidian.edu.cn>
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Haoli Zhang <26031212468@stu.xidian.edu.cn>
---
v3:
 - Move both debug-stat updates under bfqd->lock and remove q->queue_lock.
 - Drop v2's temporary reference-counting approach.

block/bfq-iosched.c | 59 ++++++++++++++---------------------------------------
 1 file changed, 15 insertions(+), 44 deletions(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index b21ddba..1e5516f 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -5244,30 +5244,19 @@ exit:
 }
 
 #ifdef CONFIG_BFQ_CGROUP_DEBUG
-static void bfq_update_dispatch_stats(struct request_queue *q,
+static void bfq_update_dispatch_stats(struct bfq_data *bfqd,
 				      struct request *rq,
 				      struct bfq_queue *in_serv_queue,
 				      bool idle_timer_disabled)
 {
 	struct bfq_queue *bfqq = rq ? RQ_BFQQ(rq) : NULL;
 
+	lockdep_assert_held(&bfqd->lock);
+
 	if (!idle_timer_disabled && !bfqq)
 		return;
 
-	/*
-	 * rq and bfqq are guaranteed to exist until this function
-	 * ends, for the following reasons. First, rq can be
-	 * dispatched to the device, and then can be completed and
-	 * freed, only after this function ends. Second, rq cannot be
-	 * merged (and thus freed because of a merge) any longer,
-	 * because it has already started. Thus rq cannot be freed
-	 * before this function ends, and, since rq has a reference to
-	 * bfqq, the same guarantee holds for bfqq too.
-	 *
-	 * In addition, the following queue lock guarantees that
-	 * bfqq_group(bfqq) exists as well.
-	 */
-	spin_lock_irq(&q->queue_lock);
+	/* bfqd->lock protects the group association and timing state used here. */
 	if (idle_timer_disabled)
 		/*
 		 * Since the idle timer has been disabled,
@@ -5286,10 +5275,9 @@ static void bfq_update_dispatch_stats(struct request_queue *q,
 		bfqg_stats_set_start_empty_time(bfqg);
 		bfqg_stats_update_io_remove(bfqg, rq->cmd_flags);
 	}
-	spin_unlock_irq(&q->queue_lock);
 }
 #else
-static inline void bfq_update_dispatch_stats(struct request_queue *q,
+static inline void bfq_update_dispatch_stats(struct bfq_data *bfqd,
 					     struct request *rq,
 					     struct bfq_queue *in_serv_queue,
 					     bool idle_timer_disabled) {}
@@ -5313,10 +5301,10 @@ static struct request *bfq_dispatch_request(struct blk_mq_hw_ctx *hctx)
 			waiting_rq && !bfq_bfqq_wait_request(in_serv_queue);
 	}
 
+	bfq_update_dispatch_stats(bfqd, rq,
+				  idle_timer_disabled ? in_serv_queue : NULL,
+				  idle_timer_disabled);
 	spin_unlock_irq(&bfqd->lock);
-	bfq_update_dispatch_stats(hctx->queue, rq,
-			idle_timer_disabled ? in_serv_queue : NULL,
-				idle_timer_disabled);
 
 	return rq;
 }
@@ -6201,32 +6189,23 @@ static bool __bfq_insert_request(struct bfq_data *bfqd, struct request *rq)
 }
 
 #ifdef CONFIG_BFQ_CGROUP_DEBUG
-static void bfq_update_insert_stats(struct request_queue *q,
+static void bfq_update_insert_stats(struct bfq_data *bfqd,
 				    struct bfq_queue *bfqq,
 				    bool idle_timer_disabled,
 				    blk_opf_t cmd_flags)
 {
+	lockdep_assert_held(&bfqd->lock);
+
 	if (!bfqq)
 		return;
 
-	/*
-	 * bfqq still exists, because it can disappear only after
-	 * either it is merged with another queue, or the process it
-	 * is associated with exits. But both actions must be taken by
-	 * the same process currently executing this flow of
-	 * instructions.
-	 *
-	 * In addition, the following queue lock guarantees that
-	 * bfqq_group(bfqq) exists as well.
-	 */
-	spin_lock_irq(&q->queue_lock);
+	/* bfqd->lock protects the group association and timing state used here. */
 	bfqg_stats_update_io_add(bfqq_group(bfqq), bfqq, cmd_flags);
 	if (idle_timer_disabled)
 		bfqg_stats_update_idle_time(bfqq_group(bfqq));
-	spin_unlock_irq(&q->queue_lock);
 }
 #else
-static inline void bfq_update_insert_stats(struct request_queue *q,
+static inline void bfq_update_insert_stats(struct bfq_data *bfqd,
 					   struct bfq_queue *bfqq,
 					   bool idle_timer_disabled,
 					   blk_opf_t cmd_flags) {}
@@ -6241,7 +6220,6 @@ static void bfq_insert_request(struct blk_mq_hw_ctx *hctx, struct request *rq,
 	struct bfq_data *bfqd = q->elevator->elevator_data;
 	struct bfq_queue *bfqq;
 	bool idle_timer_disabled = false;
-	blk_opf_t cmd_flags;
 	LIST_HEAD(free);
 
 #ifdef CONFIG_BFQ_GROUP_IOSCHED
@@ -6278,16 +6256,9 @@ static void bfq_insert_request(struct blk_mq_hw_ctx *hctx, struct request *rq,
 		}
 	}
 
-	/*
-	 * Cache cmd_flags before releasing scheduler lock, because rq
-	 * may disappear afterwards (for example, because of a request
-	 * merge).
-	 */
-	cmd_flags = rq->cmd_flags;
+	bfq_update_insert_stats(bfqd, bfqq, idle_timer_disabled,
+				rq->cmd_flags);
 	spin_unlock_irq(&bfqd->lock);
-
-	bfq_update_insert_stats(q, bfqq, idle_timer_disabled,
-				cmd_flags);
 }
 
 static void bfq_insert_requests(struct blk_mq_hw_ctx *hctx,
-- 
2.34.1

