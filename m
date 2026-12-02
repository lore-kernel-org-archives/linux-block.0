Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204336;
	b=FzndruPI/9vyD9Pm2iSk8AExxcjZn3XAAI0VmxweJTRJbT1097DwqkjsbEz0HCNZnqtH
	 5b9kXTIAVrs9W2oUhWZ3FmkzNyDfbbEA430w0Q4QIACprazI4MhsplaarovRBnojj3MRr
	 04qxzGKxvhw9nhgbsS1McqSFL/axwYEmblLRhVfTTfSVZkmuwWg3jTHjCqcY4PBselDET
	 erYDh0dPALCkCJyUip2yL+GiMfrNXkIwksnloA90X8hEX2MVEAFqIsSh3Th3jomPAZ/IJ
	 i+mdiZ/pj3mmFyDHj52/472OcetqfAxit1QgBZLdW5lNu9l9R4EbFJegfSI2hYt0H7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204336;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=RX6gZwAyzWep2tkOMrXuvjDk9uYDoc0LAb4A20b4nBs=;
	b=HDzbdZvBmGZq0diyBK7fVTUACzh7aXaYhAb45Ls+LnbZpv7pnZhunvHBcg9H4Ilz9m5R
	 2GzswaCSROqSLgJr78BKlFcZYBBJzy3ecU/pklyrLURHuHwljD9eMkt+LO8vU0rE0UsKN
	 HewKj4IkY0ZE06pnAdkph4r2KT3IkJiKuvQEybZDDlHtiL5U9IzpyEFxGlGDaemrcfJX7
	 5JNd7E+XCfyKCa+oAQrmXXd6mBG0MVeJHAZydSKs2TuQHYiTZifAJ+jnzSl3h707cEt5L
	 Ab0Vw7tWagMpkoAH/Rzm0sw7XVdjg00NRcWR0JUwUjGDB+pS1cITL7RjIDGM864bJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="GJIvPi/s";
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE876606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 09:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE876606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=GJIvPi/s
Received: from epcas5p2.samsung.com (unknown [182.195.41.40])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261202093854epoutp046ed3a97b925d548879828ad1ffe32adc~tZlM7ZJ-c0331603316epoutp04g
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 09:38:54 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261202093854epoutp046ed3a97b925d548879828ad1ffe32adc~tZlM7ZJ-c0331603316epoutp04g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796204334;
	bh=RX6gZwAyzWep2tkOMrXuvjDk9uYDoc0LAb4A20b4nBs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=GJIvPi/slgR8vPptFkNcpr4/3AevNf1eVr6w7wwNb+DDOZ1ntc8AzyHnpYJbB/Iig
	 m+Aw0a+IdroBuMG4/eWG7XVRBTuY6kA0gjKzV9lWlPafTNkukhfD1mHV9Ic+705tcp
	 CSpQq5FFVu075ZDDpQfte+csaLQvRdWGSif2fz6o=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261202093853epcas5p2125a09c63d415784798679b5cf7e549d~tZlMRC4Li0901609016epcas5p2z;
	Wed,  2 Dec 2026 09:38:53 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.94]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jfXl02J4Dz6B9m5; Wed,  2 Dec
	2026 09:38:52 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261202085212epcas5p229c6bbe3f4fd731e1a5a6da734437340~tY8b4giCN0415104151epcas5p2m;
	Wed,  2 Dec 2026 08:52:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202085211epsmtip17628b71193f2dc64daab28268dfb1cb6~tY8amfUqU1505315053epsmtip1E;
	Wed,  2 Dec 2026 08:52:11 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: axboe@kernel.dk, asml.silence@gmail.com, kbusch@kernel.org, hch@lst.de,
	sagi@grimberg.me
Cc: io-uring@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-block@vger.kernel.org, joshi.k@samsung.com, anuj20.g@samsung.com
Subject: [PATCH v5 4/4] nvme: support dma-buf registered buffers for
 passthrough
