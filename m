Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042625;
	b=WaZPOGJL3FnaDUUe22vvnmxGWfFXUzGaIc/CZlDlsZfdxPRUWDF6P6tzySroBS9egpJ+
	 zME5wV5rvHO6qZUIWmJqwVhxUP+vhWaSbqGXDHxu2DXDRg1bSWD3Bk68EZcVZRbzuM94a
	 ByglIB46Sauy2K8FXIg8NvaCj2yqnaWjSSK88CvTMww3Ki1S9VYpKtXnke83812+bHuOt
	 P77L2mLNVyXZrgxLtwr7vuZUIAvmP57r+bn8cYSV5KuZEMq7fXaX7RxLJzvWFQ+xWo1eV
	 DIN2bIfMRc/vHnSITCtXklRjhbaQ0wRh6UGPMt9Ew3O+wtQAP3E54r+aGExfgKZSVGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042625;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZbvtMnUOvHygiMY5P/4UcIDVNG0Y1I/DPNNwnIZNaZY=;
	b=FnKINtXrvdk1sTRjb3TEuIrk3SZYvnb3vCj9bmKjzr+gUrSna4158HB7MXc6Naqh9Fck
	 Uu0kdJCfuUaqQLB1mypfSb2eHND2fXw7S8NzY5NIPmdsIJ3WwRT70d5Q/AMbjHI7c40k+
	 ZbiiPOub9jSC2s1gx6g6869EGHHclMPwisajNiCuqSOC/VlQ8PXj2WyhMkf7/B9fltOQw
	 UMCJ+5CgMfiup5/FQCmRomHU7DJvbSoF4fuvGM6HJOwiffE3fZDFKfWuACm9C8ygCOc5W
	 4YFFR9E/Q2NBjKY1MCk6KLDNBFdUuaXZjTNreQora8HJGxlTZ3J/kaPAFupiUj6C6gg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNlm5fvK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C6D0606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 16:17:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNlm5fvK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798042625;
	b=3duwg0rbvyQX1qpt+Got5qHTk58MiH2b4Zqwc4M//0NmDYybstKaFWLjXdZuNj7YD6OA
	 oPjWmOwZHMYkp1xEA77TINJ7hiQ2xaO/3b2taFKF2uhgDtQiQAeB4RDmYR7pydXCcxUGi
	 //7thkwH5fSuvUdvnNXC3jGCmFvWBbZuNo7YwTCam2gSlA5OOIB1l7DWkJNPJ4TYw8xli
	 kFFflmPfDTD/zLKwH6CyLLNH1S3MF9PWypf01BTAekji+IO3gKviLm2Mzg9is++NVR40l
	 6QPKyJav0Dei/0grdBjVLKm6AnHYqrvMauG8Vp1JWTyYigNzQeBRAfQ/35Y7d0tNNjg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798042625;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZbvtMnUOvHygiMY5P/4UcIDVNG0Y1I/DPNNwnIZNaZY=;
	b=jPiDG198XnalE3RCz2ys5Nk0GsPqTPFSmIbSMF1cJAoo5MGisFPmGnJv0Twjd3mecHwA
	 cZsCAt8hgLyWjkWZMge9gecGrH7w+hYhAA+2RWTA0/b6nvPIx6Qe0bKgdfv6GDftE8TjK
	 c1tzdIwR4mUiuw+PFdEeT53/RLozi99gZNVR8puilw7Mi6XBvdVb+uoszpaat/uz97H1Z
	 1YEJq8Si5Ig0Z3A1fRe8N3+vPexWOAi5w0Px+zK6RS+7jyssW6tf4MeTY27sCf7+KkIiS
	 Aej5jnKJkjYq2iOgY9CfZahczxUt+XI9j6uNFvYsz2qquwYMtQ2A2Jj2Iu7KGioyAug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4BBB01F000D9;
	Wed, 23 Dec 2026 16:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042625;
	bh=ZbvtMnUOvHygiMY5P/4UcIDVNG0Y1I/DPNNwnIZNaZY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=TNlm5fvK9Oe7z0W31pT6lorE5PzJtvLG9Zf8WfsROorhjMh9yMCTSks1AtgCtO2Rl
	 O49SHO6idKT+yCGbQiZr0WFLAyCaXBHfQeQd4pvIZU1HjUiWMc8RPuz8uZv9XDpMxm
	 78soPlydIL5s9dS4dbybByFy0AHs/63oDU89U2+b/WpajytVxXeRi9PKcga0NvTM3i
	 Ah8IvqAv6ZAoJW5V0gtN0Q25SAEKXJsbKDz2hNExjKRH/MZ4x2BY3n+ZR+SZfCU46Z
	 sLoSDAnD7Ra7mJaS6JmhwChy14k3uwm5YxZCHOqDlu5QsOoZgQ/0FcMuf3huMrDfu5
	 QEuHF5pne5BYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D4AFC5705F;
	Wed, 23 Dec 2026 16:17:03 +0000 (UTC)
