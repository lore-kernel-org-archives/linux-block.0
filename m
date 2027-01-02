Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798856692;
	b=KfzqwqKci4xGaC5x/70KW04kzQj4XJm1H793iKKKsHcYxohCIgRL5wXvQwxpFYudvPBF
	 0j3d4D1X9MC+GGhPcv0fyKReqviqdb0wSGz8GPOTVi62G3N5iuJpq98excxwz7zIrQbaY
	 vJruKSZYYLuGiqu7nS9Y9S4MVKSN8y1J7AgH/GOOIW7EHSZWXCRw50wFzr+dmZ1d8n6o0
	 f9HrbfpseIN/Qu9GMsfelyvucOkH3X6vVz+jhMq4+mfpa8IDl2/cTSWRtgVy5sZ2kqqxC
	 wZFTDOjSgu6ggbbJzi/2N9MIffmvB5rwDyuUyikLlpgWU6TvY95QfkKLpf78dfGueDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798856692;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=/nt23iFG7K5tFz7xRc4nn2d0lXSZQYy0stYPT0qOatk=;
	b=M5CKKWwhlB7ERytCbdq9clHxcHReEU3yKs2pHKAwUcG0fKXTGGP0MgV7hobcCqMvpX2w
	 sQvsyI4mKIQ45KIVXysExBHe66UCd62uBY8ZgYf99Cc22Lh+TPADIiZYh4YH7Rv/a3KFE
	 aOor832KPHnp9q0glHqseHa0eIM55TNgUP/yX2l8WjUQ4nJiowOOu6QolFbmQBY9dr1Qu
	 9z4mxteCcttT0Up9frWBfq0S2A3p3qSTlEE+eV648sC6SFJxlxYSj3jt8hCRu69xw3Zy4
	 RRcm0NGZ4flc7XLVqriqwyCjg8FUTa3Epdf/QZeuK/Ao/t9fghiOsyjQoYURPLMzqoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jXSJhE+R;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176AF606A31F
	for <linux-block@vger.kernel.org>; Sat,  2 Jan 2027 02:24:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 176AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jXSJhE+R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=/n
	t23iFG7K5tFz7xRc4nn2d0lXSZQYy0stYPT0qOatk=; b=jXSJhE+Rsiex/6SBpx
	Zqnwlr//H4YM64sEGJs42LI3pDvBr5KB8LbEBW/jqXidAvaQg3HS0kKkIJRAOnNM
	830NXTDhA9TlcE6J+4jTakWTQNvbs5n3s+caY9cIA5bl9Hgqrdsn69jDEGC98OgL
	GLiHBNcPA21XaZ2T+6YbUaWss=
Received: from XLL-9950X.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZbSXzhrda_TRw--.50354S4;
	Sat, 02 Jan 2027 10:24:20 +0800 (CST)
From: Longlong Xia <xialonglong2025@163.com>
To: Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>
Cc: Jens Axboe <axboe@kernel.dk>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org
Subject: [PATCH 2/2] zram: scan post-processing buckets once
Date: Sat,  2 Jan 2027 10:24:14 +0800
Message-ID: <20270102022414.1936603-3-xialonglong2025@163.com>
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
X-CM-TRANSID:_____wBXXZbSXzhrda_TRw--.50354S4
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur1ktw18WF43JF45Jr1rtFb_yoW8trW8pF
	WUJ34Yyr4kKa10grn8Jr4Fkr9xuw18JrWDGrW3Cw1YgFZ5tryUZas5t34Yk343Wr95Gw4a
	gFWY9r15Ja10gFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j2oGQUUUUU=
X-CM-SenderInfo: x0ldz0pqjo00rjsqjki6rwjhhfrp/xtbC3BT17ms4X9RiTwAA3m

From: Longlong Xia <xialonglong@kylinos.cn>

select_pp_slot() starts at the highest post-processing bucket for every
candidate.  On large-page systems this repeats many empty-list checks
when candidates are concentrated in small size classes.

Candidates are fully queued before selection starts in both writeback
and recompression.  Keep a cursor in the per-operation control object
and move it down after each empty bucket.  Empty buckets are therefore
scanned at most once per operation while the size-priority order stays
unchanged.

Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
---
 drivers/block/zram/zram_drv.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 73c5ee506d4c..720df6978f1e 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -262,6 +262,8 @@ struct zram_pp_slot {
 
 struct zram_pp_ctl {
 	struct list_head	pp_buckets[NUM_PP_BUCKETS];
+	/* Bucket cursor used while selecting post-processing slots. */
+	s32			bucket_cursor;
 };
 
 static struct zram_pp_ctl *init_pp_ctl(void)
@@ -275,6 +277,7 @@ static struct zram_pp_ctl *init_pp_ctl(void)
 
 	for (idx = 0; idx < NUM_PP_BUCKETS; idx++)
 		INIT_LIST_HEAD(&ctl->pp_buckets[idx]);
+	ctl->bucket_cursor = NUM_PP_BUCKETS - 1;
 	return ctl;
 }
 
@@ -332,20 +335,19 @@ static bool place_pp_slot(struct zram *zram, struct zram_pp_ctl *ctl,
 
 static struct zram_pp_slot *select_pp_slot(struct zram_pp_ctl *ctl)
 {
-	struct zram_pp_slot *pps = NULL;
-	s32 idx = NUM_PP_BUCKETS - 1;
+	struct zram_pp_slot *pps;
 
-	/* The higher the bucket id the more optimal slot post-processing is */
-	while (idx >= 0) {
-		pps = list_first_entry_or_null(&ctl->pp_buckets[idx],
-					       struct zram_pp_slot,
-					       entry);
+	/* Candidates are queued before selection, so empty buckets stay empty. */
+	while (ctl->bucket_cursor >= 0) {
+		pps = list_first_entry_or_null(&ctl->pp_buckets[ctl->bucket_cursor],
+					       struct zram_pp_slot, entry);
 		if (pps)
-			break;
+			return pps;
 
-		idx--;
+		ctl->bucket_cursor--;
 	}
-	return pps;
+
+	return NULL;
 }
 #endif
 
-- 
2.43.0

