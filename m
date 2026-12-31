Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689190;
	b=0pdOPolufNmgXIUsQKNrPRIDVoxf8qgjITITYkOFS2CKyroK8itE3S821zBXBIq8vWpD
	 oTyttwCsAFqiFiqnuwt9S/1oxlSIcng82sJfLRsz02uePRXFzRLcH/nfowW4O1RkJaWpE
	 FjqaUIGPg2L0ZDhQ6cN4IAOz4JG+cb7J7MeM6BV3XQ1oqQXMVxO/R9FHjCGu5J6vsGhLZ
	 7KeU/W8ETR+fDYXAsc9HV7awj/LyjA3iWJbyVhAWWl1Aqpdt0NPzq2MqFMKozkVaKOze2
	 yQ7dwHhgexXNiaWdJcNqR2op1LWQWHcfEzCIqnp/0AD8GoIs7fHvHnIVMo69nIzDprA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6DYdP7I/emve/1tjX++vRUFm1Ccqu3QQq7j0OkCrgL8=;
	b=NtytuQ9405a5jIYfhVR+0c0HedJ1z8wXN+Ro9x+i7z64mnE7F5oUssmTN77jSvx8SSW+
	 5pRygzlpQ97PplxjdIDOBwh2g41GvKkAU2M5k/YkcC4umrK3i/xsgnC/WaGoI2UtgyfEP
	 RemIBuYkSzi6hBH6N3lhoe0I/kNBKp6BpwshAkLSrrK3altilDrliLzpPzcJbvDP9HNp+
	 BMdCj9g8zIeUStONkHzNVivbwifeshSV4vKxV6/lpUlvK5H74XPraTmdekHCAcXo7lfRc
	 IUzxthHIG0kK5oYmD5rXurGZp13OhmlnTBkWmfr4bn/wVAfB1QhpM7lhqqzPwdw/BiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Axjz+IFp;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA52606A684
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 03:53:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA52606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Axjz+IFp
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bc87b5e9dbso1345981a91.0
        for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 19:53:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798689188; x=1799293988; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6DYdP7I/emve/1tjX++vRUFm1Ccqu3QQq7j0OkCrgL8=;
        b=Axjz+IFp4DlzVo2GarqrnJOwyAwwWldVaGHdM7guJF+4eyNt/6L4bKg/xz2PeavBsa
         qikVuTZ9MaiDhMNwMnC9qbJ2mwVliU+saIQFoe8h20R62qKNdW6vRxJVs6P5NZiuOZHv
         dT0HOC8ub9MB4I6Kj6IZANR1mObxBWANvgThEKTpvoWDImt8dkQX99OVTHnkrgy0Hh2X
         qZQQvNbDGFSL/sNnj0CJiFPME3b/5oQjBmFbMC8w0AanGSA4Dx8+mI63cZ9vcUaD9LnS
         fhTFHwYVLAeiUBkiizqXokT3aHvU4pVafVmlDGU8CNu8HwdVKWNJQn0/p2EINkuD/Nyw
         7BKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798689188; x=1799293988;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6DYdP7I/emve/1tjX++vRUFm1Ccqu3QQq7j0OkCrgL8=;
        b=ojZpVTavdOzQZAnpqGgGs74MuoeXOqrhIN8M0DsBgDYgMfA7k5n5xQfOm06buBGnLh
         ykmWHiDj46feo5G3ForIQavMLyahZtmps6rcOOPGUfoUQiAi/QYUeXX/S0dI3SXx67pI
         gnhKvfVNNHzIX0gkfNOcXK7TRhKqAx7s+0CEcwmxz/IimymYGUe2/5hW5BHDF6qjz+bb
         9JnnpYU7Jha9XPU05ZrE7KM2Gx9+u2Vt0YTsLNyDNskQFcrUs0mrDTJ/BXdAdvoAI8fX
         fu2QLeOYlzdIkcSJuUP2ACFT9mVXzIp3nUDxTOJzxvbQRngEzzgd4HMJOKpfGoCKLHxl
         qdug==
X-Gm-Message-State: AB4q+uFpOknkQ0z3y5hgEwx/yREf4Dh550a78TzWSAPIpeXoCRK5nENt
	g4Xx8kIb8oIGrP9CLS21tnqB+YgVreInaHZjB0At6wmoiwu26gcuu5RF
