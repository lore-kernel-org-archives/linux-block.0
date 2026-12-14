Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=67.231.153.30
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797274363;
	b=pwFdVm3kCwdl1AezfioQjLMYjuW85tbmmXu03mwUs/TkTJGAnpfH0qWJmjJDvffapl6v
	 umVmcYq9C5oxk0RQOM63nJIzPtSoXghskFouWgWwwMEkO7d8Itz9KldoiKr18Z1oLUnDX
	 d1qPchWeWiswOTd79yplHqtbQGNdo8TGmFLSGlnwFhdqY6BxWGz+I/WMEfoZVpUIWYGmt
	 3niwqHNjwujcSs2aWrCdDlmtIesJz7EPrlexUVgRhFpC4IVhc0QlmkFol7zQ0gVNEy1wC
	 FZ6y2XQyW5DsAwIGso+xylQjH5BcJ4tkBWtUmOgecFXGUSwKI6ml+2T8KmabmxhnneA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797274363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-ThriftRelayHost:Received:From:To:CC:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version;
	bh=7+5vTgqh3OdnWQkCIVGQeeghp1Cx0pv0R3i1PFqEZ5I=;
	b=0tybIlg9G/6DG+NdVX1sOezdjjo6J7KvIhSquC6KUidS+zJBAzrhssV4hV947cGZ0/IQ
	 oDm0DPsjaH/HFx3CcWCYXGD96iZ+FxjsTxcgwKxfhxIXYCxM6B+s0i6LXkUnwL5M3Th3a
	 z/VYuHaZ8nJ/QvPHerRECNhgYARya0VHoVl3iLOyjNM61nrvsSpNW3iTgfcrrNyNs7eYe
	 EPyaK6J7XJS0xqZHFxJBrW8XZySIl4gS2BOAAlrLPmUTzv6rSsu0Py50QDiHJyNjgzMoK
	 kKybfMvTetv2z6cGk4nVk5dljq3cru6awJWGJuBDOCtBzYD8iMnK1cwH9zqrh3C/u1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ECGADXTG;
	arc=none smtp.remote-ip=67.231.153.30
Received: from mx0a-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6039A606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:52:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6039A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ECGADXTG
Received: from pps.filterd (m0089730.ppops.net [127.0.0.1])
	by m0089730.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAO2e2027367
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:52:41 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=7+5vTgqh3OdnWQkCIVGQeeghp1Cx0pv0R3i1P
	FqEZ5I=; b=ECGADXTGmrI+jN9v/fveYXZNShQB6nlQlhBX+WHjkJMqmPUTKYCI0
	vniIzoGvL4Hb26UHJYHsQjzJYU1gFiLfCJC3R8yTE5lqxbXYQEhUxRFAetwizEMH
	OsZekLyxbkSRernPLK3U6EUfONmHeWdzMMyPf7MsOUBvy5sGQoeOuPR/TCyW+RXS
	cc4NXoQF+3TYakA9rbv6AHeXI3zRN5e2HSGrejwnhvRyhn1K27tHn5r0JXj4SVyX
	AdXTMaWhiar5H8USVkpIF0QTC+2hI3irjQRC3bok7etY+CTeb6/czsrL7QpPO+hk
	CYUtpX/0ydyJSopEfCPz89z0zsdVLsDsg==
Received: from mail.thefacebook.com ([163.114.134.16])
	by m0089730.ppops.net (PPS) with ESMTPS id 4jh2msbe4g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128 verify=NOT)
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 10:52:41 -0800 (PST)
Received: from twshared116698.16.frc2.facebook.com (2620:10d:c085:108::4) by
 mail.thefacebook.com (2620:10d:c08b:78::c78f) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.57; Mon, 14 Dec 2026 18:52:39 +0000
X-ThriftRelayHost: devbig197.nha3.facebook.com
Received: by devbig197.nha3.facebook.com (Postfix, from userid 544533)
	id 2795830AC4421; Mon, 14 Dec 2026 09:52:07 -0800 (PST)
From: Keith Busch <kbusch@meta.com>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
CC: <linux-nvme@lists.infradead.org>, <hch@lst.de>, <mkp@kernel.org>,
        <joshi.k@samsung.com>, <anuj20.g@samsung.com>,
        Keith Busch
	<kbusch@kernel.org>
Subject: [PATCH 09/11] block: cap direct I/O bios to the mappable integrity size
Date: Mon, 14 Dec 2026 09:51:50 -0800
Message-ID: <20261214175152.2978421-10-kbusch@meta.com>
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
X-Authority-Analysis: v=2.4 cv=GuPXaU1C c=1 sm=1 tr=0 ts=6b203af9 cx=c_pps
 a=CB4LiSf2rd0gKozIdrpkBw==:117 a=CB4LiSf2rd0gKozIdrpkBw==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22
 a=855S8uPTkML1Oy45N9_h:22 a=VwQbUJbxAAAA:8 a=C4aaxh9kWjqH9WjTrtEA:9
