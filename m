Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524668;
	b=cmUW8Oki4Du0Ei+fQjGl1IzmWTFPRIcwrTbbPqksRF+Irt5D8k4pVo38qmQEiH4qojzA
	 emZ/w4NB041e9E3jhsdLkKeBlRgiaBEJRgkprgihLaT6RNHR+P8NNqMttZnPmc19EV4x/
	 aCIbIFcfM+FPKlYMxpc81R6mcV4tAbevxBanDt66aaERrQOu0BbcGjz8blUqtYxHAWRuJ
	 TlbOksSZ9yx2L3d7aqyAzQiGHKvIL1b4m+tFMulN1A7rXugg8YXoyn6GTjfo79/2b3JC9
	 JA17Afo6aWe6ImHvIJcrh9ftjPqt6VJ4U1L9yXVsOK0/nzvWaPU60+7E1Pjesbg+2Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524668;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=mNS9lu6kHDuJTpyEnv7CtWAVnh8eckw+CB6IoPNvWlE=;
	b=M0opzyFmFHWF0oCsOpBIrX1NULkFc4JV7Nr5Pv9q7XoT4CYF/zF4SoNsamyUBu80SarG
	 a3615p7W3Qw6eZ+OZ2fLxcIrJhPuNWf25oPXlccfK3VLlok1cTuHEwrCcNemIk93Dx5lb
	 XmRixWMmB+/wGr2kZYjpZJ+CM6C5wwRtEULpDBgrhXYVMtn12EgUYEAJUoeYOBRiYNjaH
	 zPMyglBRaXCjH6fWWU/z8NyQRrnK47zLFhYLWMHmV9qjaDRVFiaxjpNXaJKjEZMEVgROc
	 iIwCFnQ02tB+8NrFKLYmWX++ApmmE63bcXav/6O2H6uCd7d4Q7pWzkGNcwrpZvgZCLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l7qG0ims;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E55606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0E55606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=l7qG0ims
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG2Im11103571
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:27 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=mNS9lu6kHDuJTpyEnv7CtWAVnh8eckw+CB6Io
	PNvWlE=; b=l7qG0imsdO++nKuFpNJL4gY4qZbDTQuXl/Fh4DrX+pOsiON2syLsc
	KWxE3Tg8gI5i+yO19afOHcNZdkrihMufgc0vZB43/BqeNplMOvNbbtA/nXy1u9rv
	7ydaiL1hC31DN66Llqw9lNqtSipoXT8oHjOKcRhnVZs6M/KxT/MKtYBkCvOfk0rW
	YHd1yUP0SyGfK2wfmTUciGUkjy8NgG812OTgRM+AoslF+HnjeC6KTbRyl8nZZmAS
	QaxFH5t/uBCqek06AyZkUjEXrkmMh5kqynfuQSbQRmCp6ql1Q358iSydeTWSjFRP
	EGQTC1m+3CSlC8Jb5CdOf8+8t87iQs6dQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm34an6g8-20
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:27 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c08b:7f::c847) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:19 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 19EF730D72FE6; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 10/11] block: cache the integrity segment gaps
Date: Thu, 17 Dec 2026 08:24:12 -0800
Message-ID: <20261217162413.3308252-11-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: R_EvJGt6hztu8aOJ_4fANF0O5THgopwf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX9B4vKDsvuLMu
 4yXdeOgSQyZpk3+AOQH7I1ZE+so8WXWlfvStADKCkN66Z2IpQSFWpes9qd7fDBIbi3P6wiDQnIf
 FSohOVd3H8wgWiyrBiukcxj2EPWM+tNHFaRK5ns0L2jofVUhS5rFcS5xT+NwqKXY5eWoFKSvm4K
 gbv3ejH7b6XWucRE1cf0n96H9WalOc7lHLjd9fTNrCG9CiBf6VitMay+r33ZTByBNy0gcy9aP4v
 P9dRXlanOgGCsWDPw5cPmBOxSN8xrkFz1gRygXK6ZAKQeCgcotOYFaO89iuKX4sppzAaJYw0bIG
 Fz9RpphDcUhKYWZ00imAcLbjn1WokO8+QTQnpAKQlVsK8tpSIfWS1GYib6CcP2frjQxEefCO7PC
 ALOg8MJRqe1XEti+uzg4rbcznloQ/HW1T6DyHFfJ/7QxyWfG8y0gTQxz3TmjWa8itbubfwZ/dTh
 acLne0DJeUrGJ+amZ7g==
X-Proofpoint-GUID: R_EvJGt6hztu8aOJ_4fANF0O5THgopwf
X-Authority-Analysis: v=2.4 cv=Vou2kO2n c=1 sm=1 tr=0 ts=6b240cbb cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=03ozwUkBphtHgyqjj1sw:22 a=VwQbUJbxAAAA:8 a=RMRcVc0WXLOpq1XzU1cA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX8DmOt3Tl0o2n
 5oEhaI+1HiIfX/m18IdLlqoftAl6qx5I7Ks+7rhfRpQkkot+2f+zQSpQnKTC4G/0MBiJMLUcK6c
 8643zNQvtzEaxM96UWLHqXgCz4OUyAE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Record the lowest set bit of the gaps between integrity segments, and of
