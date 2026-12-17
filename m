Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797540856;
	b=rlVqfo510kx7G6UIHtms6XLkZuuh5vfvpPn87SG3jBN2v8qjEVRHuxMbwrcMzNg41fjz
	 B1WWmpIDHzLUjs2WwhU0n8Vm43cgMuC5fPJYizBaCq/Mk87YFwZKfOG4vwpTrihmQtEiZ
	 ZD+Izh8B+sc20TUiuWNR4rkzNne7jTjdo0Qkm2DJaPrFjWOtWM50tsNWRUC5BhBp81qbU
	 RjMP1V+sx6i51/tYPLMQkgZ8AZOAmEFaU+jOIgZZaOdOjiE6pqyQNEhICnau4U6H+oR+7
	 eFPaYVOUxdqjH5BXwpJw1doYaJzNdIy1A/epghp7AJ7z6Cu+KB4Qv7FPb9Cy492eh3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797540856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=TYjO3o5EpaDwpzAsQUNYQuN60p/q2pRItF5zFI6q670=;
	b=h5YP3jLXWlmKVMPgcUU25wtUteNeM49ZhBoGXsNYZiwdUHmUk1i+kfZXUeV2XsDeL1eS
	 CDOQcVBNF+b38NKMja35CY9JapVWBpK5/IHv1wFSWECu1BbOommNCTpchzC7BdR3VMMip
	 Mu8sQz7hGG/BPjMjzO/lR8o9+H1pMj0jVXBkvJC4Uz10AHU/eFQ7UIIlr2Pt0osZMvZ+3
	 fG8Hdield/SkhTMJzUqK4gXBx7dwX/BK641FZNcLBDuEQPBCTjMQSxGYgLik68n0eNSTV
	 KUn/HxXKoW/f5JP5TatUaw2gMkAXhD/hzjs+uR4DWdyuHzNsi7TEU/uc+gux167PfbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uY7JdIP+;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0E6606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:54:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0E6606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=uY7JdIP+
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jr31M2wLlzlffvH;
	Thu, 17 Dec 2026 20:54:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1797540844; x=1800132845; bh=TYjO3
	o5EpaDwpzAsQUNYQuN60p/q2pRItF5zFI6q670=; b=uY7JdIP+B1+Q9DQQVJYas
	TgzNejSFRDkxdCBuCGbGu+ijmg7d9yHQdlPAmofYlK0jyG/eRlb2Qs7Ub7KJbkBW
	TNdi4GeOyrIbk0ulsB8U8jxCeXiVpzC5w5QIRdP7BEkn35nj2Mp1t+RgZ/nN9OPR
	TZ3bNGct1PBi/7HNSgeXP63t3VAfbPR8GGCpKm1P1VE1S75SPk6ea1BYHUs/2Bqr
	aaHqFgHx902rqn6wUQZ7qhnHwCzXhv5rx9/uEwGgiOJ4UniGl3eKDNDm2JoGMDkk
	71VMHPzM6hbtjw6KorzwCYalvXwr1UHICnxcLTvHLWPEB2jXYcyJDFHRG7xrZ3r2
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id d3Azag9m5p5f; Thu, 17 Dec 2026 20:54:04 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jr31152Rbzlfcpr;
	Thu, 17 Dec 2026 20:53:57 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Tejun Heo <tj@kernel.org>,
	Christoph Hellwig <hch@infradead.org>,
	John Garry <john.garry@linux.dev>,
	Bart Van Assche <bvanassche@acm.org>,
	Josef Bacik <josef@bacik.io>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Ming Lei <ming.lei@redhat.com>
Subject: [PATCH 7/8] blk-throttle: Move throtl_data from request_queue to gendisk
Date: Thu, 17 Dec 2026 12:53:19 -0800
Message-ID: <16c8f5d40683d09a92c0d2304aa26f3fccf93f8f.1797540420.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
In-Reply-To: <cover.1797540420.git.bvanassche@acm.org>
References: <cover.1797540420.git.bvanassche@acm.org>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

