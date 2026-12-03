Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796324284;
	b=jYyHH4ogD6hPyEET5QZA28Ju40UKiK3HiNhyGbLrRt8c/kP470HiHX5+4EIHOSB2wSRY
	 eTjpogUpC+jpCbulHxejvHQczqCp+JoQxsai46EJXFNl/WZAdPSqqZEutmdjZmKV7Yyol
	 SdjI8WERJUl+wlqadvTcBiqz4QmvJBqAAMeq/nw1TMpukB2qKpheKS51dwfS6tWrvcA4k
	 RekiZyanxHz2EXfh7KYP6M1vExKAqbR2qUBonwMte2f/aRf7iMKRSObWoqUaionD7b3uE
	 omrzECu9xI10eBjgfKRcn+gMWf3XA+3QJsN8H7aqC+6d3kB/BM/YPBbk7ChdDkSx6OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796324284;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qyIXUTcc30PqwhFMmJVB72XtLHAYbeqjnPp+zMx8kJo=;
	b=xEif6lEJNQf2vizEnPeq43hXTxe8UVC0Ncoo6uoj48HOQkWu8QKzIy7kNJBnmUHzyUTM
	 3YacvdER3X8SQIo4mOPB5dW+hzd8VDK0DJBFuzXwzF1/i+tj1EZ8Ur7CEsx0I3WtJmY1l
	 ECwff2o6ZPD4JqkxPp88fXvA+utEzvBwALCKfgGOnkyI/nnPRlA6sgKdz53+ET+Oyp0yv
	 K7rCLQvcRd50s6jAYKQZFR3HzatRQVJRloqNtvB6vE2c+oKavmfLYlwuTBhrQp3aIkZ/q
	 2N8pp7Ma5IYIf19K2Fw9/y2KEgnVv/X1aiGBYWCAR807uK6b2K06xiPE1+BbIEKM+jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SC/77Cd0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E04606A32D;
	Thu,  3 Dec 2026 18:58:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC/77Cd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A191F000C1;
	Thu,  3 Dec 2026 18:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796324284;
	bh=qyIXUTcc30PqwhFMmJVB72XtLHAYbeqjnPp+zMx8kJo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=SC/77Cd0YCWPbNdNdewi3knnhp0z7kln4Y46yolc+1s6cCH9K+VD44Oi7sZTxvFu4
	 YFyINNt+QmkoFrj4Ry2Abw/yuNZpjfLLmRoqg4/Hc1rs2LEnpxtPqYluMgoICSAivm
	 KxnlS0NCx4u3gClJSc4zynohmqMdCcNduIzGzoTGHWaO1Vp3FFDbo38p9xpt+ffNhX
	 Uai1LBM7Qr8BEpBGqBc+j9WI5k2ntR4K2SXoYTh9cvcHjk+BuMtlsGlsgbvadX2Zu1
	 Yk39LcYmmhw0fzCu5sgwB1nQlTt0ONDytdjxqkOfkH/7rv4YQ1oKcWFfG8Tcf+4MgJ
	 A4zBRbuGggIHQ==
From: Daniel Gomez <da.gomez@kernel.org>
Date: Thu, 03 Dec 2026 19:56:21 +0100
Subject: [PATCH 2/2] nvme: enable multiple atomicity mode
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-nvme-mam-v1-2-edad0281b1f7@samsung.com>
References: <20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com>
In-Reply-To: <20261203-nvme-mam-v1-0-edad0281b1f7@samsung.com>
To: Jens Axboe <axboe@kernel.dk>, Keith Busch <kbusch@kernel.org>, 
 Christoph Hellwig <hch@lst.de>, Sagi Grimberg <sagi@grimberg.me>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-nvme@lists.infradead.org, Andres Freund <andres@anarazel.de>, 
 Pankaj Raghav <pankaj.raghav@linux.dev>, 
 Arthur Simchaev <arthur.simchaev@sandisk.com>, 
 Daniel Gomez <da.gomez@kernel.org>, GOST <gost.dev@samsung.com>, 
 Daniel Gomez <da.gomez@samsung.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796324276; l=6434;
 i=da.gomez@samsung.com; s=20240621; h=from:subject:message-id;
 bh=eA3/gE6dAF4oFe0tQN63rHrFMjkcipELAK+WmtavLYI=;
 b=QvL+eK4+xMRgtyeRC73uCAJWJo3wvpGLyHm6KxuR7KIRRfEeiPDv0AkzOzWgpwY7J7wdipmO+
 okVy7ORY1kFD4K93n7AUAfnUq9RPbbBT3Tbp5CrhO2GfJMtuCG0vfuF
