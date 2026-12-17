Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524672;
	b=46cGmIEo+4h/AMC1499RKCBSMwMvN9sZOxCOt9Lm6GQZoPFhLhlFFoMgNmEutoKpyvJN
	 +Mi0M6qefirH4QjjzwWO2IcK+41H48HV5IwS8ptRPA3IH0EzKba5qL7Mg1q3jZkLKrme1
	 yWCUXzIpHp+NO0EmQDCZphoWyG5Cg7ypH49y4Nawpywc/dKL9gsPDRg2pMfW7Jli/641h
	 vHLZvyUyGy/lSqtBHcjANqINT9bSCxZ57yjI9UbWNpAqOF7AMkaf+3auRV/aF79BNeSQ2
	 39xO6T/Ka+hG+AIbnEwLnnXWk8z5UoW4RCropQWRG7LEY2KHpIts5QjtF3O8nJG7zdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=JFZ6lQEDNcztHyh/7JibJGaxXupXwnNUbBIa0MCa4H4=;
	b=ze1tMRmgIVVDJ7aTqag7USvM4G05HkYLDJJDs2u70j8DhsTHCC0ySm4TgIDCwlWHrjGk
	 xSdcE6okkIvKKB8VTp2D2AClGxwShpmFFOIo8B057Pq03Br3RijSynmDe/sm6qGJV7/pC
	 6kJmp2Oy5yfCCKQqri1es9Rp7Y1Sdi4F/7so3e5J0nEYGAB2sF6SLbLbVjdoZylwZ/bRW
	 4U4DzQtqVEAQ+KXNbNyAW4oy05tDdPzbbJwLZL99X+ssRQEDHRosYwCBU0KI1b3h8iNSU
	 +M1j1dVnh96bWrOSbBBmnQPDipHS4teTzBCHXuot1PlrxKU8Ed3pptN9UMrRrk+FVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jv0qeOYG;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC058606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC058606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=jv0qeOYG
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1jS91872805
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=JFZ6lQEDNcztHyh/7JibJGaxXupXwnNUbBIa0
	MCa4H4=; b=jv0qeOYGkIxA1Q/bmjwwkZIQJRRjYn4Bqo+9kh2prbrnIh4unJ87V
	fUmZDqQtAmuvDzl8ZJIDGfMTs38fJtiLXnnCZkr6qVFTlxFEmWYenqDbl5taOyZN
	7U1Y76Mt+Vne+s/8r4WkBwe1IWRnUIJ7lr9Snys4Dlp7o/IJl39jaBUP+tZOBivi
	FAOO6EjpnNCQ6CDgpq5SvFOt0d9SD8W/vniru7VvxKAUx2xgvw6OU1GZzGrOeOk0
	OSi2t/Si8vFuHGXGRZ81BJgujh4hBxJyDYZ6K2R3LKVxlHG/lalTB/QXZA9vh+5V
	IapkmxB+8xEid8R9hbEPHfF5jfC1ejwaA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm85uuchd-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:30 -0800 (PST)
Received: from twshared14484.01.snb2.facebook.com (2620:10d:c0a9:76::1e0f) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:22 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C2B4F30D72FD4; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 01/11] block: stop integrity walks at the end of the payload
Date: Thu, 17 Dec 2026 08:24:03 -0800
Message-ID: <20261217162413.3308252-2-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX26MdXzUgmvM5
 HedpJuV8GJ1HH9kLH1NAxpjyDKYo+x7gmcP/5qJNXiJNInwVnstZt9yYC2/PTkAE42akWF4vEyp
 oicoKrLtXeRdPXAXZODRvDTDCW5vIq0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXzdy7lkrnxssl
 2HMTB/mWhG+gFNS/Od5/LR4Or+YHdCk9eT3u9QZPYTWWEfEfcI6MPXq2vVZEjcs4m3l/A6CNu00
 xk+r1ym+sPjI8OJlXJQ2IulMGeALbSylX3qacfQNKl+ngHrGQMubzYoXkud/o+dF5CSn+Y7Sb+Z
 wOhsA7SJByhT73yqqVUQFhNcoC5E4Knfgmpzd6PqpCm7CNSYkheMCTM7vrsqtC09duuVYkjrssO
 bdqzROBX6AA5RPzpsyRllCbsCCZ0ljhBfjKGzX4wOWF7a+3TcY/4FyfkBJW7Gnh3dPC/UmfFrGR
 77XHWFzlw2ldh/iu3dWkcrfc7k5kucjpsxrpocFt+oOo5rXc4WpK0lxvM3lCf75ygxAbw7mDCE8
 KigbjseczZRcrZ+uExNX+H41G09Nvlvh2qtnLw7IZU4tVpEotM3m0nm1LocsiMOhwGVPQfu6Ouj
 zDBNvTpjSDza4nE5YPw==
X-Proofpoint-GUID: hx9oAzqsfpKjFeyPtDMIDYe9Wk2ye7wu
X-Proofpoint-ORIG-GUID: hx9oAzqsfpKjFeyPtDMIDYe9Wk2ye7wu
X-Authority-Analysis: v=2.4 cv=Y+ttIReN c=1 sm=1 tr=0 ts=6b240cbe cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=wvjc4QHKlFd-eSX0DKYA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

Passthrough attaches the integrity payload to the first bio only, but
counting the integrity segments and mapping them for DMA walk the whole
bio chain and dereference a NULL payload on a second bio. User space can
build such a request with a vectored command whose buffers have
different page maps, like system memory followed by p2pmem, since bio
extraction stops at the pgmap change. Stop the walks at the first bio
without a payload.

Fixes: d2c5b1faccd5e ("block: provide a request helper for user integrity=
 segments")
Fixes: fec9b16dc5550 ("blk-mq-dma: add scatter-less integrity data DMA ma=
pping")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
I submitted a blktests patch that triggered the kernel patch here:

  https://lore.kernel.org/linux-block/20261215171524.2631442-1-kbusch@met=
a.com/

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