the payload's end offset, while counting the segments. DMA mapping can
use these to decide if the integrity payload may be coalesced without
walking it again.

The new fields fill the rest of the hole in bio_integrity_payload, so
the struct size doesn't change.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 11 ++++++++---
 block/blk-merge.c             |  6 ------
 block/blk.h                   | 18 +++++++++++++++++-
 include/linux/bio-integrity.h |  2 ++
 4 files changed, 27 insertions(+), 10 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 25f9db9f884d4..5a2640da10520 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -373,16 +373,16 @@ static unsigned int bvec_from_pages(struct bio_vec =
*bvec, struct page **pages,
=20
 /*
  * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded
- * or @max_len bytes are covered.
+ * or @max_len bytes are covered, and cache the gaps between them.
  * @bytes returns the payload length covered by the first @max_segs segm=
ents.
  */
 static unsigned int bip_count_segs(struct request_queue *q,
 		struct bio_integrity_payload *bip, unsigned int max_segs,
 		unsigned int max_len, unsigned int *bytes)
 {
-	unsigned int segs =3D 0, len =3D 0, max_size;
+	unsigned int segs =3D 0, len =3D 0, gaps =3D 0, max_size;
 	struct bvec_iter iter =3D bip->bip_iter;
-	struct bio_vec seg, next;
+	struct bio_vec seg, next, prv;
=20
 	/* build the segments the same way blk_map_iter_next() maps them */
 	while (iter.bi_size && len < max_len) {
@@ -404,8 +404,13 @@ static unsigned int bip_count_segs(struct request_qu=
eue *q,
=20
 		if (++segs > max_segs)
 			break;
+		if (segs > 1)
+			gaps |=3D bvec_seg_gap(&prv, &seg);
 		len +=3D seg.bv_len;
+		prv =3D seg;
 	}
+	bip->bip_gap_bit =3D ffs(gaps);
+	bip->bip_tail_bit =3D segs ? ffs(prv.bv_offset + prv.bv_len) : 0;
 	if (bytes)
 		*bytes =3D len;
 	return segs;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 15c8931fa5e57..f34b93f0938c1 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -306,12 +306,6 @@ static bool bvec_split_segs(const struct queue_limit=
s *lim,
 	return len > 0 || bv->bv_len > max_len;
 }
=20
-static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
-					struct bio_vec *bv)
-{
-	return bv->bv_offset | (bvprv->bv_offset + bvprv->bv_len);
-}
-
 static inline int bio_split_io_at_dmabuf(struct bio *bio,
 		const struct queue_limits *lim, unsigned *segs,
 		unsigned max_bytes, unsigned len_align_mask,
diff --git a/block/blk.h b/block/blk.h
index 7a72eacc63cff..3b7d39e075c23 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -254,6 +254,22 @@ static inline unsigned int bio_split_alignment(struc=
t bio *bio,
 	return lim->logical_block_size;
 }
=20
+static inline unsigned int bvec_seg_gap(struct bio_vec *bvprv,
+					struct bio_vec *bv)
+{
+	return bv->bv_offset | (bvprv->bv_offset + bvprv->bv_len);
+}
+
+/* Integrity payloads in a single vector have one segment and no gaps */
+static inline void bip_set_single_seg(struct bio_integrity_payload *bip)
+{
+	struct bio_vec bv =3D mp_bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+
+	bip->bip_nr_segs =3D 1;
+	bip->bip_gap_bit =3D 0;
+	bip->bip_tail_bit =3D ffs(bv.bv_offset + bv.bv_len);
+}
+
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
@@ -490,7 +506,7 @@ static inline struct bio *__bio_split_to_limits(struc=
t bio *bio,
 			return bio_split_rw(bio, lim, nr_segs);
 		*nr_segs =3D 1;
 		if (bio_integrity(bio))
-			bio_integrity(bio)->bip_nr_segs =3D 1;
+			bip_set_single_seg(bio_integrity(bio));
 		return bio;
 	case REQ_OP_ZONE_APPEND:
 		return bio_split_zone_append(bio, lim, nr_segs);
diff --git a/include/linux/bio-integrity.h b/include/linux/bio-integrity.=
h
index 3e3c3eef8c07b..97f9fac7ba23a 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -28,6 +28,8 @@ struct bio_integrity_payload {
 	unsigned short		bip_flags;	/* control flags */
 	u16			app_tag;	/* application tag value */
 	unsigned short		bip_nr_segs;	/* cached segment count or 0 */
+	u8			bip_gap_bit;	/* lowest bit of segment gaps */
+	u8			bip_tail_bit;	/* lowest bit of end offset */
=20
 	struct bio_vec		*bip_vec;
 };
--=20
2.52.1