From: Muness Castle via B4 Relay <devnull+muness.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 11:16:59 -0500
Subject: [PATCH v3] blk-mq-sched: preserve nr_requests and async_depth
 across nr_hw_queues updates
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261223-preserve-nr-requests-v3-1-86881bbcd926@gmail.com>
X-B4-Tracking: v=1; b=H4sIAPrzK2sC/4WNQQ6CMBREr0K6tob+AhVW3sO4KOUXagS0hUZDu
 LstbtgYM6uXzLxZiENr0JEqWYhFb5wZhwD8kBDVyaFFaprABFIoGADQh8Uw8UgHSy0+Z3STo7V
 QaQ5MZhwFCdNQ0ua1aS/XL7u5vqGaois2OuOm0b63X89i78+FZzQEUJQZV6Lg+bntpbkf1diTe
 OFhL+E/JBAkuS5PjdRCZELvJeu6fgCPoxf5DwEAAA==
X-Change-ID: 20261222-preserve-nr-requests-b7c0521a43e7
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>, 
 Yu Kuai <yukuai3@huawei.com>, Ming Lei <ming.lei@redhat.com>, 
 Muness Castle <muness@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798042623; l=9081;
 i=muness@gmail.com; s=default; h=from:subject:message-id;
 bh=gd+cdQK73E1ZgubhJJZuXwPbXwvJJ++ZZzGoH+88xi0=;
 b=7YNxU1xubGIDksAbI2U8xycXV+YUh/183da/kZ279gppANMMyRWLq57GKYRRBeDPfy/7PqzDR
 XrfbOw0oi0iCDL0ckHb5eiFW/0A6TQQkG5ZOLHVIeu+1iRe1I6GsOF4
X-Developer-Key: i=muness@gmail.com; a=ed25519;
 pk=CeuHI1uwRcea/uWSYKXSFiSA5Em8VgDH2xNX6HpjDpo=
X-Endpoint-Received: by B4 Relay for muness@gmail.com/default with
 auth_id=1970
X-Original-From: Muness Castle <muness@gmail.com>
Reply-To: muness@gmail.com
Content-Transfer-Encoding: 7bit

From: Muness Castle <muness@gmail.com>

When __blk_mq_update_nr_hw_queues() reallocates scheduler resources for
queues that already have an I/O scheduler attached,
blk_mq_alloc_sched_res_batch() calls blk_mq_alloc_sched_res(), which
always sizes scheduler tags using blk_mq_default_nr_requests(set). On
reattach, blk_mq_init_sched() overwrites q->nr_requests with
et->nr_requests, and each scheduler's ->init_sched() resets
q->async_depth back to the default derived from q->nr_requests. This
silently reverts userspace queue/nr_requests and queue/async_depth
tuning after events such as controller resets, queue-count changes, or
resume.

Pass nr_requests into blk_mq_alloc_sched_res(). Keep
blk_mq_default_nr_requests(set) for explicit scheduler switches in
elevator_change(), and pass q->nr_requests from
blk_mq_alloc_sched_res_batch() so the existing queue depth is preserved
across nr_hw_queues updates.

To also preserve a user-configured queue/async_depth without adding
tagset-wide locking to queue_async_depth_store(), capture q->async_depth
under q->elevator_lock inside elevator_switch() just before
elevator_exit() tears down the scheduler tags, and return it from
elevator_set_none() into elv_change_ctx in blk_mq_elv_switch_none().
After reattaching the elevator in elv_update_nr_hw_queues(), restore
min(ctx->async_depth, q->nr_requests) followed by ->depth_updated().
This serializes the snapshot against concurrent queue_async_depth_store()
writes via q->elevator_lock while avoiding spurious -EBUSY collisions on
shared tag sets.

