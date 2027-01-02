Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856706;
	b=VJwWbJRUZhn3UM6F1Cgx7XLAcLOULhsxsLWoQPMrd0S6u10B+rgElvFV2HHN3Kco7tlY
	 XAIVrQSi3B3bjfYOQkBDcuNkYOuBVqfUum88FonLyd019mJxCkpFsC/xke3O0GGEP0jsN
	 AeVS+nkpzebdqhOMlfr/tuoT9vWP5sbMWOtPITc3Zq3JK1+h3nXR4nuPzDu11uP5z860N
	 m3HxZbSKTmB3lLs2x3zda+nBWzuwFlUYuMLxCDjPNaOoNUWJWuGo7fpEtCh+Vz8zGBd4f
	 nKQ5D6w+onHQ6O3pw3nCNbDlBcJGYtDcTn4FH6IEr3WSSGIUTWsf3SbaxkNlO9pS/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856706;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=2B0TS9TTlEpUfawgMcz/iFn1ybWwGspAZ66KY9eWIOY=;
	b=yiynhtYyK1YpbokcrZggtMYyHGk2/mj+/dY+QoCOdVr5sOkVAvq6cfF85ksUFJQRAslu
	 ySH/N3t0Bn5IIY2vK+WB14XQlaxeEScgxjGU3p4SufdffPwM7T+Bx2YQxhQlovP4ZcVlc
	 amplVqZ5jKH7GOJo0lobDqQLe/u2Ue37uxYr3orE2K9P0MY+O+MwV6IItFv83Be0Ag71y
	 nEUPmB34Ny9KTJPJxsUuDBDJMI9XXZLY10oT728XWfhYWx6NLP4K/fDdyPZqC0JmyA/OQ
	 3r6HEPS8caujb4y6blr5fFTHVO+IDr27YFBCcBZAbiWfyr8VxnczGJ0MEtRJk1yNPkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jmLzJcds;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C4D4606A683
	for <linux-block@vger.kernel.org>; Sat,  2 Jan 2027 02:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C4D4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jmLzJcds
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=2B
	0TS9TTlEpUfawgMcz/iFn1ybWwGspAZ66KY9eWIOY=; b=jmLzJcdsoFJNb4LmBK
	7qLONjVGQsEn0gEo4Iy1231hpa4VIM9xZpHtpxczLvTVooLFX20kP5cgzfvv5Tap
	l6wgc6Am+MPZErjadcnMVkDJ3ur/yOUic2F0oCXPx4PAd3cHS3wDZ5oAYqp6yrT2
	hEa1hnPf8ROmT4kgT4PXrzlbA=
Received: from XLL-9950X.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZbSXzhrda_TRw--.50354S3;
	Sat, 02 Jan 2027 10:24:19 +0800 (CST)
From: Longlong Xia <xialonglong2025@163.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH 1/2] zram: filter small recompression candidates
Date: Sat,  2 Jan 2027 10:24:13 +0800
Message-ID: <20270102022414.1936603-2-xialonglong2025@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102022414.1936603-1-xialonglong2025@163.com>
References: <20270102022414.1936603-1-xialonglong2025@163.com>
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
X-CM-TRANSID:_____wBXXZbSXzhrda_TRw--.50354S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7ArWDKFWfJF4xAF4DJw1DKFg_yoW8Zw43pF
	WUG34Ykr1ktF40ga1SqanYgry3Cw4xJrWjgrZFv345uryrAFykZFs8trW8ta47Jr93Aasa
	qa98ZrZ5J3WjqFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UMWl9UUUUU=
X-CM-SenderInfo: x0ldz0pqjo00rjsqjki6rwjhhfrp/xtbC2xT17ms4X9RYFQAA3B

From: Longlong Xia <xialonglong@kylinos.cn>

recompress_slot() applies the recompression threshold after the
candidate has been allocated and inserted into a post-processing
bucket.  Objects below the threshold therefore pay candidate allocation
and list operations only to be skipped.

Filter these objects in scan_slots_for_recompress() while the slot
lock is already held.  This keeps them out of the candidate list and
leaves the threshold check in recompress_slot() as a safeguard.

The slot size cannot change while ZRAM_PP_SLOT is set.  Filtering does
not change the max_pages accounting because recompress_slot() returns
before decrementing it for a below-threshold object.

Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
---
 drivers/block/zram/zram_drv.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 0d585f01e7c2..73c5ee506d4c 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -2448,7 +2448,7 @@ static bool highest_priority_algorithm(struct zram *zram, u32 prio)
 }
 
 static void scan_slots_for_recompress(struct zram *zram, u32 mode, u32 prio,
-				      struct zram_pp_ctl *ctl)
+				      u32 threshold, struct zram_pp_ctl *ctl)
 {
 	unsigned long nr_pages = zram->disksize >> PAGE_SHIFT;
 	unsigned long index;
@@ -2460,6 +2460,10 @@ static void scan_slots_for_recompress(struct zram *zram, u32 mode, u32 prio,
 		if (!slot_allocated(zram, index))
 			goto next;
 
+		/* Do not queue objects that are already small enough */
+		if (get_slot_size(zram, index) < threshold)
+			goto next;
+
 		if (mode & RECOMPRESS_IDLE &&
 		    !test_slot_flag(zram, index, ZRAM_IDLE))
 			goto next;
@@ -2706,7 +2710,7 @@ static ssize_t recompress_store(struct device *dev,
 		return -ENOMEM;
 	}
 
-	scan_slots_for_recompress(zram, mode, prio, ctl);
+	scan_slots_for_recompress(zram, mode, prio, threshold, ctl);
 
 	ret = len;
 	while ((pps = select_pp_slot(ctl))) {
-- 
2.43.0

