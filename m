Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524671;
	b=Knhan/xuLau3w/axQW8+8Q1OZGQGJ69lAA05z8eLIGoERd8nVRutFd9OwO+QSIr8+yge
	 0j0RdjYPB9kpeQF0ePyVnRxp2j5Qcaw6IOmewuY59GyInevUvEnDO/2BxgAH2ZIuT5fOA
	 I26bsSdkalHfY1XgEjycVf04nuf1gMqKeFKOSAZ5Npe4F76mlsMTz8mlofstFBC4Q/YDq
	 aNJYRei7bQizIPe4WB41XLLDltk2AYI5qoLmBpRVc3g7fRgZtqGS0LzOI4/1ALFe+WQE0
	 dWCnSq6U0WqhDOq6RT1ohcJ1Xf9wZpaJmreoO5n5lxaJxfwtAd3UuBu9+cYiRrfK65Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version;
	bh=KVN3kK/2V4XsWhywDp8/rQuQeM8rF5hzTmBpeMpkzh8=;
	b=VfCnOxh8c4NRmAC0vz8UgGmCzNDqwNTBUlvemNHviVxtGJ+rVmOS4zbyhZVV3kxhBwYP
	 h/IILbInweOm4jBgAufDqv39dSChK3yuQ/qdIBmY4/Yv/fTTunAigONdcpQzw6ga3tqAs
	 ScHpEvnzDtJ337PK3C2hNZPAGy4WPcRhjd2HXFLtN8yyT7zlFhY3Fpp1QAY3ruT9/Gk/Z
	 CQavPM5AItubpwDyO53APv1kgLQwJYLW7JPQubE04UhHABP5SP6jFlLxdW19ZVsE2qaay
	 5L1p15pHkZjo7KzphZiF3hC2Gd+A3v92WOH8gaLp5p1fgjI26HngPh0788LBKnfLanQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=C5pH4Oor;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E4C606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E4C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=C5pH4Oor