Tested with null_blk (hw_queue_depth=64) in QEMU arm64 with
CONFIG_PROVE_LOCKING=y across submit_queues 1 -> 2 -> 1 for both
non-shared and shared_tags=1 tagsets with mq-deadline (1024/64), kyber
(512/100), and bfq (512/64); an explicit mq-deadline -> kyber switch
still resets to defaults (128/96), and concurrent nr_requests and
async_depth updates across two shared-tagset devices complete with zero
-EBUSY errors and no lockdep warnings.

Signed-off-by: Muness Castle <muness@gmail.com>
---
Thanks Jens and Nilay for the v2 reviews. Reproduced the spurious -EBUSY
and addressed in v3:
- Drop the down_read_trylock(&set->update_nr_hwq_lock) addition in
  queue_async_depth_store() to avoid spurious -EBUSY collisions across
  devices sharing a tag set (per Jens Axboe's review). Reproduced in
  QEMU with two shared_tags=1 null_blk devices updating nr_requests on
  one while writing async_depth 1,000 times on the other: v2 hit
  18,911/999 spurious -EBUSY errors vs. 0/0 on v3 (505/1,000 ok).
- Capture q->async_depth under q->elevator_lock inside elevator_switch()
  just before elevator_exit() tears down the scheduler tags, and return
  it from elevator_set_none() into elv_change_ctx (addressing Nilay
  Shroff's concern about reading q->async_depth outside elevator_lock).
- Re-tested in QEMU arm64 with CONFIG_PROVE_LOCKING=y across
  submit_queues 1 -> 2 -> 1 (non-shared and shared_tags=1) and
  concurrent shared-tagset sysfs updates with no lockdep warnings.
- Link to v2: https://patch.msgid.link/20261223-preserve-nr-requests-v2-1-5f98daf7747f@gmail.com

Changes in v2:
- Preserve user-configured queue/async_depth across nr_hw_queues updates
  by saving q->async_depth in elv_change_ctx before elevator_set_none()
  and restoring it via ->depth_updated() after reattach (per Jens Axboe's
  review).
- Serialize queue_async_depth_store() with down_read_trylock() on
  set->update_nr_hwq_lock so saving q->async_depth in
  blk_mq_elv_switch_none() cannot race with concurrent sysfs writes.
- Re-tested in QEMU arm64 with CONFIG_PROVE_LOCKING=y across custom
  nr_requests/async_depth combinations and concurrent sysfs race stress.
- Link to v1: https://patch.msgid.link/20261222-preserve-nr-requests-v1-1-12e7943c7635@gmail.com
---
 block/blk-mq-sched.c |  9 +++++----
 block/blk-mq-sched.h |  3 ++-
 block/blk-mq.c       |  2 +-
 block/blk.h          |  2 +-
 block/elevator.c     | 18 ++++++++++++++++--
 block/elevator.h     |  2 ++
 6 files changed, 27 insertions(+), 9 deletions(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index d7b45778732b..2ef2f2fca7ea 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -552,12 +552,12 @@ struct elevator_tags *blk_mq_alloc_sched_tags(struct blk_mq_tag_set *set,
 int blk_mq_alloc_sched_res(struct request_queue *q,
 		struct elevator_type *type,
 		struct elevator_resources *res,
-		unsigned int nr_hw_queues)
+		unsigned int nr_hw_queues,
+		unsigned int nr_requests)
 {
 	struct blk_mq_tag_set *set = q->tag_set;
 
-	res->et = blk_mq_alloc_sched_tags(set, nr_hw_queues,
-			blk_mq_default_nr_requests(set));
+	res->et = blk_mq_alloc_sched_tags(set, nr_hw_queues, nr_requests);
 	if (!res->et)
 		return -ENOMEM;
 
@@ -595,7 +595,8 @@ int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
 			}
 
 			ret = blk_mq_alloc_sched_res(q, q->elevator->type,
-					&ctx->res, nr_hw_queues);
+					&ctx->res, nr_hw_queues,
+					q->nr_requests);
 			if (ret)
 				goto out_unwind;
 		}
diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
index 5678e15bd33c..c085b49cb590 100644
--- a/block/blk-mq-sched.h
+++ b/block/blk-mq-sched.h
@@ -28,7 +28,8 @@ struct elevator_tags *blk_mq_alloc_sched_tags(struct blk_mq_tag_set *set,
 int blk_mq_alloc_sched_res(struct request_queue *q,
 		struct elevator_type *type,
 		struct elevator_resources *res,
-		unsigned int nr_hw_queues);
+		unsigned int nr_hw_queues,
+		unsigned int nr_requests);
 int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
 		struct blk_mq_tag_set *set, unsigned int nr_hw_queues);
 int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
