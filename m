Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791718;
	b=ovl+cuqXJcPCPmk7CI7IFrtjA9T5/FxtNbuwyspW653oV3iQV9c8rfJTnEDfFBaQk8Ej
	 7HpNhXwOWd5TP0MI7+pDpNFIGfS2FzKkHDOcqgU0m9t+1PJW2OdI/S2vX4FDZcNkEk4No
	 3kctcmPWC0/fzHO7jYv1ugl8IKN4wiPU3r4R0ZRrKH9aGKOjoyN8Yi6NlwWTENf79aBjs
	 lAko0l4cxKTHjQa4DU5zLyTIpCphTOTzYQukIfuIS/ql9tc6/MmVjAQ7fbYmOUiyCFUlo
	 2xUnawQ3YyWdDmMk/DBh+vIzSgqbrARpIG767Bkm/ssxLwrlKEPOr+lO8C4gjViGMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791718;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yWNQx4VY6we3/R8iHZJyFBjyPYbTBzNlgx/SfiFGcoA=;
	b=yX9t/E5yi7XysaycUAM5CTMU45agUkUqau3sN/m4R2+ScDQS8GDGx7DWYRzTqnMue1oF
	 Ur/VGC9rKOAzKURin6GYjjtI9Uznu71Qb56ACxil52B+V9ux467rnshjJqYd2R7jUpVV3
	 k8At+zSydCIxaWtYPdkuDc3Ln4FburugknItyc4rQMGjshmidVDxIsptgj2RKOkFnxaHL
	 6Cy/fsYwUO5mp2+WqTu8zn0xLD3n1ILUO8U3s6gI5P33YQ4orocR4HTLKhbLtz8f2ELzi
	 NyWfGQHTfBSvV0NcyQjCWUSOI1r5dQ2FNTbhwyFgZHQll87mQUYF4peStehJa85/8mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr8UppI+;
	arc=none smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D8CD606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 04:48:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D8CD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tr8UppI+
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-48e2d5a69c4so303162fac.3
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 20:48:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791717; x=1797396517; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yWNQx4VY6we3/R8iHZJyFBjyPYbTBzNlgx/SfiFGcoA=;
        b=tr8UppI+PP8HDJfih4ByPM7Y419ovcu1LvPIjhXWTKg1P5xYaLa19s41MmkharC7dy
         QXiLyLbbcxS0Zs3yArlhZle03BHJsVpg8q3W+iqS4nrrlKYXMxuTwDogzgNyHN/vlxpp
         YavhyizmZusf4lTnKF+f02NMezunE+hj0dCaG7TC7wbLAdeERrTQ+hH6DCm4yBIUK8JE
         PhiX1zk4YC8p5M57+TVpfFqi6fE1r3IOqZm+uA3I/P0i6pNAsEYr3MllxiVeHMb9+uYD
         fhubyoX9ksM0WCC5iOycddkv9pbjutXKKIKnnmxJ/4kQQLevwCQmkUndsIrzJiiPwj63
         vrtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791717; x=1797396517;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yWNQx4VY6we3/R8iHZJyFBjyPYbTBzNlgx/SfiFGcoA=;
        b=Dczqov0/pvZU8Q5ZNy+Rr3b7mqYBdS2a01vpZ141nkCDvx32FzGWIsMpEQ/zBrzrBz
         6YAHxIHDblSXdTwAL3WZeuejuGtCwfkdaYc5Pq2J8IVtDRAfKVYb5O15qT/hQZgEp+2M
         D2l8SZEzb/Qz0QLso77Q/IiuNeu/znOnMZyGP/v5n33ggJLGZ1krkNj/mVqhIuU3BFgp
         GQn5vMpCiJJk3a5Tnj74gM9zBETa5PUPlOfqsPym4RRYVgA6kSStCB3/dqdsHOogvtbc
         sqG2WQAt58+di2ffFbBmuPc+xtCfzvvoh4QrK63ifrUXEFDP5u+ApmIMEHLxAQlm9Ib/
         OyXw==
X-Forwarded-Encrypted: i=1; AL+hErF8PtUhAx1I1KgZ/wTObJJG/bUE3T38fVaiSxdFIbhBpjnv0H/7B5ROlrVo+SLCXjG1z0bU8bOZoUVkPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFp12j5tEhttvJXbPDv3LDujRqLjqnhlqCpQ1wN3xkoG71fJjei
	WlHWe4QrcvcwaVky3sSyvtxtjvGE7DmRKf94Oe63up6xZqxGeKDEZS6z
