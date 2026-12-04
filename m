Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422286;
	b=Var3HaKTt3SB7J2AaIrKwna7EHVtPAWq0JgP5I95R+enV7ojZ+xtLQ7nGl+MtfLxZ2X+
	 lVpKvKPgnxZ2OwCBk4rf1twLbQ4e6BoGnV2mfJs6OxXFonSVimHSwXopA0fc+7ZRBSfoN
	 w5ilHqE1/1bFLWjzNZoKhixCL2q1SbiuAXcNFPNPqRvCMQfazvCwuWI0VJQdg+fG2ZyG/
	 EGZQPk6amMR9qC9gkwcu2vxNTmAlCbzlijxq9ZlQv4eYeGmC/EpsRWB7Rj9EIxqI5wn1o
	 M92Qj5oqefQKT6EGuZ/w5SMhSDDM2q+1eWpcDLt7KYePqGxIo3m1OazaYEJAmE49K1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=isyxXsS9pCiSeA2PxIUhAyRm/v61VxOE3YnzZyDEOLU=;
	b=ynp9RysXPs2fEq9n5aoh2KoKYeDp+bACx1u/a8fd5Jp+nKt79AgYAzQNHRlUYbeKBrA8
	 geO//fz1boz4U42H3KOYN1lYCvuMvtdu/FUbP2e+ZTGeEuegDHI0e3LFuyApfR8JBusjl
	 xhK0IbGKx0AGqS5G2YbX3m/5ouH5cG+OtdwLA3FQlEmIREG6fUi8K57cAFfISaopuGnHN
	 HEKAPJqUYtiLhl08idx5czFs2bX3DhbXJAGmDHpFhHhI0Si+f6cmD6OBJQswfBqAogmtM
	 ojrdH53+6XV6wdqdlX8DiWYrbSOQjvusxxhUt6E9+eym8BgggOhiGKmR3IukSnsJR4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nooKxgW2;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE78A606A333
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 22:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE78A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=nooKxgW2
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jh5LP39Qgzlfvq7;
	Fri,  4 Dec 2026 22:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796422282; x=1799014283; bh=isyxX
	sS9pCiSeA2PxIUhAyRm/v61VxOE3YnzZyDEOLU=; b=nooKxgW2KdrMky5y9HEY7
	y1yVKLBYrMOeKvAkp6uEiS6On/FfHmOJLEql3CF94YEgNUwlWhysTHirqrXMAm3Q
	r9Nfd2byQMeq2yuZDu8iOhFzc/QymyuT51uFg76vKXGzTWk69XpDwTp0hTKOe1QD
	q2YeNLvbv4NuriywCu134Gmd+5tXgY0zmMpzfyMvWc/WanAxeBBqH4VuEBWFc/Xu
	UdM96xESIqHgVt8+uhaGpHVU2HGYRiyqlw2hWC+o6V1SDZbPvB5qVizquxaGRIN5
	OLZexHJky9dbSwGa85Uum4ux9RZpHoTypG3qvaQsoAYD2771A8TE2IenXoJyEII2
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 19W3K7Q9yo2H; Fri,  4 Dec 2026 22:11:22 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jh5LK6qLMzlfvqK;
	Fri,  4 Dec 2026 22:11:21 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 4/4] blk-mq: Use RCU helpers when accessing q->queue_hw_ctx
Date: Fri,  4 Dec 2026 14:11:02 -0800
Message-ID: <955582ca72fd78f5afe459729cf6e78f720fbb3e.1796422079.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <cover.1796422079.git.bvanassche@acm.org>
References: <cover.1796422079.git.bvanassche@acm.org>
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

Use RCU helpers when accessing q->queue_hw_ctx in block/blk-mq.c:
- Introduce queue_hctx_entered() and use it in
  blk_mq_alloc_request_hctx() and blk_mq_poll(). Both functions access
  q->queue_hw_ctx while holding a q_usage_counter reference.
  q->queue_hw_ctx is allocated when the request queue is initialized and
  is only reallocated while the request queue is frozen. Hence use
  rcu_dereference_protected() instead of queue_hctx() to avoid adding an
  RCU read-side critical section in these two functions.
- Use rcu_access_pointer() when freeing q->queue_hw_ctx in
  blk_mq_release().
