Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607000;
	b=mwlFfW/PbHhsVs/O/pQ7aLPaRlo/Dp5dTOIWBYDPwwKgWoLrrG2N6dm0t3+gR3tuaC9N
	 DN93u7+bF++Cxcnad+OkdoA/904XEKYFeRHttb4sqOX0pqqZWMwezmi1j4zTiEI3igEC8
	 vv6z7VLwwbCCS8MTYbT67wjeMjpW+AizJ4c1y58EtZ8sUSy+4eis4FNphh0SRXrKz6C7R
	 q4lIGJTqt4Kj7GtKzBq5i6alBBkDej76EFhAueUyQdCOyGBx2zkWNEWCbB625apC5nS7Z
	 h2oMjHQahO93iRJW60NZ1oIPnGMjBK6gfKDzMtW6zCk7jpVssoFFhb+qZO1ql7Hu6jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s+w3AUyf68lE3bNF6SJq0O3ooav22m1LWgvKRGqylk4=;
	b=p5II+p0RBb8rT3DBZzDevHWqlZ+F5sPke3WKs3CRAbcE6CeYef4lAuLASBYeQ0MA9+yW
	 MqufVXdTLx7jRD/Nc+P3yxMcqQvffaLg3ebe+/TaBg3eYMC3EfRExQ1UX7LA28DwAkILo
	 kfDk6BBZik7CTrqrDfFpKN1yUO4C6fQmOvtls5RwscaOMvgH7wEux5wu3ntJbunMiYnFL
	 LOjCOrYiphPVZ2ts/rbJ5y9WWE+p17TpLlsaXORuGoFlguSPtGQD7qTcb9HEfJo5d1+Xx
	 MwGLa83cncG4ifi0T1dfzSfwv5DhF8jESXYwQCLTrhXm7L39RlI2l4BPw84Bfd9p86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNHmnGvf;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05B18606A6A4
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05B18606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MNHmnGvf
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86621a2b4b8so700279a34.1
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606998; x=1798211798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s+w3AUyf68lE3bNF6SJq0O3ooav22m1LWgvKRGqylk4=;
        b=MNHmnGvfIphaw2qKh4uSPs/ZL6GiHlptrha0llxWJ+uxXaHrdghE48VCGDjxOq3pql
         pHdT7v3bMsXcoGM/mMtgQ6UPiey3ZuzYZ7eoE23pXMj8k2rkPmPUGt0PQDQ4EaSgaOKv
         iab9vJklmMxPxIiqZ5Jx0Xa40K3m+enE4o4ZsUbvHYxYmhe8EykiQzFMFHVnztjqUCDR
         0fYH8ADf7l/ir0w4ALLXRXbqTkPiT8Vw3UUy6ZRirkbkNzY3bhuTbQh/SlqCQrVe8TWj
         fD1WBP041B9cZQe6OO/lqSb+7IcZTB//5i6LUDnCspm3Q4iZiVBR8seoAamZUNOUEUGV
         46KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606998; x=1798211798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=s+w3AUyf68lE3bNF6SJq0O3ooav22m1LWgvKRGqylk4=;
        b=TVQ4kHp4M2pUClYIIYvVt3FLZH1mbIEvGlpfglKisZY7lYTMKIuvby4dlJgP/KUBd9
         bHcw8+58MZ1EIJCEDFHvFmlpVGl3WempLZUBgyeymi/s3J9HSP/8znOPhUhFQXx1/YdW
         87ZkYCeaab+e4gWMpj6dhHb7tBpl34RLEO7JDEbz88sjssDITnqmnSmTLIhJjaUgeK6v
         54wTAN97uC5Y8Aoh0WSfKkF9gMZ6btthPSEM8Lnogq4hEJL3tHeLSsbjpbFa4ZDQQk3E
         BpAGu0sC96IvW0JLBskitr0RbUswcuBvPFsLtsXXLBUUas0UUH7Xoh4sZtc+IqhPp9cI
         yOEg==
X-Forwarded-Encrypted: i=1; AL+hErEULC1k25wxhamG2NVKvIy84SequqGVE6hCwv5DEIgFTSPtM6APxSH2vt/EDdSHoLgKwi5twZk5wFfR+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGEqd7YmRErJ87zoFguiLwrWf0eR5wUv0ob0um8D6cpoZmJsr0E
	MhyVVt7acC/feMs2CczIoWNPgh0+NM5p7T+ED+csD6m1t8+IGsz15FTSURyuQOeuUFrz0w==