blk-throttle policy initialization and teardown are bound to struct
gendisk (blk_throtl_init(), blk_throtl_cancel_bios(), and
blk_throtl_exit()), yet throtl_data was stored on struct request_queue.
When a request_queue is shared across disk rebind (e.g., SCSI sd/sr)
while an opener still holds a reference to the old gendisk, two disks
can have overlapping lifetimes on the same request_queue, causing
disk->queue->td to collide.  Moreover, blk_throtl_exit() freed q->td
without clearing it to NULL, leaving a dangling pointer across rebind.

Move struct throtl_data *td from struct request_queue to struct gendisk,
replace td->queue with td->disk, pass struct gendisk * to
blk_throtl_activated() and throtl_shutdown_wq(), clear disk->td to NULL
with WRITE_ONCE() under q->queue_lock before freeing it in
blk_throtl_exit(), bail out of throtl_pending_timer_fn() if !disk->td
(including across shared-queue rebind), and fail any bio in
blk_throtl_dispatch_work_fn() if GD_DEAD is set on td->disk.

Fixes: 1059699f87eb ("block: move blkcg initialization/destroy into disk =
allocation/release handler")
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-throttle.c   | 65 ++++++++++++++++++++++++------------------
 block/blk-throttle.h   | 14 ++++-----
 include/linux/blkdev.h |  9 +++---
 3 files changed, 50 insertions(+), 38 deletions(-)

diff --git a/block/blk-throttle.c b/block/blk-throttle.c
index af183dd74e0d..018cb31a988d 100644
--- a/block/blk-throttle.c
+++ b/block/blk-throttle.c
@@ -33,7 +33,7 @@ struct throtl_data
 	/* service tree for active throtl groups */
 	struct throtl_service_queue service_queue;
=20
-	struct request_queue *queue;
+	struct gendisk *disk;
=20
 	/* Total Number of queued bios on READ and WRITE lists */
 	unsigned int nr_queued[2];
@@ -115,13 +115,14 @@ static unsigned int tg_iops_limit(struct throtl_grp=
 *tg, int rw)
 	struct throtl_data *__td =3D sq_to_td((sq));			\
 									\
 	(void)__td;							\
-	if (likely(!blk_trace_note_message_enabled(__td->queue)))	\
+	if (likely(!blk_trace_note_message_enabled(__td->disk->queue)))	\
 		break;							\
 	if ((__tg)) {							\
-		blk_add_cgroup_trace_msg(__td->queue,			\
+		blk_add_cgroup_trace_msg(__td->disk->queue,		\
 			&tg_to_blkg(__tg)->blkcg->css, "throtl " fmt, ##args);\
 	} else {							\
-		blk_add_trace_msg(__td->queue, "throtl " fmt, ##args);	\
+		blk_add_trace_msg(__td->disk->queue,			\
+				  "throtl " fmt, ##args);		\
 	}								\
 } while (0)
=20
@@ -300,7 +301,7 @@ static void throtl_pd_init(struct blkg_policy_data *p=
d)
 {
 	struct throtl_grp *tg =3D pd_to_tg(pd);
 	struct blkcg_gq *blkg =3D tg_to_blkg(tg);
-	struct throtl_data *td =3D blkg->q->td;
+	struct throtl_data *td =3D blkg->disk->td;
 	struct throtl_service_queue *sq =3D &tg->service_queue;
=20
 	/*
@@ -1133,19 +1134,21 @@ static void throtl_pending_timer_fn(struct timer_=
list *t)
 	struct throtl_grp *tg =3D sq_to_tg(sq);
 	struct throtl_data *td =3D sq_to_td(sq);
 	struct throtl_service_queue *parent_sq;
+	struct gendisk *disk;
 	struct request_queue *q;
 	bool dispatched;
 	int ret;
=20
-	/* throtl_data may be gone, so figure out request queue by blkg */
+	/* throtl_data may be gone, so figure out gendisk by blkg */
 	if (tg)
-		q =3D tg->pd.blkg->q;
+		disk =3D tg->pd.blkg->disk;
 	else
-		q =3D td->queue;
+		disk =3D td->disk;
+	q =3D disk->queue;
=20
 	spin_lock_irq(&q->queue_lock);
=20
-	if (!q->root_blkg)
+	if (!disk->td || !q->root_blkg)
 		goto out_unlock;
=20
 again:
@@ -1172,7 +1175,7 @@ static void throtl_pending_timer_fn(struct timer_li=
st *t)
 		spin_unlock_irq(&q->queue_lock);
 		cpu_relax();
 		spin_lock_irq(&q->queue_lock);
-		if (!q->root_blkg)
+		if (!disk->td || !q->root_blkg)
 			goto out_unlock;
 	}
=20
@@ -1212,7 +1215,8 @@ static void blk_throtl_dispatch_work_fn(struct work=
_struct *work)
 	struct throtl_data *td =3D container_of(work, struct throtl_data,
 					      dispatch_work);
 	struct throtl_service_queue *td_sq =3D &td->service_queue;
-	struct request_queue *q =3D td->queue;
+	struct gendisk *disk =3D td->disk;
+	struct request_queue *q =3D disk->queue;
 	struct bio_list bio_list_on_stack;
 	struct bio *bio;
 	struct blk_plug plug;
@@ -1228,8 +1232,12 @@ static void blk_throtl_dispatch_work_fn(struct wor=
k_struct *work)
=20
 	if (!bio_list_empty(&bio_list_on_stack)) {
 		blk_start_plug(&plug);
-		while ((bio =3D bio_list_pop(&bio_list_on_stack)))
-			submit_bio_noacct_nocheck(bio, false);
+		while ((bio =3D bio_list_pop(&bio_list_on_stack))) {
+			if (unlikely(test_bit(GD_DEAD, &disk->state)))
+				bio_io_error(bio);
+			else
+				submit_bio_noacct_nocheck(bio, false);
+		}
 		blk_finish_plug(&plug);
 	}
 }
@@ -1290,7 +1298,7 @@ static void tg_conf_updated(struct throtl_grp *tg, =
bool global)
 	 * blk-throttle.
 	 */
 	blkg_for_each_descendant_pre(blkg, pos_css,
-			global ? tg->td->queue->root_blkg : tg_to_blkg(tg)) {
+			global ? tg->td->disk->queue->root_blkg : tg_to_blkg(tg)) {
 		struct throtl_grp *this_tg =3D blkg_to_tg(blkg);
=20
 		tg_update_has_rules(this_tg);
@@ -1336,13 +1344,13 @@ static int blk_throtl_init(struct gendisk *disk, =
struct request_queue *q)
 	memflags =3D blk_mq_freeze_queue(disk->queue);
 	blk_mq_quiesce_queue(disk->queue);
=20
-	td->queue =3D q;
-	WRITE_ONCE(q->td, td);
+	td->disk =3D disk;
+	WRITE_ONCE(disk->td, td);
=20
 	/* activate policy, blk_throtl_activated() will return true */
 	ret =3D blkcg_activate_policy(disk, &blkcg_policy_throtl);
 	if (ret) {
-		WRITE_ONCE(q->td, NULL);
+		WRITE_ONCE(disk->td, NULL);
 		kfree(td);
 	}
=20
@@ -1368,7 +1376,7 @@ static ssize_t tg_set_conf(struct kernfs_open_file =
*of,
 	if (ret)
 		return ret;
=20
-	if (!blk_throtl_activated(ctx.bdev->bd_queue)) {
+	if (!blk_throtl_activated(ctx.bdev->bd_disk)) {
 		ret =3D blk_throtl_init(ctx.bdev->bd_disk, ctx.bdev->bd_queue);
 		if (ret)
 			goto close_bdev;
@@ -1554,7 +1562,7 @@ static ssize_t tg_set_limit(struct kernfs_open_file=
 *of,
 	if (ret)
 		return ret;
=20
-	if (!blk_throtl_activated(ctx.bdev->bd_queue)) {
+	if (!blk_throtl_activated(ctx.bdev->bd_disk)) {
 		ret =3D blk_throtl_init(ctx.bdev->bd_disk, ctx.bdev->bd_queue);
 		if (ret)
 			goto close_bdev;
@@ -1631,9 +1639,9 @@ static struct cftype throtl_files[] =3D {
 	{ }	/* terminate */
 };
=20
-static void throtl_shutdown_wq(struct request_queue *q)
+static void throtl_shutdown_wq(struct gendisk *disk)
 {
-	struct throtl_data *td =3D q->td;
+	struct throtl_data *td =3D disk->td;
=20
 	cancel_work_sync(&td->dispatch_work);
 }
@@ -1752,7 +1760,7 @@ void blk_throtl_cancel_bios(struct gendisk *disk)
 	struct bio_list cancel_bios[2] =3D { };
 	int rw;
=20
-	if (!blk_throtl_activated(q))
+	if (!blk_throtl_activated(disk))
 		return;
=20
 	spin_lock_irq(&q->queue_lock);
@@ -1907,18 +1915,21 @@ bool __blk_throtl_bio(struct bio *bio)
=20
 void blk_throtl_exit(struct gendisk *disk)
 {
-	struct request_queue *q =3D disk->queue;
+	struct throtl_data *td =3D disk->td;
=20
 	/*
 	 * blkg_destroy_all() already deactivate throtl policy, just check and
 	 * free throtl data.
 	 */
-	if (!q->td)
+	if (!td)
 		return;
=20
-	timer_delete_sync(&q->td->service_queue.pending_timer);
-	throtl_shutdown_wq(q);
-	kfree(q->td);
+	timer_delete_sync(&td->service_queue.pending_timer);
+	throtl_shutdown_wq(disk);
+	spin_lock_irq(&disk->queue->queue_lock);
+	WRITE_ONCE(disk->td, NULL);
+	spin_unlock_irq(&disk->queue->queue_lock);
+	kfree(td);
 }
=20
 static int __init throtl_init(void)
diff --git a/block/blk-throttle.h b/block/blk-throttle.h
index f9880999d13a..9c98c86cf07d 100644
--- a/block/blk-throttle.h
+++ b/block/blk-throttle.h
@@ -152,16 +152,16 @@ void blk_throtl_exit(struct gendisk *disk);
 bool __blk_throtl_bio(struct bio *bio);
 void blk_throtl_cancel_bios(struct gendisk *disk);
=20
-static inline bool blk_throtl_activated(struct request_queue *q)
+static inline bool blk_throtl_activated(struct gendisk *disk)
 {
 	/*
-	 * q->td guarantees that the blk-throttle module is already loaded,
+	 * disk->td guarantees that the blk-throttle module is already loaded,
 	 * and the plid of blk-throttle is assigned.
 	 * blkcg_policy_enabled() guarantees that the policy is activated
-	 * in the request_queue.
+	 * on the gendisk.
 	 */
-	return READ_ONCE(q->td) &&
-		blkcg_policy_enabled(q, &blkcg_policy_throtl);
+	return READ_ONCE(disk->td) &&
+		blkcg_policy_enabled(disk->queue, &blkcg_policy_throtl);
 }
=20
 static inline bool blk_should_throtl(struct bio *bio)
@@ -169,7 +169,7 @@ static inline bool blk_should_throtl(struct bio *bio)
 	struct throtl_grp *tg;
 	int rw =3D bio_data_dir(bio);
=20
-	if (!blk_throtl_activated(bio->bi_bdev->bd_queue))
+	if (!blk_throtl_activated(bio->bi_bdev->bd_disk))
 		return false;
=20
 	tg =3D blkg_to_tg(bio_blkg(bio));
@@ -196,7 +196,7 @@ static inline bool blk_throtl_bio(struct bio *bio)
 {
 	/*
 	 * block throttling takes effect if the policy is activated
-	 * in the bio's request_queue.
+	 * on the bio's gendisk.
 	 */
 	if (!blk_should_throtl(bio))
 		return false;
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index f14aa97211ee..6ef9f2c13f69 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -35,6 +35,7 @@ struct blk_trace;
 struct request;
 struct sg_io_hdr;
 struct blkcg_gq;
+struct throtl_data;
 struct blk_flush_queue;
 struct kiocb;
 struct pr_ops;
@@ -239,6 +240,10 @@ struct gendisk {
 	struct list_head	error_injection_list;
 #endif
=20
+#ifdef CONFIG_BLK_DEV_THROTTLING
+	/* Throttle data */
+	struct throtl_data *td;
+#endif
 	struct mutex rqos_state_mutex;	/* rqos state change mutex */
 };
=20
@@ -633,10 +638,6 @@ struct request_queue {
=20
 	int			mq_freeze_depth;
=20
-#ifdef CONFIG_BLK_DEV_THROTTLING
-	/* Throttle data */
-	struct throtl_data *td;
-#endif
 	struct rcu_head		rcu_head;
 #ifdef CONFIG_LOCKDEP
 	struct task_struct	*mq_freeze_owner;
