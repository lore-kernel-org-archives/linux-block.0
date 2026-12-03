Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263267;
	b=fw7aYZLgcBiMXdutxhGR7FoADMx102EdlvzlFBOXMts6KvTSdj9K4KLfIMSNqqkS0BRZ
	 cvMG8wadqtlNALJC47r0Yd480OBSRToS8hYDBFW7JaR4TLJWDebr0e+LrHrP0SLuyurlD
	 gCPt5jaFuHuUO/O+5q2tCf53UiqNeU72/MYglIYiOTERC3mIHudm7pjkgqIyndEqCLH3O
	 8e6NRmikwqKrOnvhUu105xFtz+Fp0Fp1LSY/j1mkURLWqgCJxN/9IYR00YPFwI1gzQn+Y
	 uFOCcV8+T3oUGmWYpK+w+KYZzTggZ7G6LEX/5Cey8sCiK009/Hu05snAZRotmAbkzYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=djg8MbOvl/UmmZjLrPO6+vGf9dXrb0E9vD3ka6kI9xA=;
	b=tojeEbqtaC6acJMERJS9fBqETgwOO9OYGouarNItVq4pIhibZfQ7a4H7O6ZTk8joCKrZ
	 2rLxc69THN4YvVyg/TXo92jh1kBe6mIacAKQ5dqKOveQu2cCtJRU46KwDyplmnwJ6edRf
	 ZS72IGP9Mgigs30/JyaI05JY9jHA7h2EdqcZpvxmc9GH2K6h3honUgoal6NMFRhv+iDlM
	 u+6l+rIgZCpZeAb7R83vaLrrWqrpj1aIyOHFDDy9qnn+Uky0S+gVssfyP25NpK1/OSdGX
	 R5swROyIMjc5gvSUsTgMOitl+hxrVtboZenKfuDpbnzsR/BI7lhXKDQr9vSPmKKBcuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sBfN8XDO;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15E1606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C15E1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=sBfN8XDO
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXL3VYZzlfl7R;
	Thu,  3 Dec 2026 02:01:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263259; x=1798855260; bh=djg8M
	bOvl/UmmZjLrPO6+vGf9dXrb0E9vD3ka6kI9xA=; b=sBfN8XDON99AYbK1A9xm6
	PQolv43B5CHFh1GvNIIEQpLkwDRhSKJqvW1/GXbsig7cZXOoMWM3c7aYTmjNwx8I
	8TP9Yvd0U3S4JBYxaUOisdEmPd0fJjSfcSfp7GTZBj6q2Vz3eFdU/iPyuLfw+Zl8
	DjHkmDwMIBU70QPrBGGOKg/NwreDiBwdGyJ4WP4sHp+MqWDXj/EF6DmhYNRnY/OC
	3BgHRmMCfw4ZykVjOHDt8FjI5oQ/mBFwFAZOzFN7mXpzKiQrhxne3sa7ona6vxRj
	0M2D28SGXDQWp14Hp0qJ4tKevCTmHBw3xIiQtryOfZn4fBIidetvJGJzDa1+xHod
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 3M-xKlv4UjIt; Thu,  3 Dec 2026 02:00:59 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXB4y7mzlfvqC;
	Thu,  3 Dec 2026 02:00:58 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Tejun Heo <tj@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Yu Kuai <yukuai@fygo.io>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 11/52] block, bfq: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:34 -0800
Message-ID: <6610c98c419adc0a8af50433a5f9cf034864177a.1796261587.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796261587.git.bvanassche@acm.org>
References: <cover.1796261587.git.bvanassche@acm.org>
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

Annotate the BFQ functions that are called with bfqd->lock held with
__must_hold(&bfqd->lock):
- bfq_schedule_dispatch(), bfq_put_async_queues(),
  bfq_end_wr_async_queues(), bfq_bfqq_move() and
  bfq_bic_update_cgroup(). Annotate the declarations in bfq-iosched.h,
  the definitions and the !CONFIG_BFQ_GROUP_IOSCHED stubs where
  present.
- bfq_exit_bfqq(), bfq_exit_icq_bfqq(), bfq_init_rq(),
  bfq_completed_request() and __bfq_put_async_bfqq().
- bfq_sync_bfqq_move(), __bfq_bic_change_cgroup(),
  bfq_reparent_leaf_entity() and bfq_reparent_active_queues().

Many other BFQ functions are not annotated because the BFQ code obtains
the bfqd->lock pointer via several different paths and because Clang
cannot determine that these paths refer to the same spinlock.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/bfq-cgroup.c  | 12 +++++++++++-
 block/bfq-iosched.c | 11 ++++++++++-
 block/bfq-iosched.h | 15 ++++++++++-----
 3 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/block/bfq-cgroup.c b/block/bfq-cgroup.c
