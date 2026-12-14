Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270728;
	b=iDo3uC+VWlBo6Bc6NMmc93znCGegZWQL6UfYAb1HMs24X8aFfHr7Lcg+4yTw+UpOvt+6
	 zeqiuNK7DvVLT8DH9+gh6HWCi3+1qftq+Vhw92SOVtplU1MyI5WTDc5Cb4G+HyM4SP3mT
	 X7YxJWfgc/igCm7BShofneO+ntD2NmoGZKSXB02aQ50qCIadMftRfbnd7GCg5EEkgLx0y
	 VfKXTSW6sa0COfgltoouZT6/j3DM2yetht/FR/56uqE60cvuvsj382yv6YFu4U8V+PhAP
	 +UgkSM63XeLQldlc16cM5e0kIQLPFj/RU9CQrvLyRXOkQJ0K4/uzhXjE3tA9GELo9uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270728;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=zyPPwt8zOnpFWHoAzM0K7PEbSopiSHzQrtpoGubGFmA=;
	b=xMc+JAFUM+A2iUKI5jj3x6d0fhNCqvXzJufBPez9XHmgSjDgM53+v5u2IzjTsR/jiK0E
	 IA15+N7CNUOQ0ZamxcS/7Hgm1plegn0jgDW1psIt8Q7Yaik1b7mMXYg6JwaA871RLqx/5
	 cDzsgG/uA4T9PvSAa1KKx3afySAbIGKMRs6oMTY0HAGyIQV4aEqvspPqh8l1eVKZpbKMx
	 XxfblIDW19twUAt5L5nha5UzSwgHhPZESLd67hE8bTCuLVAvTZwB9h1cUjUWzR9FLK5kn
	 ZNEB5QCIMIBUaMr0OICN65r8vp73y5og5g2cVl3GH0lotfWBqW2tqlapeOiSxnL/IVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XSlEMwnj;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FB31606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FB31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=XSlEMwnj
Received: from pps.filterd (m0044012.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAGT3477961
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:02 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=zyPPwt8zOnpFWHoAzM0K7PEbSopiSHzQrtpoG
	ubGFmA=; b=XSlEMwnj4gFw8YiBgQ6MKuYbdIlUho5wWXmXJzMpi15dIxUPypHrj
	rrwRRqnqQMZAZBafhwA5QhDfQEGmKN8HDA103kTA2pB86MUi2Pj894QTDobE15NF
	2br1n4zEBHG08QTHNy4TOxSBPQaQbhmRYbmeq9jWWMQ081l9xoJbyp87yJYrw69n
	CCgQltAh0Nnmz3ggCRW+ae5dm8mmV6y1Xd7Dfh8jCZ3vBaTJQ94yHu0KwIseVuRT
	co24PFvz1CyhdLmFTP69YtUO0Gr0eju2y2tMbVbu9X4ar+6v0qWNxJFiugC1edjl
	HTHRFw9ovNlIQ17cNL1PYnsJ4NqTwTXLw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4u1jdcu-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:02 -0800 (PST)
Received: from twshared20028.01.snb2.facebook.com (2620:10d:c0a8:1b::8e35) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:00 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 980C330AC43AE; Mon, 14 Dec 2026 09:51:56 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 01/11] block: stop integrity walks at the end of the payload
Date: Mon, 14 Dec 2026 09:51:42 -0800
Message-ID: <20261214175152.2978421-2-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: MYUXPwKKz4XITx1sRgrweJhwfl67Uq27
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfXxmMvxCI4Qvhk
 WWGldIRjtsVY6o8agU+ZMFLsrUgW/kUgwcvABB2XnqVwANkRxWVvjSrzGGgNHPozXKH/MJJu5LC
 4lFTSwWNI5gsRDz/VDtSJ5J6aHmJUQ4=
