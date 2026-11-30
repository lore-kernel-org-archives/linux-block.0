Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795999321;
	b=cZ1f2dsaUd8rGT9lS0x5z0MH+hokTj3ESnkOoPpBqmokETXGfRx+ZDeY5ZaA9TnyjaVF
	 EcUD4G1oek7G+7sMIDD9oxHg4oEawRygV2zyHksc3vr+MnJOujDDoSC+ZBpKH1o2QCqJ4
	 HhNax74LYfE6EvCgtFM7vFh6r070h63EZkx3fusaUTI+vclFMpSvBqp49auNyqCp0eQS2
	 oaFbFb0v0/c7C47vwr9ULUcuXYsrzSW1KcnPCxOhHUWYDcSisAox/cAB77572DKJ/4MAq
	 izIkKAxWj5ig93W08dHue5RFy8iSPfce7NJt4k2bOt1mkstMSv9bXsMeQMtKoK+82Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795999321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uqf2t2/aHFRV/VGLgnqrAyhCX0Cb7dksJWxgY36FPWY=;
	b=CeJj+HwqnsNRcD9KJsFTuzpPkFYes4AOBuFw46AckeZlcH2X8AX9uMAIGlXGRtvl12+8
	 AfEzPZTj14Rxv0LwoemMzD9u8RKXJOI+8NpXX/wSqZ0mlDk+U9olX3SRZ3yB/xBxrSflG
	 e5+65g5/8T91mnL7EmUuoUWtrFbGsSMJqJAmk7OFQS1+pH93pgB0P2/2ApPGGN//keKGW
	 PI185c+aSqtNyBkbuDx4L1GuvD5zQzR0y0oCFyHmzacIKe6RK5bfmWGcieAJv8TX+0Sal
	 +zXaDnm3bDZQH/+yyfUPKKohHMVce+SlXsY4eRpF1XQ5XTGqPEh/5lCFocV8WpDr4Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=I9fXbDvA;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28C8606A32E;
	Mon, 30 Nov 2026 00:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28C8606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=I9fXbDvA
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jd4wS0Xg6zlfvq8;
	Mon, 30 Nov 2026 00:42:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:x-mailer:message-id:date
	:date:subject:subject:from:from:received:received; s=mr01; t=
	1795999314; x=1798591315; bh=uqf2t2/aHFRV/VGLgnqrAyhCX0Cb7dksJWx
	gY36FPWY=; b=I9fXbDvA3bcpw0zE4PvgKXg3pp20MDiNLiH63c/g/6mWBtzfExM
	CcyGMopPQTd5mZfbGiX5ddN1bI3rLI0tbMVAIvbk7b+HSy+KqggmytayPjbbk8EA
	sKA2L7cVn8hdzNc0W9fMCR0Zr3WrDJjhEtjdJY0WzCbP79rzuIRKV6k1e7MY2s5X
	ojes3g+n5wRb8ccU8BV7q1jalj2SBySFcAKUDanuzC2Vdvg0riMO5ZV/WBXEuE1W
	AXJT+sxcz3rwJibyLUzABEXrgfi1YafvePe6fDxoYnKuDyn92HFIFf+PWslXihD5
	36HGW6CZR92anbJ3bFRyko6pRCv6M6033xg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id V_KznHfrXRgp; Mon, 30 Nov 2026 00:41:54 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jd4wL0Jx8zlfvpK;
	Mon, 30 Nov 2026 00:41:53 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@lst.de>,
	"Martin K . Petersen" <martin.petersen@oracle.com>,
	Bart Van Assche <bvanassche@acm.org>,
	syzbot+01c4f5314d8c18f22177@syzkaller.appspotmail.com,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Ming Lei <ming.lei@redhat.com>,
	Hannes Reinecke <hare@suse.de>
Subject: [PATCH] sbitmap: Clear alloc_hint and ws pointers after freeing
Date: Sun, 29 Nov 2026 16:41:36 -0800
Message-ID: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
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

Clear sb->alloc_hint after calling free_percpu() in both
sbitmap_init_node() and sbitmap_free(), initialize sb->map and
sb->alloc_hint to NULL up front in sbitmap_init_node(), and clear
sbq->ws after calling kfree() in sbitmap_queue_free().

In sbitmap_init_node(), when kvzalloc_node() fails to allocate sb->map
after init_alloc_hint() succeeds, the error path calls
free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.
Similarly, sbitmap_free() clears sb->map but leaves sb->alloc_hint
pointing to freed per-CPU memory, and sbitmap_queue_free() leaves
sbq->ws dangling.

If a caller unconditionally calls sbitmap_free() during error cleanup
after a failed sbitmap_init_node() -- as scsi_device_dev_release() does
for sdev->budget_map when scsi_alloc_sdev() cleans up via
__scsi_remove_device() -- free_percpu() runs a second time on the
already-freed per-CPU allocation, triggering the WARN_ON_ONCE(1) in
free_percpu() or corrupting a reallocated per-CPU slot.

Reset these pointers to NULL after freeing them and initialize both
sb->map and sb->alloc_hint to NULL before the early depth =3D=3D 0 and
init_alloc_hint() returns in sbitmap_init_node() so that sbitmap_free()
and sbitmap_queue_free() remain safe to invoke after failed
initialization or repeated cleanup.

Reported-by: syzbot+01c4f5314d8c18f22177@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3D01c4f5314d8c18f22177
Fixes: c548e62bcf6a ("scsi: sbitmap: Move allocation hint into sbitmap")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 include/linux/sbitmap.h |  2 ++
 lib/sbitmap.c           | 15 ++++++---------
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
index cc7ad189caa5..c06c4bd923df 100644
--- a/include/linux/sbitmap.h
+++ b/include/linux/sbitmap.h
@@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct s=
bitmap *sb, int index)
 static inline void sbitmap_free(struct sbitmap *sb)
 {
 	free_percpu(sb->alloc_hint);
+	sb->alloc_hint =3D NULL;
 	kvfree(sb->map);
 	sb->map =3D NULL;
 }
@@ -409,6 +410,7 @@ int sbitmap_queue_init_node(struct sbitmap_queue *sbq=
, unsigned int depth,
 static inline void sbitmap_queue_free(struct sbitmap_queue *sbq)
 {
 	kfree(sbq->ws);
+	sbq->ws =3D NULL;
 	sbitmap_free(&sbq->sb);
 }
=20
diff --git a/lib/sbitmap.c b/lib/sbitmap.c
index 4d188d05db15..3ec95c95ae84 100644
--- a/lib/sbitmap.c
+++ b/lib/sbitmap.c
@@ -116,22 +116,19 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
 	sb->depth =3D depth;
 	sb->map_nr =3D DIV_ROUND_UP(sb->depth, bits_per_word);
 	sb->round_robin =3D round_robin;
+	sb->map =3D NULL;
+	sb->alloc_hint =3D NULL;
=20
-	if (depth =3D=3D 0) {
-		sb->map =3D NULL;
+	if (depth =3D=3D 0)
 		return 0;
-	}
=20
-	if (alloc_hint) {
-		if (init_alloc_hint(sb, flags))
-			return -ENOMEM;
-	} else {
-		sb->alloc_hint =3D NULL;
-	}
+	if (alloc_hint && init_alloc_hint(sb, flags))
+		return -ENOMEM;
=20
 	sb->map =3D kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node);
 	if (!sb->map) {
 		free_percpu(sb->alloc_hint);
+		sb->alloc_hint =3D NULL;
 		return -ENOMEM;
 	}
=20
