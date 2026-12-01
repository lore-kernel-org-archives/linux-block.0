Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796118744;
	b=SvCgcTW8eotxRS/Mcb71QGX9N3NVc1wF+uhikZRQ8GMdGwtIv+5wHuLczu/2cvE/o2VH
	 l5i3y2w2B5VDTz2Y9bETvo05fvRHJKqK8ZwN1HWe5WtBoI5jjFdrKYnBhEkDytmtXEsW0
	 0wTRH0ll611m9mGBMwCAWBckx9K1Oev31xJmXYNEQgJ6UW9JOh3leZ3ImY36tT/iZ20Dr
	 itUA95K9Frh4Bzn/0qDgi6Pqh5Bdy6/m3PLAiBPqo9ZH6p618W7gPC6Uvg4Y4ganPsT99
	 s/ItFcvInB8NZr0B4X3ZsN4Qe1wFTwoDDHwbQHSCRT5utlAoZROQAVS1IFD44M6PEyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ydT5FvOLmvdg47vGMxTkwkcjU9HcQpcLrUeMKefFDA8=;
	b=NUWGM4EaGX5ZF0UOowCeLKtScWBh7Whqqi+sspzfcQTXBQKP1LVtRxEGqQrHEVqPPBSm
	 OP6vmYXEY5atXJc24BWQuRjl6H3LKhy0JAptggrJIat3b36+PDurliT93AWXbaa2Do0Jz
	 lCG0MEUtwtgRJGZADlHLlAbo21xsVlAUk2E08091Usk9a9tYxuZWHUIBoRDP4aXNmksGJ
	 rHGlCVMBlRZc0b08/EWniW44SLXaB5wMUyeEtMtJxIkI+fPp83XcyWhi1VE+Mv3vissRM
	 RHDmTFm6E3qAsCbQXeUa3F5jzxEcgxzBwYbuM4FX4Bhsw++YoC067rInH/OgSBikdAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iiqpi5Jt;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02E3606A332
	for <linux-block@vger.kernel.org>; Tue,  1 Dec 2026 09:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02E3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Iiqpi5Jt
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-717080a2d50so10636522eaf.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 01:52:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796118734; x=1796723534; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ydT5FvOLmvdg47vGMxTkwkcjU9HcQpcLrUeMKefFDA8=;
        b=Iiqpi5JtXjTvvl2W9kAzTRt1K6sIdyut4qtRViaOiegWqQgNjItWsomyTpKLVOR1F6
         hQgzAMQXU/0vkbEWJ1R9AcGFrzl3dss1h4Q7g5YonwZ6rF1NS44hWNAyx4TgrkmcA49q
         eSu/rSyQMcP5lpfKTe1o8EKkMVFF3EDqy6+pB8ux1tinwxrecuwDE9/i8gR3G2JwdcRI
         QCdQRJtCowxctNmxJ39H4UU8qr5sY5jWT1Xrp2M8zopOKWCFB/80r7pmSbeEiNafFyTF
         mQ2j/ZldADTCUkYQqQCMdUdHOnjDAHO4iR3RQy3icWkVGBmnQWx/Ldryd8Pm5AjtSMpw
         qxLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796118734; x=1796723534;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ydT5FvOLmvdg47vGMxTkwkcjU9HcQpcLrUeMKefFDA8=;
        b=Ii7r7Oz3taOEfjUPhDOKrTQKGuEy9RK8ZMAdlDgR5gbqk+nTz46TUI1DcCez0Igbpy
         qAb3qG+K5xek87gcv8qAqYRwLc9W3VkFXHvkX+ukbkaei2I4VfXOsjtFLJ7jaRtoMH8e
         T0PZ46M6wJrEDfagYDHbHTJZHwTqFyR/Lb42H24KGk3eCYvEwYvMbnbDJbIuaYU9AUQ+
         e6yXpji6PrLBZNLwWwCXb6YzRdKGeA3d/86HxHGEEBRVy9wPLFPonQmXACksE3ILIK+T
         +V2w4y6svkjieqHkBiN1uuxFDyspQlBTa3BZcw+o34mp/kxzO80t1YSFwaZvWFJ729lT
         DZxA==
