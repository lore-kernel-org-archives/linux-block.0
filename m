Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270726;
	b=xKsaT7PofTbk3vzfcFg8+w/zOOsraZs707LFngTYn/gZXd2PALQEUm4NPJpEAeei3ldG
	 Fn0HvsWfLfD7SH9c74wyC/KdS2QHjkLwJKTP9xWn0Y4JFms3WvX52MyLmp/X/vktyl3Pd
	 wJcfS8/qOkJp+KnuDByI8OqWOu1oZwdw59Cq1O5Kf5rvoptQcHRbdwoNm9OlICuAazUIi
	 GW4s5Uj3h2nQKs5Rrg20FaTrC7RokmBHY72d284OEAJUylKcd9CVY/Ze1kxlw/SDcAvyI
	 PhmhRVBY7eAN85IEGqLZGd7AJu7hLg2bJxG3iy1w1r07Jsoy9RueiQ2771iRCXorQ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=15oEYfPkiMyXAqJG2n4UBl1sSmPVi9hyXjOMyEd40vo=;
	b=PgYMox7kc9P7XHf5Ef6E931BUhuxj/y54vwsGOWwktsl5cvTgCjUCX6qT97KS/PB9QYo
	 8rBmY9h9XQv8SGy1JyaSUFVCrRTzoAYsLZ3yQ7WV5RI0l3WJ6abtjH35jDyet87Mb5C5I
	 FYRYGV0w8OBTX2m+16civV/yIiRnPqn0Znr3npb9hjSiT7hLGSRwQE8+OUzBm1dXPtq7C
	 TggtEAXwPJIu5LS0HZQiKhMhVwYQ3BBQSeHWtlJr3JqSRS6T8tcOfGzA0DODDKjH3GVF/
	 cP4EF1SOsia2VjLehBmQS51EAtTpaI4YbkayFynW85S5jGChjKURWzO/FFiOjS3hPYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kudHGcyO;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7430A606A322
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7430A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=kudHGcyO
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAKE22027097
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=15oEYfPkiMyXAqJG2n4UBl1sSmPVi9hyXjOMy
	Ed40vo=; b=kudHGcyOpiPdoB8XdGWhP8F/g2flXT2Xfc4wMa5go114WKuAXLd99
	Eny0P2sVdszE/NxBZIgioUV3OBTqEwm7XXAQd41Zd/6Yh3vqcHbxMPJ2gmn4W4wd
	MhVgpT/T0O1g8i+FDBQhYemOHjuolpQE664S/IN7Cw+fcg35O/ouS1OUdjD4u6ek
	5KPUOr1nM+o1hsiGH8dF8po/0Fm9WPuNe4fHm5mkYK/aL2xSrxc92m+n558GkpVM
	DsErMR9zVcb/SGy0mz30xig1sy6/xZg6bTXpehE5y1UBmrAMOwvY6REC0TipZHGR
	yv0FtaEj5fuJW3oDGHidA+ajNsFUsUhSg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw54-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:04 -0800 (PST)
Received: from twshared24185.03.snb2.facebook.com (2620:10d:c0a8:1c::11) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:03 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 3A62030AC43E2; Mon, 14 Dec 2026 09:52:01 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 04/11] block: split bios to the integrity segment limit
Date: Mon, 14 Dec 2026 09:51:45 -0800
Message-ID: <20261214175152.2978421-5-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261214175152.2978421-1-kbusch@meta.com>
References: <20261214175152.2978421-1-kbusch@meta.com>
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
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b202cc4 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=WV1HcQb2h-zSZh6yrt4A:9
X-Proofpoint-GUID: jm-hCSVouroR2F3K0xB1IT1Z4pK-GZja
X-Proofpoint-ORIG-GUID: jm-hCSVouroR2F3K0xB1IT1Z4pK-GZja
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX0HuDCIpbQ/uz
 nmn9wiatWPrzyZmQXteTponN3B0TbR40iwLzEMS6d9HG+sy0Fdf2Vk88FBxu6t+6jv4JwtBob1t
 Th7mM7umk349NO1ykWcx9EY+Co47Kjs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX5mzaTZU09OdC
 5KMvdaAOLE0e6RiKktLtBC21ZPYtWnCONiOkrpAH/qx5Jg2OwqYFDFkUcl/8JBCzm322dznaxtt
 0eCvok53CgtNrFMi6cUV9Ro7YUex5zhBLFYx2qbHjSjtLvwo+4T8Xegqlo7CI+iM4+6YH9R+Yc/
 a5VWEbxgibQ9rjJo6VPJau7ppHZxnki0ZoQpjeeGwBjcPqtq9br1ncW27IsO6wjJV2EtOed9h5U
 4dRBGmuaSc8819WV1lQ3eWiUUGyfZ8l48e+64RhRYaJfJObIL4tiJf9FQ4KAe377H6SrOwe/MvI
 aYJ7czUDo2nB/hBtd4SuH5/W1PoCqLZfVcShEXw4fH7kP1y/CM31+w1LzZDm8C0FPMc1q6V9scg
 6jty5LA3IAJ/rNUVCbZyETXzfxMlRrNcSKsV6rVBExtHNIMl90FEEncfqws9wis+c0rlmgvUXwr
 TbiTmy4GrzUMcBubLng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The bio splitting only considers the data payload, so a bio whose
