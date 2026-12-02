Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204332;
	b=KgFv659J3dteU467Pcvsma9aTFwRVGH135gDGqbZiecAMB3mnwgxRok0JKKz0KZ94JNE
	 x8J1E9TkuDFcV7ZEjkTbdul4UbH7at7EyLv00HkzqIXYj/OdRQPbzNZpbxh4M/CrKB7YD
	 bongKyWIB2oZEYG1HF4ieMjTcWCuVm2+kXQZUQNfsjMtIIe93hyEZshhqZpa9k4I9WVEr
	 RRLLfUoXJu/5budEabUkuZgfd23E/HUfU1EatsqigybaQnSKmCVEn0vXw+bOaCHl5fR2h
	 L1atQOvkeR/PWagrp9F2ukFA4CxN3vmc40FByNSsyu/tWjWFTQ2taBSPyBM+ljWzT7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204332;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=vQ6g/yw0tN8B0KeEG8yj4lhr9oeXELc9KDtuy2wVjcM=;
	b=qoB9ZruwSHN78eWPdffONj8lysJWNv7we4VWvExpZbp7GOKyNSsKoa2oQUoO1ulLeZxx
	 +ePr+NMnzND/jESZDYlkLPQPtkckGdCz2CY3//y/ko9FZ4s/NPWoaEL6+osYi1GIjDdqF
	 TTEh/MMtaXCiYISxDY19KvcF8n3CP7mJg50sDV2E1ghWPpXMfxjfo+xOWXqvMgpUASo+r
	 rEzGObf91/wklnhkJ2ihpwbTj//cW0KJavrfH7JBAgDcUbIv+0nVhLh2f+w2cb9O2lFSz
	 n3Yu8PF386NLplMgP1gvVl9iQSYn/8PyzEUqjiceMQ9JWJeDc1UtAhFfopMgcFU6zig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=SwZSSdk5;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD6C606A323
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 09:38:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD6C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=SwZSSdk5
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261202093849epoutp02b9cda374a9a450855048b7d14097bfff~tZlI3Ov8a2706627066epoutp02_
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 09:38:49 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261202093849epoutp02b9cda374a9a450855048b7d14097bfff~tZlI3Ov8a2706627066epoutp02_
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796204329;
	bh=vQ6g/yw0tN8B0KeEG8yj4lhr9oeXELc9KDtuy2wVjcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=SwZSSdk5yu7KC+3+JgCZGwNlviQU9gANAaJpu+tsGNRTC+/inHeoalmp098e/S3g3
	 iBKbpQact7ZcfElUOPaWGxl8ggtrDfuqrN1/YJ3HnXogl2BWX9AAm5zwZn7AP0QXSK
	 5sm6mXJbwrcogQyn36SFU1HGbL3IbALfHoMh8fHc=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261202093848epcas5p138f8c13065b93af88f2266b71b4798a6~tZlH2EwnF0193001930epcas5p1a;
	Wed,  2 Dec 2026 09:38:48 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.90]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jfXkv67qKz3hhT7; Wed,  2 Dec
	2026 09:38:47 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261202085209epcas5p428a2eed4141937ce840bb3844674eb8f~tY8ZMax221174811748epcas5p4x;
	Wed,  2 Dec 2026 08:52:09 +0000 (GMT)
