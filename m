Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263258;
	b=ZGcCcvznsHfS7munOt+O4pKYxhghSvG19MxxENURWIs3B3p858zw2Pb68fyNRMEMYjF1
	 tEKplzIerjM39OWar3jTDmfRMR1BvlWK/tlDqm/aKgQcgYJbrrGjtQ+O4mZUeOXO3mUJi
	 5oAEXOFja93MNjZoxxKTCkSnRdLKQqdP0XZiF+tiqpp76iZ54GGcznV/DRWQD+s/ZBmdW
	 6Uld45fIMeAqlbKHWA0vcySlJqwWBW5FQfwmWsSL/o+ZgAloVX0KxH8ObB4BYKOIydbfi
	 ZsRpJ2vdh0CXPdX/eNjKaDOhbIi3SD0H2hadLdWuId7B2wj7A6A0dGEbPXuLmkiXwyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=KALvrHb1qKMc9wo6aqfcMXNqMtJ6/JX2SzkNDYq7zO0=;
	b=uC/PfqFi/iXJ8XcYLct/xF4uQMvHse89S6SGBdfM2g8v7+R/s2ECfxcCVCsKaqAl92Mk
	 N22uRp2e/SnsL9a7CJ3li7mJ724oHEoctIdz8Pc8MjS64eeQyiqcnWjx4NQIhq+WlC1KH
	 QIM7yfJmBSVBk5kklv1s7T5P+amfY0tiPdI0GcObZ/g2ojzqUvt/e8lepPR9kJznYU4si
	 CevapKFNAxHtKg2WZHbRcvjLf6+CSN/TsRQPDumbJfAtyYPrqNiw1pJs77GhW/TM3BH1L
	 BiykCxpHH6rrX+bckx1A6AiNGaF/y+BResrBpEggrOYnERpFBO2sJqkGzKEzPbwR9BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UwNvmgB4;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520B9606A336
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:00:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520B9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=UwNvmgB4
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyX96xMbzlfpMp;
	Thu,  3 Dec 2026 02:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263255; x=1798855256; bh=KALvr
	Hb1qKMc9wo6aqfcMXNqMtJ6/JX2SzkNDYq7zO0=; b=UwNvmgB41wH+vsqo+IN54
	oIVMxo27HXBeLoAMJB/WC7UzmEVxUO0QV0ohCG2Du6zts8uh3wAg1yoohYSnkGaa
	4u81OQmpKYsUVbdH0FNEUNmDoTHZZ/Eed9hb2OJXLyhm10IUQBh6IRx1ap5ePvM5
	Kh/q0dQ52g/9VZqF7BOPimr3WoXVWDms/DTPTcsGBexzGwiewIHzqc5E6XUIi8ge
	stni1m94J016/MR9AhzLZ3GDG0JlWL1CUGKjnnqLHneRVwdGfpMJ6Xakq+BIi+1X
	sZbC+KhB9aTIbNSZTaRFCcBmPjeDxGyJael5qgUhFGk+v7bjdm0mxbo3zM8alHws
	Q==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Kl1ycP7UCPHj; Thu,  3 Dec 2026 02:00:55 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX5125wzlfvqC;
	Thu,  3 Dec 2026 02:00:53 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Subject: [PATCH 02/52] mq-deadline: Access per_prio state in dd_exit_sched() with dd->lock held
Date: Wed,  2 Dec 2026 17:59:25 -0800
Message-ID: <8a236bbc6f3fa3218b330d35f7f309eca88e66bc.1796261587.git.bvanassche@acm.org>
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

dd_exit_sched() inspects per_prio->fifo_list[] and reads per_prio->stats
without holding dd->lock and only holds dd->lock around dd_queued().
Read all per_prio state with dd->lock held and report it after dd->lock
has been released. This change prepares for annotating
deadline_data::per_prio[] with __guarded_by(&lock).

No functional change is intended since dd_exit_sched() is called when
no other users of the scheduler data remain.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/mq-deadline.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/block/mq-deadline.c b/block/mq-deadline.c
index 2bc70a5657cb..d2aa6f2b86c6 100644
--- a/block/mq-deadline.c
+++ b/block/mq-deadline.c
@@ -500,21 +500,27 @@ static void dd_exit_sched(struct elevator_queue *e)
 	enum dd_prio prio;
=20
 	for (prio =3D 0; prio <=3D DD_PRIO_MAX; prio++) {
-		struct dd_per_prio *per_prio =3D &dd->per_prio[prio];
-		const struct io_stats_per_prio *stats =3D &per_prio->stats;
-		uint32_t queued;
-
-		WARN_ON_ONCE(!list_empty(&per_prio->fifo_list[DD_READ]));
-		WARN_ON_ONCE(!list_empty(&per_prio->fifo_list[DD_WRITE]));
+		struct dd_per_prio *per_prio;
+		bool read_empty, write_empty;
+		u32 inserted, merged, dispatched, queued;
+		int completed;
=20
 		spin_lock(&dd->lock);
+		per_prio =3D &dd->per_prio[prio];
+		read_empty =3D list_empty(&per_prio->fifo_list[DD_READ]);
+		write_empty =3D list_empty(&per_prio->fifo_list[DD_WRITE]);
 		queued =3D dd_queued(dd, prio);
+		inserted =3D per_prio->stats.inserted;
+		merged =3D per_prio->stats.merged;
+		dispatched =3D per_prio->stats.dispatched;
+		completed =3D atomic_read(&per_prio->stats.completed);
 		spin_unlock(&dd->lock);
=20
+		WARN_ON_ONCE(!read_empty);
+		WARN_ON_ONCE(!write_empty);
 		WARN_ONCE(queued !=3D 0,
 			  "statistics for priority %d: i %u m %u d %u c %u\n",
-			  prio, stats->inserted, stats->merged,
-			  stats->dispatched, atomic_read(&stats->completed));
+			  prio, inserted, merged, dispatched, completed);
 	}
=20
 	kfree(dd);
