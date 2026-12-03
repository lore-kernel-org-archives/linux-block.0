Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263272;
	b=LBQj3DdviQszbpPfAdCmvr/jme04PO8DYrRCVYDOFMnrFroZh5ePILHq9nrQ0GoDnNBs
	 0QYpy1YDDOHqdGM/0XWaXfjK+aZw+v5DhmKlvDkN9peEs5HxmDFF7JOfVIE6+9o4qPOSD
	 h48pj0NJagke8WmiXISoi++nr3/8W0V3l8SHcjJh7ppfvTOD/Ta9mo1gS226xMPW/1s9E
	 PoTN/5lHG2I46HZVeB7E47L+AloB3KphNPDp45fz26sdOMKRPNmZbIiGN9WjSIHgtML/B
	 1YD2OKbgglv2Rgkquk2eIbayUCUmNVN9SsaIoZOJ8l7Impqp5U5y/hMEDmBT4tDQqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=nCb+hbIi7TgODTXb5c37B97Wcd83V4s5M5l1JONceq8=;
	b=yRYHQRVJ+6MHhaBkX19cFWn2BOz1HwdsFxjULBJXg11rfM5MueMlUOsvFjn/W/qtJZbn
	 4UY9h5XlshBloDcV47PlsPzatXPfyaHd9BUbu9mIuOPTypEAFXVOCORZ0qhysS6cVOMG4
	 mBxYRCua9bJ835S4MlFJRORgIJeVaeBEiwN3GREJWCqdkAFIGQWgKBNMqwyx32oPd8UU2
	 I58vab08max/fmqv1/xPi2WQiMFA8xhix2xsvk6Boy7AcW25pds1Uc8tCLdsuxHnNAkCI
	 L1q09s6bWFR8x41GTJRpqwylIbhKTn9W8wraSkoLNC3MEkWpYiT2b+Ns4+Z0ylwhf2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=w2kkbbnr;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93C5E606A335
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93C5E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=w2kkbbnr
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXR2Rkdzlfvq4;
	Thu,  3 Dec 2026 02:01:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263267; x=1798855268; bh=nCb+h
	bIi7TgODTXb5c37B97Wcd83V4s5M5l1JONceq8=; b=w2kkbbnrUEmlVlKoVHXXI
	UgkY+4BZiQREyMRMXzwnULohACIaIb+paLs4XiRF51xQgfESlZmi8cdLOn/HSWT2
	lX/SuAb6pZGYkCVEubj6JMeHlZTjv+aqeMT23MGtGF/tj8vatsMbP1VKZPvePCTx
	CjFaf2Y7S0xjjQYBv9WDv07KgK+oVzQM+bSDP/wTPa03xV7OXtgH1XOY/17W1SUQ
	Kc8GfpLGz9zNJuh0TVEENFUfpP06MiwN/X4sZIxolJ45MmXb89OZofHGCgHbbFWD
	ku+SWzTgmRBcYvwWgEB1Uya5GYdnkw8/uuqFoak72Q9J2/ttkZQz5fDdKttykATi
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id RiiP0Z7wQE2I; Thu,  3 Dec 2026 02:01:07 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXL6QTzzlfpMs;
	Thu,  3 Dec 2026 02:01:06 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 24/52] blk-mq: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:47 -0800
Message-ID: <3f1fe5037ece0c7b1ff29049015f7e1752264f99.1796261587.git.bvanassche@acm.org>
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

Annotate the blk-mq functions that are always called with a lock held
with __must_hold() such that Clang's context analysis verifies that all
callers hold the required lock:
- blk_mq_hctx_mark_pending() and blk_mq_hctx_clear_pending() require
  ctx->lock.
- blk_freeze_set_owner() and blk_unfreeze_check_owner() require
  q->mq_freeze_lock. Annotate both the CONFIG_LOCKDEP and the
  !CONFIG_LOCKDEP implementations.
- __blk_mq_remove_cpuhp(), __blk_mq_add_cpuhp() and
  __blk_mq_remove_cpuhp_list() require blk_mq_cpuhp_lock.
- blk_mq_exit_hw_queues(), blk_mq_update_tag_set_shared(),
  blk_mq_add_queue_tag_set() and blk_mq_del_queue_tag_set() require the
  tag set tag_list_lock.
- __blk_mq_update_nr_hw_queues() requires both set->update_nr_hwq_lock
  and set->tag_list_lock.
- blk_mq_update_nr_requests() requires q->elevator_lock. Annotate both
  the declaration in blk-mq.h and the definition.

Keep the existing lockdep_assert_held() calls since these also verify
the locking requirements at runtime.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-mq.c | 16 ++++++++++++++++
 block/blk-mq.h |  3 ++-
 2 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index d3fa7abcffb5..79433fd00b78 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -70,6 +70,7 @@ static bool blk_mq_hctx_has_pending(struct blk_mq_hw_ct=
x *hctx)
  */
 static void blk_mq_hctx_mark_pending(struct blk_mq_hw_ctx *hctx,
 				     struct blk_mq_ctx *ctx)
