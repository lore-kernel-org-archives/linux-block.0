Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.145.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524663;
	b=WMLGc2t3lAnUi5yRh/V0tb9zqS+cMopYRSIAPN5Bsn2SUq1OHoXRVzkQjE2ulgCwwUmt
	 n7dll2ZWb0RtucnEQpk8rc+XNNNH+fwaC10KNJlWRNNFoRKDrq0s6pLzyNuEE9uzF/zvS
	 hJUJDjzndy3ZuVbn8LpMgz6DGJJuN+JuYKs9LfPBJ+m5njdH7vvnYlaZx9UY4Numo7LaE
	 BtVBps8G15q3u56elJAXZi+TJVNkENtW8za4A74EfBw6k6i8aI7hR9C/CVfXFkSyljjQB
	 6mqNcpBa12TJZs9R9ugx4A8D1MIZBApKwiRpL2rxwfYMiefHS/jXPJI/1aLKhFVsdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524663;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version;
	bh=TV1AafyIjd3uVoBCcCtNlE3HRiqfY5H5b9zezRCnP8w=;
	b=Ac4hpj3kW9GQzbbhfk9rKBJl/ytWurY2f/oQEiYUKKfUFBR7ZSLHkyxDjMOFcp85NiZt
	 yrB2bvLZO6ktCLi9SY9nh7mTx4Nq1+e67wG0Gtdw9GCBLCb+yyC375lNEpAuqglNZkTeQ
	 g0/XqyuFy8JV06UC/4WiaEybO6gQqIQlqgzvyYEmWXR6Cok4iNUsksw3JmJr30Knhf7Dj
	 10FDtqvTH2K6BxklqykJUYdww4C/wYxzsWW4ZAEHd6Zk3CyS7Hjn+h8cpV5bxN9XR19yp
	 skns5Pp1BBrMnmA/NdcOoM1KT22plEQrYT+Ei/RIdh0OE0j0itBj5eVhBqIvbqyQzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=e9ypbsaX;
	arc=none smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60579606A32E
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 16:24:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60579606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=e9ypbsaX
Received: from pps.filterd (m0148461.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHG2Ilp1103571
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:22 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=TV1AafyIjd3uVoBCcCtNlE3HRiqfY5H5b9zez
	RCnP8w=; b=e9ypbsaXgLtFNl6K/zsexFqSA3LFbkWtVsGFcct9yI1XoOyl0ErPu
	hc0fC1lq1YilavbQDaA7BojouwuPzXiMC8f/v6B1VDV8bgdLxlmf5bQpAZ3r9ntI
	vI2Uvwdc7hcNLMHoKBmpQecm7qyNVB/TRj1eeGkfVG6nUi3KpqA1bWsYzVGL3gUL
	EMqKQg9ZvrdUvNvQZthAhaMFIX62k9iDCb5UjHUryibauUE3GwricrNbPvJgrkHU
	gCjd7h4oE+Zm9+o65ZRs+HNOfX2Rl0rbsANK7UT25clOpdxE/dA4QOB+o+MrWOY3
	ximf8OLli4c8P9SiQUzqfeXW0NhEvdhFw==
Received: from mail.thefacebook.com ([163.114.134.16])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jm34an6g8-10
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 08:24:22 -0800 (PST)
Received: from twshared26732.04.snb2.facebook.com (2620:10d:c08b:7f::3696) by
 mail.thefacebook.com (2620:10d:c08b:78::2ac9) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.58; Thu, 17 Dec 2026 16:24:18 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 163D030D72FE4; Thu, 17 Dec 2026 08:24:16 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <linux-block@vger.kernel.org>, <linux-nvme@lists.infradead.org>,
        <axboe@kernel.dk>, <hch@lst.de>, <mkp@kernel.org>
CC: <anuj20.g@samsung.com>, <cachen@purestorage.com>, <joshi.k@samsung.com>,
        Keith Busch <kbusch@kernel.org>
Subject: [PATCH v2 09/11] block: cap direct I/O bios to the mappable integrity size
Date: Thu, 17 Dec 2026 08:24:11 -0800
Message-ID: <20261217162413.3308252-10-kbusch@meta.com>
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
X-Proofpoint-ORIG-GUID: sDhsc-Xp1hd14xM5dxZLLctcEDHZSr5Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfXxcKttKRC5NyV
 JUU+eS4MAz/hlSfnIljC/LDCZDGqcqlmgywuordvXJGm2qZFUMlHE5w/Wsm8iNzU0cg7/fOaBRy
 tRmoWbTdyqUcykvl3wEVXq3GpdUz4qbWZk8O5jrpqmg831kSaNXitDytQWylV6OBciEQbrcfzwy
 K+kTP0Bllw2f1VbYFAyergOtNpLqykSPHHMt1Btmf1CU4rCLp/P0Xql6cA6ojVdlsiJrFn6HV+S
 cD+8XLtrMHOQJHjfpPQfeN5fYKHmjspp7nxO8wyLgZMjZErmVcmcRbFkItZJ4mg+zMRuG2KovnQ
 c788r4tRnBTJ3zKrCLymb9F98Z+Z4sdgJv/H0J6AEdAf9N8HukAEm2DEelmuIVdknbSmhs1fhEA
 l8aba/7RIzLnBLHmj6414C3LOqaWREo6i8hK8KVfCMRTDOUv3fl4WbKLk9QDQ+XCHo8cNh8V4K2
 enishdomCSR8PAr50tQ==
X-Proofpoint-GUID: sDhsc-Xp1hd14xM5dxZLLctcEDHZSr5Q
X-Authority-Analysis: v=2.4 cv=Vou2kO2n c=1 sm=1 tr=0 ts=6b240cb6 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=03ozwUkBphtHgyqjj1sw:22 a=VwQbUJbxAAAA:8 a=C4aaxh9kWjqH9WjTrtEA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX8Zpm5se42cEZ
 qAmi1D6+KUatam27sfQlonkIPCIRaVslrDrHuthNZzsIs8ElERrGXhcFj12SIsHfJdW+5uXMwIp
 +lALICcDhunAbXv0c4rLm0Y1eC3JXfQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

bio_integrity_map_user() can map at most BIO_MAX_VECS pages of user
integrity, which a large direct I/O can exceed with registered buffers
or multi-page bvecs. Limit each bio to the data whose integrity fits.

A capped bvec or dma-buf bio no longer consumes the whole iterator, and
bio_iov_vecs_to_alloc() returns 0 for those, so end the submission loop
on an empty iterator instead.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 20 ++++++++++++++++++++
 block/fops.c                  | 19 +++++++++++++++++--
 include/linux/bio-integrity.h |  8 ++++++++
 3 files changed, 45 insertions(+), 2 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 9ad5785aa02a4..25f9db9f884d4 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -565,6 +565,26 @@ static void bio_uio_meta_to_bip(struct bio *bio, str=
uct uio_meta *meta)
 	bip->app_tag =3D meta->app_tag;
 }