Date: Wed,  2 Dec 2026 14:21:06 +0530
Message-Id: <20261202085106.2566419-5-anuj20.g@samsung.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261202085106.2566419-1-anuj20.g@samsung.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261202085212epcas5p229c6bbe3f4fd731e1a5a6da734437340
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261202085212epcas5p229c6bbe3f4fd731e1a5a6da734437340
References: <20261202085106.2566419-1-anuj20.g@samsung.com>
	<CGME20261202085212epcas5p229c6bbe3f4fd731e1a5a6da734437340@epcas5p2.samsung.com>

Allow registering a dma-buf against an NVMe namespace character device
and using it as the data buffer of fixed uring_cmd passthrough I/O,
by importing fixed buffers with io_uring_cmd_import_fixed_dmabuf().
Complete through io_uring_cmd_hw_done(), so the dma-buf map is released
at hardware completion.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
---
 drivers/nvme/host/core.c  | 16 ++++++++++++++++
 drivers/nvme/host/ioctl.c |  4 ++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index f43582e5f6c4..f12cea7cbc8a 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -8,6 +8,7 @@
 #include <linux/blkdev.h>
 #include <linux/blk-mq.h>
 #include <linux/blk-integrity.h>
+#include <linux/dma-buf-io.h>
 #include <linux/compat.h>
 #include <linux/delay.h>
 #include <linux/errno.h>
@@ -4028,6 +4029,20 @@ static int nvme_ns_chr_release(struct inode *inode, struct file *file)
 	return 0;
 }
 
+static int nvme_ns_chr_init_dma_buf_io_ctx(struct file *file,
+					   struct dma_buf_io_ctx *ctx)
+{
+	struct nvme_ns *ns =
+		container_of(file_inode(file)->i_cdev, struct nvme_ns, cdev);
+	struct nvme_ctrl *ctrl = ns->ctrl;
+
+	if (ctx->dmabuf->size > UINT_MAX)
+		return -EINVAL;
+	if (!ctrl->ops->init_dma_buf_io_ctx)
+		return -EOPNOTSUPP;
+	return ctrl->ops->init_dma_buf_io_ctx(ctrl, ctx);
+}
+
 static const struct file_operations nvme_ns_chr_fops = {
 	.owner		= THIS_MODULE,
 	.open		= nvme_ns_chr_open,
@@ -4036,6 +4051,7 @@ static const struct file_operations nvme_ns_chr_fops = {
 	.compat_ioctl	= compat_ptr_ioctl,
 	.uring_cmd	= nvme_ns_chr_uring_cmd,
 	.uring_cmd_iopoll = nvme_ns_chr_uring_cmd_iopoll,
+	.init_dma_buf_io_ctx = nvme_ns_chr_init_dma_buf_io_ctx,
 };
 
 static void nvme_add_ns_cdev(struct nvme_ns *ns)
diff --git a/drivers/nvme/host/ioctl.c b/drivers/nvme/host/ioctl.c
index a87c9ca9d06c..ffb24b34ce1e 100644
--- a/drivers/nvme/host/ioctl.c
+++ b/drivers/nvme/host/ioctl.c
@@ -472,7 +472,7 @@ static enum rq_end_io_ret nvme_uring_cmd_end_io(struct request *req,
 			blk_rq_unmap_user(pdu->bio);
 		__io_uring_cmd_done(ioucmd, 0);
 	} else {
-		io_uring_cmd_do_in_task_lazy(ioucmd, nvme_uring_task_cb);
+		io_uring_cmd_hw_done(ioucmd, nvme_uring_task_cb);
 	}
 	return RQ_END_IO_FREE;
 }
@@ -532,7 +532,7 @@ static int nvme_uring_cmd_io(struct nvme_ctrl *ctrl, struct nvme_ns *ns,
 					u64_to_user_ptr(d.addr), d.data_len,
 					ddir, &iter, issue_flags);
 		else
-			ret = io_uring_cmd_import_fixed(d.addr, d.data_len,
+			ret = io_uring_cmd_import_fixed_dmabuf(d.addr, d.data_len,
 					ddir, &iter, ioucmd, issue_flags);
 		if (ret < 0)
 			return ret;
-- 
2.25.1

