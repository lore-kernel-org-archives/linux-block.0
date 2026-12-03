Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263258;
	b=DQDf0H1scjjAXy7lxezdvpTqn+Jkgj7l5hTYPBUdFEuvzmbdkGM8ZPr723qYiUCoyFdr
	 MOJwaT7ewK08mREVHZEN/cSL6j7jPKVHYQzTA6ryYLy2PEphsfxLMS9GElN2Av2/oQf4V
	 w8WRNXydTstGov2e1rIqSiRn8RIUWVvTSesG/QcnZON6srP8S0DPIgzvVRFAaXzqTAk3s
	 pAGsbjTU8CYE82+WnwbKsF9VFqHZ38eT/WWUTeGh6G1IzFfM5NmrDaSYwwLgdu2r7RZNq
	 Gi/dnDciOsnaXnu8kZ4cxBfoYOTJKaksZLe4ZrsZumUnXZniH3OWEyomwStBEQbLm+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=J7ha6fyYfibiuhTMkf/tjwq1MJNKh+R91Sltk0w8QI8=;
	b=oHHdn4jqaRFHrB0DOLjFf2RWHaWaLDH7YI1g4Kh07Pyma/0a/omG+V9LQalxJ13jiB/f
	 IjPId4GPMQLStsPoS7Uta9zRF4D4/NH68HF7BOK7POXS779egeMtder7/mQRxDoMfQ3Rj
	 iIm9j2/SlFMVh4BSjgSpMifkpvGCkN5+zqkRausMYG/aSsupcZC5Y65+rue0jizxni7Z3
	 HGGNa1KY/yteEjsxpiBeWQaay5d5rmGmAvbvZOneoMoSLJo0NOB+TQsuteDhfOKBRc0Qr
	 bqNouIf6CFYQi16bogkppldcfjgxEqG9Br/++Nsrslu6hXEIQurKjVb4KbLIiYiT1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=wvNGfmhm;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CA9606A32D
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CA9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=wvNGfmhm
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyX9484MzlfwHS;
	Thu,  3 Dec 2026 02:00:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263255; x=1798855256; bh=J7ha6
	fyYfibiuhTMkf/tjwq1MJNKh+R91Sltk0w8QI8=; b=wvNGfmhmFWrGDbo5THjoK
	hCFJ81teSCD25bQFV6E2syz3AvJodAU4yvGwfeezPfj3i/KdM3nWZZbYSVIaVW6d
	OlgeRtT+hvcdHSCMMnHni945twtDS2ttsRsGwf0XH819B/5XP4YYyNHT/6PJM/qx
	SHcL/qTEKMGNpjG91FFPAa2YRhGMsJyvyIRfNzCrML2QvQ6dT+UX9GIE8BWf3/hC
	lfPg0hrRibeE+UMFOpdQlWDH4yWgFRF/qcsQkqlBFBwSMk7RmhYZJ42zIfbwUkZW
	COVRrb6oX2IwYYvPYwB9HE2Es4ypKuIp8BeViDltfrIstXxrwVDaMuJzO4VzSPwx
	g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id UfH2BkzYcjmk; Thu,  3 Dec 2026 02:00:55 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX54l4gzlfvqD;
	Thu,  3 Dec 2026 02:00:53 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 03/52] mq-deadline: Compute &dd->per_prio[prio] with dd->lock held
Date: Wed,  2 Dec 2026 17:59:26 -0800
Message-ID: <6102661d3f83d28a841c04d1bd942e9450bfb24a.1796261587.git.bvanassche@acm.org>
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

Compute &dd->per_prio[prio] after dd->lock has been acquired in
deadline_##name##_fifo_start() and deadline_##name##_next_rq_show().
This change prepares for annotating deadline_data::per_prio[] with
__guarded_by(&lock) such that Clang's context analysis sees all
per_prio accesses happen with dd->lock held.

No functional change is intended since this change only affects when
an address is computed.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/mq-deadline.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/mq-deadline.c b/block/mq-deadline.c
index d2aa6f2b86c6..5d6f1a309489 100644
--- a/block/mq-deadline.c
+++ b/block/mq-deadline.c
@@ -809,9 +809,10 @@ static void *deadline_##name##_fifo_start(struct seq=
_file *m,		\
 {									\
 	struct request_queue *q =3D m->private;				\
 	struct deadline_data *dd =3D q->elevator->elevator_data;		\
-	struct dd_per_prio *per_prio =3D &dd->per_prio[prio];		\
+	struct dd_per_prio *per_prio;					\
 									\
 	spin_lock(&dd->lock);						\
+	per_prio =3D &dd->per_prio[prio];					\
 	return seq_list_start(&per_prio->fifo_list[data_dir], *pos);	\
 }									\
 									\
@@ -846,10 +847,11 @@ static int deadline_##name##_next_rq_show(void *dat=
a,			\
 {									\
 	struct request_queue *q =3D data;					\
 	struct deadline_data *dd =3D q->elevator->elevator_data;		\
-	struct dd_per_prio *per_prio =3D &dd->per_prio[prio];		\
+	struct dd_per_prio *per_prio;					\
 	struct request *rq;						\
 									\
 	spin_lock(&dd->lock);						\
+	per_prio =3D &dd->per_prio[prio];					\
 	rq =3D deadline_from_pos(per_prio, data_dir,			\
 			       per_prio->latest_pos[data_dir]);		\
 	if (rq)								\
