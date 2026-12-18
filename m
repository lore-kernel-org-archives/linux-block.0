Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606997;
	b=E/iasDXA3xQ8G3XBnQYUqxp1jQ9tQCVnH+8CWF1kQw2LqbVSWEuFoJ6yUj8YGbM+jKWt
	 D5L6gkToSG34Xd6Wda+I85u1FnTwjppINrpfuBt913S3rb8i2ulCi/crMefRjxD66nDDh
	 C0uo8Lc9l5ELGF9/IE2dt38f+H+TbWMH2ZbeCx8rLL3scblzZgoXQ/f0j555xk9nL43GP
	 glWHu7ToCiyUReDzI0KQBsV1NbTVI0R9ZSxz6weyWp5zuiK4OnTqASaZIcmjY58Vm49xo
	 LI/y0QlT+m7ETCfnMPV7oXy+NysNPmPbBsA2BMPmuegy9bWwyq7I+zXNuIKph3ZQbYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
	b=218R/pDq8Yr23kDqKrq5g3YnevGkpS7RtDw3VOhjLty9jouhAjRr58OdDSPy08qRl3Da
	 pAlCgC26MJL7p9c6guexu9vIrW9elMbKaKX2nJfjZ3cX5e3ve623zufvt9o0uN46xNF2B
	 SWNhWh+dw3FnxFn5qJJScvUIZk3Shw7nTMVgEErs77+x89PJeJZvyyAlO3l0BSdb1SUyf
	 S8ZXfYL0XudRAgoJlYITp/W39CvkwpAQRf6RqqR8KCrt/MZMU3a+NfvDxMOL8aEjFAcao
	 lmCCLrkxRHyh1a7hZxT29JpCAaZj1nFngU5lac/9d3rwvi+eerrdUnA6ZO3foAbJgQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nf2rBQP8;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A55606A689
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A55606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nf2rBQP8
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-864aea1604bso871564a34.2
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606986; x=1798211786; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=nf2rBQP8EOnThPeQUDlKdMMszveGGzamKD83BlbawoS0Gr8SRj9WRxFrKyeek+IXSa
         BAdYfFX5LZ0ifXCWTxerNjsohRfYON5L3U5VkC8Vomc37HFaevJ1+AzzaRe6YDMMgrNV
         MLSD5DFG3vL273c6o1Z5zhKUtpN3eRumLivkxO8a4+tJVHdB91xaytuWIaAw3SUXhHOR
         5YYA325T4Z1EF2+Mizt/rmPff5Ml2NRh4pDe5Xu6ymRyEXgwwKL/ikL2AiEGXkF3WUlE
         4VrPPJaYyNEIH2B8y/DW2MZAsOoqNmpcePHamKCLTXUNsRF6MxBKvbQO1YWippZNyRwm
         VQHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606986; x=1798211786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=laaP6KD8B5JmDVGF3iaz0nARgWzRN09lJTBx7eeUp6Bp/0NX4uIcB2pYl41VcAMNpp
         P9gDUW+91pAbd5ICgEuLvjaKNnZM87g0wIUQIObWjerlnxAGr/snxP49cc4VmY7Pi/s7
         oVCUxKVg/gDOIHKFsvTZJtIfqwlZg+C/t736n7SjPbSnCrNX6XiXuk0R3Iph1mC7Xbf8
         D3MlW+7GqUC3xVFWbTZx6m/qrNAmje/W+WbXZv0vYH2Y4TG5tkB5xY3P5oamUmK6MXUZ
         egWgPWnKU4QZ/qmBJ8E7p6KTyHSHg3LVUq4MzcG9PDRLgkSn4G1HNGwvR0zvZMySVN02
         +gbQ==
X-Forwarded-Encrypted: i=1; AL+hErHYgehe9FuAYGaBKtYFnw8OBRz/RT6c6CZhII79h5SJSfIa/CXiK9uq0znBNeCArZ/KetbyhqF9ebQotw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuhkP3bSvlmHmBMPfaG8A7wPXtS8EsJes4YlcXcLBFkwCwqoWI
	hTM4CpYZl9B1LTaW3jA11ackc6KWz1WFbVypUrUjmdJE7pEzql5Y0ezo
