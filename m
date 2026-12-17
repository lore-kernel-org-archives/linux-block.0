Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525913;
	b=4Iqulire6+6oEE1PuppHSeZt1//abzrmVNI6e+IQjUP7s7PuLmx/3ukUSQmsThaExs4a
	 Jw+chKRarQip1FigKIKoDvq6MGcvNN8tLnAYhEKsNDb3MTsUzwHEgcg89lJPpA6LRlWAH
	 EII7h7A3hmy2DerfHz55pKSAArQ4jQgC2TJ14f0RsEsChAJ1qmsdGGPd0/Ooz9MpT8Qe9
	 YZErwQe+Q6SFlOGoSY+6KZBln/wjhQpVZdcAzc6pMAUxn6UlccEZ+40TOeA6SfoV8SVHT
	 ybFTJbq1UZFzeb4DDjKHlbvgQLJVwSV0AEmwEly13C5P2jrezMZXIau3P71V4HJoEzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=//YRtibT47Yr1n/WYC3L3klFdAI6krNcm8CSVXlnwMs=;
	b=oLBSiitU2kfc7tzCO6TQMcHuORdpa3PYuHTyLiUAAgAaLmnjDJPcZA7277Iq7Ff7TsE4
	 YGEa90kJ8l1c5JIu4VNVxbeojb6KUjUTDgLV3oz41PRKOVgswTCbdwgy8piHpH+9xeSsk
	 Ac/cH92TDxr9pJs6jxtnmVvJgXop3+elFRAN0QZOceeWQ0OJwjUnq4EUarwKQ2XhmdxQX
	 902ub7zOKYXSQcJuUW/GD+wqlKxDvJSYSljw1y07HEbZaIQrhWAC/y3rgLtHpCA5iWVAa
	 QJsZI8PeMxTjNa5/6XZ+fnuOCY7EX1z5V9PL9WecXMUBZrQlwFGpDZwK2x4kTOVLy3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WHMFr1hE;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4296F606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:45:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4296F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WHMFr1hE
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1aju3453935
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:45:12 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=//YRtibT47Yr1n/WYC3L3klFdAI6krNcm8CSV
	XlnwMs=; b=WHMFr1hEYaECBLEqpXkbu7EFXOQmMQDa50tXE0yr2HNMgHBLcpXEe
	YZ6LMGbzsTNow6C9geMJRSA6reVp6ZKEInWROORqpXPUqJzIJfRg8yz3YYu+rkIW
	K9FZS3La1VF/xKaa4rCoGD1oPuThFYQwMB7gePsRtq4qGqvNn/9CW2ls3Cj/5ZdE
	BrURhTobCAcw2XDq/7sHaBgZQsoktUODDU6/qFmRaKj711c8bCfr3WvO+02/lTha
	fyx6jfXZQz15qkADFbupPACPLUZ/J5WOHeoXG4rsKnUFaf8/oRuvnJwDwSY9Amwn
	QtJyS55Sg8VmS0je4NN01uJzayDhGPlZQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jkh83mb0q-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:45:12 -0800 (PST)
Received: from twshared53479.51.prn1.facebook.com (2620:10d:c0a9:76::dac1) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:45:10 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 037BE30D72FE0; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 07/11] block: don't bounce user integrity that can be split
Date: Thu, 17 Dec 2026 08:24:09 -0800
Message-ID: <20261217162413.3308252-8-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261217162413.3308252-1-kbusch@meta.com>
References: <20261217162413.3308252-1-kbusch@meta.com>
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
Content-Type: text/plain
X-Authority-Analysis: v=2.4 cv=fe04WEQF c=1 sm=1 tr=0 ts=6b241198 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=SlEGhDIcv-CBt-JTGPkA:9
X-Proofpoint-ORIG-GUID: MfYlm2PHbK7UAtigQ3s_FWlhmtsHo2ly
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX3vtlS4J+oAOK
 O/ey7MpLINJRLIY3VE4dVnbPPsiv5RF4Alro+xVOQg14dX2yBaSGnC4dW0k1LTKIMMKQ2k0+itN
 lzlXM+jDtsLeakpYF88zZNB7CK0RsPWY5xY9nxHJtSelVYo68aulP+wvmEwRCrSb8ANQrFxzRFi
 5nF5+50drO36ieYs9vDMHFl+xGSAkSanGCT7/dkFo3FCq7l21tuYSJ1Rbiaqt9gOtzSfJtIQRmh
 H8tiGtlfQDeFWK3zE9QNQ7voIOFPpenoykG1Qe0w16lBWpFDF1apvnQqmOPTfdDmO0XS0YfJm3e
 y1HZNzrGIPTgzjmgfRk7ljIbwNduRHgGBx0NIWxy5HLyhSQOQbffeNxzcpDrBzJuHR96P22TCXh
 b+9mOKTY5TBy65jF14+YErcVUCob2u9quLvMGyPpidNFCRtpQMW3aS801RtxPcl6X7YjQQ/QzGF
 ZMumBZ72uLflFrcIxwQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX30uWGqjI46OI
 mpDmrEc/rs1/jMyYf3F7c+73UKPq/n2zqTQ1iRCYNU30zZAu6fpBF+KgTM7N2UMGuVoz/bfnyD2
 nlw6foacM1X40j4+MKQZILfL8RHBgXY=