X-Developer-Key: i=da.gomez@samsung.com; a=ed25519;
 pk=BqYk31UHkmv0WZShES6pIZcdmPPGay5LbzifAdZ2Ia4=

From: Daniel Gomez <da.gomez@samsung.com>

Add support for Multiple Atomicity Mode (MAM), a superset of Single
Atomicity Mode (SAM) where the controller divides a write command that
crosses the atomic boundaries into per-window atomic writes. Honoring
the mode lets contiguous atomic writes merge past the atomic unit
limits.

Set BLK_FEAT_ATOMIC_WRITE_MULTI when the namespace reports MAM (bit 6 of
NSFEAT) and its atomic parameters are compliant (as per NVM Command Set
specification since revision 1.1, section 2.1.4.5); otherwise warn and
fall back to SAM. Derive the flag again on every scan.

Set it on the multipath head too. Requests merge on a path's queue, but
the head is the disk users see, and stacking the limits does not carry
the flag.

A merged request may exceed the atomic unit and cross boundaries, so
validate each of its bios and not the request as a whole.

While here, rewrite the comment of nvme_valid_atomic_write() to cover
both modes, and correct the SAM description.

Signed-off-by: Daniel Gomez <da.gomez@samsung.com>
---
 drivers/nvme/host/core.c | 74 ++++++++++++++++++++++++++++++++++++++++--------
 include/linux/nvme.h     |  1 +
 2 files changed, 63 insertions(+), 12 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4a..89e3e2dcc29f6 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -983,27 +983,21 @@ static inline blk_status_t nvme_setup_write_zeroes(struct nvme_ns *ns,
 	return BLK_STS_OK;
 }
 
-/*
- * NVMe does not support a dedicated command to issue an atomic write. A write
- * which does adhere to the device atomic limits will silently be executed
- * non-atomically. The request issuer should ensure that the write is within
- * the queue atomic writes limits, but just validate this in case it is not.
- */
-static bool nvme_valid_atomic_write(struct request *req)
+static bool nvme_atomic_write_fits(struct request_queue *q, sector_t sector,
+				   unsigned int bytes)
 {
-	struct request_queue *q = req->q;
 	u32 boundary_bytes = queue_atomic_write_boundary_bytes(q);
 
-	if (blk_rq_bytes(req) > queue_atomic_write_unit_max_bytes(q))
+	if (bytes > queue_atomic_write_unit_max_bytes(q))
 		return false;
 
 	if (boundary_bytes) {
 		u64 mask = boundary_bytes - 1, imask = ~mask;
-		u64 start = blk_rq_pos(req) << SECTOR_SHIFT;
-		u64 end = start + blk_rq_bytes(req) - 1;
+		u64 start = sector << SECTOR_SHIFT;
+		u64 end = start + bytes - 1;
 
 		/* If greater then must be crossing a boundary */
-		if (blk_rq_bytes(req) > boundary_bytes)
+		if (bytes > boundary_bytes)
 			return false;
 
 		if ((start & imask) != (end & imask))
@@ -1013,6 +1007,36 @@ static bool nvme_valid_atomic_write(struct request *req)
 	return true;
 }
 
+/*
+ * NVMe has two atomicity modes, Single (SAM) and Multiple (MAM), and neither
+ * has a dedicated command to issue an atomic write. In SAM, a write which does
+ * not adhere to the device atomic limits will silently be executed
+ * non-atomically. In MAM, such a write is executed atomically within each
+ * atomic boundary window, but not as a whole. The request issuer should ensure
+ * that the write is within the queue atomic writes limits, but just validate
+ * this in case it is not.
+ *
+ * In MAM a request may carry several merged atomic writes, one per bio. Such
+ * a request may exceed the limits as a whole, so validate each bio instead.
+ */
+static bool nvme_valid_atomic_write(struct request *req)
+{
+	struct request_queue *q = req->q;
+	struct bio *bio;
+
+	if (!(q->limits.features & BLK_FEAT_ATOMIC_WRITE_MULTI))
+		return nvme_atomic_write_fits(q, blk_rq_pos(req),
+					      blk_rq_bytes(req));
+
+	__rq_for_each_bio(bio, req) {
+		if (!nvme_atomic_write_fits(q, bio->bi_iter.bi_sector,
+					    bio->bi_iter.bi_size))
+			return false;
+	}
+
+	return true;
+}
+
 static inline blk_status_t nvme_setup_rw(struct nvme_ns *ns,
 		struct request *req, struct nvme_command *cmnd,
 		enum nvme_opcode op)
@@ -2039,12 +2063,24 @@ static void nvme_configure_metadata(struct nvme_ctrl *ctrl,
 	}
 }
 
