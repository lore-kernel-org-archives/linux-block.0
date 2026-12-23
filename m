Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798014662;
	b=Il877Ktc2wJLZIgkpC608OnAgD3gbRneVOlkikSdI9zorkEGLM4T335jp6tEr/gytE78
	 oNd2MDcZAoAykaH+8asuUKwoD0gwr6dyilUnzZsC0CI4TXRrMmOqV6ialJOOjUFVmPJ9U
	 y84ve0m+Ift9qDZrUYxVfWkVYTv8pb0My0Dyn2PWy7HvutlgFdYyz7UFszJwRF1x3t+7M
	 OtR1hAAXyWxEOUAwIaATJuMD5yHdk7zp2SmVDifXW/KCieKFaArAZS4LoDTyDWFSC8YQp
	 Rxh+BE2TJIw3CSLC47MPgpQRXLwkYNirI3hgjQpYMTGt1atZ3+aHKJcfofFPWIKwnXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014662;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hssq25RSpKIgRAKJwST2FcPIMpq6Gw9oHS5AvM0NoY0=;
	b=PXONS3ZEgM0GZ1eFS3hul7dKMGr5wc9w3ypawhms2fJmOQYjzV9z9EKCAkKwHKVseNKx
	 os7rAM8Pp9RPgtvK/gsvQZy+zy8HGLWOXHk5D+felhTqRfnkiWiQKwpAdj/Cu+DaCZeuW
	 kx7Ya9rbsYg3+YehNu7RTJ1RvotGFGkSYRMdeBVkPRCw/+Qph4Xl04YWnQszU5n8pUP7e
	 jssUCpiEg86IYZ/Ql6Ta1lhImTBkKZUSXiWtYmYpKU9Q1EwG6o+J02z2cNp6DoOlZW9ee
	 tHE80ihagFclNHhXD0Vpoy7edx18eutJCx23pPUlrUEWI+MXJ7m47Ys5byB/5fPdKQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOl5YO+c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557A1606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 08:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOl5YO+c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798014662;
	b=G5f402mC8je51C/66S1bRXzlygfc0TmCytjFV4PqSx5l0Mm8Qup7jjqsXKa+OkYyDQ0k
	 uKZvpnZPe74B/KiqUzGYE7m43EGBXLaHH+2OtqYvWzrHzytZDIKS2IcTaaxTSKmCKGxLg
	 4s+c6POY5NV0ZrtADIYCCjTcedJgFmCy3dZ3ILvZ5Asnixbod9BvTW1Jg7HlMa2LxVZY8
	 0dncPONMduxODebqTM19LH6GxNaNIKidwVC8ADk1nxdGz+mfBhZBa3XOzUQRp10s+T/7p
	 72lNFu8lkzfvmei/eKIOuwwORDFynVAobnzXhOfYOkL7jfRIwNdjMo7vJjRDMHDzESA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798014662;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hssq25RSpKIgRAKJwST2FcPIMpq6Gw9oHS5AvM0NoY0=;
	b=YmOMPwH/TJ2EM+ExM8vPWn0IghQFL3NinHTYbKFU7pOyU970ux9XDgoAg2w9glkMe1if
	 eFjHigZxNZruq04khcXQ955oLgoGhxoY7LgAA4kpsMZ68GWf7IZxz4CHT/B6ikCYpnFIM
	 sPsUD7Ac1w1rc6NEZbs67kKudwAb8Ear9aFgfrk5L2OdkfHzbHGvluJ+KcYnOMFQIQeiW
	 3vqiKOeAuVJhM5IIG6Dqg7x49/w1zTXz21ALduZAGfg8TNFie+KNn+cpKtX/QrRX561GZ
	 oCzMNJwOgHhYZ0+FbRBfI9K6qC/0IgdhSd74Db+yzQQ/dVv3lz39bChK9Xbtul8hTmQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 501C41F000DA;
	Wed, 23 Dec 2026 08:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798014662;
	bh=hssq25RSpKIgRAKJwST2FcPIMpq6Gw9oHS5AvM0NoY0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KOl5YO+csUEgm5mp+8J6ZffCSHaQye63FKHVUzGMsQp0yJ0qI9ib6mkxFaJzeD12q
	 pvZOGMUt/GRlfHHR0LOA+lC52e5gQ+uSmDn6fpdrkFQfvPnivOlne+4/ylNZGB646Y
	 5eGplCe8lU/6pXmzDTovtEn1gsvvMxf11+Gb/pFnPuck4wxa3GkxojElKgqZXeC9jj
	 piN7Rq8uM6G9ODaL0blK7zb3C4H5h4Y+Nxg2j04KUWRNAcH25o014oRoc3iDky1Z1C
	 0nfA7LLhHBjnyHKMlRDGMhGPbtt0q7VKD14R8g20jDdZ8+aEa/MVruesepXlRP2mlO
	 3REg73SYGRrWg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D302656E86;
	Wed, 23 Dec 2026 08:31:00 +0000 (UTC)