+	__must_hold(&ctx->lock)
 {
 	const int bit =3D ctx->index_hw[hctx->type];
=20
@@ -79,6 +80,7 @@ static void blk_mq_hctx_mark_pending(struct blk_mq_hw_c=
tx *hctx,
=20
 static void blk_mq_hctx_clear_pending(struct blk_mq_hw_ctx *hctx,
 				      struct blk_mq_ctx *ctx)
+	__must_hold(&ctx->lock)
 {
 	const int bit =3D ctx->index_hw[hctx->type];
=20
@@ -115,6 +117,7 @@ void blk_mq_in_driver_rw(struct block_device *part, u=
nsigned int inflight[2])
 #ifdef CONFIG_LOCKDEP
 static bool blk_freeze_set_owner(struct request_queue *q,
 				 struct task_struct *owner)
+	__must_hold(&q->mq_freeze_lock)
 {
 	if (!owner)
 		return false;
@@ -136,6 +139,7 @@ static bool blk_freeze_set_owner(struct request_queue=
 *q,
=20
 /* verify the last unfreeze in owner context */
 static bool blk_unfreeze_check_owner(struct request_queue *q)
+	__must_hold(&q->mq_freeze_lock)
 {
 	if (q->mq_freeze_owner !=3D current)
 		return false;
@@ -150,11 +154,13 @@ static bool blk_unfreeze_check_owner(struct request=
_queue *q)
=20
 static bool blk_freeze_set_owner(struct request_queue *q,
 				 struct task_struct *owner)
+	__must_hold(&q->mq_freeze_lock)
 {
 	return false;
 }
=20
 static bool blk_unfreeze_check_owner(struct request_queue *q)
+	__must_hold(&q->mq_freeze_lock)
 {
 	return false;
 }
@@ -3894,6 +3900,7 @@ static int blk_mq_hctx_notify_dead(unsigned int cpu=
, struct hlist_node *node)
 }
=20
 static void __blk_mq_remove_cpuhp(struct blk_mq_hw_ctx *hctx)
+	__must_hold(&blk_mq_cpuhp_lock)
 {
 	lockdep_assert_held(&blk_mq_cpuhp_lock);
=20
@@ -3919,6 +3926,7 @@ static void blk_mq_remove_cpuhp(struct blk_mq_hw_ct=
x *hctx)
 }
=20
 static void __blk_mq_add_cpuhp(struct blk_mq_hw_ctx *hctx)
+	__must_hold(&blk_mq_cpuhp_lock)
 {
 	lockdep_assert_held(&blk_mq_cpuhp_lock);
=20
@@ -3933,6 +3941,7 @@ static void __blk_mq_add_cpuhp(struct blk_mq_hw_ctx=
 *hctx)
 }
=20
 static void __blk_mq_remove_cpuhp_list(struct list_head *head)
+	__must_hold(&blk_mq_cpuhp_lock)
 {
 	struct blk_mq_hw_ctx *hctx;
=20
@@ -4037,6 +4046,7 @@ static void blk_mq_exit_hctx(struct request_queue *=
q,
=20
 static void blk_mq_exit_hw_queues(struct request_queue *q,
 		struct blk_mq_tag_set *set, int nr_queue)
+	__must_hold(&set->tag_list_lock)
 {
 	struct blk_mq_hw_ctx *hctx;
 	unsigned long i;
@@ -4368,6 +4378,7 @@ static void queue_set_hctx_shared(struct request_qu=
eue *q, bool shared)
=20
 static void blk_mq_update_tag_set_shared(struct blk_mq_tag_set *set,
 					 bool shared)
+	__must_hold(&set->tag_list_lock)
 {
 	struct request_queue *q;
 	unsigned int memflags;
@@ -4382,6 +4393,7 @@ static void blk_mq_update_tag_set_shared(struct blk=
_mq_tag_set *set,
 }
=20
 static void blk_mq_del_queue_tag_set(struct request_queue *q)
+	__must_hold(&q->tag_set->tag_list_lock)
 {
 	struct blk_mq_tag_set *set =3D q->tag_set;
=20
@@ -4401,6 +4413,7 @@ static void blk_mq_del_queue_tag_set(struct request=
_queue *q)
=20
 static void blk_mq_add_queue_tag_set(struct blk_mq_tag_set *set,
 				     struct request_queue *q)
+	__must_hold(&set->tag_list_lock)
 {
 	unsigned int i;
=20
@@ -5087,6 +5100,7 @@ EXPORT_SYMBOL(blk_mq_free_tag_set);
 struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
 						struct elevator_tags *et,
 						unsigned int nr)
+	__must_hold(&q->elevator_lock)
 {
 	struct blk_mq_tag_set *set =3D q->tag_set;
 	struct elevator_tags *old_et =3D NULL;
@@ -5208,6 +5222,8 @@ static int blk_mq_elv_switch_none(struct request_qu=
eue *q,
=20
 static void __blk_mq_update_nr_hw_queues(struct blk_mq_tag_set *set,
 							int nr_hw_queues)
+	__must_hold(&set->update_nr_hwq_lock)
+	__must_hold(&set->tag_list_lock)
 {
 	struct request_queue *q;
 	int prev_nr_hw_queues =3D set->nr_hw_queues;
diff --git a/block/blk-mq.h b/block/blk-mq.h
index 1e64236d34d4..a9203dfbbc2f 100644
--- a/block/blk-mq.h
+++ b/block/blk-mq.h
@@ -48,7 +48,8 @@ int blk_mq_poll(struct request_queue *q, blk_qc_t cooki=
e, struct io_comp_batch *
 void blk_mq_exit_queue(struct request_queue *q);
 struct elevator_tags *blk_mq_update_nr_requests(struct request_queue *q,
 						struct elevator_tags *tags,
-						unsigned int nr);
+						unsigned int nr)
+	__must_hold(&q->elevator_lock);
 void blk_mq_wake_waiters(struct request_queue *q);
 bool blk_mq_dispatch_rq_list(struct blk_mq_hw_ctx *hctx, struct list_hea=
d *,
 			     bool);