integrity payload spans more than max_integrity_segments produces a
request the driver can't map. Limit the split size to the data covered
by the integrity segments that fit.

If the integrity payload spans multiple vectors, that can exceed
max_integrity_segments, so add this check to the split check criteria
as well.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 54 +++++++++++++++++++++++++++++++++++++++++++
 block/blk-merge.c     |  2 ++
 block/blk.h           | 22 +++++++++++++++++-
 3 files changed, 77 insertions(+), 1 deletion(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index aaea5802ecd5d..7a3d57f67c564 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -365,6 +365,60 @@ static unsigned int bvec_from_pages(struct bio_vec *=
bvec, struct page **pages,
 	return nr_bvecs;
 }
=20
+/* Returns true if @iv starts a new integrity segment after @ivprv */
+static bool bip_new_segment(struct request_queue *q, struct bio_vec *ivp=
rv,
+		struct bio_vec *iv, unsigned int seg_size)
+{
+	return !biovec_phys_mergeable(q, ivprv, iv) ||
+		seg_size + iv->bv_len > queue_max_segment_size(q);
+}
+
+/*
+ * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded.
+ * @bytes returns the payload length covered by the first @max_segs segm=
ents.
+ */
+static unsigned int bip_count_segs(struct request_queue *q,
+		struct bio_integrity_payload *bip, unsigned int max_segs,
+		unsigned int *bytes)
+{
+	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0;
+	struct bio_vec iv, ivprv;
+	struct bvec_iter iter;
+
+	bip_for_each_vec(iv, bip, iter) {
+		if (segs && !bip_new_segment(q, &ivprv, &iv, seg_size)) {
+			seg_size +=3D iv.bv_len;
+		} else {
+			if (++segs > max_segs)
+				break;
+			seg_size =3D iv.bv_len;
+		}
+		len +=3D iv.bv_len;
+		ivprv =3D iv;
+	}
+	if (bytes)
+		*bytes =3D len;
+	return segs;
+}
+
+/*
+ * Largest data length of @bio whose integrity payload fits in the queue=
's
+ * integrity segment limit.
+ */
+unsigned int __bio_integrity_max_split_bytes(struct bio *bio)
+{
+	struct bio_integrity_payload *bip =3D bio_integrity(bio);
+	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
+	unsigned int max_segs =3D queue_max_integrity_segments(q) ?: UINT_MAX;
+	struct blk_integrity *bi =3D &q->limits.integrity;
+	unsigned int segs, bytes;
+
+	segs =3D bip_count_segs(q, bip, max_segs, &bytes);
+	if (segs <=3D max_segs)
+		return UINT_MAX;
+	return (bytes / bi->metadata_size) << bi->interval_exp;
+}
+
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter)
 {
 	struct request_queue *q =3D bdev_get_queue(bio->bi_bdev);
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 6d21091ee9a7a..3a1aa45e6930f 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -382,6 +382,8 @@ int bio_split_io_at(struct bio *bio, const struct que=
ue_limits *lim,
 		len_align_mask |=3D (bc->bc_key->crypto_cfg.data_unit_size - 1);
 	}
=20
+	max_bytes =3D min(max_bytes, bio_integrity_max_split_bytes(bio));
+
 	if (op_is_dmabuf(bio->bi_opf)) {
 		int ret;
=20
diff --git a/block/blk.h b/block/blk.h
index a6bc24c83135c..da95ab3acf3c4 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -249,6 +249,13 @@ static inline unsigned int blk_queue_get_max_sectors=
(struct request *rq)
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 void blk_flush_integrity(void);
 void bio_integrity_free(struct bio *bio);
+unsigned int __bio_integrity_max_split_bytes(struct bio *bio);
+static inline unsigned int bio_integrity_max_split_bytes(struct bio *bio=
)
+{
+	if (!bio_integrity(bio))
+		return UINT_MAX;
+	return __bio_integrity_max_split_bytes(bio);
+}
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -326,6 +333,10 @@ static inline bool bio_integrity_endio(struct bio *b=
io)
 static inline void bio_integrity_free(struct bio *bio)
 {
 }
+static inline unsigned int bio_integrity_max_split_bytes(struct bio *bio=
)
+{
+	return UINT_MAX;
+}
 #endif /* CONFIG_BLK_DEV_INTEGRITY */
=20
 unsigned long blk_rq_timeout(unsigned long timeout);
@@ -410,6 +421,7 @@ struct bio *bio_split_zone_append(struct bio *bio,
 static inline bool bio_may_need_split(struct bio *bio,
 		const struct queue_limits *lim)
 {
+	struct bio_integrity_payload *bip;
 	const struct bio_vec *bv;
=20
 	if (lim->chunk_sectors)
@@ -425,7 +437,15 @@ static inline bool bio_may_need_split(struct bio *bi=
o,
 		return true;
 	if ((bv->bv_offset | bv->bv_len) & lim->dma_alignment)
 		return true;
-	return bv->bv_len + bv->bv_offset > lim->max_fast_segment_size;
+	if (bv->bv_len + bv->bv_offset > lim->max_fast_segment_size)
+		return true;
+
+	/* integrity payload may exceed max_integrity_segments */
+	bip =3D bio_integrity(bio);
+	if (!bip)
+		return false;
+	bv =3D __bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+	return bip->bip_iter.bi_size > bv->bv_len - bip->bip_iter.bi_offset;
 }
=20
 /**
--=20
2.52.1