X-Proofpoint-GUID: 8bDDHon74ECYYzrYrz5zTqXcfVCEcXTn
X-Proofpoint-ORIG-GUID: 8bDDHon74ECYYzrYrz5zTqXcfVCEcXTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA3NCBTYWx0ZWRfXz0kD2IPs1Ut1
 4yH8Jgn5+hxgXZd/wmZ6LZTzQu9bmwLyJcvcxuCFqSBuEoyH7DQ58TG1g7OHOAIDgxKk1Cd9A3+
 ajdHbWm8QP91x+G6idPGGf0oFROzN9o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA3NCBTYWx0ZWRfX8Ieg7ZhjOblC
 pXvZcjIMsEIeuY4jOOrm++OHtHSCLB5/a+b08fVk0/sqNZ336lNzt4NDZPveZUvpHavx4+9Wh+R
 9hPLPK6he0j7T8KzzEWVCcrLiOtF8PAJWLimC5d9PgJgp4Tdevhjo2mILl6k6XSbEGO++jupDhQ
 GRfwMntUatRp/Y9koJwR7e1z+YVZnC6vBa7Cy+hsk+1KUYuzZD/ktPjPp/gk3IC8HpMyWj/Me6d
 LIsqNARF10RJpzCBOBqcj4iPpt0a5qwTp2rzSL4MxySw+E13KFIC04fxq2vTQSCDYPCJ4Fx31Md
 n3P23qvpTlNnMZD40YLFP7630N6s26efnsZptCbWkqT+57v/U/+DJbICZMmSt0YEWa76hHqqeeZ
 etq1iz1NPdIfpqLvQoYMFDAp2ySHvqqHSpvB49sFqFUrhYjtS0DjOX3Sca1h++ckBwX1J47Fjn8
 rlN0BMAOF335/X39V0Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01

From: Keith Busch <kbusch@kernel.org>

bio_integrity_map_user() can map at most BIO_MAX_VECS pages of user
integrity, which a large direct I/O can exceed with registered buffers
or multi-page bvecs. Limit each bio to the data whose integrity fits.

A capped bvec or dma-buf bio no longer consumes the whole iterator, and
bio_iov_vecs_to_alloc() returns 0 for those, so end the submission loop
on an empty iterator instead.

Signed-off-by: Keith Busch <kbusch@kernel.org>
---
 block/bio-integrity.c         | 19 +++++++++++++++++++
 block/fops.c                  | 18 ++++++++++++++++--
 include/linux/bio-integrity.h |  8 ++++++++
 3 files changed, 43 insertions(+), 2 deletions(-)

diff --git a/block/bio-integrity.c b/block/bio-integrity.c
index 20410b9176af9..d42ce58fbd13b 100644
--- a/block/bio-integrity.c
+++ b/block/bio-integrity.c
@@ -551,6 +551,25 @@ static void bio_uio_meta_to_bip(struct bio *bio, str=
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
+	size_t bytes;
+
+	if (!bi || !bi->metadata_size || !iter_is_ubuf(&meta->iter))
+		return BIO_MAX_SIZE;
+
+	bytes =3D BIO_MAX_VECS * PAGE_SIZE -
+		offset_in_page(meta->iter.ubuf + meta->iter.iov_offset);
+	return min_t(u64, (u64)(bytes / bi->metadata_size) << bi->interval_exp,
+		     BIO_MAX_SIZE);
+}
+
 int bio_integrity_map_iter(struct bio *bio, struct uio_meta *meta)
 {
 	struct blk_integrity *bi =3D blk_get_integrity(bio->bi_bdev->bd_disk);
diff --git a/block/fops.c b/block/fops.c
index da7a7c54d9fd3..9ac63fe95e2ab 100644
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
@@ -233,7 +235,19 @@ static ssize_t __blkdev_direct_IO(struct kiocb *iocb=
, struct iov_iter *iter,
 		bio->bi_end_io =3D blkdev_bio_end_io;
 		bio->bi_ioprio =3D iocb->ki_ioprio;
=20
+		/* Cap the bio so its metadata can be mapped */
+		if (iocb->ki_flags & IOCB_HAS_METADATA) {
+			size_t len =3D round_down(bio_integrity_max_map_bytes(
+					bdev, iocb->private),
+					bdev_logical_block_size(bdev));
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
@@ -270,11 +284,11 @@ static ssize_t __blkdev_direct_IO(struct kiocb *ioc=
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
index 9d5b57a36dcfb..49dfbbeceeccf 100644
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
+static inline unsigned int bio_integrity_max_map_bytes(struct block_devi=
ce *bdev,
+		struct uio_meta *meta)
+{
+	return BIO_MAX_SIZE;
+}
+
 static inline void bio_integrity_unmap_user(struct bio *bio)
 {
 }
--=20
2.52.1