X-Proofpoint-GUID: MYUXPwKKz4XITx1sRgrweJhwfl67Uq27
X-Authority-Analysis: v=2.4 cv=Uqv2pOwB c=1 sm=1 tr=0 ts=6b202cc2 cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=PAz_-FQ8hEVmOPYdF0yf:22 a=VwQbUJbxAAAA:8 a=V50o_AHWBSVKaSu-nwwA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX/M+Yca57snVs
 7Jsv645FOVOwSouV/DE6EH/8wW/OEwTTQ0PbfQNWBgUnOFAC8So105+FSpP2/Lnty8T+8CzrFa8
 NNW1wHfiE0W8dDrwAqR7F/KXG9dbWM/D1VpaV0RMVhKhc6VRM3WKxqcJjnT7y1GmJcWrQpZlaJH
 SjV2NeK3tFguB+anzPBPZiIYUKU4PS1lG6eqeK6EzMGTF8C3e+xZtNzgnpgux7Pnwd4zVy1gjO+
 oojolmMIwlOJ7wEy8arIGwLk6ukaFvmieia+VYy/eZ0LOV+XjmmoyExKWTFiYHVs+vSHN0Y1NuN
 euHPLgMnOJTtFYN24rU0U3jml3Bkd6RTyqgQkOUyofWNdbyuXVG2X0/JvcU2Dp1/bntjrq6Wo4m
 J6XU/d/PGRztAECaNTOgL9rB3/HL1CezZfrDxy4y0yd24/E5PXEh6RcThdhP/wnvNPmvSr8YDmm
 uG0t9J746+RrQSYzlmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Passthrough attaches the integrity payload to the first bio only, but
counting the integrity segments and mapping them for DMA walk the whole
bio chain and would dereference a NULL payload on a second bio. Current
drivers can't build such a request, since it would exceed the segment
limits currently used, but stop the walks at the first bio without a
payload anyway.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/blk-integrity.c | 32 +++++++++++++++++---------------
 block/blk-mq-dma.c    |  3 +++
 2 files changed, 20 insertions(+), 15 deletions(-)

diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 964eebbee14d0..8bd31c0fafd82 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -33,23 +33,25 @@ int blk_rq_count_integrity_sg(struct request_queue *q=
, struct bio *bio)
 	struct bvec_iter iter;
 	int prev =3D 0;
=20
-	bio_for_each_integrity_vec(iv, bio, iter) {
-
-		if (prev) {
-			if (!biovec_phys_mergeable(q, &ivprv, &iv))
-				goto new_segment;
-			if (seg_size + iv.bv_len > queue_max_segment_size(q))
-				goto new_segment;
-
-			seg_size +=3D iv.bv_len;
-		} else {
+	for (; bio && bio_integrity(bio); bio =3D bio->bi_next) {
+		bip_for_each_vec(iv, bio->bi_integrity, iter) {
+			if (prev) {
+				if (!biovec_phys_mergeable(q, &ivprv, &iv))
+					goto new_segment;
+				if (seg_size + iv.bv_len >
+				    queue_max_segment_size(q))
+					goto new_segment;
+
+				seg_size +=3D iv.bv_len;
+			} else {
 new_segment:
-			segments++;
-			seg_size =3D iv.bv_len;
-		}
+				segments++;
+				seg_size =3D iv.bv_len;
+			}
=20
-		prev =3D 1;
-		ivprv =3D iv;
+			prev =3D 1;
+			ivprv =3D iv;
+		}
 	}
=20
 	return segments;
diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index b89f4e6a17c35..aa578d98233bc 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -12,6 +12,9 @@ static bool __blk_map_iter_next(struct blk_map_iter *it=
er)
 		return true;
 	if (!iter->bio || !iter->bio->bi_next)
 		return false;
+	/* passthrough attaches the whole integrity payload to the first bio */
+	if (iter->is_integrity && !bio_integrity(iter->bio->bi_next))
+		return false;
=20
 	iter->bio =3D iter->bio->bi_next;
 	if (iter->is_integrity) {
--=20
2.52.1


