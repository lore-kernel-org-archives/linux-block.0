Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524666;
	b=N61O1th4LVgZAgF8btr8y74osNcVvnB6uMbxOaSeMKJDvSYPz+pIfj9LE2/UTn3FJCkX
	 fsXPF6FSSxJPf4wLq4TJvF02z4yXpP72LVrnd+eSObZO1bw8YEKqTE05kEU9FbJeVPTDr
	 dy25NBz6OLZFBtHSR4hAqct2DJ/3EcnR1eTZKnEU6IDy59hsxpTIApa0hg11BFb4gkAkY
	 zcIwUexLSY3K45LwYjKIbJQAFApeJXBQIiF+8/czNqL3DNKx4ribAU5U+xbApdLHYfJaa
	 VliB3UQOOrIbbU4v+M8+hOEbJxajXE51fBF2Tq50GgbP7r+tS5aQ0e0etzSbn6PST3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524666;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=Gr+UOmFzOsXJem753vsjn4b0BkKu2MVdx+bAVoQgWJM=;
	b=MBJs5qJ+ljk/ebElGYIJAsUOZ01F+4a3p3iwrb8ErkaJQR6NG4ilSEWT22uEh/UrHudE
	 ozyxxvzPYM5ktT1KgO4GNdttznNaCZ8ABjmcq5vGYv2L2R18UCxRTj2Fh8Hy7iJumtCqW
	 +o6arJk3yxESBJSAfg30QWMU6585p42Hr5qydkexoH/g6rgNAZ2fs+chjT6ZgJZ6z+j1M
	 YdxjhT8FYAI4df7T6HfSQK3WklPH+ZEoi6lTNLLJ6fbr5Wstv2XxLastIarDyfScdt/WF
	 M8yjBh7L2ngVhmBdiz5JhRFSRaIswzad8Xo7RQjslT5dYCq28gqktY8N5Vsv0+EL6+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MgDKnxvf;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 447D6606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 447D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=MgDKnxvf
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG2Ilw1103571
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:25 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gr+UOmFzOsXJem753vsjn4b0BkKu2MVdx+bAV
	oQgWJM=; b=MgDKnxvfkQuWNLWVMbcQjqaviV0oFs5gMSCmCR0QmOa1a2FSsqHib
	ZdQ/I7b7tYiw/4y0cG1xzjDINNaJ9RZ3YsvQFoF/7EptZX++aplnfusB7rUQFHOi
	jhzNjTDNFQcVimfHXjHEPK0EvHpe+DEOWVHun3XaoWTfiAD09HcvTHUZm8yVT7a1
	GNULmOpNFCf9VuIjpz4RY5S2+YhMrohONe65Gi9GWkBA+QgA8sOLk9BnMuyu3F1Q
	++hBjAol+SnINAqmpL9qnXERiZM4Gb1JIHkA02kF1x7H/mzNV9PI1GxQ/1FyYqfj
	ajhKHDH+h7ot0rxckit+k/ZIwB24RNTow==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm34an6g8-17
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:25 -0800 (PST)
Received: from twshared71505.17.frc2.facebook.com (2620:10d:c08b:7f::2ddd) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:19 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 1DAA830D72FE8; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 11/11] blk-mq-dma: coalesce aligned integrity mappings
Date: Thu, 17 Dec 2026 08:24:13 -0800
Message-ID: <20261217162413.3308252-12-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: Lm65GdSdHd0iiBMG7EKwzI4zjxWrDo0y
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwrtgN7mr5A9m
 3asvLoztLN9gQsg6gSOKc0DZwW8v4gD08MBBVcimSTyjjSpIwhZ98rk2Up3uN9Wt3t0x4l7Rbw+
 b6Irm++FK/H2T3klkN8JTBrQZ2GMVD+zyhiQG/28fpmzadyzvVG078kYj71rBQpPD3IEU2UcGWZ
 +Qe6X8v24pO5mYYO+V1+lhvExESdi1jbZdKMtXXfWJriAM15q/kiu1HU7WwplPLa04n8hdg5PQW
 sRwiISfH6ie+sBx+Z17fPq53Zkkg8d00plnJDE/xaExMYdpwbNbcQVWYyWMrbJB5uLnPDGmXHzA
 E70oGmIa8h6XXjOr6DUkkDIsqyQ3REVOEMwiC/MWmk04NFjtbFYdrx5XycekjjX0Ee4GgdAcKaE
 tormP44mMFL0g/4OBslNpUm8T3AZLKQYXKKi4jhxjJvY725i9ySXes+xFIAgT6mx8t7CsbojvYe
 NIkPK5WXPk/maEbflNg==
X-Proofpoint-GUID: Lm65GdSdHd0iiBMG7EKwzI4zjxWrDo0y
X-Authority-Analysis: v=2.4 cv=Vou2kO2n c=1 sm=1 tr=0 ts=6b240cb9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=03ozwUkBphtHgyqjj1sw:22 a=VwQbUJbxAAAA:8 a=-vcUWiCrUDm9xfL7YfcA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX1gizRH0++t00
 rB6kiZDI8gTkTeJuPpNJa0zSUxG9q5+O9x8XBTpI8MgrMWCpC3IRSSbWK74FhzanLFwnlYvzfPm
 iRO0sr07J0hiB9vVLxKDvIOogXazrgU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Integrity mappings were excluded from IOVA coalescing because the