X-Gm-Gg: AZFdTZeIZ6XSoqCs94Pvrx6Wp7OHKyTCbxX9AtK04fQbn9f/hg3dI0WI9Og4TrcrkTN
	eYTpiERzmtxc6ztNFoFeCdHSp85cONU9S/kr0qmP75xBHM6W5PwSYicfdABhZ1yKOwXqcFJ8IWN
	z+ilmcaGvXJIDH2XKWkHRN3ug8NkxVLGl/jAkNN0eSO7NAAWQ7jijuYI7mX1NkSMZkeL9nOgKc4
	26mGmg/RolLdjyVSG0o1nNNlSEI9NeJORSy1iV2XWfaqnA+kyfmCciZueFV17TqVIKMD9bgqe/p
	wAEGHeHkcoMRrI3eljoiOjmhakqN+GKgoqhm9iCGffeWjU/DWktJYk59FXfgkAjTVyZV6rAZYHN
	aMj207hvM3Nc0W+g68wn80liLX+XLFQ7wJ8im0R7+fo8H+Qzhkyeae57mOz+xiEyqCZjVrYlbkH
	zx8XLAPyq9CPLuCLvNA2COwPFmfmEwn/stC0/ZNyQ88y5zqXmIvl35p7l+z6Q1w943quytQA4hb
	7xEEpxtMh3eFTz3ScoV3YXjlZ2ASav52sku45hINCZ+GQ74g1PLMusU8gT3BhYKKtiitNkNmE4l
	Dlef4FymXG3wPx2dT3DOjfyXpkS4UoPn5RaKKTdYwGuvHimuHn+OcOdK7WRzlGJJFRF/3veSA4D
	coz65xM7e16JDirjVLZsxV7pOPmCs7r1ZmexGrFD8C/8r/V7SoMtl6RLtbA==
X-Received: by 2002:a05:6871:7509:b0:4b9:fcff:51f8 with SMTP id 586e51a60fabf-4f50d25ae8fmr912257fac.2.1796791716868;
        Tue, 08 Dec 2026 20:48:36 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c064da7esm1266725fac.9.2026.12.08.20.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:48:36 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Yoav Cohen <yoav@nvidia.com>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH V2 1/4] ublk: honor rq_affinity on request completion
Date: Wed,  9 Dec 2026 05:48:15 +0100
Message-ID: <20261209044821.1293652-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209044821.1293652-1-tom.leiming@gmail.com>
References: <20261209044821.1293652-1-tom.leiming@gmail.com>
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

From: Yoav Cohen <yoav@nvidia.com>

ublk completes requests inline on the server thread, so rq_affinity has
no effect: completion work always runs on the server's CPU instead of
the submitter's, unlike NVMe and other drivers.

Add UBLK_F_SUPPORT_RQ_AFFINITY. If the server sets it, a request that
completed in full is passed to blk_mq_complete_request_remote() and
ended from ->complete(), unless rq_affinity is 0. Partial completions
and errors still complete inline.

Servers that don't set the flag see no change.

Signed-off-by: Yoav Cohen <yoav@nvidia.com>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://lore.kernel.org/r/20261028131829.45803-2-yoav@nvidia.com
[ming: resolve conflict with short completion and quiesce cancel changes]
---
 drivers/block/ublk_drv.c      | 68 ++++++++++++++++++++++++++++-------
 include/uapi/linux/ublk_cmd.h |  8 +++++
 2 files changed, 64 insertions(+), 12 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 4902301d9277..2c592346bbad 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -90,7 +90,8 @@
 		| UBLK_F_BATCH_IO \
 		| UBLK_F_NO_AUTO_PART_SCAN \
 		| UBLK_F_SHMEM_ZC \
-		| UBLK_F_IO_DESC_SIZE)
+		| UBLK_F_IO_DESC_SIZE \
+		| UBLK_F_SUPPORT_RQ_AFFINITY)
 
 #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
 		| UBLK_F_USER_RECOVERY_REISSUE \
