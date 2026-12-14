Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270737;
	b=o+NR1HMuEdiWkcYjBx0qvfbwDjQ/rbXRKN9wLC01mq/wwGHy84w0Povau5P6FVuCq1bX
	 Uo6SBT4d7cTsABY5qMC53YTBED0QSzM4MQPw7L83pCy0wDcprDRQJgrZdJGAzo4lFcRoC
	 r5MAymLVbWp5eOP/EQFkBAJEoea3iuVxuzWoahS4wh82Oo9qjldTPuhD/rhMUC9MLO/i8
	 cV+NvmKcClZzie5CLOYs270RDHlKlEcnE/DKgc6nJ2AX7H8oo/m3YLFtXLe6rEEcWl+7s
	 DiZB6VHerYLvvMQ/clocBVZvyOkRqmeNu0WpWxt3da9TC54Xq2rWYLuzPRlUQQhC1tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=nIRBR1E/GmvKWEW3EQpfcCyDuqiYEaWAAB5txgtXYck=;
	b=dGe9TuRr16bB2OjcnrhzVvN7Pmi9kdggWfeBi0S7SOeO3dkug81cF+ZJ7eyLVXYS+Kf1
	 hC/GX284Bu38GBBoGAgxPBCMe/sjHsyssKXGNdOjYTODh5PWwSnGcZQIaKEzmhxWXFjLD
	 vi+vcIoiC0Am9D8YkdShBciq0zaj7Ab85xeukAs5lQMDawqpbDCjG7g9FGJrf6O5XdFIT
	 b/ZexSqSTwUCeN6uxZO9Cl/9LJxwegv3Iw/Wbo1BMrJAPnpl26a4BTv7kldQenIApGFrZ
	 i3NJGTsCcotfKQ3aMGibAfw3YEJa8zgpxg/UKxFbeM6zte44Nzd01l9lsxnpA7tgOKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bRwrZjUv;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE90606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bRwrZjUv
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAi7H2027808
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:15 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=nIRBR1E/GmvKWEW3EQpfcCyDuqiYEaWAAB5tx
	gtXYck=; b=bRwrZjUv+eh/aL94kNxQPSEipXNajaDqYn88t5MOQJN4a0hyyupKQ
	Vxw5VlZos9Jb82oiJ1kultui4TFTKbBneg8IHGT4gwBt3vg0XyLDh3ZKyD3AbJjf
	8L312zjdG50WCLRuZSfMgoYfDeT7ZOen8vhLNXW0yQqHw2WBtS5qX4jixt/8OL1f
	ZS/OIusZ42ctG+Ou27qgvBFoON97x3YQNJzlEt9H3uU6u7Fv3zbUCDCPVQKSpje3
	F5XlBWIsew3R5qWDnHUyx1kwckHqpGUoA2L3IvDDxeHh7uNz6AgHHplx9cR5adtD
	S8l55DR0GpzkHTBy1vbnn8mOzCahiEZrQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw5h-13
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:15 -0800 (PST)
Received: from twshared16294.02.snb1.facebook.com (2620:10d:c0a8:fe::f072) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:09 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C687630AC43E8; Mon, 14 Dec 2026 09:52:02 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 05/11] block: cache the integrity segment count
Date: Mon, 14 Dec 2026 09:51:46 -0800
Message-ID: <20261214175152.2978421-6-kbusch@meta.com>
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
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b202ccf cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=5eOsXOfKQk_PVU25nGIA:9
X-Proofpoint-GUID: KFpQrW6BkTWnxUoSwwAKVtUw1O13BeRa
X-Proofpoint-ORIG-GUID: KFpQrW6BkTWnxUoSwwAKVtUw1O13BeRa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX++88nxaBWC1r
 XvLTARCzINLO+p+I9G6uVC77DpDIhrfJn98kO3v+ZqScZGfx/WUDe8LwIcwjFsDTBzm3kxgFVYb
 PSNtckrjxvIY+4I7g0+HkoIMp4PprIw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX8krfczeveRLA
 TUrGK1RRMsYusvme7ML8yPnbBcQ6R7mvz1gXploU9GkHafPwBJZnFPS23P52Tt0hiAN6nBni7xz
 LoZNjdKA6xH/mx+Q9Wd3/YqPleLQx1CD3tIr7+b7VD9GlzvVmAWGFZivQPjxwq1w8u56sc9hXbj
 jAobDCMPWXkFB8LwTN3c2lxUZilhWqyWC4EDcB+Pesicho2YY594rxwqhHrdB8dRNKmFyzODdbG
 I4bgZ/HXRjlLwd86MixaO7wrlOSiraI5PueUppv9wXLbAal1ZpRGUYtfqgXiloIcttV6mVswIZd
 28b50ltIl2FFG05P+ubWa8L1tPJQuN6rweTo2G5FH3H85fav4jtA05hnJsRzDQUU6blx04S5f49
 Y9LCiVsenUbZNRfGCYO0BfXJZ0Q8BnazXR25kwFwzXwCXHGYtvl8Bo8hcWlHmt3Hj3HEMc6x/cy
 kQsui4Ht46iid5m0tug==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Splitting already walks the integrity payload to count its segments.