From: Muness Castle via B4 Relay <devnull+muness.gmail.com@kernel.org>
Date: Wed, 23 Dec 2026 03:30:58 -0500
Subject: [PATCH v2] blk-mq-sched: preserve nr_requests and async_depth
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
Message-Id: <20261223-preserve-nr-requests-v2-1-5f98daf7747f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAMGGK2sC/4WNSw6CQBBEr0J67Rim+Ux05T0MCxhbaCMfp2GiI
 XN3BzyAqdVLXlWtIOSYBM7JCo48C49DBDwkYLt6aEnxLTJgiqVGRDU5ihVPanDK0WshmUU1xqY
 F6jrPyECsRunO7332Wv1YluZBdt62NqNjmUf32X+93rw/F16rGCRzyjNryqy4tH3Nz6Mde6hCC
 F8BEjZyygAAAA==
X-Change-ID: 20261222-preserve-nr-requests-b7c0521a43e7
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>, 
 Yu Kuai <yukuai3@huawei.com>, Ming Lei <ming.lei@redhat.com>, 
 Muness Castle <muness@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798014660; l=7616;
 i=muness@gmail.com; s=default; h=from:subject:message-id;
 bh=MfdjXnf1MpSMNMxAHUK/fVrj8fqbc2NWNa3/ljZgbH8=;
 b=vwMkdfZYSjnpc+yhZNE/VZ2RsMOXm6WvkHQNmylrYXnwPRahwyO+Ywjj6CDcb2wVyFwV1i+w1
 8YTDB9ZoRF+CtOlnjp62Z9647c6Z9Ax+iwWMpzOXQx7fGmbzx638tn1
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

To also preserve a user-configured queue/async_depth, save
q->async_depth in elv_change_ctx before switching the elevator to none
in blk_mq_elv_switch_none(), and restore min(ctx->async_depth,
q->nr_requests) followed by ->depth_updated() after reattaching in
elv_update_nr_hw_queues(). Guard queue_async_depth_store() with
down_read_trylock(&set->update_nr_hwq_lock), matching
queue_requests_store() and elv_iosched_store(), so reading
q->async_depth in blk_mq_elv_switch_none() is serialized against
concurrent sysfs writes and writers get -EBUSY rather than a spurious
-EINVAL while the elevator is transiently detached.

Tested with null_blk (hw_queue_depth=64) in QEMU arm64 with
CONFIG_PROVE_LOCKING=y across submit_queues 1 -> 2 -> 1 for both
non-shared and shared_tag_bitmap=1 tagsets with mq-deadline (1024/64
and 32/16), kyber (512/100), and bfq (512/64); an explicit
mq-deadline -> kyber switch still resets to defaults (128/96), and
concurrent queue/async_depth writes against submit_queues updates
return -EBUSY cleanly with no lockdep warnings.

Signed-off-by: Muness Castle <muness@gmail.com>
---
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

To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
---
 block/blk-mq-sched.c |  9 +++++----
 block/blk-mq-sched.h |  3 ++-
 block/blk-mq.c       |  1 +
 block/blk-sysfs.c    |  6 ++++++
 block/elevator.c     | 12 +++++++++++-
 block/elevator.h     |  2 ++
 6 files changed, 27 insertions(+), 6 deletions(-)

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
index b33d9ddae4b9..b1bb5382e61c 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -5227,6 +5227,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
 		 * taken above later.
 		 */
 		ctx->type = q->elevator->type;
+		ctx->async_depth = q->async_depth;
 		elevator_set_none(q);
 	}
 	return 0;
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..af4684ef5191 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -145,6 +145,7 @@ static ssize_t
 queue_async_depth_store(struct gendisk *disk, const char *page, size_t count)
 {
 	struct request_queue *q = disk->queue;
+	struct blk_mq_tag_set *set;
 	unsigned int memflags;
 	unsigned long nr;
 	int ret;
@@ -159,6 +160,10 @@ queue_async_depth_store(struct gendisk *disk, const char *page, size_t count)
 	if (nr == 0)
 		return -EINVAL;
 
+	set = q->tag_set;
+	if (!down_read_trylock(&set->update_nr_hwq_lock))
+		return -EBUSY;
+
 	memflags = blk_mq_freeze_queue(q);
 	scoped_guard(mutex, &q->elevator_lock) {
 		if (q->elevator) {
@@ -170,6 +175,7 @@ queue_async_depth_store(struct gendisk *disk, const char *page, size_t count)
 		}
 	}
 	blk_mq_unfreeze_queue(q, memflags);
+	up_read(&set->update_nr_hwq_lock);
 
 	return ret;
 }
diff --git a/block/elevator.c b/block/elevator.c
index 502858417175..81e3c050c2b8 100644
--- a/block/elevator.c
+++ b/block/elevator.c
@@ -676,7 +676,8 @@ static int elevator_change(struct request_queue *q, struct elv_change_ctx *ctx)
 
 	if (strncmp(ctx->name, "none", 4)) {
 		ret = blk_mq_alloc_sched_res(q, ctx->type, &ctx->res,
-				set->nr_hw_queues);
+				set->nr_hw_queues,
+				blk_mq_default_nr_requests(set));
 		if (ret)
 			return ret;
 	}
@@ -725,6 +726,15 @@ void elv_update_nr_hw_queues(struct request_queue *q,
 		mutex_lock(&q->elevator_lock);
 		/* force to reattach elevator after nr_hw_queue is updated */
 		ret = elevator_switch(q, ctx);
+		if (!ret) {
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