diff --git a/block/blk-mq.c b/block/blk-mq.c
index b33d9ddae4b9..b9223bea8fbb 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -5227,7 +5227,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 		 * taken above later.
 		 */
 		ctx->type = q->elevator->type;
-		elevator_set_none(q);
+		ctx->async_depth = elevator_set_none(q);
 	}
 	return 0;
 }
diff --git a/block/blk.h b/block/blk.h
index 6e4fa080e345..e86b172b74f5 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -355,7 +355,7 @@ bool blk_insert_flush(struct request *rq);
 void elv_update_nr_hw_queues(struct request_queue *q,
 		struct elv_change_ctx *ctx);
 void elevator_set_default(struct request_queue *q);
-void elevator_set_none(struct request_queue *q);
+unsigned int elevator_set_none(struct request_queue *q);
 
 ssize_t part_size_show(struct device *dev, struct device_attribute *attr,
 		char *buf);
diff --git a/block/elevator.c b/block/elevator.c
index 502858417175..9f3e5d277657 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -578,6 +578,8 @@ static int elevator_switch(struct request_queue *q, struct elv_change_ctx *ctx)
 
 	if (q->elevator) {
 		ctx->old = q->elevator;
+		if (!new_e)
+			ctx->async_depth = q->async_depth;
 		elevator_exit(q);
 	}
 
@@ -676,7 +678,8 @@ static int elevator_change(struct request_queue *q, struct elv_change_ctx *ctx)
 
 	if (strncmp(ctx->name, "none", 4)) {
 		ret = blk_mq_alloc_sched_res(q, ctx->type, &ctx->res,
-				set->nr_hw_queues);
+				set->nr_hw_queues,
+				blk_mq_default_nr_requests(set));
 		if (ret)
 			return ret;
 	}
@@ -725,6 +728,15 @@ void elv_update_nr_hw_queues(struct request_queue *q,
 		mutex_lock(&q->elevator_lock);
 		/* force to reattach elevator after nr_hw_queue is updated */
 		ret = elevator_switch(q, ctx);
+		if (!ret && ctx->async_depth) {
+			/*
+			 * ->init_sched() set the default async_depth for
+			 * q->nr_requests, put back what the queue had.
+			 */
+			q->async_depth = min(ctx->async_depth, q->nr_requests);
+			if (ctx->type->ops.depth_updated)
+				ctx->type->ops.depth_updated(q);
+		}
 		mutex_unlock(&q->elevator_lock);
 	}
 	blk_mq_unfreeze_queue_nomemrestore(q);
@@ -776,7 +788,7 @@ void elevator_set_default(struct request_queue *q)
 	elevator_put(ctx.type);
 }
 
-void elevator_set_none(struct request_queue *q)
+unsigned int elevator_set_none(struct request_queue *q)
 {
 	struct elv_change_ctx ctx = {
 		.name	= "none",
@@ -786,6 +798,8 @@ void elevator_set_none(struct request_queue *q)
 	err = elevator_change(q, &ctx);
 	if (err < 0)
 		pr_warn("%s: set none elevator failed %d\n", __func__, err);
+
+	return ctx.async_depth;
 }
 
 static void elv_iosched_load_module(const char *elevator_name)
diff --git a/block/elevator.h b/block/elevator.h
index b55b7e7ec977..1b26710d2954 100644
--- a/block/elevator.h
+++ b/block/elevator.h
@@ -54,6 +54,8 @@ struct elv_change_ctx {
 	struct elevator_type *type;
 	/* store elevator resources */
 	struct elevator_resources res;
+	/* async_depth to restore after an nr_hw_queues update */
+	unsigned int async_depth;
 };
 
 struct elevator_mq_ops {

---
base-commit: e46edab31f2e4aed7a7b44218c351b8e986f92f4
change-id: 20261222-preserve-nr-requests-b7c0521a43e7

Best regards,
--  
Muness Castle <muness@gmail.com>


