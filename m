Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797270726;
	b=SDpxHLC8h6/IJ3V709mx3mMH+09hp6mcUDjcNsQOEnlSAHXqyMDsThp6wrxv9jIh3xGn
	 OPq9YN+VDKcKvdrmsnRg4+MzOx7qgCeKXpeY76HQLKmHKuBBk28nsyQhoNFRi47F2NRb3
	 72sOWAMM5BSQJzQCeNPui/r3V4IteBLoRJKMI8+6eLE4ZLTW3bkxDy5MPkGjuIKs6OXgO
	 3PIRjaF1FO73x226j4HWo1g4qTf+F8WGn21q5TXW2RYCopR4dc10kF3QKSb8ClvjLRaIv
	 FWASbxrP8Xv5BCywGy+gfLcDBBjioTmoOiJSzrwUzHSySrpUYijP5dNFKXaoIytUcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270726;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=YRN0XKTeHCef7o1Ea9VZZsyw0HU7Rakd9sbIVaMouGU=;
	b=nJpgIL22TgSWNhZM9Bmw+tcK1AELYvzJ1NeipGZJqSGmK9b5j3lH7t9+ngHWOWdmkRMC
	 49aEFXCrRAlwlfxztxrND0tijA5sGAFf4Q+nmh1KQt27Gh1rZSrcDZwADDsEYTrNsa/3l
	 7sFMuVYAfL/UFdrvjp2aLUhP7/0B2MLt6T/nRnu5ZLmz0Pa7zMgkgLbwbnm/mW94awyzc
	 6AaAvB/TGnHZAGa5i59yoOVNks5M2aaqC+t1PFTKofN8FfHZRt31RGAKzugB2QAhoB13d
	 erg9GzuKqYbaogV7jwSGGJJ0Tyf56IRVFHhfQCoAtipvbxfOV8F4Dw4PgbNVgPL2y3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bdyl0vhw;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695A8606A321
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 695A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=bdyl0vhw
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAgvB008663
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=YRN0XKTeHCef7o1Ea9VZZsyw0HU7Rakd9sbIV
	aMouGU=; b=bdyl0vhw9zX6d5qGfC3W+vqmQK/onsrD9zvb1qGEOdEOQu4GljVX5
	Lo3q8MqrVOdRupVj75DxngacB3xLWDXP8McSdOsUFgsKNtWI8FmEFlD2NL8qElw8
	AnTErDvMGcKPXgK6jvX/Affq+t72wToCDKAn8f7FNCk/V1R3ZRMqSuNhue7aVES2
	iAmyYq3ICfKGQHylZt7Qzep0+TRZ0HqguvEFSr4Zvo4wvZm+oKQaE8uoCjBi1gbx
	Bey0XwFTPWfXrwbHDkTeC+X8CosT4PgnmSRG1DKtWhtxBzKHyW6Cg6tZv0PpRtw2
	L81y4XK9bz5pQy8gCu7mOCFIDSll9qNQQ==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jhrshq7pv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 09:52:04 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c085:208::7cb7)
 by mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 17:52:03 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 73DEB30AC43DD; Mon, 14 Dec 2026 09:52:00 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 03/11] nvme-pci: fall back to the DMA iterator for a multi-vector MPTR payload
Date: Mon, 14 Dec 2026 09:51:44 -0800
Message-ID: <20261214175152.2978421-4-kbusch@meta.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfXxfP05LbNK+Un
 /Akrmgb+Lqytt4Te39YynVf+3ASSXfAp08aqCSL/fYeERxlkPiPJ7FQIBiFm8JTqTGWdogdxbnp
 P4+rhvHGCpg4uMc/ISX+e5m/1zKneNDB/lF/+hz7Bq6M1xM0/Nv8IGHpt4RMqpYINcYdjWMtwrN
 F9CWS5peXTHMr09l6tbSapw4OtUXtgrCsgiEJFKLATYIT5lMQVgUz5KFCQMizhpRZnOw9za0EDM
 5pdGAJFmekw9lHBkvywvlIKZW9FooZF/uzJZbNiNEHy7Wx8c7eIXER5N6nrEJ4mrJPp9wourR3j
 +2jgv1v+7C5vBGwyFfjmfJ4oRFrYflQdJQdBo4Hqs4Z4QaC02TBtp8KXOlDAMbpDAxsyT1h8cTa
 UF9wflPgeu1dKVtPtYkkW1U30FrNhyNBZhEcZrkDfATmxsFPj2MTtWlOMbJZQKtj0ej8qnpLV6I
 Xnu7xWESdwGZkc4T/tg==
X-Authority-Analysis: v=2.4 cv=OesNnRTY c=1 sm=1 tr=0 ts=6b202cc4 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=GbPsI2Ihf5RTnMjR_gZv:22 a=VwQbUJbxAAAA:8 a=JgwBFJ4kb2DjPBQR328A:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MCBTYWx0ZWRfX0jf+g4bQTn1g
 /tV+15fCu3ougD6nI/8fcw8KsGyFwA/TtBwKO1a4jK95quX697nr9CT0FQBsLGiR6gyyuNqphcj
 8GVUqrRcQGLuzNWqSPYyfwoS/dVb1hU=
X-Proofpoint-GUID: BJLm8Rm9s-CykTKSquDq6D4hKqcTOoGs
X-Proofpoint-ORIG-GUID: BJLm8Rm9s-CykTKSquDq6D4hKqcTOoGs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The single metadata pointer fast path maps only the first integrity
vector, but a single integrity segment can span several physically
contiguous vectors, or several bios in a request recounted for a stacked
queue. The controller then transfers metadata beyond the DMA mapping.
Use the coalescing DMA iterator whenever the first vector doesn't cover
the command's metadata.

Fixes: 3d8b5a22d4043 ("block: add support to pass user meta buffer")
Fixes: 2c6e6a18a37b9 ("block: recompute nr_integrity_segments in blk_inse=
rt_cloned_request")
Cc: stable@vger.kernel.org
Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 drivers/nvme/host/pci.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/pci.c b/drivers/nvme/host/pci.c
index 72c95342afeb1..f4a6c6105ae29 100644
--- a/drivers/nvme/host/pci.c
+++ b/drivers/nvme/host/pci.c
@@ -1602,7 +1602,10 @@ static blk_status_t nvme_pci_setup_meta_mptr(struc=
t request *req)
 	struct nvme_queue *nvmeq =3D req->mq_hctx->driver_data;
 	struct bio_vec bv =3D rq_integrity_vec(req);
=20
-	if (is_pci_p2pdma_page(bv.bv_page))
+	/* the payload may span multiple vectors or bios */
+	if (is_pci_p2pdma_page(bv.bv_page) ||
+	    bv.bv_len < bio_integrity_bytes(&req->q->limits.integrity,
+					    blk_rq_sectors(req)))
 		return nvme_pci_setup_meta_iter(req);
=20
 	iod->meta_dma =3D dma_map_bvec(nvmeq->dev->dev, &bv, rq_dma_dir(req), 0=
);
--=20
2.52.1