X-Gm-Gg: AZFdTZdhZcRvNDdX6K9XYdPBls4rBSMxSEtwH9YYmIS+WZSiECabTdMRYXREneiz+lo
	8t9wm7k0ekulGPB0YeeA0kxiVKfxP8V2Uf0CPv5u9lemehDnH9NrRgWjgVIkKpYNGezC54FvnYg
	l+Ib0Im40EKIhGNENM2nBCPYn9qoxeaHjcok7ml8mnZBGMnFLo7Xs6dUnAekJ8EFVzA1dND8SZW
	BEXKyr4T/mowTJoYLOHzeu83JBl+zQebHnGw9y9hGaSkFynaT5Q4nytcWq6tY+HRO2UDa3W5DvC
	e9ncz32/M1Nvlr3I4LO0L82h9mxVGtsUNx9k2CPzHtpjVQYhlhAxY5pljI0eC3eSkrlpn7ti/cv
	OHXhg1ojcMP4ftLF0z9soIJiKZ+XcwrqZAaJ7JlRPSIAiG8EYKJ3Ao47xDiV52v6xBXndT2T6xI
	rQK8yjXGQYqbhoF+36cOlaYHR8Es3A+2rKWHU5yHLIHp1V4pTc7B+tnSKkClT7JkE25fuhO9oCy
	twZhldPqP3HkRJ5U6yvJf20d804UX3VgCeciYe6U8DW41Eh1Z1qFMpL1K2TOL+0DZn7ZYq3wGhx
	yHWlrwPlNzmsPRNyg3PbQ/ffinaVWHa968MV4YEjbkMoTQ2yS+mJ9X8RJUVsDGS42Z3rn3nrgmP
	jYdg6NwAtWAQMw5UA24/TQDxtK1OgWX82invlhh+YbvplhjXhO4HxmTHznUhTsHr8dDFkVv2ZrE
	Vm8YsJICEhWQjoJsFyIwWkqmY+YZWAZQBiItRfNDI=
X-Received: by 2002:a05:6830:2304:b0:864:4466:cd0b with SMTP id 46e09a7af769-86630497b47mr4522990a34.22.1797606997951;
        Fri, 18 Dec 2026 07:16:37 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:37 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 5/7] ublk: drain the requests owned by ublk server before quiesce cancels
Date: Fri, 18 Dec 2026 16:24:36 +0100
Message-ID: <e0db3e1227ec5d27e80f77666f8cd9ccc0678e00.1797605771.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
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

UBLK_U_CMD_QUIESCE_DEV cancels the io commands with one scan, and ublk
server can only close ublk char device after it got all of them back.
ublk_wait_for_idle_io() is supposed to wait before that scan, but it
never does: blk_mq_tagset_busy_iter() only walks started requests and
ublk_count_busy_req() only counts the ones which aren't started.

So the scan can run while ublk server still owns requests. The command
it sends for such a request later (COMMIT_AND_FETCH_REQ, NEED_GET_DATA)
is neither completed by a new request, because of ->canceling, nor
canceled, and ublk server hangs. If all tags are busy, no command is
canceled at all and the device stays live.

Fix it in ublk_ctrl_quiesce_dev() only:

- quiesce the queue and wait until no request is in flight, then set
  ->canceling before unquiescing. A request stays in flight as long as
  ublk server owns it or task work is queued for it, so every fetched
  command is held by the driver now. If the wait fails, nothing has
  been changed.

- cancel with 'drained' set: after the drain a request in flight is on
  its way from ublk_prep_req() to __ublk_abort_rq(), and skipping its
  command would leave it pending for ever.

- synchronize_rcu() before the cancel, so that a command stored just
  before its request went idle is visible to the scan.

The io path isn't touched.

This changes what QUIESCE_DEV needs from ublk server: one idle command
per queue before, and now all the requests it owns have to be completed
within the timeout, or -EBUSY is returned. One idle command never made
the cancel safe. A server stuck on a request can still be killed, and
recovery then aborts or reissues the request. New I/O waits during the
drain; it waited before too, since ->canceling was set before the wait.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Reported-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Closes: https://lore.kernel.org/linux-block/20261215150638636_z2YqVy3AvrARk4IJItSg@zte.com.cn/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c      | 91 +++++++++++++----------------------
 include/uapi/linux/ublk_cmd.h | 10 ++--
 2 files changed, 40 insertions(+), 61 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index efb226707b7b..78efe90f41f3 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5431,37 +5431,23 @@ static int ublk_ctrl_set_size(struct ublk_device *ub, const struct ublksrv_ctrl_
 	return ret;
 }
 
-struct count_busy {
-	const struct ublk_queue *ubq;
-	u16 nr_busy;
-};
-
-static bool ublk_count_busy_req(struct request *rq, void *data)
+static bool ublk_has_inflight_rq(struct ublk_device *ub)
 {
-	struct count_busy *idle = data;
+	bool idle = true;
 
-	if (!blk_mq_request_started(rq) && rq->mq_hctx->driver_data == idle->ubq)
-		idle->nr_busy += 1;
-	return true;
+	blk_mq_tagset_busy_iter(&ub->tag_set, ublk_check_inflight_rq, &idle);
+	return !idle;
 }
 
