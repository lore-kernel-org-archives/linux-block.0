Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271930;
	b=WKwoiHEXHkH2jiZwbbqjH7fMCyRT8s5hjX1+N7sSX6xrTFp+Ac9qR6IerwUg4n6j7z4Q
	 C9twshKUB3ADgILNTLHxzV7QnGQQcWrGG9K/BIwW1NCagE92OdxWhpTuANjqxjO/5wVjF
	 I3e2CZLcNDtGkZC5blHAP56MeO5PNxpO/KNZFTbEDY4e8BOZZQD6zCk7DGHxcEYnunznC
	 hNr55xKdoSx/tNIHwECSMqyO2S8uxXqEuN/nLfdI8h5pOvBumKWPc+naGcXmpknXhlk+g
	 k483DcU67S4YdE8dsC5h9PWmIapsA2K+7DGk2aWYpNwfCNtwJG47ldkHIEjhNjKGfmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271930;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=cdFHMsdStJFQfdkekeJBpN/3plNz0cdps+1yBPnzyg4=;
	b=MoYT519eLyt1hwp03iQ+tFTPBeNqVsL4Ymf7dEhJofw9o+AEVx84I3ZPOlzL1IVZmPER
	 Uo2urMFBH2z3Q/jYHE7OP5CG/fOJNrPhkVHv+zxCYP3NHIjH1XLEuHUUYZxZx6iySM5ui
	 LINkZY9TyRjQY5zYwvJNcOGp2JT0sRK+SSxGvz3OG1M3uDoBRX0Kb3hPNy0tBL2lKIxDd
	 Bu03oEJxaMcdFbzWc6oAMkUxujXxnpVhVjbg6FfSL6+0VboJLCP3af9yGlZ2ivDcvywnd
	 EKWz38cCWnHQx/2drNspRxhtcxcYyys2qvjGHRfcCoyAbQYUfxb+vnTEPwol5ibwHCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ItLaau72;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E75C0606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E75C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ItLaau72
Received: from pps.filterd (m0044010.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEG9dGn2909759
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:12:09 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=cdFHMsdStJFQfdkekeJBpN/3plNz0cdps+1yB
	Pnzyg4=; b=ItLaau72k2qW+wyvwTrhRI9cSeVGHNP26aWObGVaXxdFNMmUVH0HP
	E9fT7O6unBZ9GqSXg8Bby+jFgwDJHXVDNuupDN1u24gVl8u7s3IoF+Owyg+EQn4O
	i8fK0oFkw4aNTdqw7705+BfDHVQXT2OyyXV0LLZJ56ZzOiiJ2FASC5DtFiqnQe+C
	2Z69K97Ya7RqVBG8PyhF3sjVFVV4vGzkfos7ZRqbmvaI3L1XmeP3jNH64TkYi0xM
	l3vx0K2hsXeEFUqQZcBILYZ/30XqGbcGpDQ2Gc1t4XfGDHqkWH+U4RODyuXuwvFb
	OC5FqI76ktSBn8Ea3LBRK1JrnFhMQ9c/w==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh2f231vv-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:12:09 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:12:08 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 0AB7A30AC445B; Mon, 14 Dec 2026 09:52:09 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 10/11] block: cache the integrity segment gaps
Date: Mon, 14 Dec 2026 09:51:51 -0800
Message-ID: <20261214175152.2978421-11-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: Bfkz9UFHRllxr_bm0OaghUA6PPbqlxgt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX0GoQkRWvhW7b
 Ljtiluu92h4p+ufeXVUokXEwnHiJA0nzJyBnhifPHvW7ZKmuorspMNwhhjX8g2phAw90mpVsGPx
 2tE3Ic7ETbovPIBNhHlu8yfZkEPznAE=
