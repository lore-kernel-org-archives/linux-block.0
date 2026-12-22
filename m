Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797980603;
	b=IQloug/TZDjEtxH9ddlfKYK7biCdDr9fE8+fCmWXeJw6DDM9GMAfyzWCAjW9P2Cp4AD2
	 ADxb99kAmNkgZwRn0cKznyVTLOMfr+ykJtRqQgkWa79J2mu9xSAAyBR2MQnmcQG9aOSqZ
	 FHShtIe+ZxcVUOTqk4Owpr60gDn2ChBJTa6h5J6kqJm9aDkI08RUsxGOqGPXBv7Jd/zHI
	 124OXRH7OVJBBl4CLV6ylkdTKhxRbLqEpGj42PodTE4iv2WW3IV1+fHVm+IVquVBgJ8xG
	 n5y3nDtxT2OcZlskAbqaYlyJszHRhftZpOKy10GxQ9Ez8Tw7yfYAblWnfa6LxSt/olQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980603;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=87Ql8BDsaXwE9ZdKUCKr6iCovdJbrxFASDoOtteGm/Q=;
	b=m4ZAMb/CwWHiqXgRVQSvEjj8y2dpK4QxzVvd4F/RBSn5nke2LkLfKEKtiLlg4fxU91rr
	 LOXSVZtClXVSnrCIC5FFSJPnq8zsdttFhq00Ad0a8+Hext5zfuZTl95uhpf1de87WLXAM
	 pvweLO5P81vEsaDO/0PGcD6VEvVjSVcrFW6ZLprfOi1VrjZaQy4uSqmsgNqbeeJhfuqHe
	 p7aeLEiaJMUZVvq34LzuSmKV0I8zERJTOb/WdlrOD/Yg7eQPpNb9qEhiwxLm/HxKDt+qI
	 XRdGdMO58v//robXBN6ozHV6nL88UHI9k0pqSsi7Jg9ZvvRRl6VvT87kaGOD1pC5SFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7EdpmmD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3100F606A31A
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 23:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7EdpmmD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797980602;
	b=UFJ9bv3sKkhQATkOVuElLvZRGkS055iZjaE59qkN8Ek/E+KFc3doeFWIve8aI2ECgpPa
	 3jt4mNnl+iuqHI9HkB+AUwO897nDRlIND9SL+tg0yDtBvgoQ2Hi09Bj0DDTeD0ZzDcqXe
	 M3mRu7L7VINgrKWjCXBn6MZcpaYti1PjXzmMAPK2I9KKW+mRf0gL7v28U1sKJsjT51u8D
	 VWwGD7xeEMI9tTa/THxNYejJhlFskVeA+1fsaF/9cMnahSdXjaJMOwBtOqO4OYruzzhTP
	 J2kzCinG4ZMAJfc0e4lMp27k3b08H0nkkjWvqzyEal5NEctYJVSRt0PWbWi61xEgdIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980602;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=87Ql8BDsaXwE9ZdKUCKr6iCovdJbrxFASDoOtteGm/Q=;
	b=tAhwtrrLQOvfFNAOaQUMDQb7eR35AncAwX6jVjNCWE8ntLu4W0bCLafCzl1dPB66X5P5
	 QF5Q9oGK5WWKXjpvQrPlLq+1OINLOhJtReZQlNxwJt0HqMGfAQM/afIKCK0g/wzrG8d6Y
	 BO1MNOQxg2A/p6rAyIRnRzBrls0Od5jI1kS/huY2+K1gYq3oFyizItRPA4o7sxIzj8kZ9
	 Z2PFkzpqqNaaBNNdwg+sV7HWKAZSfWVQ+8upfonBDmh73kupucnW5IAMvEZXPAujjcPAr
	 SnfSyWp/OMP1s2ZVCByi54zJeFwdgOBmkYAuwWRNXA3/4XWJTrENzoB9ex7Yl8ChQOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1E7721F000DA;
	Tue, 22 Dec 2026 23:03:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797980602;
	bh=87Ql8BDsaXwE9ZdKUCKr6iCovdJbrxFASDoOtteGm/Q=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=g7EdpmmDE+Bfrb21boVkS7LtkBraygLgmcxKfRy4a58YHZujwsYscMAx4AAb0tGBW
	 8Gcsyo14nExwXYzvVNHVZFCnlHvUSXZ+lPced91G90Eqq3qRzEkihNIgrmzP7cU3DW
	 3II99KN4zGKulDDVpZt7MLLHWX6/d2SV5XFtzHAOCmjU4qtGf6ytEvJTxvA/hnyXvP
	 BfLwvEPVV3MX+0HFJGVq5pPY9iQSKXG2t7j5cEqlpVPi9Wl4GcNsGtYpc/Q+fpTYhp
	 UFRl5mY6ozNfIm06vnY/8OyiaQqAoiRdR1Hhivk/xw4VheeouAjuKTNdoKwg4VIZOK
	 VPlb0MGHlyXKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A38EE56BD5;
	Tue, 22 Dec 2026 23:03:21 +0000 (UTC)
