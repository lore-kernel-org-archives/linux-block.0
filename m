Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270731;
	b=h2lUntbAbEfLOT2+FrEHMaMh0jl53iGBEITL5UkJx1CqOky4Msk7pBFCs86oH0YCIjgs
	 OybRvbLSKqFIihH9fhjNt4otFTGTxoJAMB1YSrGEFoX8zzZQkLBD+TdaZoUbtzdn+KpUl
	 EXhLQ9ZN1wo5IlXRUaiKxTL5LK11/fm4nDdmw0UrehnMRHVVWDvidS5o0xYxs7VTGPoC1
	 CUmz2TTBkRrB+KwiaYPWOXNNc0CpNw8ywLYiC4QjMcZO1yKV5QmAE5qNGtor8fZnMTGOi
	 7kKSv+Uq50R/JqsIroT91Rvlk9cgrk8NVbXWSfyfH0urpDoyIMRtXW2cPuV6dgoyFjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270731;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=0Z3IdHckdzW9ahDpFpezp6AE0qFLOAxYk7v5omUimY0=;
	b=OFLB6WF20WsNnA9TeeEJwiwI3ZxBSREhUaSnvq6a5BTK2k1WDusHy0lhe3RTQpTiGClD
	 xgJCGAy5GQ8K2svMM8wahcKM5zEcON2adChMFLEnvH26/kJZs++4V1YeJK1Z6KJhGl8Th
	 zA2x53jhGmd7e0gthQPYK0qrSymEKzNjVnMYf/5H3itdKm5wl1NUWjJZktEm+uAp+AYXc
	 VKCnSAkZhywdfmTgmEMHJEhF9SAnYRoGuAefoONSbb3NcK73US+1tR2KrYBtrfAJMA6YX
	 fHDzn+28SXZ3WZ5yt6Szmld8Iy772ZfI/4xq1P8mgVNk3L34a0ZZYWhT1tLRNPCdqoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CYI4oDxA;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E404606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E404606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=CYI4oDxA
Received: from pps.filterd (m0528006.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAmXP3142022
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=0Z3IdHckdzW9ahDpFpezp6AE0qFLOAxYk7v5o
	mUimY0=; b=CYI4oDxAPo0sUjM2oltP+sMQT0C/ioS+i3lYaZcgmQ2zxTPFG2Oom
	2JX4UN97ZNBIzMizhWZbHijTfuWPvZjLldSSwYOkEuAVwPeBegQQ7mtIZIfjPyFz
	lQlc5SabxLtrzlHMKrfpi0bqXCjcJBQ3ttdUjGc1+dhPmzPuDf64apmaa5Sz9+e8
	1BRrcnmQn+4pLba7V29DV6LI4o5+zv+QFVcWO2hxfHzIKQg7OVpm8MBkNTK0V5Bj
	aAAuk8RPnJw6bIPAKrZj8tG9ouXhdyagxqBeTN53tj0TYkLpspNPHueNt/BSbJzQ
	JSd8T+wqbhb7mNc/i7h4ikeg/uesn8LvQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhqsnybr1-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:09 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:08 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C480630AC4414; Mon, 14 Dec 2026 09:52:04 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 07/11] block: don't bounce user integrity that can be split
Date: Mon, 14 Dec 2026 09:51:48 -0800
Message-ID: <20261214175152.2978421-8-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX0H+TtkWp/Zpz
 2saVZUyCkLZkR+qF12ffy9ZCQuzP1lrbVFWiXDFZedqbAyh8qEZRZeTEErvLzIKhwOUyWWJ0Xn8
 cnL6liylg+C7NG86UU4X/VjGdkFuhGA=
X-Proofpoint-GUID: XMQ_HLBznxKhvI4gjG-BoRU5vMubojzA
X-Proofpoint-ORIG-GUID: XMQ_HLBznxKhvI4gjG-BoRU5vMubojzA
X-Authority-Analysis: v=2.4 cv=aen0Dhot c=1 sm=1 tr=0 ts=6b202cc9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=kkcUborcUVj0H7zxAXTl:22 a=VwQbUJbxAAAA:8 a=SlEGhDIcv-CBt-JTGPkA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX2KJ7+OtSd51r
 pqK9l74aqSPACaknRpr8sHu0gdxbPaVG2YC2jVvQZV85a1TD17R/XEgosIdPWsSJ1laeN7lJ8hn
 Vt9U7sdrk/YkXrilAwecnXRZqNPHRgsliO7J3dCM/3P1t4SH2aSm0p+vnCu3MMkFujEhSpCTh6J
 06HPPCF+BABp0shIU81Y17IPf2W+tMYYihHLaWHbk10dMSfbbjZyg1GpzXbsxiAKc+Jftrdxdgl
 WtqLVOSVJYK0rxXWTDKOXelSnwa0cLGKdLMB2wGlMPQzi2vUwkQQDOhT//2R942v6jUxG5fKaC1
 y+SqYdI4CAc/qmauMF9/LmXIiBykC8+Rha9eEDbTsAV6PIRTEReJek93QLrY6eH9SyoP9Wdd6Rc
 JlcXkX0YrbR/DzjpPOf2HVuc25jVco/9ypGQhr+f83oRIfHdVm7e+jVnPG/jFjwVG3mNRTmxt9H
 DP9TGjnZNboAVSE/T8Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

User integrity spanning more than max_integrity_segments is copied into
a single bounce buffer. Bio splitting now handles that limit, so map the
user pages directly, unless the request is passthrough or a metadata
element straddles a vector boundary.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 26 +++++++++++++++++++++++++-
 block/blk-merge.c     |  8 --------
 block/blk.h           |  8 ++++++++
 3 files changed, 33 insertions(+), 9 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 704ed759bc1fb..11f0b49f51a92 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -427,6 +427,29 @@ unsigned int __bio_integrity_max_split_bytes(struct =
bio *bio)
 	return (bytes / bi->metadata_size) << bi->interval_exp;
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
+	if (blk_op_is_passthrough(bio->bi_opf) ||
+	    !queue_max_integrity_segments(q))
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
@@ -491,7 +514,8 @@ int bio_integrity_map_user(struct bio *bio, struct io=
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
index 0eaafa06744c9..9c15601348ed1 100644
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
index 20da3f3a5a334..51bfd8aeca0db 100644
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


