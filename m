Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524672;
	b=la1C0mlzTOV8mJuluWOUs3MlmRpewFommZs3umhtVYUIuaN5y9CbjSGuytE+0WxPl2ra
	 WboNE/74ssGmM7TmyDaIHORIlTESTdB09DNNaA0jeV6hQq8/BJ4kcs29IZfHl757nnLF4
	 3BPwVgA+IezTk1ubYtVd38pNNbdkZJSu7VzN4LNGFAwhiLud6nZzSCYt69uttP0sxJ+5D
	 LhEsMnmlMh1Ld4agt6CS4RmPlN3DNGFjADR5Z84nj46dNWsIkPzl+EQ4PWGd6rOYrrSog
	 0YDeMHv8Nqo3/2/kO+mdWqmg4OyrufVl5a2xm2DoSmNk/V5NJFnAKVGQ+OI5+tPryHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524672;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version;
	bh=SKvf5xS09zEf8ZTOJZSV3r3FjjjSQt8qDGZnb5mVX5M=;
	b=VREdPnNPB5afubYvGXRkhKo7gqV7l0Z+T3b5O4nUDB/8hH94ZLw7ngaA+sUhmEzkpaPt
	 13NCpuRQwqpTP6eLitC1Sn6BAKGwhPiz6oKWvSzK2NPpTSzFmKG1RdbILMqRzVkolwX74
	 C612QytqyBYKKjmAC1wF13Yc2sp6OBMoZADRGci0rSKL1U1coeVKQLQALRV/8d7DutdmZ
	 9nxTCrg5HLIcO7j9j7kB4u9aTadSOXshTiv7VXbPRdVwMFdAc/38ng2WiBX+AoXNO2z+6
	 dMPrqMHheSU1ImRTRqgdHWu6EN6zKZCn+CbqglQJTVb5GdGt3pFO6NwDWo/uEbYBeHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="d85+vV+/";
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD27606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD27606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=d85+vV+/
Received: from pps.filterd (m0109334.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1jSA1872805
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=SKvf5xS09zEf8ZTOJZSV3r3FjjjSQt8qDGZnb
	5mVX5M=; b=d85+vV+/3ICAM7o/xUKDsFNBH2XEFt65jQirtjB4gvnv480o12nyH
	2glWHAn5KD/o84AaAnutjlIrn7BGozUdSZbK80uB9fOoSMVawN5wLom8LDBINpwQ
	cbKTRiLS58ZZbyczU2YrJi2a+OkeT3j391HJUgfb8V+bLOzSJNY+R8/gyxeIZHnk
	0d7g760DCETLKfS83dlbOxKLoPuOYtMES+uRDFmrtpoztNDk/qCmv7aMXr0Qk4IF
	sp5SSA6quHQkxJh7VQfkLfSvNlcAJYbb0SATSmd4b/wtn3AJDwY8StZQwRLfg6Kg
	xIBQTWqSb+jrBM0W1RjAD8qP/ae5xwswg==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm85uuchd-2
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:31 -0800 (PST)
Received: from twshared47110.34.frc3.facebook.com (2620:10d:c0a9:76::847a) by
 mail.thefacebook.com (2620:10d:c0a9:6f::237c) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:22 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id D76B430D72FD8; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH v2 03/11] nvme-pci: fall back to the DMA iterator for a multi-vector MPTR payload
Date: Thu, 17 Dec 2026 08:24:05 -0800
Message-ID: <20261217162413.3308252-4-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX+1LK2zlSbzjA
 gfumpbwhjG505mkLgZC7TzIaVpn1j4SZ8AfbGosAcV4KQqQDRcwKZYX90khvOBNy8vyVaNpeCul
 vkV4YMUzgBxPiPROSCUTTabQAvrrxVw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXwIuv7ihcTFzy
 Q0u+Fdhl4UK2ceYkj/s10RlFes7SmtFjl2I9UvI9UVCI7J3hLkldxIq1vFFxTDBhFcuG6aaYs/p
 4NQw+xKP4vGd3QRpRm9afPvbsoyC9N/cJaP5h6f/5/zBEMOZjhGqrQU8YvT+RsXt3U+HO4JQiHf
 gS7xxsI4Bhq4EdSfhJ6txVFHo0lpaSFW7wqPppzw87dXDoSt/mn2dpDpdUxDs9c5dteS+0tapfx
 ABBLRAWaihtF5EXlFCLht5verRmaclqGWyLy8VwK5O7Au2xLTQg6M8Y7+oLF2iXOORTWgB55Fvo
 bQR4IKtESbfy7w/cYs3Krf4lhb2vm5amYOU9/iLDkThwvE/5ZcfJAjUPuan+T+DSAIioh0FOFoX
 WKQO2pgCooABsxB9aZD+DIQZJomu8gT1FSvRt9vQlGlvqEo3kLdNdUpESn5YwwTmXO0NZuU9zHH
 +IN3SfhXKXctZ1H3IzA==
X-Proofpoint-GUID: fM4nuzaJyNXq8TPNh2nZpQ13pe7VGG9b
X-Proofpoint-ORIG-GUID: fM4nuzaJyNXq8TPNh2nZpQ13pe7VGG9b
X-Authority-Analysis: v=2.4 cv=Y+ttIReN c=1 sm=1 tr=0 ts=6b240cbf cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=crHB47gyY4rKiduisYu9:22 a=VwQbUJbxAAAA:8 a=JgwBFJ4kb2DjPBQR328A:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

The single metadata pointer fast path maps only the first integrity
vector, but a single integrity segment can span several physically
contiguous vectors, or several bios in a request recounted for a stacked
queue. The controller then transfers metadata beyond the mapping. Use
the coalescing DMA iterator whenever the first vector doesn't cover the
command's metadata.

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