@@ -463,6 +464,11 @@ static inline bool ublk_dev_support_user_copy(const struct ublk_device *ub)
 	return ub->dev_info.flags & UBLK_F_USER_COPY;
 }
 
+static inline bool ublk_dev_support_rq_affinity(const struct ublk_device *ub)
+{
+	return ub->dev_info.flags & UBLK_F_SUPPORT_RQ_AFFINITY;
+}
+
 static inline bool ublk_dev_is_zoned(const struct ublk_device *ub)
 {
 	return ub->dev_info.flags & UBLK_F_ZONED;
@@ -795,7 +801,8 @@ static void ublk_setup_iod_zoned(struct ublk_queue *ubq, struct request *req)
 #endif
 
 static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
-				      bool need_map, struct io_comp_batch *iob);
+				      bool need_map, bool rq_affinity,
+				      struct io_comp_batch *iob);
 
 static dev_t ublk_chr_devt;
 static const struct class ublk_chr_class = {
@@ -1207,13 +1214,15 @@ static inline bool ublk_get_req_ref(struct ublk_io *io)
 	return refcount_inc_not_zero(&io->ref);
 }
 
-static inline void ublk_put_req_ref(struct ublk_io *io, struct request *req)
+static inline void ublk_put_req_ref(const struct ublk_device *ub,
+				    struct ublk_io *io, struct request *req)
 {
 	if (!refcount_dec_and_test(&io->ref))
 		return;
 
 	/* ublk_need_map_io() and ublk_need_req_ref() are mutually exclusive */
-	__ublk_complete_rq(req, io, false, NULL);
+	__ublk_complete_rq(req, io, false, ublk_dev_support_rq_affinity(ub),
+			   NULL);
 }
 
 static inline bool ublk_sub_req_ref(struct ublk_io *io)
@@ -1574,8 +1583,32 @@ static void ublk_end_request(struct request *req, blk_status_t error)
 	local_bh_enable();
 }
 
+/*
+ * Runs after blk_mq_complete_request_remote() redirected a fully successful
+ * @req to the submitting CPU. May run on a CPU other than the ublk server's,
+ * so don't touch ublk_io/ublk_queue here.
+ */
+static void ublk_end_rq(struct request *req)
+{
+	blk_mq_end_request(req, BLK_STS_OK);
+}
+
+/*
+ * Only a fully completed request is redirected: partial completion,
+ * errors and the copy-back failure cases keep completing inline.
+ * rq_affinity=0 also completes inline, even on a single hw queue.
+ */
+static inline bool ublk_complete_rq_remote(struct request *req,
+					   struct ublk_io *io, bool rq_affinity)
+{
+	return rq_affinity && io->res == blk_rq_bytes(req) &&
+	       test_bit(QUEUE_FLAG_SAME_COMP, &req->q->queue_flags) &&
+	       blk_mq_complete_request_remote(req);
+}
+
 static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
-				      bool need_map, struct io_comp_batch *iob)
+				      bool need_map, bool rq_affinity,
+				      struct io_comp_batch *iob)
 {
 	blk_status_t res = BLK_STS_OK;
 	bool requeue;
@@ -1641,6 +1674,9 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 		}
 	}
 