index 811df3a5216b..d471221453fe 100644
--- a/block/bfq-cgroup.c
+++ b/block/bfq-cgroup.c
@@ -642,6 +642,7 @@ struct bfq_group *bfq_bio_bfqg(struct bfq_data *bfqd,=
 struct bio *bio)
  */
 void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
 		   struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock)
 {
 	struct bfq_entity *entity =3D &bfqq->entity;
 	struct bfq_group *old_parent =3D bfqq_group(bfqq);
@@ -713,6 +714,7 @@ static void bfq_sync_bfqq_move(struct bfq_data *bfqd,
 			       struct bfq_io_cq *bic,
 			       struct bfq_group *bfqg,
 			       unsigned int act_idx)
+	__must_hold(&bfqd->lock)
 {
 	struct bfq_queue *bfqq;
=20
@@ -761,6 +763,7 @@ static void bfq_sync_bfqq_move(struct bfq_data *bfqd,
 static void __bfq_bic_change_cgroup(struct bfq_data *bfqd,
 				    struct bfq_io_cq *bic,
 				    struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock)
 {
 	unsigned int act_idx;
=20
@@ -781,6 +784,7 @@ static void __bfq_bic_change_cgroup(struct bfq_data *=
bfqd,
=20
 void bfq_bic_update_cgroup(struct bfq_data *bfqd, struct bfq_io_cq *bic,
 			   struct bio *bio)
+	__must_hold(&bfqd->lock)
 {
 	struct bfq_group *bfqg =3D bfq_bio_bfqg(bfqd, bio);
 	uint64_t serial_nr;
@@ -825,6 +829,7 @@ static void bfq_flush_idle_tree(struct bfq_service_tr=
ee *st)
 static void bfq_reparent_leaf_entity(struct bfq_data *bfqd,
 				     struct bfq_entity *entity,
 				     int ioprio_class)
+	__must_hold(&bfqd->lock)
 {
 	struct bfq_queue *bfqq;
 	struct bfq_entity *child_entity =3D entity;
@@ -856,6 +861,7 @@ static void bfq_reparent_active_queues(struct bfq_dat=
a *bfqd,
 				       struct bfq_group *bfqg,
 				       struct bfq_service_tree *st,
 				       int ioprio_class)
+	__must_hold(&bfqd->lock)
 {
 	struct rb_root *active =3D &st->active;
 	struct bfq_entity *entity;
@@ -1415,7 +1421,10 @@ struct cftype bfq_blkg_files[] =3D {
 #else	/* CONFIG_BFQ_GROUP_IOSCHED */
=20
 void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
-		   struct bfq_group *bfqg) {}
+		   struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock)
+{
+}
=20
 void bfq_init_entity(struct bfq_entity *entity, struct bfq_group *bfqg)
 {
@@ -1432,6 +1441,7 @@ void bfq_init_entity(struct bfq_entity *entity, str=
uct bfq_group *bfqg)
=20
 void bfq_bic_update_cgroup(struct bfq_data *bfqd, struct bfq_io_cq *bic,
 			   struct bio *bio)
+	__must_hold(&bfqd->lock)
 {
 }
=20
diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index 6d88d1350b30..9f9d0ac3ebcd 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -465,6 +465,7 @@ static struct bfq_io_cq *bfq_bic_lookup(struct reques=
t_queue *q)
  * driver that will restart queueing.
  */
 void bfq_schedule_dispatch(struct bfq_data *bfqd)
+	__must_hold(&bfqd->lock)
 {
 	lockdep_assert_held(&bfqd->lock);
=20
@@ -2627,6 +2628,7 @@ static void bfq_bfqq_end_wr(struct bfq_queue *bfqq)
=20
 void bfq_end_wr_async_queues(struct bfq_data *bfqd,
 			     struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock)
 {
 	int i, j, k;
=20
@@ -5433,6 +5435,7 @@ void bfq_put_cooperator(struct bfq_queue *bfqq)
 }
=20
 static void bfq_exit_bfqq(struct bfq_data *bfqd, struct bfq_queue *bfqq)
+	__must_hold(&bfqd->lock)
 {
 	if (bfqq =3D=3D bfqd->in_service_queue) {
 		__bfq_bfqq_expire(bfqd, bfqq, BFQQE_BUDGET_TIMEOUT);
@@ -5448,6 +5451,7 @@ static void bfq_exit_bfqq(struct bfq_data *bfqd, st=
ruct bfq_queue *bfqq)
=20
 static void bfq_exit_icq_bfqq(struct bfq_data *bfqd, struct bfq_io_cq *b=
ic,
 			      bool is_sync, unsigned int actuator_idx)
+	__must_hold(&bfqd->lock)
 {
 	struct bfq_queue *bfqq =3D bic_to_bfqq(bic, is_sync, actuator_idx);
=20
@@ -6212,7 +6216,8 @@ static inline void bfq_update_insert_stats(struct r=
equest_queue *q,
 					   blk_opf_t cmd_flags) {}
 #endif /* CONFIG_BFQ_CGROUP_DEBUG */
=20
-static struct bfq_queue *bfq_init_rq(struct bfq_data *bfqd, struct reque=
st *rq);
+static struct bfq_queue *bfq_init_rq(struct bfq_data *bfqd, struct reque=
st *rq)
+	__must_hold(&bfqd->lock);
=20
 static void bfq_insert_request(struct blk_mq_hw_ctx *hctx, struct reques=
t *rq,
 			       blk_insert_t flags)
@@ -6325,6 +6330,7 @@ static void bfq_update_hw_tag(struct bfq_data *bfqd=
)
 }
=20
 static void bfq_completed_request(struct bfq_queue *bfqq, struct bfq_dat=
a *bfqd)
+	__must_hold(&bfqd->lock)
 {
 	u64 now_ns;
 	u32 delta_us;
@@ -6906,6 +6912,7 @@ static struct bfq_queue *bfq_get_bfqq_handle_split(=
struct bfq_data *bfqd,
  * these preparation operations when rq is finally inserted or merged.
  */
 static struct bfq_queue *bfq_init_rq(struct bfq_data *bfqd, struct reque=
st *rq)
+	__must_hold(&bfqd->lock)
 {
 	struct bio *bio =3D rq->bio;
 	struct bfq_io_cq *bic;
@@ -7051,6 +7058,7 @@ static enum hrtimer_restart bfq_idle_slice_timer(st=
ruct hrtimer *timer)
=20
 static void __bfq_put_async_bfqq(struct bfq_data *bfqd,
 				 struct bfq_queue **bfqq_ptr)
+	__must_hold(&bfqd->lock)
 {
 	struct bfq_queue *bfqq =3D *bfqq_ptr;
=20
@@ -7072,6 +7080,7 @@ static void __bfq_put_async_bfqq(struct bfq_data *b=
fqd,
  * exist for sure until all the requests on a device are gone).
  */
 void bfq_put_async_queues(struct bfq_data *bfqd, struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock)
 {
 	int i, j, k;
=20
diff --git a/block/bfq-iosched.h b/block/bfq-iosched.h
index 91adf1a31599..64f09e1ec8b2 100644
--- a/block/bfq-iosched.h
+++ b/block/bfq-iosched.h
@@ -1053,10 +1053,13 @@ void bfq_bfqq_expire(struct bfq_data *bfqd, struc=
t bfq_queue *bfqq,
 		     bool compensate, enum bfqq_expiration reason);
 void bfq_put_queue(struct bfq_queue *bfqq);
 void bfq_put_cooperator(struct bfq_queue *bfqq);
-void bfq_end_wr_async_queues(struct bfq_data *bfqd, struct bfq_group *bf=
qg);
+void bfq_end_wr_async_queues(struct bfq_data *bfqd, struct bfq_group *bf=
qg)
+	__must_hold(&bfqd->lock);
 void bfq_release_process_ref(struct bfq_data *bfqd, struct bfq_queue *bf=
qq);
-void bfq_schedule_dispatch(struct bfq_data *bfqd);
-void bfq_put_async_queues(struct bfq_data *bfqd, struct bfq_group *bfqg)=
;
+void bfq_schedule_dispatch(struct bfq_data *bfqd)
+	__must_hold(&bfqd->lock);
+void bfq_put_async_queues(struct bfq_data *bfqd, struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock);
=20
 /* ------------ end of main algorithm interface -------------- */
=20
@@ -1070,7 +1073,8 @@ void bfqg_stats_update_completion(struct bfq_group =
*bfqg, u64 start_time_ns,
 void bfqg_stats_update_dequeue(struct bfq_group *bfqg);
 void bfqg_stats_set_start_idle_time(struct bfq_group *bfqg);
 void bfq_bfqq_move(struct bfq_data *bfqd, struct bfq_queue *bfqq,
-		   struct bfq_group *bfqg);
+		   struct bfq_group *bfqg)
+	__must_hold(&bfqd->lock);
=20
 #ifdef CONFIG_BFQ_CGROUP_DEBUG
 void bfqg_stats_update_io_add(struct bfq_group *bfqg, struct bfq_queue *=
bfqq,
@@ -1082,7 +1086,8 @@ void bfqg_stats_update_avg_queue_size(struct bfq_gr=
oup *bfqg);
=20
 void bfq_init_entity(struct bfq_entity *entity, struct bfq_group *bfqg);
 void bfq_bic_update_cgroup(struct bfq_data *bfqd, struct bfq_io_cq *bic,
-			   struct bio *bio);
+			   struct bio *bio)
+	__must_hold(&bfqd->lock);
 void bfq_end_wr_async(struct bfq_data *bfqd);
 struct bfq_group *bfq_bio_bfqg(struct bfq_data *bfqd, struct bio *bio);
 struct blkcg_gq *bfqg_to_blkg(struct bfq_group *bfqg);