-/* uring_cmd is guaranteed to be active if the associated request is idle */
-static bool ubq_has_idle_io(const struct ublk_queue *ubq)
-{
-	struct count_busy data = {
-		.ubq = ubq,
-	};
-
-	blk_mq_tagset_busy_iter(&ubq->dev->tag_set, ublk_count_busy_req, &data);
-	return data.nr_busy < ubq->q_depth;
-}
-
-/* Wait until each hw queue has at least one idle IO */
+/*
+ * Wait until no request is in flight; the caller keeps the queue quiesced.
+ * A request stays in flight while ublk server owns it or task work is
+ * queued for it, so afterwards every fetched command is held by the driver.
+ */
 static int ublk_wait_for_idle_io(struct ublk_device *ub,
 				 unsigned int timeout_ms)
 {
 	unsigned int elapsed = 0;
-	int ret;
 
 	/*
 	 * For UBLK_F_BATCH_IO ublk server can get notified with existing
@@ -5470,34 +5456,15 @@ static int ublk_wait_for_idle_io(struct ublk_device *ub,
 	if (ublk_dev_support_batch_io(ub))
 		return 0;
 
-	while (elapsed < timeout_ms && !signal_pending(current)) {
-		u16 i, queues_cancelable = 0;
-
-		for (i = 0; i < ub->dev_info.nr_hw_queues; i++) {
-			struct ublk_queue *ubq = ublk_get_queue(ub, i);
-
-			queues_cancelable += !!ubq_has_idle_io(ubq);
-		}
-
-		/*
-		 * Each queue needs at least one active command for
-		 * notifying ublk server
-		 */
-		if (queues_cancelable == ub->dev_info.nr_hw_queues)
-			break;
-
+	while (ublk_has_inflight_rq(ub)) {
+		if (signal_pending(current))
+			return -EINTR;
+		if (elapsed >= timeout_ms)
+			return -EBUSY;
 		msleep(UBLK_REQUEUE_DELAY_MS);
 		elapsed += UBLK_REQUEUE_DELAY_MS;
 	}
-
-	if (signal_pending(current))
-		ret = -EINTR;
-	else if (elapsed >= timeout_ms)
-		ret = -EBUSY;
-	else
-		ret = 0;
-
-	return ret;
+	return 0;
 }
 
 static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
@@ -5524,19 +5491,25 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (ub->dev_info.state != UBLK_S_DEV_LIVE)
 		goto put_disk;
 
-	/* Mark the device as canceling */
-	mutex_lock(&ub->cancel_mutex);
-	blk_mq_quiesce_queue(disk->queue);
-	ublk_set_canceling(ub, true);
-	blk_mq_unquiesce_queue(disk->queue);
-	mutex_unlock(&ub->cancel_mutex);
-
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
+
+	/*
+	 * Commands are canceled once, so drain the requests owned by ublk
+	 * server first: a command sent for one of them later would never
+	 * be canceled. Stay quiesced until ->canceling is set, so none is
+	 * handed out in between; a failed drain changes nothing.
+	 */
+	blk_mq_quiesce_queue(disk->queue);
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
-	/* no release, so no new ublk server, until the cancel is done */
-	if (!ret)
+	if (!ret) {
+		mutex_lock(&ub->cancel_mutex);
+		ublk_set_canceling(ub, true);
+		mutex_unlock(&ub->cancel_mutex);
+		/* no release, so no new ublk server, until the cancel is done */
 		file = ublk_get_ch_file(ub);
+	}
+	blk_mq_unquiesce_queue(disk->queue);
 
 put_disk:
 	ublk_put_disk(disk);
@@ -5548,7 +5521,9 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	 * No ublk char device means no server, and nothing to cancel.
 	 */
 	if (file) {
-		ublk_cancel_dev(ub, false);
+		/* make a command stored before its request went idle visible */
+		synchronize_rcu();
+		ublk_cancel_dev(ub, true);
 		fput(file);
 	}
 	return ret;
diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
index 33b25dd13965..0cbcf9521180 100644
--- a/include/uapi/linux/ublk_cmd.h
+++ b/include/uapi/linux/ublk_cmd.h
@@ -354,9 +354,13 @@ struct ublk_shmem_buf_reg {
  *
  * This feature is only available when UBLK_F_USER_RECOVERY is enabled.
  *
- * Note, this command returns -EBUSY in case that all IO commands are being
- * handled by ublk server and not completed in specified time period which
- * is passed from the control command parameter.
+ * Note, this command waits until ublk server has completed all the IO
+ * requests it is handling, and no new request is delivered to ublk server
+ * during the wait. It returns -EBUSY if they aren't completed in specified
+ * time period (in milliseconds, zero means no limit) which is passed from
+ * the control command parameter, or -EINTR if the task issuing the command
+ * is killed during the wait; in both cases the device is left untouched and
+ * keeps working.
  */
 #define UBLK_F_QUIESCE		(1ULL << 12)
 
-- 
2.56.1