Received: from localhost.localdomain (unknown [107.99.41.245]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261202085207epsmtip1a336e76d4f645965bb32aaed036b5fa5~tY8Xj4xVq1505015050epsmtip1K;
	Wed,  2 Dec 2026 08:52:07 +0000 (GMT)
From: Anuj Gupta <anuj20.g@samsung.com>
To: axboe@kernel.dk, asml.silence@gmail.com, kbusch@kernel.org, hch@lst.de,
	sagi@grimberg.me
Cc: io-uring@vger.kernel.org, linux-nvme@lists.infradead.org,
	linux-block@vger.kernel.org, joshi.k@samsung.com, anuj20.g@samsung.com
Subject: [PATCH v5 2/4] io_uring/uring_cmd: support dma-buf registered
 buffers
Date: Wed,  2 Dec 2026 14:21:04 +0530
Message-Id: <20261202085106.2566419-3-anuj20.g@samsung.com>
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
X-CMS-MailID: 20261202085209epcas5p428a2eed4141937ce840bb3844674eb8f
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
cpgsPolicy: CPGSC10-542,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261202085209epcas5p428a2eed4141937ce840bb3844674eb8f
References: <20261202085106.2566419-1-anuj20.g@samsung.com>
	<CGME20261202085209epcas5p428a2eed4141937ce840bb3844674eb8f@epcas5p4.samsung.com>

Add io_uring_cmd_import_fixed_dmabuf(), which works like
io_uring_cmd_import_fixed() but also accepts dma-buf registered buffers
and attaches the current map on import. Drivers opt in to dma-buf by
calling it; io_uring_cmd_import_fixed() keeps refusing dma-buf.

The map has to be dropped at hardware completion rather than from
task_work. Add io_uring_cmd_hw_done() for drivers to call from end_io,
which drops the map and queues task_work, and warn if task_work is
queued with a map still attached.

Signed-off-by: Anuj Gupta <anuj20.g@samsung.com>
---
 include/linux/io_uring/cmd.h | 18 ++++++++++++++++
 io_uring/uring_cmd.c         | 42 ++++++++++++++++++++++++++++++++++++
 2 files changed, 60 insertions(+)

diff --git a/include/linux/io_uring/cmd.h b/include/linux/io_uring/cmd.h
index e18d4af62e1a..7d2260e073e3 100644
--- a/include/linux/io_uring/cmd.h
+++ b/include/linux/io_uring/cmd.h
@@ -65,6 +65,10 @@ int io_uring_cmd_import_fixed(u64 ubuf, unsigned long len, int rw,
 			      struct iov_iter *iter,
 			      struct io_uring_cmd *ioucmd,
 			      unsigned int issue_flags);
+int io_uring_cmd_import_fixed_dmabuf(u64 ubuf, unsigned long len, int rw,
+				     struct iov_iter *iter,
+				     struct io_uring_cmd *ioucmd,
+				     unsigned int issue_flags);
 int io_uring_cmd_import_fixed_vec(struct io_uring_cmd *ioucmd,
 				  const struct iovec __user *uvec,
 				  size_t uvec_segs,
@@ -85,6 +89,8 @@ void __io_uring_cmd_done(struct io_uring_cmd *, unsigned issue_flags);
 void __io_uring_cmd_do_in_task(struct io_uring_cmd *ioucmd,
 			    io_req_tw_func_t task_work_cb,
 			    unsigned flags);
+void io_uring_cmd_hw_done(struct io_uring_cmd *ioucmd,
+			  io_req_tw_func_t task_work_cb);
 
 /*
  * Note: the caller should never hard code @issue_flags and only use the
@@ -128,6 +134,14 @@ io_uring_cmd_import_fixed(u64 ubuf, unsigned long len, int rw,
 {
 	return -EOPNOTSUPP;
 }
+static inline int
+io_uring_cmd_import_fixed_dmabuf(u64 ubuf, unsigned long len, int rw,
+				 struct iov_iter *iter,
+				 struct io_uring_cmd *ioucmd,
+				 unsigned int issue_flags)
+{
+	return -EOPNOTSUPP;
+}
 static inline int io_uring_cmd_import_fixed_vec(struct io_uring_cmd *ioucmd,
 						const struct iovec __user *uvec,
 						size_t uvec_segs,
@@ -144,6 +158,10 @@ static inline void __io_uring_cmd_do_in_task(struct io_uring_cmd *ioucmd,
 			    io_req_tw_func_t task_work_cb, unsigned flags)
 {
 }
+static inline void io_uring_cmd_hw_done(struct io_uring_cmd *ioucmd,
+					io_req_tw_func_t task_work_cb)
+{
+}
 static inline void io_uring_cmd_mark_cancelable(struct io_uring_cmd *cmd,
 		unsigned int issue_flags)
 {
diff --git a/io_uring/uring_cmd.c b/io_uring/uring_cmd.c
index cdf499f2c343..384b62c43af8 100644
--- a/io_uring/uring_cmd.c
+++ b/io_uring/uring_cmd.c
@@ -10,6 +10,7 @@
 
 #include "io_uring.h"
 #include "alloc_cache.h"
+#include "dma-buf.h"
 #include "rsrc.h"
 #include "kbuf.h"
 #include "uring_cmd.h"
@@ -28,6 +29,7 @@ static void io_req_uring_cleanup(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_uring_cmd *ioucmd = io_kiocb_to_cmd(req, struct io_uring_cmd);
 	struct io_async_cmd *ac = req->async_data;
 
+	io_detach_dmabuf_map(req);
 	if (issue_flags & IO_URING_F_UNLOCKED)
 		return;
 
@@ -132,12 +134,26 @@ void __io_uring_cmd_do_in_task(struct io_uring_cmd *ioucmd,
 
 	if (WARN_ON_ONCE(req->flags & REQ_F_APOLL_MULTISHOT))
 		return;
+	/* the dma-buf map must be dropped first, see io_uring_cmd_hw_done() */
+	WARN_ON_ONCE(req->dmabuf_map);
 
 	req->io_task_work.func = task_work_cb;
 	__io_req_task_work_add(req, flags);
 }
 EXPORT_SYMBOL_GPL(__io_uring_cmd_do_in_task);
 
+/*
+ * Queue completion in task context after dropping references that must be
+ * released at hardware completion rather than from task_work.
+ */
+void io_uring_cmd_hw_done(struct io_uring_cmd *ioucmd,
+			  io_req_tw_func_t task_work_cb)
+{
+	io_detach_dmabuf_map(cmd_to_io_kiocb(ioucmd));
+	__io_uring_cmd_do_in_task(ioucmd, task_work_cb, IOU_F_TWQ_LAZY_WAKE);
+}
+EXPORT_SYMBOL_GPL(io_uring_cmd_hw_done);
+
 /*
  * Called by consumers of io_uring_cmd, if they originally returned
  * -EIOCBQUEUED upon receiving the command.
@@ -257,6 +273,7 @@ int io_uring_cmd(struct io_kiocb *req, unsigned int issue_flags)
 
 	ret = file->f_op->uring_cmd(ioucmd, issue_flags);
 	if (ret == -EAGAIN) {
+		io_detach_dmabuf_map(req);
 		ioucmd->flags |= IORING_URING_CMD_REISSUE;
 		return ret;
 	}
@@ -281,6 +298,31 @@ int io_uring_cmd_import_fixed(u64 ubuf, unsigned long len, int rw,
 }
 EXPORT_SYMBOL_GPL(io_uring_cmd_import_fixed);
 
+/*
+ * Like io_uring_cmd_import_fixed(), but also accepts a dma-buf registered
+ * buffer and attaches its current map to @iter.  Callers must complete the
+ * command with io_uring_cmd_hw_done(), so that the map is dropped at hardware
+ * completion.
+ */
+int io_uring_cmd_import_fixed_dmabuf(u64 ubuf, unsigned long len, int rw,
+				     struct iov_iter *iter,
+				     struct io_uring_cmd *ioucmd,
+				     unsigned int issue_flags)
+{
+	struct io_kiocb *req = cmd_to_io_kiocb(ioucmd);
+	int ret;
+
+	if (WARN_ON_ONCE(!(ioucmd->flags & IORING_URING_CMD_FIXED)))
+		return -EINVAL;
+
+	ret = io_import_reg_buf(req, iter, ubuf, len, rw, issue_flags,
+				IO_REGBUF_IMPORT_ALLOW_DMABUF);
+	if (ret)
+		return ret;
+	return io_attach_dmabuf_map(req, iter, issue_flags);
+}
+EXPORT_SYMBOL_GPL(io_uring_cmd_import_fixed_dmabuf);
+
 int io_uring_cmd_import_fixed_vec(struct io_uring_cmd *ioucmd,
 				  const struct iovec __user *uvec,
 				  size_t uvec_segs,
-- 
2.25.1

