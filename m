Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759847;
	b=np33icdQ1aXd+WeXLtH2Lh/mCUmTTibR5WGpjUFbwd8A7oSAkUgLA5vg9cpXSYkwl3Ap
	 8Ij4puMdYz4/UmemxuK+sKxiBY2XjNnbrlU6NrS3xW35WEEBG1YNbEAlBS9NRDync56Rl
	 1s35kbZvxoNTgrs+dinQC6JfhRUfauDt657T4mSmb3zxfUDsDN32y6eB8uwR1nfcfdjRo
	 MOZR3afnF9ad9f/baTGgSHSV0oxXe3ws+hD86eK2iT8rdmD2UqDebcPDF+v0Q4DbZubLS
	 KC9J3AIHBQNZ5q00dBJRgWQ0NRlqZSjTAkHFIjvZDXN56pB9KHc8xs0tLMH7uJmL8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759847;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cxnPYwokfCmetBp6qtGepPyR/w+7l2/DQwBvaSPfJKI=;
	b=IK3iEUe55wzYS4ebCOLnqt3Mdy+mS/NYyKEeYjZtveDa+j/h9pz0ZUyQB+wY+Ix6hces
	 eWcnA/SrB2vpYNEhw529QkG9VVAUBbekUH+HQK56eqXoD5geJAivWb7JH+xEuYugu9kf8
	 DsOw8Yko9D11sMF+55R5pM2kgyi2Euan2zcnaCcrdxFj7BnkiBDz8GRw8RV6oqSEsC+oK
	 R0yNdpHuBtzXNaSG7il2Tg95ZJfRFSddcm4Ah8vm0wYd3xJSWthSRNZuZvpFrHgiCjsWI
	 Ex8n7nmFJQknvpdjfl9aNWviAV192WW8cCnxqZNsKEQzj4E5uZPtWvuJllJ9nr2wXkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58A89606A31A;
	Sun, 20 Dec 2026 09:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=cxnPYwokfCmetBp6qtGepPyR/w+7l2/DQw
	BvaSPfJKI=; b=sd43kc4TzxF+VLKv7shKEvmCL5hE254PPXj1Z5Y1nwJWT+aF4Y
	oDZKSKLnU75J7Fq9sIvVEYTuiZzCrZwy9zYyASwk0Kd2AoK1OsbXIgpU7Snvyo8r
	alLaUfqnQeKcYCWwNH6V1wezMZhImO283dX6wRBkhle0qIDGfr1XIhxbY=
Received: from LAPTOP-FRMFRHCN.localdomain (unknown [240e:454:8411:2942:dd9e:c55e:2993:583e])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkBGzP5Aoydrz3sLAA--.3364S2;
	Sun, 20 Dec 2026 17:43:30 +0800 (CST)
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
Subject: [PATCH v4] block, bfq: serialize debug stats with scheduler lock
Date: Sun, 20 Dec 2026 17:43:26 +0800
Message-Id: <20261220094326.940983-1-26031212468@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218083910.590780-1-26031212468@stu.xidian.edu.cn>
References: <20261218083910.590780-1-26031212468@stu.xidian.edu.cn>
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
X-CM-TRANSID:BrQMCkBGzP5Aoydrz3sLAA--.3364S2
X-Coremail-Antispam: 1UD129KBjvJXoW3XF4rtr1rZr15CFWrWF1xXwb_yoWxAry5pa
	9xKa1Iyw40qr1Yga48Jw4UX3y3Kr4fC3srtrZ7K3y8JFs7trn5XF1ktr18ZFWfur95urnr
	XF1DtrWkuw42vaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBI14x267AKxVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0
	rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK02
	1l84ACjcxK6xIIjxv20xvE14v26r1I6r4UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4j
	6F4UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_Gr
	1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40E
	FcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr
	0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4x0x7Aq67IIx4CEVc8v
	x2IErcIFxwACI402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCF04k20x
	vY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7VUbQVy7UUUUU==
X-CM-SenderInfo: yswqjiasrskluy6v33wo0lvxldqovvfxof0/1tbiAgUNEWsmmuFSBQAAs6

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
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
---
v4:
 - Remove the stale lifetime comment in bfq_update_dispatch_stats(), as
   requested by Bart.

 block/bfq-iosched.c | 68 ++++++++++++-----------------------------------------
 1 file changed, 15 insertions(+), 53 deletions(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index b21ddba..f2ffc06 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -5244,40 +5244,20 @@ exit:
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
-		/*
-		 * Since the idle timer has been disabled,
-		 * in_serv_queue contained some request when
-		 * __bfq_dispatch_request was invoked above, which
-		 * implies that rq was picked exactly from
-		 * in_serv_queue. Thus in_serv_queue == bfqq, and is
-		 * therefore guaranteed to exist because of the above
-		 * arguments.
-		 */
 		bfqg_stats_update_idle_time(bfqq_group(in_serv_queue));
 	if (bfqq) {
 		struct bfq_group *bfqg = bfqq_group(bfqq);
@@ -5286,10 +5266,9 @@ static void bfq_update_dispatch_stats(struct request_queue *q,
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
@@ -5313,10 +5292,10 @@ static struct request *bfq_dispatch_request(struct blk_mq_hw_ctx *hctx)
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
@@ -6201,32 +6180,23 @@ static bool __bfq_insert_request(struct bfq_data *bfqd, struct request *rq)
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
@@ -6241,7 +6211,6 @@ static void bfq_insert_request(struct blk_mq_hw_ctx *hctx, struct request *rq,
 	struct bfq_data *bfqd = q->elevator->elevator_data;
 	struct bfq_queue *bfqq;
 	bool idle_timer_disabled = false;
-	blk_opf_t cmd_flags;
 	LIST_HEAD(free);
 
 #ifdef CONFIG_BFQ_GROUP_IOSCHED
@@ -6278,16 +6247,9 @@ static void bfq_insert_request(struct blk_mq_hw_ctx *hctx, struct request *rq,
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

