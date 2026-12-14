Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271865;
	b=lUX63g6EoeuEHQv0wbisHqZeK+h/daz1tPTC0E2ZaaazRxu1QsK4UtsIZj6LNbwSw8Xf
	 0ea/ChI5lx/s9/Du31zqm6cBIUvBNRUzhFfLfgfJ+YRPaeq4RsTB12XoMJDN52uqRYFHY
	 7V3ZFsLdaR3GPfxu1HWRRMGqjf931V103aem2o5tYUNEP8EJMrr0fpsvqzadfQ9wItJ16
	 XTjVc6b8gXkj9KsQ62/ONIQ7hDiDQNpgoNtI9cVV35UJxrugaRx3KAR2wR6+DPA6ncmMn
	 dFlLGjGeExfpH9aOY3MqZRxMl0eiDuW26r1fO29ekkJOwsTOyD0NYydFhjF4N6TN5cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:Content-Type:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=Ysu5TdGFW4JgK+D2xoRPxp4xA8BS5ZEocj/4HU4XipY=;
	b=h/Qu8dTBCH4dapRwPpPf72O46jH+NcephjYjIVZ6p7763GI8fF2FNg+S8a3IJVMgP4Rs
	 DZRs2WCL9OP1aFtV1yvQOu0WRxP9asKyYSFe73H8V4CUcbtk6Rps0RtrYQ6o8hGbMq45G
	 XgF1+BiZzVyqisDAKsjhpDKd4LS4DtZW8d0JIXeKX3Aav3/LuCwvdRplBncrcbg0Wcd4w
	 VMpIXGZY3CAYZgfI7U/8qgEGu8gO/mtzdstpRrPQoISVkhICib8S+/Aup06bKl6UJ/1So
	 unR4n3ozPtpVsbWS+Zg65YPYd5I0rptBv9SFEYVY/5HDwu9RzDXJcAOdGomUIgrlyhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b="ZWPD/W/j";
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D0D606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D0D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZWPD/W/j
Received: from pps.filterd (m0109332.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAx6q4154967
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:11:04 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pps82601-s2048-2026-q3; bh=Ysu5TdGFW
	4JgK+D2xoRPxp4xA8BS5ZEocj/4HU4XipY=; b=ZWPD/W/j6gaOv7DML6WN3t8wv
	LLgyHnI11iPMl4OKVD776kSxO0IB477OlppjPfnf2wDKj4eLGEY2IjRIWPylW+GF
	EtyIHEwabCy2fQ4jjqRFuxcEOEeCFBbCkpvh49CQAjcNYZ9JTq2E6plT1mVu1O68
	8W3ZhGXqjT1s723gl6NvLWzxAiHXgcA3YbLI3xEuh0ND61j9Gzx0s4SD2ItPEp7Z
	y1g1flxT/IN8ik4cBJLtvjRdk8kiuVkeps3BNaw3Xb8W0EWIgjKJLWCrmH4mHako
	4Ks3OTSK21UAOYbPVChPynjgPLJ+n3Adr3pxo2vi9+iq6e4jM51jJRqAe8t9g==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jh4vgtqb6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:11:03 -0800 (PST)
Received: from twshared43513.53.prn1.facebook.com (2620:10d:c085:208::f) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:11:02 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 3A27E30AC43A8; Mon, 14 Dec 2026 09:51:54 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 00/11] block: better user integrity handling
Date: Mon, 14 Dec 2026 09:51:41 -0800
Message-ID: <20261214175152.2978421-1-kbusch@meta.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfXzP5d+rTlNLVb
 tTbH8Xfo9X7Aak6OFqZv7mN9UsQHgUGSj8P/32OhhfcLM71HafksEVLb7CvhAUCYRRlrHernm0O
 u5tD+zP+lAZ1Xx2+lpgL0WG6tDMWONw=
X-Authority-Analysis: v=2.4 cv=GoHXaU1C c=1 sm=1 tr=0 ts=6b203137 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=xtH7KyWI9dI7BmFOsl-x:22 a=VwQbUJbxAAAA:8 a=1VrdPrCh1p2yfaVZWtcA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3MiBTYWx0ZWRfX/KMd1lX4NQUP
 xWhpg6YmMEbDBcgYM5K9hKTezbCrB+6Bf35F6jeUuKpFBDGtKe+Legnjw9B5c40jsFJHNAzXV7o
 es7pgiUFQ555CCF1G26qfIic0ZWkKTl3Q/TA5o/8/P0ssQMf+ySEywOGByZkhBj5ask5E+e2RlX
 3weiFTFAeji6wYWMyswvLRkkdMUBRut1pfpWiNNV0PeqStoZ6BsaL/PEaPfyMy67JXd8nr1GUhZ
 jXJbZK7K/UaWqrZfRL/ZzO+UaoJRqJohlGoajIF3h2WIdaO9fAaItk+Y7sJrXuCdj/YCcgmWRxV
 kSqnbjGCOgQgfYRzQ/aw8zSkpk8srCGrZjY9/0kmMoDVu3r2XLQc+7BpvTjz2pNjQXF548NvtJi
 Xxi0RgZ/JeDeI33bOQIL0ntPhhjQ5O7KkGhTTl7LMasARiZLIb8Ftgw+d25M9LSy+1reuowVCLE
 pvXkn/UqVF0sBBOP+LA==
