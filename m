Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086519;
	b=H6YygSBbWpzCPWSF7oIDBRbAhhd2kM8nTBX7m+A+6cv6imq/QnHVOk7+MHVaELYxOBxM
	 W//ZNn77n0sP+kq64LlKyEz1OdZ+NqNufNAF1uDtNVE2aX/wj9jFkjDesr5JHav0FUhdS
	 wDhJRk+G79sEt6gBL4iVxch0te5d2eU3SbvuppFkewV+PfRS7IW0eG9sEIkWJXx7xKwRm
	 gLYlmZpWbsO4Khvw3cwTTkIYpzeQLhIacL7V67oOI0Fh3I9o1wmkta3MrswJ+GALfe9tC
	 jTXtFE+N9oBOwy6vrKZYIdJz99XXqNKVoxtnDyjn8Hy6VOdvx3HO3xxcPbwCR8wpAHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+taYE/Q7/hrHYvsjlumMKPJ45fOqgdSPTaj4i7pEcSE=;
	b=mED/CyxOTauqfd+RHt76KBBXaTv1NLzl1a3MkAVv8YgYq1vvFH4W8prcfEUJd/MxZLnt
	 c5i7/5dht/KapJhx3y2wbLmVTwgsPVqR3nACSAD5t+sTwHvzJCMnIXrOqCafBccLpplBM
	 4MX4opKLsjT0f3Fx4/rsMiPKW+rETillSfGM5UXdKe1uoe8LhufYjmB+arioNm0zzU06C
	 iZAtAfUdDAItvyFpG4ZMRd1Y7Pj2S+5k9PAfY4qanKvP5r7W6YhgL5E9oZpVUrl5uzvmj
	 rpSjqUQuAoqnacD5yZKqSw192dYZ3OIC+TXk/wtEg3dgM1UIcVf0sg21RouWHoAQFMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ObSdNHD/";
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA7D606A325
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 14:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EA7D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ObSdNHD/
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f03b2e8479so594723e0c.3
        for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 06:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086517; x=1797691317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+taYE/Q7/hrHYvsjlumMKPJ45fOqgdSPTaj4i7pEcSE=;
        b=ObSdNHD/ped1VyI360kexacuUFQYdQN9SwviKCe2aJqCHk6l+qlALQ0PpLFW4OGEuw
         WGBU8jYy8Hd3gvUiY99IIaCaQdG/e6SvcWYG3P5RhcTiaKCV+Esk8uGbsUEFPN4uvNkR
         NFi/mqw7xC4dfK06yBSlCSY0dQcDOhpMFn5dxW30ZAzSWpQ0QAWlTvf2zDHlK/ciEyg+
         Arv2h8pPPKP0SCvfChtpK4pTCdG+YQszILcMdE5qVOgjajVJmxSId8oydUl73qncfHMA
         EAb0fnu+d4HXjygMFuoecn4644pCM+gis7JhTMstEYe3FJoyvH1JUm53kVhw9sdbmL9I
         oVcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086517; x=1797691317;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+taYE/Q7/hrHYvsjlumMKPJ45fOqgdSPTaj4i7pEcSE=;
        b=wXbQswZiyDMvjQ/iN+mgFC2Z26Dla+FZwf+tLvOTyRF+a4nihOB1bszzS/2YLWhdNt
         bF8UMTzhDIm9gJefeLKOm9jHuEbd109/LZc31QEUv+Nu2CGyxUjc3yT0f/f9XytCoGQy
         Lo2DCaS61UcmzGG+AIOifOaThnMmdpl51u1CZljASklIhMPF7oroXgug9Qs47F+1eeZf
         n6i1PGrK4ESbZEhq61OAAOvRwP5TEVbS/36PogSeBEtfBXVszwY66Wf6ocs8IwmFGIwX
         6r4wmrBDCgmW7oYaN0MWGu8lswYj6DjFidNHnMdA8Dc/XfN7ICaUtA5hmYwn7h6HS30z
         Xo6w==