- Use rcu_dereference_protected() with set->tag_list_lock held in
  __blk_mq_realloc_hw_ctxs().

Commit 89e1fb7ceffd ("blk-mq: fix potential uaf for 'queue_hw_ctx'")
annotated struct request_queue::queue_hw_ctx with __rcu, leaving these
four direct accesses triggering the following sparse warnings:

block/blk-mq.c:785:36: warning: dereference of noderef expression
block/blk-mq.c:4482:16: warning: incorrect type in argument 1 (different =
address spaces)
block/blk-mq.c:4482:16:    expected void const *objp
block/blk-mq.c:4482:16:    got struct blk_mq_hw_ctx *[noderef] __rcu *que=
ue_hw_ctx
block/blk-mq.c:4627:41: warning: incorrect type in initializer (different=
 address spaces)
block/blk-mq.c:4627:41:    expected struct blk_mq_hw_ctx **hctxs
block/blk-mq.c:4627:41:    got struct blk_mq_hw_ctx *[noderef] __rcu *que=
ue_hw_ctx
block/blk-mq.c:5358:31: warning: dereference of noderef expression

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-mq.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/block/blk-mq.c b/block/blk-mq.c
index d3fa7abcffb5..bc10eee503ca 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -736,6 +736,18 @@ static unsigned int blk_mq_housekeeping_cpu(void)
 	return cpu;
 }
=20
+/*
+ * Return a hardware queue pointer. The caller must hold a q_usage_count=
er
+ * reference. q->queue_hw_ctx is allocated when the request queue is
+ * initialized and is only reallocated while the request queue is frozen=
.
+ */
+static inline struct blk_mq_hw_ctx *queue_hctx_entered(struct request_qu=
eue *q,
+						       unsigned int id)
+{
+	return rcu_dereference_protected(q->queue_hw_ctx,
+			!percpu_ref_is_zero(&q->q_usage_counter))[id];
+}
+
 struct request *blk_mq_alloc_request_hctx(struct request_queue *q,
 	blk_opf_t opf, blk_mq_req_flags_t flags, unsigned int hctx_idx)
 {
@@ -782,7 +794,7 @@ struct request *blk_mq_alloc_request_hctx(struct requ=
est_queue *q,
 	 * If not tell the caller that it should skip this queue.
 	 */
 	ret =3D -EXDEV;
-	data.hctx =3D q->queue_hw_ctx[hctx_idx];
+	data.hctx =3D queue_hctx_entered(q, hctx_idx);
 	if (!blk_mq_hw_queue_mapped(data.hctx))
 		goto out_queue_exit;
 	cpu =3D cpumask_first_and(data.hctx->cpumask, cpu_online_mask);
@@ -4479,7 +4491,7 @@ void blk_mq_release(struct request_queue *q)
 		kobject_put(&hctx->kobj);
 	}
=20
-	kfree(q->queue_hw_ctx);
+	kfree(rcu_access_pointer(q->queue_hw_ctx));
=20
 	/*
 	 * release .mq_kobj and sw queue's kobject now because
@@ -4624,7 +4636,9 @@ static void __blk_mq_realloc_hw_ctxs(struct blk_mq_=
tag_set *set,
 				     struct request_queue *q)
 {
 	int i, j, end;
-	struct blk_mq_hw_ctx **hctxs =3D q->queue_hw_ctx;
+	struct blk_mq_hw_ctx **hctxs =3D
+		rcu_dereference_protected(q->queue_hw_ctx,
+					  lockdep_is_held(&set->tag_list_lock));
=20
 	if (q->nr_hw_queues < set->nr_hw_queues) {
 		struct blk_mq_hw_ctx **new_hctxs;
@@ -5355,7 +5369,7 @@ int blk_mq_poll(struct request_queue *q, blk_qc_t c=
ookie,
 	 */
 	if (cookie >=3D q->nr_hw_queues)
 		return 0;
-	hctx =3D q->queue_hw_ctx[cookie];
+	hctx =3D queue_hctx_entered(q, cookie);
 	if (hctx->type !=3D HCTX_TYPE_POLL)
 		return 0;
 	return blk_hctx_poll(q, hctx, iob, flags);