X-Gm-Gg: AZFdTZd59SNvRa7a4w4g4A+Ob1ty282pQ4lwbfd0ESX+vGTzLqmio1aDuAtqHYocAbM
	zZlvjfxx36lI08klZrN8HFcYuvvuMDjd6knI5Q/4AcihcCJzwP49lEgtL3GkBRkZ6KetQUy48LH
	9wFJIYk+H6As+SBXlVYz14xBwVC24YU4vkHP4F/BHBW4gmDdngMbPntLmAstBSbBLrlpbOt5N4y
	IhzUZgApDC6SzEK0XOKjrI+IOIGMppo99BaU58YeBTRN/IIK5fPonx1X4P5NS0LGBOG8+p99Iop
	cuclWwbWOL6rhHLKsq2mgI+j7KR4SPwFKqMdQvD55Rzw0i1rN3vbl7st+goFd8uz3dFIG790Di8
	q7spkTRRp/EPeRqoIJJH1sl6+Qkr9y1zQunYraNEJc/aX8bbg+G45KXFcZd0QcgikDPIgI8Lemx
	u9rOB83H/jxLaOcskcwnnyBZ2GOSWT1uhczDvrslkpzeNykaH/PrS0XuHVwVvebC4ojM1Aoo7Fe
	GvBiO9Tszsh01Wf2+DdsLVu4ln5T1AirWGhTLsgOgr0xySSDQSINXwhviP7B1tPW6X0dSwTDC9a
	me3ykN0Gx8O61DvSs5O0O8lHYxYJjcPD8Zx76gQhyHEVvsHsPtRCLSw=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr20973039a91.63.1798689188029;
        Wed, 30 Dec 2026 19:53:08 -0800 (PST)
Received: from cqian-s3.. ([175.159.214.250])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb71eab5csm5915134a91.0.2026.12.30.19.53.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:53:07 -0800 (PST)
From: Ginger Li <ginger.jzllee@gmail.com>
To: Justin Sanders <justin@coraid.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
Subject: [PATCH] aoe: Hold d->lock while aoedev_downdev() empties the frame lists
Date: Thu, 31 Dec 2026 11:53:03 +0800
Message-Id: <20261231035303.734839-1-ginger.jzllee@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

aoedev_downdev() drops d->lock after it has cleared the flags and then
walks d->factive, d->rexmitq and d->rq_list without it. In contrast,
the timer rexmit_timer() holds d->lock when it walks or modifies
d->factive and d->rexmitq.

  CPU0 aoedev_downdev()             CPU1 rexmit_timer()
  d->flags &= ~(DEVFL_UP | DEVFL_DEAD)
  spin_unlock_irqrestore(&d->lock)
  list_for_each_safe(pos, nx, head)
                                    spin_lock_irqsave(&d->lock)
                                    list_move_tail(pos, &flist)
    downdev_frame(pos)
		-> list corruption, use after free

This patch fixes this race by holding the lock in aoedev_downdev()
until all the walks of the shared lists are done.

Found by an experimental static analyzer for concurrency bugs. The
bug was further examined through source-code inspection.

Fixes: cffc873d68ab ("aoe: defer rexmit timer downdev work to workqueue")
Signed-off-by: Ginger Li <ginger.jzllee@gmail.com>
---
 drivers/block/aoe/aoedev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/block/aoe/aoedev.c b/drivers/block/aoe/aoedev.c
--- a/drivers/block/aoe/aoedev.c
+++ b/drivers/block/aoe/aoedev.c
@@ -204,7 +204,6 @@ aoedev_downdev(struct aoedev *d)
 
 	spin_lock_irqsave(&d->lock, flags);
 	d->flags &= ~(DEVFL_UP | DEVFL_DEAD);
-	spin_unlock_irqrestore(&d->lock, flags);
 
 	/* clean out active and to-be-retransmitted buffers */
 	for (i = 0; i < NFACTIVE; i++) {
@@ -233,6 +232,7 @@ aoedev_downdev(struct aoedev *d)
 		blk_mq_start_request(rq);
 		blk_mq_end_request(rq, BLK_STS_IOERR);
 	}
+	spin_unlock_irqrestore(&d->lock, flags);
 
 	/* fast fail all pending I/O */
 	if (d->blkq) {
--
2.46.0