X-Proofpoint-GUID: nuIiVrSVQhUh60K4q76E0b--9366xluf
X-Proofpoint-ORIG-GUID: nuIiVrSVQhUh60K4q76E0b--9366xluf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

I received a report that the kernel was returning E2BIG error for an
io_uring direct-io read command with userspace metadata. This was not
expected, so I looked more into it, and there ended up being a bit to
unpack here.

When a very large read/write attempts to map user metadata, the error is
returned if it needs more than 256 pages. With format 4k data + 64B
metadata, that ends up being any IO larger than 64MB. The same error can
also be returned if the total metadata size exceeds the max_hw_sectors
limit, but the bio can be built without considering that constraint as
it depends on splitting to those limits later.

Often the block layer's direct-io handler, __blkdev_direct_IO(), will
form smaller bio's than the entire request as it is likely the payload
won't fit in BIO_MAX_VECS segments either. But there are conditions
where you can get multi-page bvecs that could fit in the bio's bvec, or
io_uring registered buffers would supply their own.

Since we're trying to form the largest possible bio here, we need the
block layer direct-io to support forming smaller chained bio's since it
isn't compatible with the integrity mapping.

And with forming the largest bio in mind, I also noticed that we're too
aggressive at doing a copy buffer. It is cheaper to use the user data
directly and let the lower layer split the bio to limits later, as well
as avoiding potentially high order memory allocations in the IO path.

This series has the bio splitting know about the integrity segment
limit, so direct I/O can map the user pages and let each request carry
the metadata segments it can handle. Bouncing, however, remains for
passthrough, misaligned buffers, and ref tag remapping.

This also has block direct-io limit the iterator data to extract at most
what the integrity mapping can handle, so we won't see E2BIG errors
anymore.

While working on this, I found a few issues in the existing integrity
mapping, and those are the first three patches. Patches 2 and 3 fix
real bugs and are marked for stable:

 1. Passthrough requests only attach the integrity payload to the first
    bio, but the integrity walks don't stop there. Current drivers don't
    build a multi-bio request with metadata, so this is just hardening.
 2. The IOVA coalescing path checks the data gap mask for the integrity
    mapping too, so misaligned integrity segments in a merged request
    fail dma_iova_link() with a WARN and an I/O error.
 3. The nvme single metadata pointer path maps only the first integrity
    vector, but one segment can span several physically contiguous
    vectors, or several bios in a recounted cloned request.

The last two patches cache the integrity segment gaps in holes of
bio_integrity_payload, so the integrity mapping can use the IOVA path
again when its own segments are aligned.

Testing: QEMU nvme with 4k + 64B and 4k + 8B (PI type 3) formats,
separate metadata buffers, and intel-iommu in translated mode with
DMA-API debugging. io_uring O_DIRECT write/read round trips with
data and metadata verification, both with metadata SGLs and with them
masked off so max_integrity_segments is 1: 64MB normal and registered
buffers, a 257-page metadata buffer, misaligned metadata, and batches
of small writes that merge with packed, page-strided and misaligned
metadata layouts. All pass without warnings. On the base tree, the
misaligned merge cases hit the dma_iova_link() WARN and fail with I/O
errors.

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

 block/bio-integrity.c         | 119 +++++++++++++++++++++++++++++++++-
 block/blk-integrity.c         |  45 ++-----------
 block/blk-merge.c             |  19 +-----
 block/blk-mq-dma.c            |  52 ++++++++++++---
 block/blk-mq.c                |  10 +--
 block/blk.h                   |  54 ++++++++++++++-
 block/fops.c                  |  18 ++++-
 drivers/nvme/host/pci.c       |   5 +-
 include/linux/bio-integrity.h |  11 ++++
 include/linux/blk-integrity.h |   6 --
 10 files changed, 258 insertions(+), 81 deletions(-)


base-commit: 8339b7788786168e0c610e82128237297f40d060
--=20
2.52.1