X-Authority-Analysis: v=2.4 cv=Yp6a1IYX c=1 sm=1 tr=0 ts=6b203179 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=8elwO82fXORLTBIkMd32:22 a=VwQbUJbxAAAA:8 a=RMRcVc0WXLOpq1XzU1cA:9
X-Proofpoint-GUID: Bfkz9UFHRllxr_bm0OaghUA6PPbqlxgt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX5gK8ylGCzVdO
 NccEgRsr6T46orVBD4Q/AnXF+ISRyjKuDGBogWfPYzTnCWxpaO7BklcMwChXkVQZLrtnTk19RUr
 XYtN0SXDqQRen6qQDOllPYohsNYJnmKQeCPK5gDVlPX6zEPryUmmojKJSTQNZZZonppJLIgGEHO
 Pj8mCt2YLd+D+/MrnZdInwQMV1MK43NObTiPAuxWJe2+dRiqk5v9Ntua8Hf9dY3YMYWx5RaCZjz
 zGS4MbCMtDYeBxmYLn+dAZOqP5kNKUlyplH0//4WWzIYaW894aLvqPGOQCnqEJBegefft0Z26N7
 2CRPaYzDnID6hGqq8kzeaqXzUidcbMDaKBCY9WiO4OD08O3tL26MUQKsqg+beWbz2w/UjaREWtA
 d0ScHRTi+9gzoKO7c1tq+JMlJg1DujcDa3VZi/kXYnaUjonu/vOco7W3vMk8c6myHxPQvmvOfCp
 6zHzNspn5tXvjlsk9Jw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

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
index d42ce58fbd13b..9bab78e8cb3b1 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -88,8 +88,8 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
 	}
=20
 	bip->bip_vcnt =3D 1;
-	bip->bip_nr_segs =3D 1;
 	bip->bip_iter.bi_size =3D len;
+	bip_set_single_seg(bip);
 }
=20
 void bio_integrity_free_buf(struct bio_integrity_payload *bip)
@@ -375,14 +375,15 @@ static bool bip_new_segment(struct request_queue *q=
, struct bio_vec *ivprv,
 }
=20
 /*
- * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded.
+ * Count the integrity segments of @bip, stopping once @max_segs is exce=
eded,
+ * and cache the gaps between them.
  * @bytes returns the payload length covered by the first @max_segs segm=
ents.
  */
 static unsigned int bip_count_segs(struct request_queue *q,
 		struct bio_integrity_payload *bip, unsigned int max_segs,
 		unsigned int *bytes)
 {
-	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0;
+	unsigned int segs =3D 0, seg_size =3D 0, len =3D 0, gaps =3D 0;
 	struct bio_vec iv, ivprv;
 	struct bvec_iter iter;
=20
@@ -392,11 +393,15 @@ static unsigned int bip_count_segs(struct request_q=
ueue *q,
 		} else {
 			if (++segs > max_segs)
 				break;
+			if (segs > 1)
+				gaps |=3D bvec_seg_gap(&ivprv, &iv);
 			seg_size =3D iv.bv_len;
 		}
 		len +=3D iv.bv_len;
 		ivprv =3D iv;
 	}
+	bip->bip_gap_bit =3D ffs(gaps);
+	bip->bip_tail_bit =3D segs ? ffs(ivprv.bv_offset + ivprv.bv_len) : 0;
 	if (bytes)
 		*bytes =3D len;
 	return segs;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 9c15601348ed1..4ca671bc9ba34 100644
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
index 51bfd8aeca0db..3af4fbee3d03b 100644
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
@@ -485,7 +501,7 @@ static inline struct bio *__bio_split_to_limits(struc=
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
index 49dfbbeceeccf..198fc3e0e4df0 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -28,6 +28,8 @@ struct bio_integrity_payload {
 	unsigned short		bip_flags;	/* control flags */
 	u16			app_tag;	/* application tag value */
 	unsigned short		bip_nr_segs;	/* cached segment count or 0 */
+	u8			bip_gap_bit;	/* lowest bit of segment gaps */
+	u8			bip_tail_bit;	/* lowest bit of the end offset */
=20
 	struct bio_vec		*bip_vec;
 };
--=20
2.52.1


