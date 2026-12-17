Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524659;
	b=m2f18TrJJ4zou613SGwPE7izwms0d30gcprfusXOrr49aLPV2u67iIqVDIjqza4VM8te
	 VEF66YslpumonYco/BlxpNAX4QKFnuzPliO9DI30lbwhCcxEATfjXPVXUv29zxZLS1/3b
	 o+DkUuqHa0sqK3qAXDzy/dQsLocnGttFfdfLb6D51uYEOEgxTxuAIxzgM/BA3kPbuEQF8
	 HcNO61Y6v+4SBTYhqLmfihVgQixArTCZHZg16yheYs0kyagPSEOTD8vMWshc09nFnYEcv
	 8h/tFQKwZmxtwoP9e1lo3g8incdhX9riuuOQKXretLUNbN4GAzA9wxHs35Okrhcv1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChfiAWVEo=;
	b=l4O99HZkwhK/HocCWh3o9bGAT1jG3usI0bPKKUITcB4Z1axYWYxMgdrbnanZLxuBsMHi
	 Rq2QhUvkmqJIbI2xurB11v9rFmiq8YsmQWfnrU+gvaTnuHcT7P1rzLNZyF3g9qNnpQTwu
	 bCsTEDcAZoSE9K2bvpT+dU6texVZIlaoU0cSl50g2uKrXqbNagps/pDUQ1LiIRevH6a3y
	 pUKeXg7QcRD+b+SQRPa1eYACSlQVFAlBQESOIbc0t6COX2X7dFdCczfoIx3kVbCRsib3i
	 VtgA/Nor/CHZkp9Fhdp6iL2ieOzNP3O8e0N7FizceeD6hkW2Ds2N+ixsmoEEup+erxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DyDkrXeX;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62FF1606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62FF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=DyDkrXeX
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG2Ilg1103571
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:18 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChf
	iAWVEo=; b=DyDkrXeXzy2fb2sNHsRs6VpppOPW4fg+P/tabP53YfKd513DItVrp
	07GmPBMt6/TFh5ueP5C5gOrzXVQJuG1q+RrR+LYld0htntPlMTp9Q21VfNu5YGFC
	VY1A2iwGYrOi1E3inkxMT5mLdWPQzDEXwPpIl1SX9bnYaE3bvNnZb8lvpJG+dnuC
	hIAtKTNG4ZcvET/kjO1H68OCn1Fnx017R5CWOWv6aGqlMMyPSyTiD96IwKZFBCtU
	/NyUM8OJ4hrk7FRMo16KMawIyaQp1xnJ7q8BSKSMQZxCFnCjrwJBxznb/s0r1F17
	t0KiEB2vZhTBsJdBOojBxeT9Y2OOHiN6g==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm34an6g8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:18 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c08b:7f::c847) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:17 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C812930D72FD6; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 02/11] blk-mq-dma: don't coalesce integrity mappings
Date: Thu, 17 Dec 2026 08:24:04 -0800
Message-ID: <20261217162413.3308252-3-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: mjiQnWCLGk6FYjoGoyDipaAs1Zu0DcZK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX6H68Np/rw0cJ
 EsPKqoUFjWtB0ed4Imk+rIVB8Vkn5zYewnQbnNVQm4+HgfxAdQ3tV9sdbeoOWAT1RySIMxcRm23
 r1yZqv8k08kAbBp2r8iDJt9leV7Z2Ez9aui8AoMKZiikLGe3B9m5b6EPqZqExwcsZoWc2N6fZAm
 jNe/uYPUm8oD5msfo9jTs2unDA1C94UtI+FPln+xxXFORTALGowvIMq2Am0jwUmPiad7DJllno0
 Phuwh6lK6c9v7YHTvBN/QigchQFQheUFhoDUxrgVF8VuJjuX/NZ9q2BcCmdFVYar+H55Lw6h8pg
 zAK3t4P4wqRgaGDR8812KYR4E45u6/KijbrDYv3MQA6n9QFyBVo+NAgBQiWfhirtyVACkIXN4uB
 o+If+zZnvJrAjz4sSxLl2b73pJcsgTO/6xedeIwrvGldpgje4LmfIxDdlB99jZ3jaB7pHhx8auE
 70oC04X/24ESIr9n8fg==
X-Proofpoint-GUID: mjiQnWCLGk6FYjoGoyDipaAs1Zu0DcZK
X-Authority-Analysis: v=2.4 cv=Vou2kO2n c=1 sm=1 tr=0 ts=6b240cb2 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=03ozwUkBphtHgyqjj1sw:22 a=VwQbUJbxAAAA:8 a=rMJywy_Cj2s-HsxYqbEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXyxPQtETeHonB
 QYazOzer8n3SIImH4M8xlI9fcoIObWq/NcBz16HfuhvyGQftNL1EzU38/c1DP81s9CuwDyGaf6Q
 vVomUKOgyeq9VhrC1J5DS5DV9BqREpM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The IOVA path requires every segment after the first to start and end on
the IOMMU merge boundary. The request's gap mask only describes the data
segments, so integrity segments that aren't aligned fail to link once
the data allows coalescing. Map integrity segments directly instead.

Fixes: 2f6b2565d43cd ("block: accumulate memory segment gaps per bio")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/blk-mq-dma.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/block/blk-mq-dma.c b/block/blk-mq-dma.c
index aa578d98233bc..5f17d8c2058c9 100644
--- a/block/blk-mq-dma.c
+++ b/block/blk-mq-dma.c
@@ -199,7 +199,8 @@ static bool blk_dma_map_iter_start(struct request *re=
q, struct device *dma_dev,
 		return false;
 	}
=20
-	if (blk_can_dma_map_iova(req, dma_dev) &&
+	/* the request's gap mask describes the data, not the integrity */
+	if (!iter->iter.is_integrity && blk_can_dma_map_iova(req, dma_dev) &&
 	    dma_iova_try_alloc(dma_dev, state, vec.paddr, total_len))
 		return blk_rq_dma_map_iova(req, dma_dev, state, iter, &vec);
 	memset(state, 0, sizeof(*state));
--=20
2.52.1


