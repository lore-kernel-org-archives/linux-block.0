Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270735;
	b=G58x1i+WUQ7JJkVj2MSvaDqAOsvMU8CchnYzGKt12NJPHv3Nj76aqPawdnPhVlDqPcDt
	 7dAmVY0Lp23EJHsMk9QHA7oe8Rd0a2ANcqwoUNLzv8o3IofZunZxKWXfkhgCIg8OrouvJ
	 yL5uhJEhJUftSo0pPBXjLTlt7k/gQopiGp4ZlMsXeiPsO77Sh0gaCVP7c8QHIJ9luM5W1
	 aOzzPmwdh6Kg7NtY/HBd/A7JCyt8x+8bV/TVYJoYS1z2mhi/PrdNv8DrCpH0PaxjmCGLs
	 wmAr3Bv3jId3aG83+rol0hwDGJzGxtXPUirWgWAjMMBa+6Up6gPBblBK37jzeO/vv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270735;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=i3bnMJEaN4UfI6ZzoB9SRDCCsNaDa+VZUzHUrCQPhRk=;
	b=vh1pstjeWfzdIhEwir65X1aReD0YDn1/8b6D+w0Drfa1L6OZ0Lw5g8T9phAfvkdHt5DW
	 2SdMKZylPedYcXo+eB6VbSjxSVkDB4WAyVpbXE/V4Fm4dxOpDCH//bdPv/30wYj4xHzrg
	 fWi44dAj9yhC8WDBIW7Em/3tlOzCaOPEwGzAS2Iy53F77flsjgJQsLVhX6US3vHu9LPjd
	 Iu3Zm/qG8KTH4A0JGy8H8QTHpAsjeRCDDZCN1lMPn6cZxZ9CB/Rr6xeusPmgPXr7YTosF
	 WpO75xqylHFNhrfFOioDCFsi24oPRsqeepQTpQBDP3RfvN6F8Iu51G/JgJzXKY26ftQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eWJDQH6c;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A52F2606A324
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A52F2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=eWJDQH6c
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAi7D2027808
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:13 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=i3bnMJEaN4UfI6ZzoB9SRDCCsNaDa+VZUzHUr
	CQPhRk=; b=eWJDQH6cn8jxzlYSz5gPrzeyGad+00Qy/HMu9gVUWrF8ELYT3FMf9
	PtUJ++lO2irMd+mNaMzafWM1+KIR59ZtYq1oxx/y5xRocEVXjwPO29zrrNEYektE
	pOJUpwYE4sp9RoOQ2JehT7NYKQ4ClXXsOMweWIvrUx/W9oZRk6+m+woKcXCTc+Hd
	gLfdqx+aUfxFIMc1U1WpCLsIw1mXONxbudcIiih1FkbDNSA8zUZU/v3//d/Nl388
	mIv0Pe41kMK4NEIuaIrJtiegP+sBeMw8Vek2O9WYk4CwhxivTrdwceNEUeSqD/rH
	AAovx/6flLGCtHoHA5FWP+t/JZdwnBWBg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw5h-9
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:13 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:06 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 0A79A30AC4408; Mon, 14 Dec 2026 09:52:03 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 06/11] block: remove blk_rq_count_integrity_sg
Date: Mon, 14 Dec 2026 09:51:47 -0800
Message-ID: <20261214175152.2978421-7-kbusch@meta.com>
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
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=zn4cjzGYGG7Kmsf-NAEA:9
X-Proofpoint-GUID: i3FHjJMG7XeqOoRjAzZQ5raiUQfAukRD
X-Proofpoint-ORIG-GUID: i3FHjJMG7XeqOoRjAzZQ5raiUQfAukRD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX8mydQEkeDIVz
 irY3AgfvtWDB7PLTPLr+bRr3NpTzFdoWV77V81MY/1vWmuOLi9hAeckSUGd1pNzx7wiIaTroieQ
 PQoqih2mcfjX4+q8BeJ8BVFUx3jkGpA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX6i1cfW1+Co4v
 A0s/WCoSKGC3WO8rScVCplGIgKeykNVVcWdiTYeC1fKotAQ0FoLi+6fX+kGaEVB8YjpX56V4KTp
 D8M/lStmXF7y0LKMUt5FB+9/lbiwcXtQ7Iq9si0q0u4H3VVkQmWr5PZCZatx5srgSAft/P6oG4n
 9lozY7tjM/wXf+x//2QLcnb33CK/JQGNZY6VXDBQzcp4sQM02NPR/uR+J4RoOOr5OS8mvMuvEZS
 tNe1oQbqjWmDuBCD01HxerooNPttHxlhbynsJdc+ptBSpHltMAlh6MGStsSdBwcCP1Z5wWlBOM5
 Co4iSX2dEzr0FOr0qMmBsxW4Ch/hr5fYaKhbE6sauD3azYtfq39cVYteRD6sOp8XLS2PURVSCJ9
 28euxziXk40nlZIp4zNc1zO2hBb0KmRWM+5YnnDms9LHvolFYNay+ZeBD0HmpjrwOpdTAx+Dzjp
 7kuMcSvSCM/2IYazw1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Passthrough and cloned requests are the only remaining users. Count