+/*
+ * NVM Command Set specification, section 2.1.4.5, since revision 1.1: a
+ * namespace in Multiple Atomicity Mode that reports its own atomic parameters
+ * set these four alike.
+ */
+static bool nvme_mam_compliant(struct nvme_id_ns *id)
+{
+	return id->nabsn == id->nawun && id->nawun == id->nabspf &&
+	       id->nabspf == id->nawupf;
+}
 
 static u32 nvme_configure_atomic_write(struct nvme_ns *ns,
 		struct nvme_id_ns *id, struct queue_limits *lim, u32 bs)
 {
 	u32 atomic_bs, boundary = 0;
 
+	lim->features &= ~BLK_FEAT_ATOMIC_WRITE_MULTI;
+
 	/*
 	 * We do not support an offset for the atomic boundaries.
 	 */
@@ -2058,6 +2094,18 @@ static u32 nvme_configure_atomic_write(struct nvme_ns *ns,
 		atomic_bs = (1 + le16_to_cpu(id->nawupf)) * bs;
 		if (id->nabspf)
 			boundary = (le16_to_cpu(id->nabspf) + 1) * bs;
+
+		if (id->nsfeat & NVME_NS_FEAT_MAM) {
+			if (nvme_mam_compliant(id))
+				lim->features |= BLK_FEAT_ATOMIC_WRITE_MULTI;
+			else
+				dev_warn(ns->ctrl->device,
+					 "nsid %u: inconsistent MAM parameters, ignoring (NABSN %u NAWUN %u NABSPF %u NAWUPF %u)\n",
+					 ns->head->ns_id, le16_to_cpu(id->nabsn),
+					 le16_to_cpu(id->nawun),
+					 le16_to_cpu(id->nabspf),
+					 le16_to_cpu(id->nawupf));
+		}
 	} else {
 		if (ns->ctrl->awupf)
 			dev_info_once(ns->ctrl->device,
@@ -2607,6 +2655,8 @@ static int nvme_update_ns_info(struct nvme_ns *ns, struct nvme_ns_info *info)
 		lim.physical_block_size = ns_lim->physical_block_size;
 		lim.io_min = ns_lim->io_min;
 		lim.io_opt = ns_lim->io_opt;
+		lim.features &= ~BLK_FEAT_ATOMIC_WRITE_MULTI;
+		lim.features |= ns_lim->features & BLK_FEAT_ATOMIC_WRITE_MULTI;
 		queue_limits_stack_bdev(&lim, ns->disk->part0, 0,
 					ns->head->disk->disk_name);
 		if (lim.features & BLK_FEAT_ZONED)
diff --git a/include/linux/nvme.h b/include/linux/nvme.h
index 6248711784b37..9be049d3d6100 100644
--- a/include/linux/nvme.h
+++ b/include/linux/nvme.h
@@ -602,6 +602,7 @@ enum {
 	NVME_NS_FEAT_OPTPERF_MASK = 0x1,
 	/* Since version 2.1, OPTPERF is bits 4 and 5 of NSFEAT */
 	NVME_NS_FEAT_OPTPERF_MASK_2_1 = 0x3,
+	NVME_NS_FEAT_MAM	= 1 << 6,
 	NVME_NS_ATTR_RO		= 1 << 0,
 	NVME_NS_FLBAS_LBA_MASK	= 0xf,
 	NVME_NS_FLBAS_LBA_UMASK	= 0x60,

-- 
2.56.1

