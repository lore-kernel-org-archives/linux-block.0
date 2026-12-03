Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263273;
	b=NNeXZZQe8yuVMjixQVt8KYgPk/2UgCE3vxx2WO3t7lrNlstXNPCls474ierEaMtN9HDQ
	 pIxBxxkWsLYVtbhF8K522R/+HSdWdtV1pnyVJXCUszVxkVkE8ivV32/FBITf7/11eH9LW
	 BRKoN0VOhxlvkQrLgSjqIcBR1z072ET5h2cKQVrhu/+AERZWxsnW/8UXemPijYdvPQ13h
	 j8c1AwMC07ofYQfVBKYm+SVG6ZnXHmLSvSNJmxjMDD4H6fDbm2alPfPFSBf8/gTTDYqe2
	 q69O71C8qP85NZ4D+gu4BuF8N5QiR+CWPytV+1RfFPNBYTv2uIj6pYlKq1VpXuctAkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=jqCW8rQxd+Sljq+MzV2YLdR3NQdKXEFMVEj4IZK/EZw=;
	b=bMgY6+0TKwRU82dZUvKiGrk0wtSQcKDVLmiqopafTEK1ph49HWdI23CXttGtTEg7bMWl
	 zqgo6aPO9diD3OaCuHdbCtZk1+vw/m0vPp5JHdFb+jJ/c9d9sj/wOVZhG2eRMTgoCLQAv
	 zH6fJC8q4Jg7m6uZ1RAnB5acqdKZLk7TgixCqmpgO0jEicivOqv3ynyRz6IfytHd8VoII
	 X9qs6nfWRRtW+2VVeJqAPMaY73xmA+rvHNzYCuiIfWKHMVbqJbMnS/kXLKSK3oSYkP2l5
	 o1hg8RTz58FyoBvnq+him/b/sLrcg7lwo1/SfyeBK5hPvnmLLaDdUZ4AGW2XYrxISZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Tao9i8vd;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F72606A322
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F72606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Tao9i8vd
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXS5dlvzlfl7s;
	Thu,  3 Dec 2026 02:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263269; x=1798855270; bh=jqCW8
	rQxd+Sljq+MzV2YLdR3NQdKXEFMVEj4IZK/EZw=; b=Tao9i8vdM6uReafdnjTa9
	z8OpPIZ6BsoH+L3U4+U+NQcpazMlo4WDLBOKR7RtyJdzbxqGM6F/ScOGNHQ32B17
	tmWeL7lBrTz8R+vJ2NtA+mHMRgvwba3yKCyYXMO5M3e7AnQqaXxZUWEnVvtfc/TQ
	Vh5GWJqlTMSmrfs1+FwgJ7nAQLVfztvxl7X+PaXjgFrg/E7T/Nkpu1KwIEOmEha/
	TpHu9lvWDO7aiLIdnG5Vr38CEA8hdh/zspSTkSvtpAOlACe0MMA92c1j+Em1ns/7
	ZWHBPn2WWc0/hSU1Oy/GzZQtERcrBfVXHt1jx9yPTvPTxKxwiKnHos8tvhBoZMi2
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Omx_ABH3KmnP; Thu,  3 Dec 2026 02:01:09 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXP4nC9zlfl7Y;
	Thu,  3 Dec 2026 02:01:09 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 28/52] blk-mq-sched: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:51 -0800
Message-ID: <fe3acf533a3cfaf561f7bbfbace3e921b2b39570.1796261587.git.bvanassche@acm.org>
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

Annotate the scheduler resource allocation functions that are called
with set->update_nr_hwq_lock held and the scheduler initialization and
teardown functions that are called with q->elevator_lock held with
__must_hold():
- blk_mq_alloc_sched_ctx_batch()
- blk_mq_alloc_sched_res_batch()
- blk_mq_init_sched()
- blk_mq_exit_sched()

Annotate both the declarations in blk-mq-sched.h and the definitions
such that Clang's context analysis verifies all callers, including the
callers in block/elevator.c and block/blk-mq.c. Do not annotate
blk_mq_free_sched_res_batch() since it has no callers.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-mq-sched.c |  4 ++++
 block/blk-mq-sched.h | 12 ++++++++----
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index 39676db0d54f..4c868f4a839a 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -486,6 +486,7 @@ void blk_mq_free_sched_ctx_batch(struct xarray *elv_t=
bl)
=20
 int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
 		struct blk_mq_tag_set *set)
+	__must_hold(&set->update_nr_hwq_lock)
 {
 	struct request_queue *q;
 	struct elv_change_ctx *ctx;
@@ -572,6 +573,7 @@ int blk_mq_alloc_sched_res(struct request_queue *q,
=20
 int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
 		struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
+	__must_hold(&set->update_nr_hwq_lock)
 {
 	struct elv_change_ctx *ctx;
 	struct request_queue *q;
@@ -617,6 +619,7 @@ int blk_mq_alloc_sched_res_batch(struct xarray *elv_t=
bl,
 /* caller must have a reference to @e, will grab another one if successf=
ul */
 int blk_mq_init_sched(struct request_queue *q, struct elevator_type *e,
 		struct elevator_resources *res)
+	__must_hold(&q->elevator_lock)
 {
 	unsigned int flags =3D q->tag_set->flags;
 	struct elevator_tags *et =3D res->et;
@@ -689,6 +692,7 @@ void blk_mq_sched_free_rqs(struct request_queue *q)
 }
=20
 void blk_mq_exit_sched(struct request_queue *q, struct elevator_queue *e=
)
+	__must_hold(&q->elevator_lock)
 {
 	struct blk_mq_hw_ctx *hctx;
 	unsigned long i;
diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
index 5678e15bd33c..14fe11206e9e 100644
--- a/block/blk-mq-sched.h
+++ b/block/blk-mq-sched.h
@@ -19,8 +19,10 @@ void __blk_mq_sched_restart(struct blk_mq_hw_ctx *hctx=
);
 void blk_mq_sched_dispatch_requests(struct blk_mq_hw_ctx *hctx);
=20
 int blk_mq_init_sched(struct request_queue *q, struct elevator_type *e,
-		struct elevator_resources *res);
-void blk_mq_exit_sched(struct request_queue *q, struct elevator_queue *e=
);
+		struct elevator_resources *res)
+	__must_hold(&q->elevator_lock);
+void blk_mq_exit_sched(struct request_queue *q, struct elevator_queue *e=
)
+	__must_hold(&q->elevator_lock);
 void blk_mq_sched_free_rqs(struct request_queue *q);
=20
 struct elevator_tags *blk_mq_alloc_sched_tags(struct blk_mq_tag_set *set=
,
@@ -30,9 +32,11 @@ int blk_mq_alloc_sched_res(struct request_queue *q,
 		struct elevator_resources *res,
 		unsigned int nr_hw_queues);
 int blk_mq_alloc_sched_res_batch(struct xarray *elv_tbl,
-		struct blk_mq_tag_set *set, unsigned int nr_hw_queues);
+		struct blk_mq_tag_set *set, unsigned int nr_hw_queues)
+	__must_hold(&set->update_nr_hwq_lock);
 int blk_mq_alloc_sched_ctx_batch(struct xarray *elv_tbl,
-		struct blk_mq_tag_set *set);
+		struct blk_mq_tag_set *set)
+	__must_hold(&set->update_nr_hwq_lock);
 void blk_mq_free_sched_ctx_batch(struct xarray *elv_tbl);
 void blk_mq_free_sched_tags(struct elevator_tags *et,
 		struct blk_mq_tag_set *set);