request's gap mask only describes the data. Build a gap mask for the
integrity payload from the gaps cached in each bio's payload and the
boundaries between them, and allow coalescing when it is aligned.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c |  7 +++++--
 block/blk-mq-dma.c    | 47 ++++++++++++++++++++++++++++++++++++-------
 2 files changed, 45 insertions(+), 9 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 5a2640da10520..d5dbbf9fa2b06 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -416,10 +416,13 @@ static unsigned int bip_count_segs(struct request_q=
ueue *q,
 	return segs;
 }
=20
-/* Count the integrity segments of @bio against the limits of @q */
+/* Count and cache the integrity segments of @bio against the limits of =
@q */
 unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio)
 {
-	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, UINT_MAX, NULL);
+	struct bio_integrity_payload *bip =3D bio_integrity(bio);
+
+	bip->bip_nr_segs =3D bip_count_segs(q, bip, UINT_MAX, UINT_MAX, NULL);
+	return bip->bip_nr_segs;
 }
=20
 /*
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index d14ef449396ff..064305b9070c1 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -74,10 +74,10 @@ static bool blk_map_iter_next(struct request *req, st=
ruct blk_map_iter *iter,
  * Note that there is no point in using the slightly more complicated IO=
VA based
  * path for single segment mappings.
  */
-static inline bool blk_can_dma_map_iova(struct request *req,
+static inline bool blk_can_dma_map_iova(unsigned long gap_mask,
 		struct device *dma_dev)
 {
-	return !(req_phys_gap_mask(req) & dma_get_merge_boundary(dma_dev));
+	return !(gap_mask & dma_get_merge_boundary(dma_dev));
 }
=20
 static bool blk_dma_map_bus(struct blk_dma_iter *iter, struct phys_vec *=
vec)
@@ -166,7 +166,7 @@ static inline void blk_rq_map_iter_init(struct reques=
t *rq,
=20
 static bool blk_dma_map_iter_start(struct request *req, struct device *d=
ma_dev,
 		struct dma_iova_state *state, struct blk_dma_iter *iter,
-		unsigned int total_len)
+		unsigned int total_len, unsigned long gap_mask)
 {
 	struct phys_vec vec;
=20
@@ -199,8 +199,7 @@ static bool blk_dma_map_iter_start(struct request *re=
q, struct device *dma_dev,
 		return false;
 	}
=20
-	/* the request's gap mask describes the data, not the integrity */
-	if (!iter->iter.is_integrity && blk_can_dma_map_iova(req, dma_dev) &&
+	if (blk_can_dma_map_iova(gap_mask, dma_dev) &&
 	    dma_iova_try_alloc(dma_dev, state, vec.paddr, total_len))
 		return blk_rq_dma_map_iova(req, dma_dev, state, iter, &vec);
 	memset(state, 0, sizeof(*state));
@@ -234,7 +233,8 @@ bool blk_rq_dma_map_iter_start(struct request *req, s=
truct device *dma_dev,
 {
 	blk_rq_map_iter_init(req, &iter->iter);
 	return blk_dma_map_iter_start(req, dma_dev, state, iter,
-				      blk_rq_payload_bytes(req));
+				      blk_rq_payload_bytes(req),
+				      req_phys_gap_mask(req));
 }
 EXPORT_SYMBOL_GPL(blk_rq_dma_map_iter_start);
=20
@@ -321,6 +321,38 @@ int __blk_rq_map_sg(struct request *rq, struct scatt=
erlist *sglist,
 EXPORT_SYMBOL(__blk_rq_map_sg);
=20
 #ifdef CONFIG_BLK_DEV_INTEGRITY
+/*
+ * Gap mask of the integrity payload from the gaps cached within each bi=
o's
+ * payload and the boundaries between them.
+ */
+static unsigned long blk_rq_integrity_gap_mask(struct request *req)
+{
+	struct bio_integrity_payload *prev =3D NULL;
+	unsigned int gap_bit =3D 0;
+	struct bio *bio;
+
+	__rq_for_each_bio(bio, req) {
+		struct bio_integrity_payload *bip =3D bio_integrity(bio);
+		struct bio_vec bv;
+
+		if (!bip)
+			break;
+		/* gaps are only cached along with the segment count */
+		if (WARN_ON_ONCE(!bip->bip_nr_segs))
+			return ~0UL;
+		gap_bit =3D min_not_zero(gap_bit, (unsigned int)bip->bip_gap_bit);
+		if (prev) {
+			bv =3D mp_bvec_iter_bvec(bip->bip_vec, bip->bip_iter);
+			gap_bit =3D min_not_zero(gap_bit,
+					(unsigned int)prev->bip_tail_bit);
+			gap_bit =3D min_not_zero(gap_bit,
+					(unsigned int)ffs(bv.bv_offset));
+		}
+		prev =3D bip;
+	}
+	return ~(((1UL << gap_bit) >> 1) - 1);
+}
+
 /**
  * blk_rq_integrity_dma_map_iter_start - map the first integrity DMA seg=
ment
  * 					 for a request
@@ -358,7 +390,8 @@ bool blk_rq_integrity_dma_map_iter_start(struct reque=
st *req,
 		.bvecs =3D bio_integrity(bio)->bip_vec,
 		.is_integrity =3D true,
 	};
-	return blk_dma_map_iter_start(req, dma_dev, state, iter, len);
+	return blk_dma_map_iter_start(req, dma_dev, state, iter, len,
+				      blk_rq_integrity_gap_mask(req));
 }
 EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_start);
=20
--=20
2.52.1


