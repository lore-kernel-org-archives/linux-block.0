Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263274;
	b=b+3snwHwr/8bUZmVHvFv6nr1Oo4G2dIdsmFZuQQBYLlZ6uvThZOEW7HqJCUlQw6aMPGt
	 +yrmjG5ew6Dg7q4HGEUW/rgOscn5sRy1SO+S3ig3TS68FzaZwAUSKMuo/gOfMSvXewTXH
	 ZlldMZbGgaEdi9jrsJKJkeJ+XkV+tEJbAEX4jCinLSEW5o4oQmiuBuJy3snW9fCJWy38+
	 HVPMdPLUQT5CjwcZTx38KbwJzq2auiTXIwHP/5JOFGa7lRwd/p4PmeUXY2rXdFs7LChHZ
	 Ub+8Guf6fPoXcQj6JYKiIrc0aITPP45B1p9c20igL+TJ1/dvr7ijqe6eFLb8Cmw8bGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=sEDMwRFFZ+FWPOmTFbaedT+aYh3gVmt9RJHSbhN8fDc=;
	b=J0wcwokR0Wl2vtPKdijglozfDNiCSGncUOuNl/7qkMDpOGhwYAR5PysNLKYFlKZIAfF2
	 RIkZnsG2x40rk94YWlcHWCwBJqEtmnsur5/mddIltlWcj1AHiiUatV1qs7vxG/JsqS8i4
	 TWpAQCeVs/CDcfJ+pa4SfGhIscAmS+QUWOlKGr1yWPc4/rxthzFHmUgmIB54zY2cB3yVX
	 +kGQxyBUMm8yFHYdBaKp7h6UMcVLISd8jf6FKDQMEgQgrkQqABQsFpQXjnVM4lMaw/I6K
	 8aukB+2EBUDVa4EtTKq1LAK5lUPmX6pW1x9bv9YZ/BDEEsLtYmESw89voIB7K58kCAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=mFOB1GJ7;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747FE606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 747FE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=mFOB1GJ7
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXV1n3Xzlfl8S;
	Thu,  3 Dec 2026 02:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263269; x=1798855270; bh=sEDMw
	RFFZ+FWPOmTFbaedT+aYh3gVmt9RJHSbhN8fDc=; b=mFOB1GJ7o980/E3vP9XvZ
	PaEM9lsLoExoFnkhYjGUq9nkPTyqE3USgx155u+04Hh8Te9O+vRPQ3ssPqSYuOsQ
	/gt21ltJBD1ilRDMKp9jA6ZxomSi1HG3CwHO1ndbDgCAZJfV0RGk0RHA3rZl/hgd
	b1/8/koLYO5fYaDbYCQh9RE0BHCi4FAhcE2E3UqKz+ArgOyYjdEjjOfek5V9aNhz
	V/HoKXgH7f33D+7e7m5PQIJ3FjyfRpauTOeKaWu0df+20IXauNvBVExD9Ch+QOQy
	OxuQWkb+qEM+Fv0gayAJInbmyhhgyhG/ePJnHXP2C46CmMb13dOOKN/WSYMUeE9d
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 1m0TR9MuTO8x; Thu,  3 Dec 2026 02:01:09 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXP09xSzlfl8j;
	Thu,  3 Dec 2026 02:01:08 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 27/52] blk-mq-debugfs: Add __must_hold() annotations for q->debugfs_mutex
Date: Wed,  2 Dec 2026 17:59:50 -0800
Message-ID: <0dd8318f3301d14f7c9cda78c6bb51f918fbb533.1796261587.git.bvanassche@acm.org>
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

Several blk-mq debugfs registration and unregistration functions must
be called with q->debugfs_mutex held. Some of these functions
already verify this with lockdep_assert_held(). Additionally annotate
these functions with __must_hold(&q->debugfs_mutex) such that Clang
verifies the locking requirements at compile time:
- debugfs_create_files()
- blk_mq_debugfs_register()
- blk_mq_debugfs_register_ctx()
- blk_mq_debugfs_register_hctx()
- blk_mq_debugfs_register_sched()
- blk_mq_debugfs_unregister_sched()
- blk_mq_debugfs_register_sched_hctx()
- blk_mq_debugfs_unregister_sched_hctx()
- blk_mq_debugfs_register_rq_qos()

