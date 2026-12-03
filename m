Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263259;
	b=38K0VYXbfMNUkQgI7QJlL3wNdPSur+oj7BsZYn2UhLGuwu+omaoarf7Cgxs/vp81jzUr
	 nRoMQS0Qp7MEDN8EPCfbPPKJsWb5I+Fh+uWehN0sVeajk29XlheXz0ivPg0/4Lypa2C5u
	 SUYTlpEkU5+1M9Byj5vyjtbNHE5x+MdOncNbziiek8k2oVcFwjUKJruWeiD84bLpmex4x
	 V3xwSDU2BZitSMGH3IEFQ3EkI16B2EDBg0ePMLGruV7TyRtRZXKIVJ9breY9W2rPER2v3
	 Mvx2XN/NymzJTl/sucmxMkxbHMpP1kiNQEn/Q2wP+6VbwBXa2QnEqMYZEjew3yQaWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=XDvZvbo2UTLdxeY1pzsPeXsYZixB22Yw4Hi1kJe86tc=;
	b=iKbRvzOrG265iCTclWpf9S1ASmc/UTj+m7dozn4JL2ceiZ1dS8cllfachuElTgPM7jB3
	 c0AgglHsOXLEXCYls+US+o2MvUz0g/UTdyGCMCPN5SXC0T4ue5+e83GIWknQcDALkwJZ1
	 /bXehHtcqGWKDp4LaBMl8f8d8BGIv6zPu4/rtnQpOoGNz14U8lIa3Fmws7l54ap/4AiA4
	 Sz3KjksqnsHp9lQ2hF3LBNRdty8aTcSd1ZjJUvdWZVFcJO5z4P+UftlnCJvEXhU+8m86q
	 0daI1VbJOgcORMZefhGCmO9LmhY0RS7vByhqesMQgd8JNurhNU6MwCoTf2IAJXJw4IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gHLqeo8G;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CF0C606A32C
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CF0C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=gHLqeo8G
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXC0h2pzlfpMq;
	Thu,  3 Dec 2026 02:00:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263256; x=1798855257; bh=XDvZv
	bo2UTLdxeY1pzsPeXsYZixB22Yw4Hi1kJe86tc=; b=gHLqeo8GJfjtATiDpn4Jf
	ZJn1KC7Qp5bcrr4PvDLVuNGepFGej9/n5VJngoUcqqVppkCrMrzHjHwQoiT4M6DC
	lAKI+lMUWksX2eELlJW14g9iSqMRybkaODAIx1eLkx7loNwkBCscj09UYjJWFH3+
	hgh3GdqNF/UAD/QMOi7PioQrnec7Lx8ZFd8N9rYmTM4EmZcz3phogrnRS4A3PeNI
	s6FiK02WE2aa2v4exNQjUTWNGwG0ow+J/KPGmBqIQ8eH+wpf6OcZzZwYcZg+moh/
	Ot6FvG0dll83lfpVPddGXaf/2KITbEFURj2I9n0jXFtyyXzOaJXOp1I3+KI73wQ/
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id e1PX1ivQetvE; Thu,  3 Dec 2026 02:00:56 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyX61bq2zlfvqK;
	Thu,  3 Dec 2026 02:00:54 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 04/52] mq-deadline: Mark the racy debugfs batching and starved reads
Date: Wed,  2 Dec 2026 17:59:27 -0800
Message-ID: <f8b15fefe3e357051950376da046e1a8aae7e572.1796261587.git.bvanassche@acm.org>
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

deadline_batching_show() and deadline_starved_show() read dd->batching
and dd->starved without holding dd->lock. Wrap these reads with
data_race(READ_ONCE(...)) such that both KCSAN and Clang's context
analysis recognize these as intentional lockless reads. This change
prepares for annotating these members with __guarded_by(&lock).

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 block/mq-deadline.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/block/mq-deadline.c b/block/mq-deadline.c
index 5d6f1a309489..ea8888f13a7c 100644
--- a/block/mq-deadline.c
+++ b/block/mq-deadline.c
@@ -873,7 +873,8 @@ static int deadline_batching_show(void *data, struct =
seq_file *m)
 	struct request_queue *q =3D data;
 	struct deadline_data *dd =3D q->elevator->elevator_data;
=20
-	seq_printf(m, "%u\n", dd->batching);
+	/* Racy debugfs read. */
+	seq_printf(m, "%u\n", data_race(READ_ONCE(dd->batching)));
 	return 0;
 }
=20
@@ -882,7 +883,8 @@ static int deadline_starved_show(void *data, struct s=
eq_file *m)
 	struct request_queue *q =3D data;
 	struct deadline_data *dd =3D q->elevator->elevator_data;
=20
-	seq_printf(m, "%u\n", dd->starved);
+	/* Racy debugfs read. */
+	seq_printf(m, "%u\n", data_race(READ_ONCE(dd->starved)));
 	return 0;
 }
=20