Save the count in the bip, and set it wherever a bip is created or
trimmed after splitting, so request setup and merging don't walk the
payload again. Passthrough and cloned requests still count directly.

The new field is put in a pre-existing hole in bio_integrity_payload, so
this does not change the size of the struct.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 4 ++++
 block/blk-integrity.c         | 2 +-
 block/blk-merge.c             | 3 +--
 block/blk-mq.c                | 3 +--
 block/blk.h                   | 2 ++
 include/linux/bio-integrity.h | 1 +
 6 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 7a3d57f67c564..fc6f3671092ba 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -88,6 +88,7 @@ void bio_integrity_alloc_buf(struct bio *bio, gfp_t gfp=
, bool zero_buffer)
 	}
=20
 	bip->bip_vcnt =3D 1;
+	bip->bip_nr_segs =3D 1;
 	bip->bip_iter.bi_size =3D len;
 }
=20
@@ -414,6 +415,7 @@ unsigned int __bio_integrity_max_split_bytes(struct b=
io *bio)
 	unsigned int segs, bytes;
=20
 	segs =3D bip_count_segs(q, bip, max_segs, &bytes);
+	bip->bip_nr_segs =3D segs;
 	if (segs <=3D max_segs)
 		return UINT_MAX;
 	return (bytes / bi->metadata_size) << bi->interval_exp;
@@ -587,6 +589,8 @@ void bio_integrity_trim(struct bio *bio)
 	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
=20
 	bip->bip_iter.bi_size =3D bio_integrity_bytes(bi, bio_sectors(bio));
+	bip->bip_nr_segs =3D bip_count_segs(bdev_get_queue(bio->bi_bdev), bip,
+					  UINT_MAX, NULL);
 }
 EXPORT_SYMBOL(bio_integrity_trim);
=20
diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 8bd31c0fafd82..1ccaaa9b45796 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -189,7 +189,7 @@ bool blk_integrity_merge_bio(struct request_queue *q,=
 struct request *req,
 	    bip->app_tag !=3D bip_bio->app_tag)
 		return false;
=20
-	nr_integrity_segs =3D blk_rq_count_integrity_sg(q, bio);
+	nr_integrity_segs =3D bip_bio->bip_nr_segs;
 	if (req->nr_integrity_segments + nr_integrity_segs >
 	    q->limits.max_integrity_segments)
 		return false;
diff --git a/block/blk-merge.c b/block/blk-merge.c
index 3a1aa45e6930f..0eaafa06744c9 100644
--- a/block/blk-merge.c
+++ b/block/blk-merge.c
@@ -619,8 +619,7 @@ static inline int ll_new_hw_segment(struct request *r=
eq, struct bio *bio,
 	 */
 	req->nr_phys_segments +=3D nr_phys_segs;
 	if (bio_integrity(bio))
-		req->nr_integrity_segments +=3D blk_rq_count_integrity_sg(req->q,
-									bio);
+		req->nr_integrity_segments +=3D bio_integrity(bio)->bip_nr_segs;
 	return 1;
=20
 no_merge:
diff --git a/block/blk-mq.c b/block/blk-mq.c
index b33d9ddae4b94..3060eb093a6cb 100644
--- a/block/blk-mq.c
+++ b/block/blk-mq.c
@@ -2747,8 +2747,7 @@ static void blk_mq_bio_to_request(struct request *r=
q, struct bio *bio,
=20
 	rq->nr_phys_segments =3D nr_segs;
 	if (bio_integrity(bio))
-		rq->nr_integrity_segments =3D blk_rq_count_integrity_sg(rq->q,
-								      bio);
+		rq->nr_integrity_segments =3D bio_integrity(bio)->bip_nr_segs;
=20
 	/* This can't fail, since GFP_NOIO includes __GFP_DIRECT_RECLAIM. */
 	err =3D blk_crypto_rq_bio_prep(rq, bio, GFP_NOIO);
diff --git a/block/blk.h b/block/blk.h
index da95ab3acf3c4..db935689614e5 100644
--- a/block/blk.h
+++ b/block/blk.h
@@ -470,6 +470,8 @@ static inline struct bio *__bio_split_to_limits(struc=
t bio *bio,
 		if (bio_may_need_split(bio, lim))
 			return bio_split_rw(bio, lim, nr_segs);
 		*nr_segs =3D 1;
+		if (bio_integrity(bio))
+			bio_integrity(bio)->bip_nr_segs =3D 1;
 		return bio;
 	case REQ_OP_ZONE_APPEND:
 		return bio_split_zone_append(bio, lim, nr_segs);
diff --git a/include/linux/bio-integrity.h b/include/linux/bio-integrity.=
h
index a954c97be0b33..9d5b57a36dcfb 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -27,6 +27,7 @@ struct bio_integrity_payload {
 	unsigned short		bip_max_vcnt;	/* integrity bio_vec slots */
 	unsigned short		bip_flags;	/* control flags */
 	u16			app_tag;	/* application tag value */
+	unsigned short		bip_nr_segs;	/* cached segment count or 0 */
=20
 	struct bio_vec		*bip_vec;
 };
--=20
2.52.1


