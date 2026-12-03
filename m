Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263262;
	b=QDHobURg1xB4+hB6lU5mIjm9eMzFvu6AEDqUNYUDvrPY6AT4ThNUZMZ2IyIPIGYG1ZVM
	 JtHDIUQNywDATiRKcI+0/cXH1zPmgjTNC0mQHBuf+JTcKmEjHMjopT8LWMpHyW0JGR2su
	 gqXfN5LJlYK4Hhfm90Fxo23ugzv3Ic+DbwP4apetjMvHTFznJLl0Sohtni19mnLKYWLJ0
	 MPURYlqT4tpKWhFeGXJd9s2/FOC0R723kETSUIQPaCbAH5jfhGBeY1SHA/jsfSBwU1jap
	 miD3Dz1TdHSdXVGbLQz9GHeTtbpujYn3eyMH3authOvtTDFw9LK9gmZt5auzqBbGROQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=swFxEZBZw4bEPuXyBRjSW5QA3UAmoRg1mbEcqBi88Rc=;
	b=B+umvnge6ixMMSJwN4Oqdomc980ygfdzwrGmXUK+BSka4kmLF9UQSJw8miP5OOhoFaVk
	 3NJdxHbJb5uKznwhRkeD/+9aKmtWxuDxdAjtIULu2/Ts/385BUdokmxc+5qoXzmnzTfoh
	 cT/IYaqm0e1o3qvg6q1tDKzQkowCZ/y7j10+va92jl0X1fBBUZnGyYxClgwViZvcgG3o2
	 PuwYV/klhBFV9OdiN+w1ojLFc3xZBYoxGS+tuD8AinDvK+gX1HWIEyNTg80E6OomPM/Cr
	 3Wa/Zer/Fo/SgJxx+xSrk4RNGZ5M4Ts/mr9nL+r0x/fCJUt5EztvT8o+yUdzergojsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=C6XxCigV;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF218606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF218606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=C6XxCigV
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXD6hGlzlfvpx;
	Thu,  3 Dec 2026 02:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263256; x=1798855257; bh=swFxE
	ZBZw4bEPuXyBRjSW5QA3UAmoRg1mbEcqBi88Rc=; b=C6XxCigVq2qcD15ITQAtm
	myeuunRun+30RlsgXqGytjcW/fF4Vf+d6/O0aNeGEfwbsTcKgdyViZeo6r6Bofys
	19fEhWlkYSYKWbjqA2EgEsEqL4DI1VXV/tmqoitbdglDra1QKlbspajWaDVX1B+F
	/PF3Rc+pa+WtWKFBm1aPUsp5jRtBHu45S35LAJqRmHYPEclh5oyBbYGJoliQfCIl
	m+IUSd5UvI2te4KamumljeUlln6JECAahkb6vQklkmG9/ckkHYuTnVLcnwpUrUvC
	+2XwPFlI/VHGIsCr5RPABzMUOSxtVEwe3XJD2oQnsMKUZ7MFJWReZ7FH1Y20SSYN
	w==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id vGtr-lQhLtvO; Thu,  3 Dec 2026 02:00:56 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX65y97zlfvqM;
	Thu,  3 Dec 2026 02:00:54 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 05/52] mq-deadline: Add lock context annotations
Date: Wed,  2 Dec 2026 17:59:28 -0800
Message-ID: <577eb73caf400dc859a82e029ef3a52d52d58bb5.1796261587.git.bvanassche@acm.org>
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

Annotate the mq-deadline functions that are called with dd->lock held
with __must_hold():
- dd_queued(), dd_start_request(), __dd_dispatch_request(),
  dd_dispatch_prio_aged_requests() and dd_owned_by_driver() require
  dd->lock.
- dd_request_merge(), dd_request_merged() and dd_merged_requests() are
  elevator callbacks that are called with the deadline_data lock held.
  Express that lock in terms of the request queue argument.
- dd_insert_request() requires the deadline_data lock of the request
  queue associated with its hctx argument.

Move the DD_DATA_FROM_RQ() macro definition up such that it can be used
in the above annotations. The macro definition itself is unchanged.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/mq-deadline.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/block/mq-deadline.c b/block/mq-deadline.c
index ea8888f13a7c..d8deba7ba18d 100644
--- a/block/mq-deadline.c
+++ b/block/mq-deadline.c
@@ -103,6 +103,9 @@ struct deadline_data {
 	spinlock_t lock;
 };
