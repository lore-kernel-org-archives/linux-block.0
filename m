Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263270;
	b=r8HF/l8vv76qnd+pZ+A5XKYoDB5iArZLQ+7MHt9018VdkGakUc9ESUXAZTkCf3xq6N5R
	 l3Ba29s8k/QFO39PhlmrpG1eoxnvrlmkdbTIMMid6kn9nOfXLSHvaPsz7bl7mhfbcEo70
	 cN5pY+ugcDWMpZuAuMEwfHfYk6PVTQzKwW5P4Uppdwp4+k+TxfyFPPTNrYcRyS0NNhQWs
	 HPXgqYhRnAvGg2xGQFaxzh1ceS2tnjg/nI69FjAuNX1eSNuFx5VwgSybasdFqJH2cNlzY
	 wgUrOP7GF15azLwsGqhdiL6liUgJvvJakBaur6Pg/PaZZArNsdyRJgylbUhDDstPBhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=j88Oeh8IwHDzxemwUsoqml6dgiG9msAWArvTcQzNQaI=;
	b=aCD0Pre5+ymmlmZ3DQz5P8bphIr1nyOvi+UkzM6poF4fIuA1YsIwFRuCTAHg33+FmDR+
	 GzgBezSAHtj9MDHfrrg5FfYqGYHCBZOFDDA0g3lDRwDtMntSZM2Ar9u8v4SEeb3XQYZEY
	 ey9ltNCUGwDlqkbqSPNjZ8SwMp0N+aca6uvQWQUZnO2QVTBG+/8otHkuHp0mt5QhsraF0
	 Np2df8BATmE9sHrFTUDXB8f+orW5zw9WBBFSDpYAc3xBCjgN1IM7x7Uxf0kus7xEUW7cA
	 3fvDZpoO6ac8m5jMXqkRwoITL3qYC1K1CM+Zf3lB+CadExO2FNq5OIm/Q7OpjY5xGWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JLo3BwLi;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86442606A333
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86442606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=JLo3BwLi
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXQ2CS6zlfl7l;
	Thu,  3 Dec 2026 02:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263267; x=1798855268; bh=j88Oe
	h8IwHDzxemwUsoqml6dgiG9msAWArvTcQzNQaI=; b=JLo3BwLiMSPUdOeMQB4Bv
	v7o5eLD3rvnPRuhZG1Mdie63ADA6hi1JdTeFZYZohTKkv4dNQQ5eGTb1r2XEh0z1
	yfE4gIalXjiP3JpRoVZOXOc63wKfc4fowPnULcBybArXwInjDX6VwslNH6npduIZ
	xKkQ9P4lX3DNkFxC7rA/0ZcX0W0AAvRWnSSYdLB0dP7u0CYoQy8D+JiT9q8MHFB0
	+J9KMh7h2pGdA7AUS0B9haqsJjoj5nps6ALOsu3Y2l8XBETnp/pcPaixCRWuiOEe
	TfNma6u6lKOCEMWOYzMaiJ4ObjwJTiJHN7LhfiNVrq3fAx8T6/TONx5qcl0KM//p
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id jkD7PFth67X2; Thu,  3 Dec 2026 02:01:07 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXM4QbtzlfwHP;
	Thu,  3 Dec 2026 02:01:07 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 25/52] blk-mq: Annotate blk_mq_ctx::rq_lists with __guarded_by()
Date: Wed,  2 Dec 2026 17:59:48 -0800
Message-ID: <a8c9db9a4e70b79ad58b1e4b921311f68e44a9e7.1796261587.git.bvanassche@acm.org>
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

The software queue request lists in struct blk_mq_ctx are only
modified and traversed with blk_mq_ctx::lock held. Mark them with
__guarded_by(&lock) so that Clang's context analysis can check this.

Use scoped_guard(spinlock_init) when initializing the lists, and add a
__must_hold() annotation to the debugfs seq_file ->next() callback.
That callback runs with the lock held, because ->start() acquires it
and ->stop() releases it.

The lockless check in blk_mq_sched_bio_merge() uses
list_empty_careful(), which is already annotated as an intentional
lockless access, so it does not need any changes.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-mq-debugfs.c | 1 +
 block/blk-mq.c         | 6 +++---
 block/blk-mq.h         | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/block/blk-mq-debugfs.c b/block/blk-mq-debugfs.c
index 6754d8f9449c..1a8b655952f6 100644
--- a/block/blk-mq-debugfs.c
+++ b/block/blk-mq-debugfs.c
@@ -506,6 +506,7 @@ static void *ctx_##name##_rq_list_start(struct seq_fi=
le *m, loff_t *pos) \
 									\
 static void *ctx_##name##_rq_list_next(struct seq_file *m, void *v,	\
 				     loff_t *pos)			\
+	__must_hold(&TO_CTX(m)->lock)					\
 {									\
 	struct blk_mq_ctx *ctx =3D m->private;				\
 									\
diff --git a/block/blk-mq.c b/block/blk-mq.c
index 79433fd00b78..2e704b501ac9 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -4167,9 +4167,9 @@ static void blk_mq_init_cpu_queues(struct request_q=
ueue *q,
 		int k;
=20
 		__ctx->cpu =3D i;
-		spin_lock_init(&__ctx->lock);
-		for (k =3D HCTX_TYPE_DEFAULT; k < HCTX_MAX_TYPES; k++)
-			INIT_LIST_HEAD(&__ctx->rq_lists[k]);
+		scoped_guard(spinlock_init, &__ctx->lock)
+			for (k =3D HCTX_TYPE_DEFAULT; k < HCTX_MAX_TYPES; k++)
+				INIT_LIST_HEAD(&__ctx->rq_lists[k]);
=20
 		__ctx->queue =3D q;
=20
diff --git a/block/blk-mq.h b/block/blk-mq.h
index a9203dfbbc2f..7d5e59f5c33a 100644
--- a/block/blk-mq.h
+++ b/block/blk-mq.h
@@ -19,7 +19,7 @@ struct blk_mq_ctxs {
 struct blk_mq_ctx {
 	struct {
 		spinlock_t		lock;
-		struct list_head	rq_lists[HCTX_MAX_TYPES];
+		struct list_head	rq_lists[HCTX_MAX_TYPES] __guarded_by(&lock);
 	} ____cacheline_aligned_in_smp;
=20
 	unsigned int		cpu;