X-Proofpoint-GUID: MfYlm2PHbK7UAtigQ3s_FWlhmtsHo2ly
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

User integrity spanning more than max_integrity_segments is copied into
a single bounce buffer. Bio splitting now handles that limit, so map the
user pages directly, unless the request is passthrough or a metadata
element straddles a vector boundary.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 27 ++++++++++++++++++++++++++-
 block/blk-merge.c     |  8 --------
 block/blk.h           |  8 ++++++++
 3 files changed, 34 insertions(+), 9 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 0aeece747f207..634b8beea71c8 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -440,6 +440,30 @@ unsigned int __bio_integrity_max_split_bytes(struct =
bio *bio,
 		     UINT_MAX);
 }
=20
+/*
+ * Bio splitting can keep the integrity payload within the segment limit=
 if
+ * every vector boundary falls between the metadata of two split units.
+ */
+static bool bio_integrity_splittable(struct request_queue *q, struct bio=
 *bio,
+		struct bio_vec *bv, unsigned int nr_bvecs)
+{
+	unsigned int unit =3D bio_integrity_bytes(&q->limits.integrity,
+			bio_split_alignment(bio, &q->limits) >> SECTOR_SHIFT);
+	unsigned int i, offset =3D 0;
+
+	/* nowait bios fail with -EAGAIN if they need a split */
+	if (blk_op_is_passthrough(bio->bi_opf) || (bio->bi_opf & REQ_NOWAIT) ||
+	    !queue_max_integrity_segments(q) || !unit)
+		return false;
+
+	for (i =3D 0; i < nr_bvecs - 1; i++) {
+		offset +=3D bv[i].bv_len;
+		if (offset % unit)
+			return false;
+	}
+	return true;
+}
+
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter)
 {
 	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
@@ -504,7 +528,8 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
 				   &is_p2p);
 	if (pages !=3D stack_pages)
 		kvfree(pages);
-	if (nr_bvecs > queue_max_integrity_segments(q))
+	if (nr_bvecs > queue_max_integrity_segments(q) &&
+	    !bio_integrity_splittable(q, bio, bvec, nr_bvecs))
 		copy =3D true;
 	if (is_p2p)
 		bio->bi_opf |=3D REQ_NOMERGE;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 3db14f2c7d9b5..15c8931fa5e57 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -306,14 +306,6 @@ static bool bvec_split_segs(const struct queue_limit=
s *lim,
 	return len > 0 || bv->bv_len > max_len;
 }
=20
-static unsigned int bio_split_alignment(struct bio *bio,
-		const struct queue_limits *lim)
-{
-	if (op_is_write(bio_op(bio)) && lim->zone_write_granularity)
-		return lim->zone_write_granularity;
-	return lim->logical_block_size;
-}
-
 static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
 					struct bio_vec *bv)
 {
diff --git a/block/blk.h b/block/blk.h
index f8abee79c2cc7..7a72eacc63cff 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -246,6 +246,14 @@ static inline unsigned int blk_queue_get_max_sectors=
(struct request *rq)
 	return q->limits.max_sectors;
 }
=20
+static inline unsigned int bio_split_alignment(struct bio *bio,
+		const struct queue_limits *lim)
+{
+	if (op_is_write(bio_op(bio)) && lim->zone_write_granularity)
+		return lim->zone_write_granularity;
+	return lim->logical_block_size;
+}
+
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
--=20
2.52.1


