Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525580;
	b=wqjHitWusdFPhPK6ZviOLBUUg/e0IGcSR9GJQaGmTN6pKXbX9HZdlNTfGHdOSYIROpFx
	 BCGQFeA1Sy+N0v2QC7Q0wSaBwl4jcn7Q79DbkssjoX0MkOfMl6qYMin1ctm2AxkQOqzVr
	 qg5rEBt5FDvHgphPaED21IxIJdnQ0uRuyqo09xsjMbEwiGdUUZ9tHVAEDMQBTZhY8fgZu
	 pV0xnPWZ3k1yJgzu56q+00AAohqqB+pz7/5DiuVwSa7HqzlhT41hodRJnSpATHai9PYeR
	 JAfs+kFnCKzLIliPq2EWF/ynw9uAXfemLt9LN6OP1Mh3eCFy4/fPQsrau2oKYQAM9Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=3rts7EpXmr4fYZhcF/N+ZCAxF0eid7KIyJNY7u79iRY=;
	b=mGYI2oRWI0TUusEDcmeFl/CWrpRYymXF7gbZ5xDoysEE5E0etrTIo5TBTqo7Y/SWyf1/
	 mljq9r5Zc6UK+MzK95nVpmkAeJplAzQMypTbJgKWB1OAons+XflUIaYYoGLCDUYvfygmE
	 zTJUr5CAdy+KIspajDJdQh+ZcQberbKiK9+/5MMF9ijYsPRXxps+K6KGKxhlzwZ1+kSSg
	 3dr4tE57esP6096H40c+24CxkKcCwYlzHJ39F0b3xqzN3ZyC+TcaWPxNNssGs8e+Ck4hl
	 yQ1BvNcgeW0HfffZQuuqogQulBcPcFoyDJgZ68jIlq2vDppdAbeu6wWNALV9oI3yqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AE0UwS06;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 819C6606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 819C6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=AE0UwS06
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1fbn3545094
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:39:38 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=3rts7EpXmr4fYZhcF/N+ZCAxF0eid7KIyJNY7
	u79iRY=; b=AE0UwS060DBadyV4AyTBl+y10rK8BQE6a2ICtNIisQ4k4FrVe3XIT
	TFqhYWq+7z5Uarxll3wYw+K5mshJlInGS+SkvaSg1xVVtRRkj87cN8CD8LwGh8kD
	4pcsWoneHu9D+IDBxf/U6eft4/VeWY9cCNnw0cbIg1Djqc5f8ypw3oNLkeYb1Jpe
	5N1qM19eR1S/ZACdqD98wDzU7UEi7QjXwFDkniM8x+9zcQ7a93KjdYs6aYjPKw6K
	6yUgxLgjONmKoFfhPXIc7LigV1Ks1wS09ji8i3p9dFOr7mWhOAorxld6nfshDxcH
	J3NDsZ+X5KrGhgL0rRc/b6P/ymcfkjrKw==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bxcb3y-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:39:38 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c0a9:76::600c) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:39:38 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 0F9E430D72FE2; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 08/11] block: limit user integrity size only for passthrough
Date: Thu, 17 Dec 2026 08:24:10 -0800
Message-ID: <20261217162413.3308252-9-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX2MZ9S6iszxQZ
 V1S1HLkUHv45UEI8SbZGGDWUauNjmaKjUTpmE0jFaXKVuxDCkedpiEoo0YaqTjrR9HioyT4IGJA
 9U8PPaBTa2ZZNfFA0i4tV/mkxtGyc+s=
X-Proofpoint-GUID: me-ogdsr1ONpg6iA0wp4za-gX_W6yLyE
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b24104a cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=zFMgGl8dmHi-n74vOxIA:9
X-Proofpoint-ORIG-GUID: me-ogdsr1ONpg6iA0wp4za-gX_W6yLyE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NiBTYWx0ZWRfX4Nwc/gKl1Z6q
 YOyUg3nqKtODGssyU5G8Fc5/HJE7xXOWShIBRhPa75xvydltML5caqc/JHGuxyF8xb9o7TK4t0V
 LzUES4wBtksLt7mJcRBiSc3ehckzL/Owh5Afp/f4i7bQeKwC68xrE2Sri8RibLmCtA5e07AeEzK
 olUFylxbAn5NWgYKY4EsIkntgVwQZAm98QW365l1vpUp0yKLmCj84fW2AEaKTbq5d9BxlhwNYBW
 NU3k1JZqJO8glcwCRV9u7U+lYMJZ22zWstXPUVie2X9Otvf36TaAkHpGcm46SQiZVAqIH/ovpOh
 RPWQyUO2mJ5bDsyLE7ZFDyXzlqEqLKgMUls+VndU7JiDM4aY0APq6dxR/JRlb2rNCVK2YAo8eMy
 g+Zuxz/AUxPzlpOAu8OB8SdMkMSupisZxTtL6XrN3PG3dQedLfR/blktoBZcWgUWiQLPDjc9ssW
 ITYQGYLtyTIAiBj3Ymw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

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
index 634b8beea71c8..9ad5785aa02a4 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -477,8 +477,6 @@ int bio_integrity_map_user(struct bio *bio, struct io=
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


