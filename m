Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270735;
	b=3etNqclOXQz2Nd/hkX2CzpAmIF/7JBiHdpoI76SAq3y+M1ijpPp0WainOC89APw9xfab
	 n3LTa2KRrHOLLAPP//3za+1AtSt1t28eymWNAzLVtXkPFUWAIkK+B+lTGuHMjTPFcJXv2
	 iNLkesQZPePQUaBmjmvcljMVUMtqRhBwkXClPBKvNSqfJBsGvaoANWw1UMDb7wTaW+16K
	 S5xPjVauXml+j5TaacaLK/nj9jxNDtwe7p3v8kh8QnlstG+2B61nlCcmKOJUQppRCEHA3
	 +jBfzjBrJXyZzEuwbwlB5nVkMGdkdQCdoL1yYE/G9gE5BlIpCEiw60P8sOSToK1ySiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=IoK+FLfbUiqMGBdTCxcIzy7DxQ5nLLoInXyKbNipAkk=;
	b=uux+XPta6AnG4iahnqF6mj9PBNkfQ2q9uLkdpf30phvgWCNVU/p1q05VmlDFwX0aCcUd
	 432jX7f3i2jkoCYYSIghEJoEKdHVbZkH8WazmIYIqvsg7mjAd9LzSNMGkYTthYzNPKh5B
	 YKcDrwmSVcP7Ufih7dLxJxS103R8vtBOOlx1x+lJ6SGScHubZZUfTrNdZ0Fq0dzXTJ5cZ
	 5ACOfsmOoWexwTlqCOgQB2I787D12tRGIl8HmctY6f79zrxSWzkWddTBPOMht9MiBrGQE
	 otAQzslEtvydsIat9pYoL8mGkk+Ha2dmM4luTVmSrB/SdewDdi2O5iJ4Kh4Q9/Zcpxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AS2SxVAl;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A76606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A76606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AS2SxVAl
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGALeq2027236
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=IoK+FLfbUiqMGBdTCxcIzy7DxQ5nLLoInXyKb
	NipAkk=; b=AS2SxVAlG27HMcWGdtHOOY/A8KPb3x4QBudronYCCgSGw9QJQTExS
	bkKLV12pKZRBRzmUoRYPKeY/B/mEpYB5LYBSGTR5Jl1RoD02+tieZ/LI3pmYJAJm
	jMe3NM0l72MtUEjDPaW9fKtX/l51EgJpQr3E6zJs6uurRam6jcup951Ufc/CSr56
	e67lW9Wa2op3edhNSxtKql5LBjwV0vi+yQisl98T23jLquQ3kyEkRN3+I46sqfmW
	oHO75gBvckQ0fhrJpvTlSBOBMKDAE2RTRMHMpvuQGLhy5DtDi419UJIJmgHbc+mY
	Bd6xTTMFJE6L9YpdzBID1gIpyz3RKBaJw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw5p-3
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:13 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a8:1c::1b) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:12 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id EC57330AC4463; Mon, 14 Dec 2026 09:52:10 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 11/11] blk-mq-dma: coalesce aligned integrity mappings
Date: Mon, 14 Dec 2026 09:51:52 -0800
Message-ID: <20261214175152.2978421-12-kbusch@meta.com>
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
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b202ccd cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=-vcUWiCrUDm9xfL7YfcA:9
X-Proofpoint-GUID: C-YNk5qVw-GaDN9yKnuatupNDZyMn1Xm
X-Proofpoint-ORIG-GUID: C-YNk5qVw-GaDN9yKnuatupNDZyMn1Xm
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX+llcCc4JoFhx
 vP9ZksU5RIG6gPty3h+dI8n0HcmYdAoC+qxw4rtNeibcqmkZ+58gAq3sUh50Z++jldBBESzDrU2
 OyE8vZ2JsBZvppA7IiR0LTLulcwveOA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX8BQFa9CP4fxM
 d7gOCNKQoJTzvDGYTmul4l7bnBAhLJGXOVy3G6I3xwQQpdUGlgRZ7q3uohOt6V/KDemC4PkjyaK
 2ZjDe2AX/POfRM+X5QHz6NJLpMEzbb5N8Gc+fmkwgowhw+zZQJIUEc8zvQha8yZw8FkHEPtXzfH
 wP2Xhnz/uGH/s2wkv7hPoQe27I500XtVuVd25wf3KDm8ZV4d2Ydsw/gQ0GXPKBlQ5M1ruM9nlVw
 NxfP0g5G4KU7fniekQfFtFGwehNkdrJF6m7MWP7Y2jhWX0Ee70RPMLypu5hKncfnLsk5L7Kai5l
 tPo6gNQFWCA/4J0SJy/e0pg0D8I2SJLwdc5Kbc5HrsdflEE1gcySzssjKJyOQzvtCGQodNbViZ1
 u4SBB82VZDH1TKpsdYfxoFiAdBwe+2BDAQl/vpAuspOM4MxvZJNYODg3I2Ukhngd0Yl+1z5Yd6C
 0fMgj110oaU3UmNALzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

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
index 9bab78e8cb3b1..28a48261edc54 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -407,10 +407,13 @@ static unsigned int bip_count_segs(struct request_q=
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
-	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, NULL);
+	struct bio_integrity_payload *bip =3D bio_integrity(bio);
+
+	bip->bip_nr_segs =3D bip_count_segs(q, bip, UINT_MAX, NULL);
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