their segments with the same per-bio walk bio splitting uses so there is
a single definition of an integrity segment.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         |  6 +++++
 block/blk-integrity.c         | 42 +----------------------------------
 block/blk-mq-dma.c            |  3 +--
 block/blk-mq.c                |  7 ++++--
 block/blk.h                   |  6 +++++
 include/linux/blk-integrity.h |  6 -----
 6 files changed, 19 insertions(+), 51 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index fc6f3671092ba..704ed759bc1fb 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -402,6 +402,12 @@ static unsigned int bip_count_segs(struct request_qu=
eue *q,
 	return segs;
 }
=20
+/* Count the integrity segments of @bio against the limits of @q */
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio)
+{
+	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, NULL);
+}
+
 /*
  * Largest data length of @bio whose integrity payload fits in the queue=
's
  * integrity segment limit.
diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 1ccaaa9b45796..6e85f54ce4890 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -17,46 +17,6 @@
=20
 #include "blk.h"
=20
-/**
- * blk_rq_count_integrity_sg - Count number of integrity scatterlist ele=
ments
- * @q:		request queue
- * @bio:	bio with integrity metadata attached
- *
- * Description: Returns the number of elements required in a
- * scatterlist corresponding to the integrity metadata in a bio.
- */
-int blk_rq_count_integrity_sg(struct request_queue *q, struct bio *bio)
-{
-	struct bio_vec iv, ivprv =3D { NULL };
-	unsigned int segments =3D 0;
-	unsigned int seg_size =3D 0;
-	struct bvec_iter iter;
-	int prev =3D 0;
-
-	for (; bio && bio_integrity(bio); bio =3D bio->bi_next) {
-		bip_for_each_vec(iv, bio->bi_integrity, iter) {
-			if (prev) {
-				if (!biovec_phys_mergeable(q, &ivprv, &iv))
-					goto new_segment;
-				if (seg_size + iv.bv_len >
-				    queue_max_segment_size(q))
-					goto new_segment;
-
-				seg_size +=3D iv.bv_len;
-			} else {
-new_segment:
-				segments++;
-				seg_size =3D iv.bv_len;
-			}
-
-			prev =3D 1;
-			ivprv =3D iv;
-		}
-	}
-
-	return segments;
-}
-
 int blk_get_meta_cap(struct block_device *bdev, unsigned int cmd,
 		     struct logical_block_metadata_cap __user *argp)
 {
@@ -133,7 +93,7 @@ int blk_rq_integrity_map_user(struct request *rq, void=
 __user *ubuf,
 	if (ret)
 		return ret;
=20
-	rq->nr_integrity_segments =3D blk_rq_count_integrity_sg(rq->q, rq->bio)=
;
+	rq->nr_integrity_segments =3D bio_integrity_nr_segs(rq->q, rq->bio);
 	rq->cmd_flags |=3D REQ_INTEGRITY;
 	return 0;
 }
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index 5f17d8c2058c9..d14ef449396ff 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -401,8 +401,7 @@ EXPORT_SYMBOL_GPL(blk_rq_integrity_dma_map_iter_next)=
;
  *
  * Description: Map the integrity vectors in request into a
  * scatterlist.  The scatterlist must be big enough to hold all
- * elements.  I.e. sized using blk_rq_count_integrity_sg() or
- * rq->nr_integrity_segments.
+ * elements.  I.e. sized using rq->nr_integrity_segments.
  */
 int blk_rq_map_integrity_sg(struct request *rq, struct scatterlist *sgli=
st)
 {
diff --git a/block/blk-mq.c b/block/blk-mq.c
index 3060eb093a6cb..bd883bbc0a5ff 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -3356,9 +3356,12 @@ blk_status_t blk_insert_cloned_request(struct requ=
est *rq)
 	 */
 	if (blk_integrity_rq(rq) && rq->bio) {
 		unsigned short max_int_segs =3D queue_max_integrity_segments(q);
+		struct bio *bio;
=20
-		rq->nr_integrity_segments =3D
-			blk_rq_count_integrity_sg(rq->q, rq->bio);
+		rq->nr_integrity_segments =3D 0;
+		__rq_for_each_bio(bio, rq)
+			rq->nr_integrity_segments +=3D
+				bio_integrity_nr_segs(rq->q, bio);
 		if (rq->nr_integrity_segments > max_int_segs) {
 			printk(KERN_ERR "%s: over max integrity segments limit. (%u > %u)\n",
 				__func__, rq->nr_integrity_segments,
diff --git a/block/blk.h b/block/blk.h
index db935689614e5..20da3f3a5a334 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -256,6 +256,7 @@ static inline unsigned int bio_integrity_max_split_by=
tes(struct bio *bio)
 		return UINT_MAX;
 	return __bio_integrity_max_split_bytes(bio);
 }
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio);
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -337,6 +338,11 @@ static inline unsigned int bio_integrity_max_split_b=
ytes(struct bio *bio)
 {
 	return UINT_MAX;
 }
+static inline unsigned int bio_integrity_nr_segs(struct request_queue *q=
,
+		struct bio *bio)
+{
+	return 0;
+}
 #endif /* CONFIG_BLK_DEV_INTEGRITY */
=20
 unsigned long blk_rq_timeout(unsigned long timeout);
diff --git a/include/linux/blk-integrity.h b/include/linux/blk-integrity.=
h
index b1b530613c342..5f1c36915ff85 100644
--- a/include/linux/blk-integrity.h
+++ b/include/linux/blk-integrity.h
@@ -29,7 +29,6 @@ static inline bool queue_limits_stack_integrity_bdev(st=
ruct queue_limits *t,
 #ifdef CONFIG_BLK_DEV_INTEGRITY
 int blk_rq_map_integrity_sg(struct request *, struct scatterlist *);
=20
-int blk_rq_count_integrity_sg(struct request_queue *, struct bio *);
 int blk_rq_integrity_map_user(struct request *rq, void __user *ubuf,
 			      ssize_t bytes);
 int blk_get_meta_cap(struct block_device *bdev, unsigned int cmd,
@@ -107,11 +106,6 @@ static inline int blk_get_meta_cap(struct block_devi=
ce *bdev, unsigned int cmd,
 {
 	return -ENOIOCTLCMD;
 }
-static inline int blk_rq_count_integrity_sg(struct request_queue *q,
-					    struct bio *b)
-{
-	return 0;
-}
 static inline int blk_rq_map_integrity_sg(struct request *q,
 					  struct scatterlist *s)
 {
--=20
2.52.1


