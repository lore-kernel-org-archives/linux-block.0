Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270733;
	b=YYmLaKpR93Xpb3vxLZTFBmLbczmvgV5ML103XO3kA9z7tiy2t4JKIL+XrZQkj0U36qR4
	 mburv0cc19GsWJ2vM7mSoWB9bkoINGAv6XpHPRftPVtmfx0jFA5i41Y7wdB+lrX1eed+Y
	 8sZpPlUsXC67vBwuKaVsmNFf5ffF6u8v4dpyGnUFF1Hf6VmJ5ueaTur5ZpeX1ZZ3JdUei
	 e7xRn87+uHekYqqJliRhkEZQbDp8MQFbTpyyXYIFfylMiWOa0InJiU9xDwAhLleKb1dnM
	 76j8M6+3gKf4KuXFp7D6FRFtNVlMKiTLlY5j0Ya7x9HOssXhecFiIY6CHGGGSb1HQZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=v9t5rFiaIrnHweH9/o51+GI/mYlZx8LPDVelj+2gLPk=;
	b=KWaOVIyLbvaoWZZ8BG07vqReFgVwBG+3ws4YbL95d+lywNwisi/bYjbFunnNqDqmVRw9
	 FwZKQREqMcaeDVA/bSpvGRSqiz22V3T+vlU/FSwOMLbuhh2I67kvdzloyB3srOhJAP9sl
	 yiYav5FYn/k4o1iQVYwYvVEZCvybvZZj6Ub0IZaDq0TMcSQDVvnFRldQle5fXxSoChYxp
	 18t+MvC+hdSouRTX2eix3AYgssDCMM8RRro6y2ErVjxVZrL8T7/D6Xyt5FPmaAAPvTHIO
	 BAfXw4lGQfPSo4NMMpW/ikiUpQd52xii6gRMI5ft5sWq6mVmpLvohvd30Z4uITSZ5pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TL9pA56e;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E57606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93E57606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=TL9pA56e
Received: from pps.filterd (m0528005.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAnxm3231025
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=v9t5rFiaIrnHweH9/o51+GI/mYlZx8LPDVelj
	+2gLPk=; b=TL9pA56eA8rsD3nSwT+B8BF/FaSZrwSDBo/Lfq9ClDZTJkGIXlGL5
	ilCt5csnC0pHDEaGTZ+LAjVCpgK5bM9hdAeEFUiEP7ru2Z1KcDePkyzOk3WGtU7Z
	wHQemAnZdgKf0TSyAn0KoPG8DHDDITaqWvvM57YtIL7rWXo2w1gEGP8WJTJy+DEr
	pPwwxuRW56ZZvGkA9emyjLwuQ+erbDYmon4w0K5WNEDBNOvK3JxxDBd9oewxq51V
	6uMnhXepPUr712qMX3Qh7GCQXFS0a0+VXQ4PfTwDTYKimkNqU6zJ4L+HoyIFsypb
	tK+zmCLAP1buWK4SkRKZJmwoJA0OB8oCg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrqnq6rj-4
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:11 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:08 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 18C3130AC4419; Mon, 14 Dec 2026 09:52:06 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 08/11] block: limit user integrity size only for passthrough
Date: Mon, 14 Dec 2026 09:51:49 -0800
Message-ID: <20261214175152.2978421-9-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX60uuB0oFZeWy
 +HGH1oVn7XKoJ1ZUXF2FyIFGWwKKs30/dXTJY2TVKGT6YF4HL3f3dX8QNjlYOiyjnYmgwmuZB1f
 5eNddOM4y8XoyVfTGYZSEK1j44krMgY=
X-Authority-Analysis: v=2.4 cv=NedzRGD4 c=1 sm=1 tr=0 ts=6b202ccb cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=jCddH8ec0KUNCymVuxII:22 a=VwQbUJbxAAAA:8 a=zFMgGl8dmHi-n74vOxIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX+Sa5fnsWHi8X
 b5W4ITzuhH6MLkFerHNL+o9LFHac8IIkr8idN9Rey2JN8TzAXMUWDy9obGJYQVPBxCVrBoTrMIc
 Y8t88HZ7efNIEIKi6ipElZBdPOIRn1vaW0Lpt0NkRFQ9CL/WkwVweHQUiyyy6ezKlPW6wYH8lc3
 3yRm88SZ8xO14dCds1KGPTT3cit2d9/9kNIXmfFIqVWovH0fDNm5OObuu+p1FKnHfnmECJmNzhg
 ojX3yz9B0bslZGQ6liKnkjhRT7cFmFpzwaI2OHn4QQADTH3oAKS/3bw0hPA73zcO8Ed0r8eP/N8
 0tkRytpIY8uFrWI5+T7o0nLvSSlUvWtGpAVcJm8sBtEJPMsSwKAu57IWDxwTpSP6dtZumfVOFbW
 EEvE0DGiFzLNxf9JelecE2Z7FY/wYEnV9N8ah+nnJMWUHA4abx1KjpGkAOYZXnxeibc9KHfYTik
 oxjguTOyUCBUJ2CTwQA==
X-Proofpoint-GUID: FawZa-I7Zf5JzF-bxKU_tKgHIK2zVXpt
X-Proofpoint-ORIG-GUID: FawZa-I7Zf5JzF-bxKU_tKgHIK2zVXpt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The max_hw_sectors check on the integrity length only matters for
passthrough, where the bio can't be split. Move it there so direct I/O
can map integrity for bios larger than a single request.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c | 2 --
 block/blk-integrity.c | 3 +++
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 11f0b49f51a92..20410b9176af9 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -463,8 +463,6 @@ int bio_integrity_map_user(struct bio *bio, struct io=
v_iter *iter)
=20
 	if (bio_integrity(bio))
 		return -EINVAL;
-	if (bytes >> SECTOR_SHIFT > queue_max_hw_sectors(q))
-		return -E2BIG;
=20
 	nr_vecs =3D iov_iter_npages(iter, BIO_MAX_VECS + 1);
 	if (nr_vecs > BIO_MAX_VECS)
diff --git a/block/blk-integrity.c b/block/blk-integrity.c
index 6e85f54ce4890..171f5c73f6803 100644
--- a/block/blk-integrity.c
+++ b/block/blk-integrity.c
@@ -88,6 +88,9 @@ int blk_rq_integrity_map_user(struct request *rq, void =
__user *ubuf,
 	int ret;
 	struct iov_iter iter;
=20
+	if (bytes >> SECTOR_SHIFT > queue_max_hw_sectors(rq->q))
+		return -E2BIG;
+
 	iov_iter_ubuf(&iter, rq_data_dir(rq), ubuf, bytes);
 	ret =3D bio_integrity_map_user(rq->bio, &iter);
 	if (ret)
--=20
2.52.1