X-Gm-Gg: AZFdTZcv8FHr4XWkyvNJH4b55RXkk17/OlNz2ESd8Puoy7mgMdwn95G/Jb2FYFVYaBt
	wYdx0X5GEVTQ7UEv0NfyeVdUGQPz6eZn6pwNXxKUiCTflrVjD0G2G0dlYBnSJBTSlGV6ntvqPMV
	8AjUxp7jxTX8U+LNZWUqpBthDP+K9RsLpQQz/NLl5dUo6Jh2qHaCvbERFxVFEVZ+Yj206/898Lm
	TcVZB6VByOZnzZIOnmhM2eFsXpBny5Z+89Dtvz9lz7snGpNuqEHE8rRsZLYK7yMCIXheVqTvSR8
	0BFvvJa2ddskV71VGoysEoEr4Qt7l5LYA6ythkp1hMOQvwat0H/NuK3tpAfihI8bWMECtR6A+ds
	WULKv2oCpzh415yqs4wVgdQZrLUkZX4m+7bD3vKlP6zRMaRuGgcJRKTe5I6nfXu0GPoJ+wOi8+q
	uvOBqSMdpKSUfZQG06UP8jCY3A9AT0HI+D89M5PfTg/4REgaCENtNo/5jMY3DjGOUOKuEi84/xc
	/a6m/QTPUETR1l+HeCdtYQZ8BD27gkDWyrXbc62My2fMNM5RcIgBUNPBpmOOyF6INZpH/BCASJv
	wXq5WstuzvBhEHrWBxyjUc4feBNg3iX0e5o0nir66Fpy5VyxNkMM989Lqhw7HfEyWH+biG7LJCY
	fauHiaZICrrFIf+C59L67kjXUwRLMDF/GtIWoqMfZycF0SDnSjopJ6X6vt19Ny5tXR9VnCC+oLA
	9AV1ucno+NagT3+UXfhdf97Be40bcmJYeupwSWvyw=
X-Received: by 2002:a05:6830:2308:b0:862:9ae0:8911 with SMTP id 46e09a7af769-866303dd90dmr4407698a34.6.1797606986095;
        Fri, 18 Dec 2026 07:16:26 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:25 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/7] ublk: don't wait for a completed flush data request in STOP_DEV
Date: Fri, 18 Dec 2026 16:24:33 +0100
Message-ID: <7c2c48e8129e8b2287a6df88830c87f14862137d.1797605771.git.tom.leiming@gmail.com>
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

On a recoverable device, STOP_DEV quiesces the queue and waits, with
ub->mutex held, until no request is started.

On a device with volatile cache but no FUA, a FUA write is done as the
data, then a post-flush. Without I/O scheduler, the write keeps its tag
after ublk ends the data, and stays MQ_RQ_IN_FLIGHT, since ublk doesn't
end it through blk_mq_complete_request(). The post-flush can't be
dispatched while the queue is quiesced, so STOP_DEV hangs for ever:

  kublk add -t loop -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=w --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=60 &
  kublk stop -n 0

Mark a request complete before ending it, as blk_mq_complete_request()
does, and wait only for the requests in flight. A batched request has
no ->end_io, so it is never a flush data request. This also keeps the
timeout handler, which kills the server of an unprivileged device, off
such a write.

Fixes: bbae8d1f526b ("ublk_drv: consider recovery feature in aborting mechanism")
Cc: stable@vger.kernel.org
Suggested-by: Josef Bacik <josef@bacik.io>
Reported-by: Josef Bacik <josef@bacik.io>
Closes: https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index f974b23d05a6..d3459f11c695 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1567,8 +1567,14 @@ static inline struct ublk_uring_cmd_pdu *ublk_get_uring_cmd_pdu(
 	return io_uring_cmd_to_pdu(ioucmd, struct ublk_uring_cmd_pdu);
 }
 
+/*
+ * Mark the request complete before ending it, as blk_mq_complete_request()
+ * does: a flush data request isn't freed here but waits for its post-flush,
+ * and mustn't look in flight meanwhile.
+ */
 static void ublk_end_request(struct request *req, blk_status_t error)
 {
+	blk_mq_set_request_complete(req);
 	local_bh_disable();
 	blk_mq_end_request(req, error);
 	local_bh_enable();
@@ -1665,6 +1671,8 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	else if (likely(!blk_should_fake_timeout(req->q))) {
 		if (blk_mq_add_to_batch(req, iob, false, blk_mq_end_request_batch))
 			return;
+		/* see ublk_end_request() */
+		blk_mq_set_request_complete(req);
 		__blk_mq_end_request(req, BLK_STS_OK);
 	}
 
@@ -3026,7 +3034,8 @@ static bool ublk_check_inflight_rq(struct request *rq, void *data)
 {
 	bool *idle = data;
 
-	if (blk_mq_request_started(rq)) {
+	/* see ublk_end_request(): a completed request may wait for a flush */
+	if (blk_mq_rq_state(rq) == MQ_RQ_IN_FLIGHT) {
 		*idle = false;
 		return false;
 	}
-- 
2.56.1