Pass q to blk_mq_debugfs_register_ctx() instead of deriving it from
hctx->queue since Clang's context analysis cannot determine that
q->debugfs_mutex and hctx->queue->debugfs_mutex are the same mutex. No
functional change is intended since blk_mq_debugfs_register_hctx(), the
only caller of that function, is only called with q =3D=3D hctx->queue.

Annotate the declarations in blk-mq-debugfs.h, the definitions and also
the inline stubs that are used if CONFIG_BLK_DEBUG_FS=3Dn such that the
locking requirements do not depend on the kernel configuration. Include
<linux/blkdev.h> in blk-mq-debugfs.h so that struct request_queue is
defined for &q->debugfs_mutex in both configurations.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/blk-mq-debugfs.c | 17 +++++++++++++----
 block/blk-mq-debugfs.h | 34 +++++++++++++++++++++++++---------
 2 files changed, 38 insertions(+), 13 deletions(-)

diff --git a/block/blk-mq-debugfs.c b/block/blk-mq-debugfs.c
index 204882455e7e..09b7b8906a8b 100644
--- a/block/blk-mq-debugfs.c
+++ b/block/blk-mq-debugfs.c
@@ -625,6 +625,7 @@ static const struct blk_mq_debugfs_attr blk_mq_debugf=
s_ctx_attrs[] =3D {
 static void debugfs_create_files(struct request_queue *q, struct dentry =
*parent,
 				 void *data,
 				 const struct blk_mq_debugfs_attr *attr)
+	__must_hold(&q->debugfs_mutex)
 {
 	lockdep_assert_held(&q->debugfs_mutex);
 	/*
@@ -643,6 +644,7 @@ static void debugfs_create_files(struct request_queue=
 *q, struct dentry *parent,
 }
=20
 void blk_mq_debugfs_register(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex)
 {
 	struct blk_mq_hw_ctx *hctx;
 	unsigned long i;
@@ -657,8 +659,10 @@ void blk_mq_debugfs_register(struct request_queue *q=
)
 	blk_mq_debugfs_register_rq_qos(q);
 }
=20
-static void blk_mq_debugfs_register_ctx(struct blk_mq_hw_ctx *hctx,
+static void blk_mq_debugfs_register_ctx(struct request_queue *q,
+					struct blk_mq_hw_ctx *hctx,
 					struct blk_mq_ctx *ctx)
+	__must_hold(&q->debugfs_mutex)
 {
 	struct dentry *ctx_dir;
 	char name[20];
@@ -666,12 +670,12 @@ static void blk_mq_debugfs_register_ctx(struct blk_=
mq_hw_ctx *hctx,
 	snprintf(name, sizeof(name), "cpu%u", ctx->cpu);
 	ctx_dir =3D debugfs_create_dir(name, hctx->debugfs_dir);
=20
-	debugfs_create_files(hctx->queue, ctx_dir, ctx,
-			     blk_mq_debugfs_ctx_attrs);
+	debugfs_create_files(q, ctx_dir, ctx, blk_mq_debugfs_ctx_attrs);
 }
=20
 void blk_mq_debugfs_register_hctx(struct request_queue *q,
 				  struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex)
 {
 	struct blk_mq_ctx *ctx;
 	char name[20];
@@ -687,7 +691,7 @@ void blk_mq_debugfs_register_hctx(struct request_queu=
e *q,
 			     blk_mq_debugfs_hctx_attrs);
=20
 	hctx_for_each_ctx(hctx, ctx, i)
-		blk_mq_debugfs_register_ctx(hctx, ctx);
+		blk_mq_debugfs_register_ctx(q, hctx, ctx);
 }
=20
 void blk_mq_debugfs_unregister_hctx(struct blk_mq_hw_ctx *hctx)
@@ -721,6 +725,7 @@ void blk_mq_debugfs_unregister_hctxs(struct request_q=
ueue *q)
 }
=20
 void blk_mq_debugfs_register_sched(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex)
 {
 	struct elevator_type *e =3D q->elevator->type;
=20
@@ -742,6 +747,7 @@ void blk_mq_debugfs_register_sched(struct request_que=
ue *q)
 }
=20
 void blk_mq_debugfs_unregister_sched(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex)
 {
 	lockdep_assert_held(&q->debugfs_mutex);
=20
@@ -782,6 +788,7 @@ static void blk_mq_debugfs_register_rqos(struct rq_qo=
s *rqos)
 }
=20
 void blk_mq_debugfs_register_rq_qos(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex)
 {
 	lockdep_assert_held(&q->debugfs_mutex);
=20
@@ -797,6 +804,7 @@ void blk_mq_debugfs_register_rq_qos(struct request_qu=
eue *q)
=20
 void blk_mq_debugfs_register_sched_hctx(struct request_queue *q,
 					struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex)
 {
 	struct elevator_type *e =3D q->elevator->type;
=20
@@ -821,6 +829,7 @@ void blk_mq_debugfs_register_sched_hctx(struct reques=
t_queue *q,
=20
 void blk_mq_debugfs_unregister_sched_hctx(struct request_queue *q,
 					  struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex)
 {
 	lockdep_assert_held(&q->debugfs_mutex);
=20
diff --git a/block/blk-mq-debugfs.h b/block/blk-mq-debugfs.h
index f75bb358db09..f614d43ef9b7 100644
--- a/block/blk-mq-debugfs.h
+++ b/block/blk-mq-debugfs.h
@@ -2,12 +2,14 @@
 #ifndef INT_BLK_MQ_DEBUGFS_H
 #define INT_BLK_MQ_DEBUGFS_H
=20
+#include <linux/blkdev.h>
+
+struct blk_mq_hw_ctx;
+
 #ifdef CONFIG_BLK_DEBUG_FS
=20
 #include <linux/seq_file.h>
=20
-struct blk_mq_hw_ctx;
-
 struct blk_mq_debugfs_attr {
 	const char *name;
 	umode_t mode;
@@ -20,28 +22,37 @@ struct blk_mq_debugfs_attr {
 int __blk_mq_debugfs_rq_show(struct seq_file *m, struct request *rq);
 int blk_mq_debugfs_rq_show(struct seq_file *m, void *v);
=20
-void blk_mq_debugfs_register(struct request_queue *q);
+void blk_mq_debugfs_register(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex);
 void blk_mq_debugfs_register_hctx(struct request_queue *q,
-				  struct blk_mq_hw_ctx *hctx);
+				  struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex);
 void blk_mq_debugfs_unregister_hctx(struct blk_mq_hw_ctx *hctx);
 void blk_mq_debugfs_register_hctxs(struct request_queue *q);
 void blk_mq_debugfs_unregister_hctxs(struct request_queue *q);
=20
-void blk_mq_debugfs_register_sched(struct request_queue *q);
-void blk_mq_debugfs_unregister_sched(struct request_queue *q);
+void blk_mq_debugfs_register_sched(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex);
+void blk_mq_debugfs_unregister_sched(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex);
 void blk_mq_debugfs_register_sched_hctx(struct request_queue *q,
-				       struct blk_mq_hw_ctx *hctx);
+				       struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex);
 void blk_mq_debugfs_unregister_sched_hctx(struct request_queue *q,
-					  struct blk_mq_hw_ctx *hctx);
+					  struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex);
=20
-void blk_mq_debugfs_register_rq_qos(struct request_queue *q);
+void blk_mq_debugfs_register_rq_qos(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex);
 #else
 static inline void blk_mq_debugfs_register(struct request_queue *q)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
 static inline void blk_mq_debugfs_register_hctx(struct request_queue *q,
 						struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
@@ -58,24 +69,29 @@ static inline void blk_mq_debugfs_unregister_hctxs(st=
ruct request_queue *q)
 }
=20
 static inline void blk_mq_debugfs_register_sched(struct request_queue *q=
)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
 static inline void blk_mq_debugfs_unregister_sched(struct request_queue =
*q)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
 static inline void blk_mq_debugfs_register_sched_hctx(struct request_que=
ue *q,
 						      struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
 static inline void blk_mq_debugfs_unregister_sched_hctx(struct request_q=
ueue *q,
 							struct blk_mq_hw_ctx *hctx)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
 static inline void blk_mq_debugfs_register_rq_qos(struct request_queue *=
q)
+	__must_hold(&q->debugfs_mutex)
 {
 }
=20
