Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524664;
	b=nBw2wVNlisBDwzhp4jUqyZGnllE9mtN0fVUYPYnnilbYabznRTHSlatktyP5QNEB4yN5
	 3n34ZcHFvRQP+y6xkXaxxR1184lOAPanU73djHC74XJvrow079bGWo6IjomP1V0f1gNfD
	 2QikrSWOMFoKybugTyOWUiYxLT3cDpRSwkOBupGSTgXQMjvLCQ4ZclR7jRTSmigjfIzg6
	 jCLdJscC+hqRdg1zZffc0eJ5ZmlWd7gkkn8x6dNzCm7Ka9hQh59Dae7/IVmsB4Tspu/K6
	 Yu8xKOe6Lqm37g8p/Dhhxx9NQB7tovucjsy6CVry+8qzGvY/mkd8ZOgJbo9cQRlLZhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=gdAUJsmHn4Z3qMX6Qvo4Dl9QSvjcuBo11bokFDOxY0s=;
	b=uisr70BTCgE3Yf6vhaKN7aJ4jpj+Dvz1EJTTL1Isd0DKT+NmRuOBPjc8jT6GQ6unHgau
	 6Ii8zTkWJtj3B6ueQMboODe3TcBO9c1RA/T3TqkPwG4bHu9HUCGl3g+b70O/C3VIcFN1M
	 ubdIevGQu92gXDHg68zB/GBWGCCPw8MUzXqW2YK33tg6Eqelvlfx1h4JWtP8qorMgLtia
	 QEaG59Q506vbDaYcm1CIPjFRZY0IXn56FoS7C1s8LBNC2MGbE2R1wsfD8PaNoMMW6WNmD
	 FelUfwL8SvVlSwOj5OTC8S1foRObHWXZQcwCjxs1gcKaoXeW7iV0YIAZjyCCaau8A9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F1ZdCxio;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605AF606A32F
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605AF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=F1ZdCxio
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1gwm3545110
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=gdAUJsmHn4Z3qMX6Qvo4Dl9QSvjcuBo11bokF
	DOxY0s=; b=F1ZdCxio0MNkYfJHqjOM+tZRdXMu5EjXTfnawD7wvmGpAVKmvwDg0
	0Y6/dJEXZfo4uKF5kUSSpchL/MX6dwurCv29brnmjFHN/wMNw2EkjCCXxPxzkunA
	n1i6YDJN/0Rsp+IIUGrZ2z1gA7Iz3UWL7pr6mBDlPOTW7Qgny3ocUo7BRhkwfLZR
	dIwhEdSTuFCLv/XyBMnCM1QZo5E9rhQPyViEd9RITZC4De3PIutD2WTivdi3A0R1
	SuBTDhdYQNN9dvbRuntvTPW9LgKq7wXnHml4/RHiUn/7h6Mdctu1k5XXmCL7M40P
	h2EFYarm+adRET3ktYo/UoSr437bs3rPQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bxc6ya-11
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:22 -0800 (PST)
Received: from twshared98031.17.frc2.facebook.com (2620:10d:c08b:7f::2ddd) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id EC7ED30D72FDE; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 06/11] block: remove blk_rq_count_integrity_sg
Date: Thu, 17 Dec 2026 08:24:08 -0800
Message-ID: <20261217162413.3308252-7-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX64KJrSxKKI33
 Enpk6qbXFxLPEF2Kosqp7qJk2/WTMro1Djd/w2vNr56Y+y4bsaXIeJ9TY/D0rJYWxxkwy9+yYYj
 y7zMXpPqg2E3e6WGW0HidxBdQJj11vM=
X-Proofpoint-GUID: 8wPr9k1zk7kVPFQLCt6JHFTMVd9CN1-3
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b240cb6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=zn4cjzGYGG7Kmsf-NAEA:9
X-Proofpoint-ORIG-GUID: 8wPr9k1zk7kVPFQLCt6JHFTMVd9CN1-3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX70BjwNN5+d0x
 moTRDH7dRg3gqd/kbMlGDpdcNdOxVGOSzSBeVA0aQRZYq0PZ/Q+O8LHy/K8zHWOaML0PfxKUYWw
 clHtY0A1dnd+ve96gX7coAq9lKnCYjal07pm+lu2btl2KILv2Vqp3omFWGG6dLu6FqlMJzVjWHr
 yMGq4wjkdT83WKF9/HEKwPgxxGaHMHdW1HyrqspmYXmRwHqU05Uy2tX3QHKFaZEQqOtfD7rhL1w
 gVWvM/zTl1IpF1OnTbGNZBJkXMEsT6Z/2nuYje06+ZZv+wAEXof/ex10VWVvwxIkug3ov/+QRH9
 z8cs61zMAryncX25bATaovVAvs926Sulwyd6poWWpbq6gvyKwriQ0U3eZIRIMt2wvgFuNmd84wG
 yEOANUZHC2JGdJeRWJYQxJxkxXjH0AOBlNB7RFl3HtZ6aEUR5vxAvgzsdew6/lxUd0gJfanMnAk
 03rwlgf4ud5Yp8FdyNA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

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
index a4c7646cda9f1..0aeece747f207 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -411,6 +411,12 @@ static unsigned int bip_count_segs(struct request_qu=
eue *q,
 	return segs;
 }
=20
+/* Count the integrity segments of @bio against the limits of @q */
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio)
+{
+	return bip_count_segs(q, bio_integrity(bio), UINT_MAX, UINT_MAX, NULL);
+}
+
 /*
  * Largest data length of @bio, up to @max_bytes, whose integrity payloa=
d fits
  * in the queue's integrity segment limit.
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
index f6eb1d636dd52..f8abee79c2cc7 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -258,6 +258,7 @@ static inline unsigned int bio_integrity_max_split_by=
tes(struct bio *bio,
 		return UINT_MAX;
 	return __bio_integrity_max_split_bytes(bio, max_bytes);
 }
+unsigned int bio_integrity_nr_segs(struct request_queue *q, struct bio *=
bio);
=20
 /*
  * Integrity payloads can either be owned by the submitter, in which cas=
e
@@ -340,6 +341,11 @@ static inline unsigned int bio_integrity_max_split_b=
ytes(struct bio *bio,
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