From: Muness Castle via B4 Relay <devnull+muness.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 18:03:20 -0500
Subject: [PATCH] blk-mq-sched: preserve nr_requests across nr_hw_queues
 updates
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
Message-Id: <20261222-preserve-nr-requests-v1-1-12e7943c7635@gmail.com>
X-B4-Tracking: v=1; b=H4sIALcBK2sC/yWMQQ6CUAwFr0K6tgm/oiRexbiAz1Pr4qstEBLC3
 a26nGRmVnKYwulUrWSY1fVZAtKuonzvyg2sQzBJLcckIvwyRDKDi7HhPcFH577N9UFS1+zRUqQ
 hXXX5bc+XP/vUP5DH74u27QPCnKP5eAAAAA==
X-Change-ID: 20261222-preserve-nr-requests-b7c0521a43e7
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>, 
 Yu Kuai <yukuai3@huawei.com>, Ming Lei <ming.lei@redhat.com>, 
 Muness Castle <muness@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797980601; l=3941;
 i=muness@gmail.com; s=default; h=from:subject:message-id;
 bh=q5Oe21TRMWpq9SDxACVz9ojdWC+45t0W+mzU2Zs8EmQ=;
 b=5tYJw0hw4PxNFCcDzPfv3jGd9Qr2OGqgOJRLfiAEN6ero0IR5Mhu2c0wwg1hV/jZ+8UgbMDzE
 B8yAMUKb67NBJ/yggUhHSFUey1NMEqX6J7caIixs7a1illgqQL+0qqS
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
et->nr_requests, silently reverting any userspace queue/nr_requests
tuning (and derived async_depth) back to the default after events such
as controller resets, queue-count changes, or resume.

Pass nr_requests into blk_mq_alloc_sched_res(). Keep
blk_mq_default_nr_requests(set) for explicit scheduler switches in
elevator_change(), and pass q->nr_requests from
blk_mq_alloc_sched_res_batch() so the existing queue depth is preserved
across nr_hw_queues updates.

Reading q->nr_requests in blk_mq_alloc_sched_res_batch() is serialized
against queue_requests_store() and elevator switches by
set->update_nr_hwq_lock (held for write), and q->nr_requests is already
bounded to (set->reserved_tags, MAX_SCHED_RQ] while an elevator is
attached.

Tested with null_blk (hw_queue_depth=64) in QEMU arm64 with
CONFIG_PROVE_LOCKING=y across submit_queues 1 -> 2 -> 1 for both
non-shared and shared_tag_bitmap=1 tagsets with mq-deadline (1024 and
32), kyber (512), and bfq (512); nr_requests and derived async_depth are
preserved, while an explicit mq-deadline -> kyber switch still resets to
the default (128).

Signed-off-by: Muness Castle <muness@gmail.com>
---
 block/blk-mq-sched.c | 9 +++++----
 block/blk-mq-sched.h | 3 ++-
 block/elevator.c     | 3 ++-
 3 files changed, 9 insertions(+), 6 deletions(-)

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
diff --git a/block/elevator.c b/block/elevator.c
index 502858417175..6fa6fd4a9849 100644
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

---
base-commit: e46edab31f2e4aed7a7b44218c351b8e986f92f4
change-id: 20261222-preserve-nr-requests-b7c0521a43e7

Best regards,
--  
Muness Castle <muness@gmail.com>