X-Forwarded-Encrypted: i=1; AL+hErHBg93OWwvr+znUZoea2zFoBptgLkKiUEWnvkVv/qgduJcvABl8cK33wJRXJayYbuX4NhaRMf9RsLqzWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF0gANXDyOtNvknxXqxqzkWS/DDpFqiDJmqH5SvyTPH0lhzL5qJ
	du2cR1wL8+XM4c9b0HEXC1qYZVe3xApVqN21PhS+44QC6n0Ra9HyUVZW
X-Gm-Gg: AZFdTZcIlrLsHnfYUlbIZn5xB+OPjY0ZcTuzNL055+RFJ2y5E2v7cbVpYmrCDV2UMcd
	J70ALFdY302KXAu1O1sziOPmd+i4pxgOwb7FE/0MpWhiq9Qs/5rXrJ9gRJz9WF0ODkdNwEnyCNk
	mm5Ur7fq2L0VLqctSu/FRG3L14QdnO7UTbT0P/nSAgZDQltGvwPqXKyfEatplfH412kcsIitWkD
	UuJaaHQ/bU31xH/1bLZ1egNPeEjLQcA1uDAfJt8ZIMb9u0+JAxwdX97RUEMAqztFP8u49+CZwQi
	Z+2ZtUhi65GRJ3l9YNy+YoX6EbNMgD8xl4PTAcaSZgiaadqcnwu992m+kPUHrxuk+7KpDhT3Q9z
	CtUAvHKMvwt7s9qlzPbcmwreTV3O3pX4cLIfKBKlZCNj1+DJHNCv+L1I3thFXPBpvZan6w0yKqe
	iEhx1pXGMXdzuT74KjB+sWDFJhdCQnDDwiSqiN5Xbp8YFnbbDoz33D3WxpgspueIYx2aT22ts0M
	J8XjWUIdnL6Vcmq8Qsn/5LmGDAnS9U2T/6bKIDHS3/1u1Insl/Z9MPjCVGsQ0ghmsGmzqr4D5Xo
	T+cGZ3WS7Q77lop7syhbg0kDU3ltbNmN6HQ=
X-Received: by 2002:a05:6122:3107:b0:5f0:3994:62e5 with SMTP id 71dfb90a1353d-5f18022bf5cmr768972e0c.15.1797086517611;
        Sat, 12 Dec 2026 06:41:57 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 71dfb90a1353d-5f17df55010sm668529e0c.12.2026.12.12.06.41.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:41:57 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Ming Lei" <tom.leiming@gmail.com>, "Jens Axboe" <axboe@kernel.dk>
Cc: "Ming Lei" <ming.lei@redhat.com>, <linux-block@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH] ublk: don't return NEED_GET_DATA for shmem zero copy writes
Date: Sat, 12 Dec 2026 08:54:07 -0500
Message-ID: <20261212135407.39d9568643f774ff@gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
pages match a registered shmem buffer is still answered with
UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the buffer
index and offset encoded in iod->addr with the server's buffer address,
while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
The server sees a zero copy write with a bogus buffer index and no data
in its own buffer. Skip NEED_GET_DATA for shmem zero copy requests, as
ublk_start_io() and __ublk_complete_rq() already skip the data copy for
them.

Fixes: 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested in QEMU (arm64, v7.4-rc6+ and axboe/for-7.5/block) with a minimal
ublk server and kublk (-t loop --shmem_zc -g): shmem zero copy and
fallback writes both succeed with their data after the fix. A minimal
reproducer is available privately to maintainers on request.

 drivers/block/ublk_drv.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 0699f22714f..b7ce3c7f53c 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1812,7 +1812,8 @@ static void ublk_dispatch_req(struct ublk_queue *ubq, struct request *req)
 		return;
 	}
 
-	if (ublk_need_get_data(ubq) && ublk_need_map_req(req)) {
+	if (ublk_need_get_data(ubq) && ublk_need_map_req(req) &&
+	    !ublk_iod_is_shmem_zc(ubq, req->tag)) {
 		/*
 		 * We have not handled UBLK_IO_NEED_GET_DATA command yet,
 		 * so immediately pass UBLK_IO_RES_NEED_GET_DATA to ublksrv
-- 
2.53.0