=20
+#define DD_DATA_FROM_RQ(rq)					\
+	((struct deadline_data *)(rq)->elevator->elevator_data)
+
 /* Maps an I/O priority class to a deadline scheduler priority. */
 static const enum dd_prio ioprio_class_to_prio[] =3D {
 	[IOPRIO_CLASS_NONE]	=3D DD_BE_PRIO,
@@ -183,6 +186,7 @@ static void deadline_remove_request(struct request_qu=
eue *q,
=20
 static void dd_request_merged(struct request_queue *q, struct request *r=
eq,
 			      enum elv_merge type)
+	__must_hold(&DD_DATA_FROM_RQ(q)->lock)
 {
 	struct deadline_data *dd =3D q->elevator->elevator_data;
 	const u8 ioprio_class =3D dd_rq_ioclass(req);
@@ -203,6 +207,7 @@ static void dd_request_merged(struct request_queue *q=
, struct request *req,
  */
 static void dd_merged_requests(struct request_queue *q, struct request *=
req,
 			       struct request *next)
+	__must_hold(&DD_DATA_FROM_RQ(q)->lock)
 {
 	struct deadline_data *dd =3D q->elevator->elevator_data;
 	const u8 ioprio_class =3D dd_rq_ioclass(next);
@@ -244,6 +249,7 @@ static void deadline_move_request(struct dd_per_prio =
*per_prio,
=20
 /* Number of requests queued for a given priority level. */
 static u32 dd_queued(struct deadline_data *dd, enum dd_prio prio)
+	__must_hold(&dd->lock)
 {
 	const struct io_stats_per_prio *stats =3D &dd->per_prio[prio].stats;
=20
@@ -305,6 +311,7 @@ static bool started_after(struct deadline_data *dd, s=
truct request *rq,
 static struct request *dd_start_request(struct deadline_data *dd,
 					enum dd_data_dir data_dir,
 					struct request *rq)
+	__must_hold(&dd->lock)
 {
 	u8 ioprio_class =3D dd_rq_ioclass(rq);
 	enum dd_prio prio =3D ioprio_class_to_prio[ioprio_class];
@@ -322,6 +329,7 @@ static struct request *dd_start_request(struct deadli=
ne_data *dd,
 static struct request *__dd_dispatch_request(struct deadline_data *dd,
 					     struct dd_per_prio *per_prio,
 					     unsigned long latest_start)
+	__must_hold(&dd->lock)
 {
 	struct request *rq, *next_rq;
 	enum dd_data_dir data_dir;
@@ -416,6 +424,7 @@ static struct request *__dd_dispatch_request(struct d=
eadline_data *dd,
  */
 static struct request *dd_dispatch_prio_aged_requests(struct deadline_da=
ta *dd,
 						      unsigned long now)
+	__must_hold(&dd->lock)
 {
 	struct request *rq;
 	enum dd_prio prio;
@@ -573,6 +582,7 @@ static int dd_init_sched(struct request_queue *q, str=
uct elevator_queue *eq)
  */
 static int dd_request_merge(struct request_queue *q, struct request **rq=
,
 			    struct bio *bio)
+	__must_hold(&DD_DATA_FROM_RQ(q)->lock)
 {
 	struct deadline_data *dd =3D q->elevator->elevator_data;
 	const u8 ioprio_class =3D IOPRIO_PRIO_CLASS(bio->bi_ioprio);
@@ -625,6 +635,7 @@ static bool dd_bio_merge(struct request_queue *q, str=
uct bio *bio,
  */
 static void dd_insert_request(struct blk_mq_hw_ctx *hctx, struct request=
 *rq,
 			      blk_insert_t flags, struct list_head *free)
+	__must_hold(&DD_DATA_FROM_RQ(hctx->queue)->lock)
 {
 	struct request_queue *q =3D hctx->queue;
 	struct deadline_data *dd =3D q->elevator->elevator_data;
@@ -798,8 +809,6 @@ static const struct elv_fs_entry deadline_attrs[] =3D=
 {
 };
=20
 #define RQ_FROM_SEQ_FILE(m) ((struct request_queue *)(m)->private)
-#define DD_DATA_FROM_RQ(rq)					\
-	((struct deadline_data *)(rq)->elevator->elevator_data)
=20
 #ifdef CONFIG_BLK_DEBUG_FS
 #define DEADLINE_DEBUGFS_DDIR_ATTRS(prio, data_dir, name)		\
@@ -907,6 +916,7 @@ static int dd_queued_show(void *data, struct seq_file=
 *m)
=20
 /* Number of requests owned by the block driver for a given priority. */
 static u32 dd_owned_by_driver(struct deadline_data *dd, enum dd_prio pri=
o)
+	__must_hold(&dd->lock)
 {
 	const struct io_stats_per_prio *stats =3D &dd->per_prio[prio].stats;
=20