+	if (ublk_complete_rq_remote(req, io, rq_affinity))
+		return;
+
 	/*
 	 * Run bio->bi_end_io() with softirqs disabled. If the final fput
 	 * happens off this path, then that will prevent ublk's blkdev_release()
@@ -1667,6 +1703,8 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 
 	return;
 exit:
+	if (res == BLK_STS_OK && ublk_complete_rq_remote(req, io, rq_affinity))
+		return;
 	ublk_end_request(req, res);
 }
 
@@ -2402,6 +2440,7 @@ static const struct blk_mq_ops ublk_mq_ops = {
 	.queue_rqs      = ublk_queue_rqs,
 	.init_hctx	= ublk_init_hctx,
 	.timeout	= ublk_timeout,
+	.complete	= ublk_end_rq,
 };
 
 static const struct blk_mq_ops ublk_batch_mq_ops = {
@@ -2410,6 +2449,7 @@ static const struct blk_mq_ops ublk_batch_mq_ops = {
 	.queue_rqs      = ublk_batch_queue_rqs,
 	.init_hctx	= ublk_init_hctx,
 	.timeout	= ublk_timeout,
+	.complete	= ublk_end_rq,
 };
 
 static void ublk_queue_reinit(struct ublk_device *ub, struct ublk_queue *ubq)
@@ -2759,7 +2799,8 @@ static void __ublk_fail_req(struct ublk_device *ub, struct ublk_io *io,
 		blk_mq_requeue_request(req, false);
 	else {
 		io->res = -EIO;
-		__ublk_complete_rq(req, io, ublk_dev_need_map_io(ub), NULL);
+		__ublk_complete_rq(req, io, ublk_dev_need_map_io(ub),
+				   ublk_dev_support_rq_affinity(ub), NULL);
 	}
 }
 
@@ -3318,7 +3359,7 @@ static void ublk_io_release(void *priv)
 	if (current == io->task && io->task_registered_buffers)
 		io->task_registered_buffers--;
 	else
-		ublk_put_req_ref(io, rq);
+		ublk_put_req_ref(ubq->dev, io, rq);
 }
 
 static int ublk_register_io_buf(struct io_uring_cmd *cmd,
@@ -3340,7 +3381,7 @@ static int ublk_register_io_buf(struct io_uring_cmd *cmd,
 	ret = io_buffer_register_request(cmd, req, ublk_io_release, index,
 					 issue_flags);
 	if (ret) {
-		ublk_put_req_ref(io, req);
+		ublk_put_req_ref(ub, io, req);
 		return ret;
 	}
 
@@ -3611,7 +3652,8 @@ static int ublk_ch_uring_cmd_local(struct io_uring_cmd *cmd,
 		if (req_op(req) == REQ_OP_ZONE_APPEND)
 			req->__sector = addr;
 		if (compl)
-			__ublk_complete_rq(req, io, ublk_dev_need_map_io(ub), NULL);
+			__ublk_complete_rq(req, io, ublk_dev_need_map_io(ub),
+					   ublk_dev_support_rq_affinity(ub), NULL);
 
 		/* Quiesce may have scanned this slot before this command arrived. */
 		if (unlikely(READ_ONCE(ubq->canceling)))
@@ -3672,7 +3714,7 @@ static inline struct request *__ublk_check_and_get_req(struct ublk_device *ub,
 
 	return req;
 fail_put:
-	ublk_put_req_ref(io, req);
+	ublk_put_req_ref(ub, io, req);
 	return NULL;
 }
 
@@ -3963,7 +4005,9 @@ static int ublk_batch_commit_io(struct ublk_queue *ubq,
 	if (req_op(req) == REQ_OP_ZONE_APPEND)
 		req->__sector = ublk_batch_zone_lba(uc, elem);
 	if (compl)
-		__ublk_complete_rq(req, io, ublk_dev_need_map_io(data->ub), data->iob);
+		__ublk_complete_rq(req, io, ublk_dev_need_map_io(data->ub),
+				   ublk_dev_support_rq_affinity(data->ub),
+				   data->iob);
 	return 0;
 }
 
@@ -4295,7 +4339,7 @@ ublk_user_copy(struct kiocb *iocb, struct iov_iter *iter, int dir)
 
 out:
 	if (!on_daemon)
-		ublk_put_req_ref(io, req);
+		ublk_put_req_ref(ub, io, req);
 	return ret;
 }
 
diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
index 33b25dd13965..47b5fba9519c 100644
--- a/include/uapi/linux/ublk_cmd.h
+++ b/include/uapi/linux/ublk_cmd.h
@@ -420,6 +420,14 @@ struct ublk_shmem_buf_reg {
 /* ublksrv_io_desc size is specified by ublksrv_ctrl_dev_info's io_desc_size */
 #define UBLK_F_IO_DESC_SIZE (1ULL << 20)
 
+/*
+ * Request completion honors the block device's rq_affinity setting
+ * (/sys/block/ublkbN/queue/rq_affinity): the submitting CPU's completion
+ * work can run there instead of always on the ublk server's CPU. Without
+ * this feature, rq_affinity has no effect on ublk devices.
+ */
+#define UBLK_F_SUPPORT_RQ_AFFINITY (1ULL << 21)
+
 /* device state */
 #define UBLK_S_DEV_DEAD	0
 #define UBLK_S_DEV_LIVE	1
-- 
2.56.1

