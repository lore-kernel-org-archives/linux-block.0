Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263262;
	b=3aWyTMEl8jVkkT3m376stOxEjCHXudWjLQ1x7Ej/o2CzaPEqWoUC2Ih15+ar+vXRqy4U
	 PDynb89BIjY3rZqeRJSJXiUEbZp7wfB9QSes36NY6fu3DMAQEXaG2a76U+JbkPn6SMcop
	 +MU2y72QqiQMVTL6xT7MapVgjUlUevuOng/k1v6OAK3+D76eR3XjhX2qzg4vLkpMZ1p2r
	 MfY1cBVQuK0TQJmCzQbKf9DS9w1yxXGArzM/EcgjsFJD00Dtqm/NaskvTNEve8NXwxCy5
	 daC43qOqfrrXsenc6LvRpadHnrLXKKACKWhOxkXbfVA4IJIkghRr0dHKt01n70w85IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=EjUKu8x4i0liSQU9W1RtYQG0cueadhCTYD8yLMlwd/k=;
	b=x6F1Hy+HXkHiXEG/5H2mriyI2CkvEllgMFi0+UqdvQuzgquRIYYzITPrrmvtxMBg+GeU
	 DSUvjeEjPcRZrHh/tV/BrhlebkNIJKkn8W7hdRqF+XMQAnMsTfyfrH7cwBiH6MqfFVZ+J
	 UPKlOgCoM8rPbqxCkjQNDs1eT54SVRV44/3DVzwNdkIFEhQZW/jIM+QjcS+uRlTROpduN
	 +N8dsW7noOxbrvk9c1tg/uKRxU4RRKVOIHvzl3cI9I8ZP0+94xl2J9dgzRk3Nq2++O0CW
	 /gdLj8RKUpII2GiOZIFwNid4oZw5cyXbpyVFecLg3BTiNWxZK1GdgnTWrOaCyqh1wfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u27rMMiU;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3F7B606A339
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3F7B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=u27rMMiU
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXF24VSzlfvqM;
	Thu,  3 Dec 2026 02:01:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263257; x=1798855258; bh=EjUKu
	8x4i0liSQU9W1RtYQG0cueadhCTYD8yLMlwd/k=; b=u27rMMiUyJzlgKJVNnlOR
	iuF4jidNNkDsTahjLCgSSt+ONnQWJ5N32NUxQB4gjSIWm6vyphlLoouVvOYYZDz6
	TJi0Gm4+qbnvn+sEgKnlQLGHqScrb2tfLlhVJLuyT25tAfZWPCUoJKWCBk6Pgv2b
	6hwu5xumaznW6tL3VhPLpXyUhg+2eOC6foCCy1OP8fhh+QkMI3O4krq0JfHOZLCu
	d+6JGwZ+kiFfeoJjKoi0pWxxi6xECbxqMvsxmhbUZncwG9DNg8jPicdUmMyXG4bE
	9m06TZ+iOUE7Tt9CzeG1+vCTZtYCtUxdI66zBMnXOINS9cp1tgSkRlOtFTBj2iAm
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ovbDRcPYgjTM; Thu,  3 Dec 2026 02:00:57 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX72jcdzlfvqQ;
	Thu,  3 Dec 2026 02:00:55 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 06/52] mq-deadline: Add __guarded_by() annotations
Date: Wed,  2 Dec 2026 17:59:29 -0800
Message-ID: <a7ce6807610eb9a5407847676919c579c86bf079.1796261587.git.bvanassche@acm.org>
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

Annotate the run-time data members of struct deadline_data that are
protected by deadline_data.lock with __guarded_by() such that Clang's
context analysis can verify that these members are only accessed with
the lock held. Skip the tunables since these are read and modified
without holding the lock. Note that per_prio[].stats.completed is an
atomic_t intentionally updated without dd->lock in dd_finish_request()
via rq->elv.priv[0].

Initialize the protected members inside a spinlock_init guard. Wrap the
intentional lockless access in dd_has_work() in context_unsafe(). The
list_empty_careful() check on dd->dispatch does not need
context_unsafe() because list_empty_careful() is already annotated, and
deadline_batching_show() / deadline_starved_show() already use
data_race(). Annotate deadline_##name##_fifo_next() and
deadline_dispatch_next() with __must_hold() since the seq_file start
callbacks acquire the lock and the stop callbacks release it.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/mq-deadline.c | 37 ++++++++++++++++++++++---------------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/block/mq-deadline.c b/block/mq-deadline.c
index d8deba7ba18d..13e421d7dccf 100644
--- a/block/mq-deadline.c
+++ b/block/mq-deadline.c
@@ -63,6 +63,7 @@ struct io_stats_per_prio {
 	uint32_t inserted;
 	uint32_t merged;
 	uint32_t dispatched;
+	/* Updated atomically without dd->lock in dd_finish_request(). */
 	atomic_t completed;
 };
