Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263283;
	b=kbKtKaOlmlWIc23bJYRyNPk7nR93VVbSgcjzqksvx9B3hz/a3EEq/bK3zVJdYsgpAA+l
	 ZvE1/fAnq+qFJeCSJ/ewX8XAfoih1ScGvbAcxt3HWXiI0h03iDOd+3arWl3EoVnnUB2+S
	 pY1z8YxqWY0u4ZEayUCzaOoTb/+tSUzHkIpO8Z+XDwUPB0nozKDvX0XmUA5QMUesT1jnq
	 hXWYL/rGD6F/n821SeJC5YH+OaUs4eBN2By8BS+yhAQQGfraBdw+NZANOthFukhZFflLu
	 y7B/IOr32l5pQz2EKNfcletzhmqcXzhe+R/kZPx/2p07EUK6eGURHjItMm+sV59E8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=I5KYwT0oH7oIxkp7c10zp3RAlGfwoY/BVQV/mFEFtCs=;
	b=bzuMU29jKsYGSW8cxP48fmxpv89wtJthOTVcu+vz+3Zee9DZhA03ci0jyqbb+9mUmaza
	 44B94QCI0V2yz7xWSv1R4+ZNB9F03plGks9A60USqTNVD8stEE/zeoxtl/JOpEpHY0Kdn
	 FAuLXcI/wUSY89JH2VJLiJJluOICKNVAKf1H/p5I/w40REg/TJN/Iw2YMoGBcLzaKtyRx
	 cL/uJfNiAd9EPt1VX/TLsXx6ADm8l8yeIyEXYrU7fleHVvJi5GfiC/x/UgC3E41DkbX6R
	 fv73Rt4073XjWGlrsNJSMqkMGDT4iM9uD0OW4yhlHu5raH48D+CGMZ8N55UHBd5sLAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=XqezKl+l;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A096606A33A
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A096606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=XqezKl+l
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfyXg1C3Pzlfl5W;
	Thu,  3 Dec 2026 02:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:mime-version:references:in-reply-to
	:x-mailer:message-id:date:date:subject:subject:from:from
	:received:received; s=mr01; t=1796263281; x=1798855282; bh=I5KYw
	T0oH7oIxkp7c10zp3RAlGfwoY/BVQV/mFEFtCs=; b=XqezKl+lmPah7WdogmX5x
	RtTTAZzjB+dssMi4L75IG+TmQJsNgEokIw84G4PIj8l5f1j8MnADVV772fmtymOO
	YfDw0dzUaQZzxwmClu7QiVp+60nMFehtnl+Z3fGl/I9PMBJ1YNd2NQKqCmGFsD57
	qbryuzUqMLtgyc1GvGf2ULARcHR/Wh4W3B0rqYkNj8pVD+xqG0s4gf6cgphleAJ6
	VzWZWuABA0a/07Mi0NwqKcFvb1zBtf86Tsr+GzKvUJTzLRQsxM5SMQPMvRqHkEvG
	enw3Lb57aBqMIrVkKR1Mn5LtpIzrflj3BSRv+6OIp52h2w80PtXQCzvohfWipaZy
	A==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id CH1B2uyETaoI; Thu,  3 Dec 2026 02:01:21 +0000 (UTC)
Received: from bvanassche.c.googlers.com.com (57.237.82.34.bc.googleusercontent.com [34.82.237.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfyXd04NMzlfl5b;
	Thu,  3 Dec 2026 02:01:20 +0000 (UTC)
From: Bart Van Assche <bvanassche@acm.org>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Christoph Hellwig <hch@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 48/52] loop: Annotate lo_release() and __loop_clr_fd() with __must_hold()
Date: Wed,  2 Dec 2026 18:00:11 -0800
Message-ID: <bff6340f883c03f621aae37150c804dd957564db.1796261587.git.bvanassche@acm.org>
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

The block layer invokes ->release() (lo_release()) with
disk->open_mutex held, and __loop_clr_fd() relies on that lock when
calling bdev_disk_changed(). Because Clang's context analysis does not
know that lo_release() is called with disk->open_mutex held (and does
not infer __must_hold() on a callback definition from a function
pointer annotation), annotate both lo_release() and __loop_clr_fd()
with __must_hold(&disk->open_mutex).

Prepare for annotating bdev_disk_changed() with
__must_hold(&disk->open_mutex) without introducing a context-analysis
warning in drivers/block/loop.c under CONFIG_WARN_CONTEXT_ANALYSIS_ALL=3D=
y.

Signed-off-by: Bart Van Assche <bvanassche@acm.org>
---
 drivers/block/loop.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 2034205c9cc7..1c4798f0a635 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -1031,6 +1031,7 @@ static int loop_configure(struct loop_device *lo, b=
lk_mode_t mode,
 }
=20
 static void __loop_clr_fd(struct gendisk *disk)
+	__must_hold(&disk->open_mutex)
 {
 	struct loop_device *lo =3D disk->private_data;
 	struct queue_limits lim;
@@ -1676,6 +1677,7 @@ static int lo_open(struct gendisk *disk, blk_mode_t=
 mode)
 }
=20
 static void lo_release(struct gendisk *disk)
+	__must_hold(&disk->open_mutex)
 {
 	struct loop_device *lo =3D disk->private_data;
 	bool need_clear =3D false;