=20
+/*
+ * Largest data length whose metadata fits in what bio_integrity_map_use=
r()
+ * can map from the current position of @meta.
+ */
+unsigned int bio_integrity_max_map_bytes(struct block_device *bdev,
+		struct uio_meta *meta)
+{
+	struct blk_integrity *bi =3D blk_get_integrity(bdev->bd_disk);
+	unsigned int ms =3D bi ? READ_ONCE(bi->metadata_size) : 0;
+	size_t bytes;
+
+	if (!ms || !iter_is_ubuf(&meta->iter))
+		return BIO_MAX_SIZE;
+
+	bytes =3D min_t(size_t, BIO_MAX_VECS * PAGE_SIZE -
+			offset_in_page(meta->iter.ubuf + meta->iter.iov_offset),
+		      BLK_INTEGRITY_MAX_SIZE);
+	return min_t(u64, (u64)(bytes / ms) << bi->interval_exp, BIO_MAX_SIZE);
+}
+
 int bio_integrity_map_iter(struct bio *bio, struct uio_meta *meta)
 {
 	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
diff --git a/block/fops.c b/block/fops.c
index da7a7c54d9fd3..ca0830d2dd138 100644
--- a/block/fops.c
+++ b/block/fops.c
@@ -226,6 +226,8 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb,=
 struct iov_iter *iter,
 	blk_start_plug(&plug);
=20
 	for (;;) {
+		size_t shorted =3D 0;
+
 		bio->bi_iter.bi_sector =3D pos >> SECTOR_SHIFT;
 		bio->bi_write_hint =3D file_inode(iocb->ki_filp)->i_write_hint;
 		bio->bi_write_stream =3D iocb->ki_write_stream;
@@ -233,7 +235,20 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb=
, struct iov_iter *iter,
 		bio->bi_end_io =3D blkdev_bio_end_io;
 		bio->bi_ioprio =3D iocb->ki_ioprio;
=20
+		/* Cap the bio so its metadata can be mapped */
+		if (iocb->ki_flags & IOCB_HAS_METADATA) {
+			unsigned int align =3D max(bdev_dma_alignment(bdev) + 1,
+				bio_split_alignment(bio, bdev_limits(bdev)));
+			size_t len =3D round_down(bio_integrity_max_map_bytes(
+					bdev, iocb->private), align);
+
+			if (iov_iter_count(iter) > len) {
+				shorted =3D iov_iter_count(iter) - len;
+				iov_iter_truncate(iter, len);
+			}
+		}
 		ret =3D blkdev_iov_iter_get_pages(bio, iter, bdev);
+		iov_iter_reexpand(iter, iov_iter_count(iter) + shorted);
 		if (unlikely(ret)) {
 			bio_endio_status(bio, errno_to_blk_status(ret));
 			break;
@@ -270,11 +285,11 @@ static ssize_t __blkdev_direct_IO(struct kiocb *ioc=
b, struct iov_iter *iter,
 		dio->size +=3D bio->bi_iter.bi_size;
 		pos +=3D bio->bi_iter.bi_size;
=20
-		nr_pages =3D bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS);
-		if (!nr_pages) {
+		if (!iov_iter_count(iter)) {
 			submit_bio(bio);
 			break;
 		}
+		nr_pages =3D bio_iov_vecs_to_alloc(iter, BIO_MAX_VECS);
 		atomic_inc(&dio->ref);
 		submit_bio(bio);
 		bio =3D bio_alloc(bdev, nr_pages, opf, GFP_KERNEL);
diff --git a/include/linux/bio-integrity.h b/include/linux/bio-integrity.=
h
index 9d5b57a36dcfb..3e3c3eef8c07b 100644
--- a/include/linux/bio-integrity.h
+++ b/include/linux/bio-integrity.h
@@ -81,6 +81,8 @@ int bio_integrity_add_page(struct bio *bio, struct page=
 *page, unsigned int len,
 		unsigned int offset);
 int bio_integrity_map_user(struct bio *bio, struct iov_iter *iter);
 int bio_integrity_map_iter(struct bio *bio, struct uio_meta *meta);
+unsigned int bio_integrity_max_map_bytes(struct block_device *bdev,
+		struct uio_meta *meta);
 void bio_integrity_unmap_user(struct bio *bio);
 void bio_integrity_prep(struct bio *bio, unsigned int action);
 void bio_integrity_advance(struct bio *bio, unsigned int bytes_done);
@@ -104,6 +106,12 @@ static inline int bio_integrity_map_iter(struct bio =
*bio, struct uio_meta *meta)
 	return -EINVAL;
 }
=20
+static inline unsigned int bio_integrity_max_map_bytes(
+		struct block_device *bdev, struct uio_meta *meta)
+{
+	return BIO_MAX_SIZE;
+}
+
 static inline void bio_integrity_unmap_user(struct bio *bio)
 {
 }
--=20
2.52.1