=20
@@ -83,13 +84,15 @@ struct deadline_data {
 	 * run time data
 	 */
=20
-	struct list_head dispatch;
-	struct dd_per_prio per_prio[DD_PRIO_COUNT];
+	struct list_head dispatch __guarded_by(&lock);
+	struct dd_per_prio per_prio[DD_PRIO_COUNT] __guarded_by(&lock);
=20
 	/* Data direction of latest dispatched request. */
-	enum dd_data_dir last_dir;
-	unsigned int batching;		/* number of sequential requests made */
-	unsigned int starved;		/* times reads have starved writes */
+	enum dd_data_dir last_dir __guarded_by(&lock);
+	/* number of sequential requests made */
+	unsigned int batching __guarded_by(&lock);
+	/* times reads have starved writes */
+	unsigned int starved __guarded_by(&lock);
=20
 	/*
 	 * settings that change how the i/o scheduler behaves
@@ -549,23 +552,24 @@ static int dd_init_sched(struct request_queue *q, s=
truct elevator_queue *eq)
=20
 	eq->elevator_data =3D dd;
=20
-	INIT_LIST_HEAD(&dd->dispatch);
-	for (prio =3D 0; prio <=3D DD_PRIO_MAX; prio++) {
-		struct dd_per_prio *per_prio =3D &dd->per_prio[prio];
+	scoped_guard(spinlock_init, &dd->lock) {
+		INIT_LIST_HEAD(&dd->dispatch);
+		for (prio =3D 0; prio <=3D DD_PRIO_MAX; prio++) {
+			struct dd_per_prio *per_prio =3D &dd->per_prio[prio];
=20
-		INIT_LIST_HEAD(&per_prio->fifo_list[DD_READ]);
-		INIT_LIST_HEAD(&per_prio->fifo_list[DD_WRITE]);
-		per_prio->sort_list[DD_READ] =3D RB_ROOT;
-		per_prio->sort_list[DD_WRITE] =3D RB_ROOT;
+			INIT_LIST_HEAD(&per_prio->fifo_list[DD_READ]);
+			INIT_LIST_HEAD(&per_prio->fifo_list[DD_WRITE]);
+			per_prio->sort_list[DD_READ] =3D RB_ROOT;
+			per_prio->sort_list[DD_WRITE] =3D RB_ROOT;
+		}
+		dd->last_dir =3D DD_WRITE;
 	}
 	dd->fifo_expire[DD_READ] =3D read_expire;
 	dd->fifo_expire[DD_WRITE] =3D write_expire;
 	dd->writes_starved =3D writes_starved;
 	dd->front_merges =3D 1;
-	dd->last_dir =3D DD_WRITE;
 	dd->fifo_batch =3D fifo_batch;
 	dd->prio_aging_expire =3D prio_aging_expire;
-	spin_lock_init(&dd->lock);
=20
 	/* We dispatch from request queue wide instead of hw queue */
 	blk_queue_flag_set(QUEUE_FLAG_SQ_SCHED, q);
@@ -739,7 +743,8 @@ static bool dd_has_work(struct blk_mq_hw_ctx *hctx)
 		return true;
=20
 	for (prio =3D 0; prio <=3D DD_PRIO_MAX; prio++)
-		if (dd_has_work_for_prio(&dd->per_prio[prio]))
+		/* dd_has_work_for_prio() performs a lockless check. */
+		if (dd_has_work_for_prio(context_unsafe(&dd->per_prio[prio])))
 			return true;
=20
 	return false;
@@ -827,6 +832,7 @@ static void *deadline_##name##_fifo_start(struct seq_=
file *m,		\
 									\
 static void *deadline_##name##_fifo_next(struct seq_file *m, void *v,	\
 					 loff_t *pos)			\
+	__must_hold(&DD_DATA_FROM_RQ(RQ_FROM_SEQ_FILE(m))->lock)	\
 {									\
 	struct request_queue *q =3D m->private;				\
 	struct deadline_data *dd =3D q->elevator->elevator_data;		\
@@ -954,6 +960,7 @@ static void *deadline_dispatch_start(struct seq_file =
*m, loff_t *pos)
 }
=20
 static void *deadline_dispatch_next(struct seq_file *m, void *v, loff_t =
*pos)
+	__must_hold(&DD_DATA_FROM_RQ(RQ_FROM_SEQ_FILE(m))->lock)
 {
 	struct request_queue *q =3D m->private;
 	struct deadline_data *dd =3D q->elevator->elevator_data;