X-Forwarded-Encrypted: i=1; AL+hErFngI8re+SiuvIkxn3iTyasBm4ZLQCsHFNLMoj2ttTtEIIY3HXPZYGu9SrBdWuHDzrTPRwgtmHeRyeSAA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+kXCaTAiq9T4TZGygmmZoiAYkiV+LiMFETzEPQ3kcPtGBmW8Hz
	Px53lzblC30Iy0nWIiBrm4V6nxPmgRXk+qnopGJSMZuLwc2v7Nh19mPA
X-Gm-Gg: AZFdTZeOYKgXPJ/B84G8XltdWmXiQ2mZiaaqjwlC0wOB/1GgEgX4QGwZVNH/TgdbjWs
	pnfafmV+Gb/Vx3vNn5RnVTv7Fi3j36ysIV9OYq0+seJi1S8Tqh1t6BqsX6lEeGQirClhjYN1KUY
	dcLRFmubpWzUBMYJE5kq/cWVk4gXmlOzrnEepUkq7qyWIDW6FoCHLsjjlrFIrhZFTphh/vdjjCa
	hToYXL+3s0727WXR9qsrbAAmjrpYpPdxNAB3FDqjqbEJN0q3yaPI66ptdJO4tWkmg8c6CzTIatq
	qZqzLyFRYc0uifXae4Kz6OQI08hodeMB5mq7DxSVuDAKMu1oKxkUJ70QbUdSzEbRUuryhxq0fqm
	WPXxElXf77zkMQ4I9B74lqVRapacDBeKstGs0ehkOL1bJhHx/dHqRxLgfPYp3/CgBlBvK8mWrzc
	aRohnwpkXOHSmeQNHFP46l+lKlw9Cy3+pIYVFfZ9Ru47FgXIowD/7GvsEBHPWyCM/9AGNAxYpiy
	MyN6gUTeDHS0hZD+t7F8fddrRF7FOH4g0AbkhxlgBKlsahy+ZaxyM97JmEhAMIYLQklkMkEF5IU
	QpFFLx7VShALh6Vs25rbpdyhEhnbdc64NqMB2nLioz124Jss0oUEDSeMNAW43YllnchnygRJCyB
	+o387KWOLnk2rdNDBO+R4X87UV3YNUXxoRj8traUYm45fDplP/qxT2lI+vQ==
X-Received: by 2002:a05:6820:a28d:10b0:71b:911c:9d6c with SMTP id 006d021491bc7-71b911cb06bmr9698530eaf.26.1796118733747;
        Tue, 01 Dec 2026 01:52:13 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b380b6f82sm22698287eaf.10.2026.12.01.01.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:52:13 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v2 4/5] ublk: fail a short zone append
Date: Tue,  1 Dec 2026 03:51:50 -0600
Message-ID: <20261201095153.1012606-5-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201095153.1012606-1-tom.leiming@gmail.com>
References: <20261201095153.1012606-1-tom.leiming@gmail.com>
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

A zone append that the server completes short is ended in full, so the
caller is told that the whole bio was written while its tail never was.
Requeueing the rest, as is done for a short write, doesn't work either:
the rest is sent as a new zone append and written again at the moved
write pointer, and blk_update_request() then fails the bio anyway.

Fail a short zone append with BLK_STS_IOERR.

Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 5cffd8c4e0a3..3afca4f1114f 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usually
 	 * don't return a byte count, so end them directly. So is report zones
 	 * (DRV_IN): its reply can be shorter than the buffer, and a requeued
-	 * rest would rerun the report. So is zone append: a requeued rest would
-	 * be appended again at a moved write pointer.
+	 * rest would rerun the report.
+	 *
+	 * A zone append can't be completed in part: a requeued rest would be
+	 * appended again at a moved write pointer. Fail a short one, as
+	 * blk_update_request() does for a partial zone append.
 	 */
-	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE)
+	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE) {
+		if (req_op(req) == REQ_OP_ZONE_APPEND &&
+		    (unsigned int)io->res < blk_rq_bytes(req))
+			res = BLK_STS_IOERR;
 		goto exit;
+	}
 
 	/*
 	 * Nothing to copy for WRITE, user copy, zero copy, auto buffer
-- 
2.56.1

