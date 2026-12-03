Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263256;
	b=om8Iv8LMGe57sZD5rWtN+xkayPm06fuZk+PvbyHqa0EQjDre/wO/G6W03AzMZ4ZdmlDt
	 Xk9PGKHtOKW4SOTW1zS8jODIRrkJN5R1V+NtYML4SFSWU2fDYXLeM7MjX/q2uesABoM/s
	 Dbeuq0GXUmZ/z/+lvmchxhE9uRYS+tyQ6ZqrajixeRNgcraZ8xr7/xTOZ2UWeujdNYz57
	 qywM6H9h3QS+wu4zxzz8HYY7JIjfcRY6KXjuU2rc85ocf/t9T+jD9Wp050aipaIR3otrM
	 JjKOrvsQiAsvmnJW5dP8Z4QJ7QgMfGCEq1XViU+ePFK4KBKPSsog9ETvPYxKLuihXzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bzB51ON28j2XV19Dv5XY+gu8guwvIJx9vGAJH5HAYsc=;
	b=Fk0UzRuW+PqDhGi3MA2F7Y6/jqHnmZUnoi6y5/vJU1k/rMg1m+FzD/gzsoT0mwqynn6Z
	 XqXCAojx+LKwDCyj5JTBx+pzvx64GM+XBg5qageyKT/DIReCe7P+fOzMloFckQgmP5wNQ
	 ZL+5VILwWVM94TnFcadh2uahWkkHivIF726tII64D7JwLuFKs/MN17wEw5arl/y7DdbQ7
	 CBv5lbJUuv1K4YFtfQwxDVZe/qAKXq0HxsApNLfYARe3X7TgDkpurFYgXQfl/j44qEFmA
	 is5jy+e8g1871PDOAtsjGpNgBldu/1Bk/wC7IBdkHocWwzczyyVYyTHgNfQ4+Fs3rKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0stPPRtl;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F01CC606A322;
	Thu,  3 Dec 2026 02:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F01CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=0stPPRtl
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyX73CvjzlfvqR;
	Thu,  3 Dec 2026 02:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263252; x=1798855253; bh=bzB51
	ON28j2XV19Dv5XY+gu8guwvIJx9vGAJH5HAYsc=; b=0stPPRtlt45iHcypk0JfX
	qU+k+V/ZyzMw5vGeXY4d9/QJEJq7Fxw/aX450UrFkTrCq6SPfznqsNXJgPYg/+Fd
	HkPaI6sHslzdNo/wkL+fIjpfNP8/BgPXmbJudbTX0VtnTkHNtyL0Agr4OwMtG02Q
	DyLc0gkFrXG2B0gscaVZfLpprelLsn2GWAhFL5R0IIFdPg80ooxoeGiTWViC3/E+
	MrvbzNodAfR2Cq317l8uXY+IUr/2ggLjwmzD8yQks6SwpFeiPHm8mUyAqQ4T5DQK
	pOJ1loNLrSbTyr4rOslEfGRGwXbWkKnGoqx/QQvlVPblC0C+SEHjipxJ+myAN+bm
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id cPj2-69Gwxvs; Thu,  3 Dec 2026 02:00:52 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX43j04zlfvq4;
	Thu,  3 Dec 2026 02:00:52 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	stable@vger.kernel.org,
	Hannes Reinecke <hare@suse.com>,
	Omar Sandoval <osandov@fb.com>
Subject: [PATCH 01/52] mq-deadline: Hold dd->lock in deadline_##name##_next_rq_show()
Date: Wed,  2 Dec 2026 17:59:24 -0800
Message-ID: <72ad99b1075b2bb21fde0387662e88cc7a918187.1796261587.git.bvanassche@acm.org>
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

deadline_##name##_next_rq_show() walks per_prio->sort_list[data_dir]
via deadline_from_pos() and prints the request that it finds without
holding dd->lock. Concurrent request insertion and dispatching modify
that RB-tree, so the traversal may follow stale pointers. Additionally,
the request may be dispatched, completed and reused for another I/O
while __blk_mq_debugfs_rq_show() prints it. Fix this by holding
dd->lock while looking up and printing the request, as the other
mq-deadline debugfs functions that iterate over requests already do.

Fixes: daaadb3e9453 ("mq-deadline: add debugfs attributes")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/mq-deadline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/block/mq-deadline.c b/block/mq-deadline.c
index e5db1ee097c3..2bc70a5657cb 100644
--- a/block/mq-deadline.c
+++ b/block/mq-deadline.c
@@ -843,10 +843,12 @@ static int deadline_##name##_next_rq_show(void *dat=
a,			\
 	struct dd_per_prio *per_prio =3D &dd->per_prio[prio];		\
 	struct request *rq;						\
 									\
+	spin_lock(&dd->lock);						\
 	rq =3D deadline_from_pos(per_prio, data_dir,			\
 			       per_prio->latest_pos[data_dir]);		\
 	if (rq)								\
 		__blk_mq_debugfs_rq_show(m, rq);			\
+	spin_unlock(&dd->lock);						\
 	return 0;							\
 }
=20