Received: from pps.filterd (m0528007.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG1jek3545169
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:30 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=KVN3kK/2V
	4XsWhywDp8/rQuQeM8rF5hzTmBpeMpkzh8=; b=C5pH4OorT3YEU5q7imblqEQiO
	UxCBBWCYqmGsC6KWQT20BUPxC7m+X0Suvq9FSpjY8kLsg8apmNYFMeiBFr/aw5ky
	1Aa3OE71tpYFEW6rRrcZFXwtud6Wj/Ke0+tD5IgtgQJqXjHNPaRH3MqTNYTskJ+C
	BXuLU2jXYRmn7072IOdOKOAz4vJ0XuJowCgs7D+L7EtOuk1hAOPbjWpR3q6x/kbJ
	pABYUG1LNS6IlmfcNND0usUtRAQr18JhdX3xsQRvqqwLi/Gm7y64tJuFjv2wI+Wi
	rfnOAqNiM3zaKrF0BEAO5CcWTsrrq7fjtzTxsJcyRsnUbzvPsHpyvKj/FcYOQ==
Received: from maileast.thefacebook.com ([163.114.135.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm5bxc705-5
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:29 -0800 (PST)
Received: from twshared47110.34.frc3.facebook.com (2620:10d:c0a9:76::a532) by
 mail.thefacebook.com (2620:10d:c0a9:6f::8fd4) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:22 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id C11B430D72FD2; Thu, 17 Dec 2026 08:24:15 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 00/11] block: better user integrity handling
Date: Thu, 17 Dec 2026 08:24:02 -0800
Message-ID: <20261217162413.3308252-1-kbusch@meta.com>
X-Mailer: git-send-email 2.52.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX8YxQJaeSeWwf
 Aj3jLqF9FVc+1Ndl/ZXXhmspQulGfH1FIY56utfTZ4ydAxK6CFzuLao2qWT36VELVK8fTK/XZVX
 7wUocBZBi6K1hxHkJH6HSaiSX9ir0X4=
X-Proofpoint-GUID: PK1cmEUxQY9eEGC-kz32jEduyGM7iuem
X-Authority-Analysis: v=2.4 cv=XPCl2ghE c=1 sm=1 tr=0 ts=6b240cbd cx=c_pps
 a=MfjaFnPeirRr97d5FC5oHw==:117 a=MfjaFnPeirRr97d5FC5oHw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=4h92JMTCafKA-fb_NiOh:22 a=VwQbUJbxAAAA:8 a=VabnemYjAAAA:8
 a=uc2DGMMq9HfJK-oOrAgA:9 a=gKebqoRLp9LExxC7YDUY:22
X-Proofpoint-ORIG-GUID: PK1cmEUxQY9eEGC-kz32jEduyGM7iuem
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX5uKTdyDKtKyc
 /JW3GhXynJMBkzLcNNmRVaB71FAcuiChOOgc2eExnbCuoYM10LUWR5LtK3Mo7S7K4J2n948Zj/q
 fncHdZXov0/YR48W/KJmuTiLYqpqQQ4EkjVScWAMTNQt/yrWsaTzT7HZ2NAZl7j/HZ3SRMHgDPE
 ufY987clacFGFvsnFsDyYLlrXmwXNtZ6Ld1zI+hssdHIZJV85YeBR+azfV5yMVpGxbKcJXdNWTB
 s26YBOXqygiqprMJ3POROPQ9nN+YnQKMWPwYiPVWJtawqKPURAFcojydBR2Wm6BiE9ul8X1da/g
 mPJ5L0kwJHj5Uu296nPE+wmm7Q+zRJUhP0VQrZUGZ5bSn2P/ThBUrwDGB/bEeIxtfs4aYAThWy5
 B6/SrTCU7e52SrE0IVcpa6DGarfA8juICFvR15NVGV7VVWTG6UBOuo07h8fjXMGw3/wgHiU1MrO
 9BiGcx0kh/doP+kr9Mg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

v1:
  https://lore.kernel.org/linux-block/20261214175152.2978421-1-kbusch@met=
a.com/

Changes since v1: Address issues raised by Sashiko:

 - Patch 1: user space can hit this, so reworded and marked for stable
 - Check the integrity vector on the bio split fast path, and count
   the segments of allocated integrity buffers instead of assuming one
 - Count integrity segments the same way the DMA mapping builds them
 - Stop counting at the payload for the split size, and don't count
   when trimming bios on bio based queues, avoiding repeated rescans
 - Fail a dmabuf bio whose integrity split limit is zero instead of
   sending it unsplit
 - Bounce REQ_NOWAIT user integrity rather than relying on a split
 - Round the direct I/O cap to the split and DMA alignment, and cap
   the metadata at BLK_INTEGRITY_MAX_SIZE for a bounce buffer
 - Guard against integrity limits changing while mapping
 - Patch 5: the struct size is unchanged only on 64-bit

Keith Busch (11):
  block: stop integrity walks at the end of the payload
  blk-mq-dma: don't coalesce integrity mappings
  nvme-pci: fall back to the DMA iterator for a multi-vector MPTR
    payload
  block: split bios to the integrity segment limit
  block: cache the integrity segment count
  block: remove blk_rq_count_integrity_sg
  block: don't bounce user integrity that can be split
  block: limit user integrity size only for passthrough
  block: cap direct I/O bios to the mappable integrity size
  block: cache the integrity segment gaps
  blk-mq-dma: coalesce aligned integrity mappings

 block/bio-integrity.c         | 139 +++++++++++++++++++++++++++++++++-
 block/blk-integrity.c         |  45 ++---------
 block/blk-merge.c             |  22 ++----
 block/blk-mq-dma.c            |  52 +++++++++++--
 block/blk-mq.c                |  10 ++-
 block/blk.h                   |  57 ++++++++++++++
 block/fops.c                  |  19 ++++-
 drivers/nvme/host/pci.c       |   5 +-
 include/linux/bio-integrity.h |  11 +++
 include/linux/blk-integrity.h |   6 --
 10 files changed, 286 insertions(+), 80 deletions(-)

--=20
2.52.1


