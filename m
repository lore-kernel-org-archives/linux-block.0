Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270737;
	b=hX3ozwWpkW8IEjeuAzjpAF+gn+6VIGKm/XuvtuCHTB38l3sZuo0GK49pHNfn1JSEXoQd
	 InXJr95gaan/L/gUBnhDSCfaxF/YSXz1YqaXTI52NydtCK8HarO2+vrlxSk3Nj7d93ecP
	 VYfFUzT2vhy86MpCn1khxEK2YdcXNdu8J7LauTcO0WdKhHwVe0YJITpbwAOXTFsspDzNI
	 tFgrbPbh2r0fy2Sc8vOF+IktCyvc90kb3/phy1r62c/IvF8a5i586l1ORx1QZuD2VgCOS
	 aRdNTs36vZTRXPKDQdM3X9FUgw5EzCqjpNcUNKbhJdgUGce5x3+92JIUeefht01QqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270737;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChfiAWVEo=;
	b=LjVSXN75ZpL9r3vEgOs5PXEjG8/R9dIQy+7BdPXnHh/no4hQKqDDjSXpRnDClOnLoRLL
	 g/gPpasKDnVhrUkygE3bj7LfGAg2as6Rm5cSsJJfCvmS3Im3XKKAVOTXdaaKqGDV7kSWJ
	 dkJZ9e0+t2mU/tvL9owT3CXubu1M4cpKLEC2/ARxkkJL9qEZrNsRjBbTnx5wYtEMOANeF
	 O3Y/ePmTAgeke0Ct0VTnXvJMIdJE95ZphggSAQZ0l/WXTYMVVx/bYwqYkqUl4pWgSgnnT
	 wZIXDSh+wPJEaDu5cKjG/vmw00SKEuAauNlAYjg2fBSbEr0yQyO8/X7Z/6CHIXaX8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cbdZbGV0;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93F9E606A321
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93F9E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=cbdZbGV0
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAi792027808
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=Gt6t4amSQLj/JxoMNqNjEqLGWx7piBMFNIChf
	iAWVEo=; b=cbdZbGV0KTk55oVFbBMUir68G1Rg0pnIyjlbDGMPUdq7neZ0jEBgI
	9LCxoJaG3Ekxgz2kmEta5lbJOcs/k3IWPuWiEBHGVRTZoTOUCWbu+XTuK4rbyANd
	KhJHcLFrukJPdKJ1l7XpXVidtaWtwbSppohtur1SqJfwgEAHqbk6VD2Ezan9ijB3
	CobUAFyUzwRz8IJy7GTZlBVvwqAAiUall32bh8RC82FqhgpvcaOEZE+px9RixOJ3
	qbGSChcqCF1F43AU2QwWeXnOBR13kfoxFqLoooG0eiP+seDKPqBBcBHt/Xnx9DGB
	GRfWG53bpqw6cHDcOJOiD6O6TwPw5zPkA==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msaw5h-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:11 -0800 (PST)
Received: from twshared39890.34.frc3.facebook.com (2620:10d:c0a8:1b::30) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:01 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 2A20C30AC43D5; Mon, 14 Dec 2026 09:51:58 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 02/11] blk-mq-dma: don't coalesce integrity mappings
Date: Mon, 14 Dec 2026 09:51:43 -0800
Message-ID: <20261214175152.2978421-3-kbusch@meta.com>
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
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b202ccb cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=rMJywy_Cj2s-HsxYqbEA:9
X-Proofpoint-GUID: nYbn1o6c7_jA_c1LGmeP4jci-ftEzq93
X-Proofpoint-ORIG-GUID: nYbn1o6c7_jA_c1LGmeP4jci-ftEzq93
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX4h1JNA0h78g0
 5aKukohPqanMz5/rwdQ28CXxmkFA2him+OU4HAT4FalzKz8FLbOnJ5poTnWoT9f07RE1wkWwpxD
 E9KzkQHpuRHC3BSIkmBJL0nRzt/6CC4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX6KSVr6kqiO+H
 0lnRRA5+OsNNnoFswLLa4EiHSJqV3EUKlflBUGbq5TA8MQODKbVOm9lJEGue4gv6EijFEsPSJBw
 uZmU0sTR4sjHmVZe7J61MoFnK1ErImQdcP+d6RX7O0iGbsO+0N0XfiL6qZw9o1olkemg89rT66F
 hmwtXv/m9abN0zzaTrn8sF5/pd9bY1ui5KF+JG8dQgnP5ESE2kVfTYMncxp3Xcdb1Inh47w0ZNy
 7yza7tgJz0AeEvSeccf3sBuWf11jA2l2Ewlrq5/3GZD+IvcxQjbI/l3alzpZO9ns66TVOfAjV9z
 Y75MdiWDlzzcBwtYBCIKIoqG7gkfeI+F9NMspP33/3yuEDXmdwVgCJiU15UbV7fUiyKcvWtwj+X
 QX8hSCPGKJYbm2VE+pacvHqdwzOm2nOIbJxGUNdOE4iTeBwAjUpOhECF6aSJK8rYZ8um/VAX5JZ
 ZpN1Cjlr6BUhARnGkrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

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


