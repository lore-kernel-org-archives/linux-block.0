Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196448;
	b=O4Vl3eJCK7bIEZkqwuhf8PHW2jROLjJj3E3m1tYoY9YxXiHuD2WMSx5bElTQMG4nBmkt
	 ljErq8y1wP2hNCMvTgVnYM+v6os+nOkYkBG//5Hd3z/ajxH15JcTTO6yxIAzNU/D4InbG
	 vSGNUhlncCg0UH1MhSZhiyZ+cs99DCFg+qjbWKCtADChtJFmTx8Csc3JABgxS8iz2F+Zf
	 aCyr0+U3YC1J9vnlyCoopExiF2aD/mVjQqC+TvxYXSsXXwtnuyM3K2oLbZAg49SRPv3so
	 AG8yDiwgobOLf+EDU203D8Qqae8v850e/qx7YRje03tFhYKjNOjIgEcXyMbIGv8Mm0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MRP70dhh9/3gvegrcp2S3Wyup/dkLABu5ULfx1+QQwU=;
	b=bs0Yy2Vr5m2L6WynCAlAeRMVobJ8HMHc3RiyFC2YegcAlHLTY0FAkA90+lfKzptwfY4E
	 LkVeVTC9aAV9NuYTKyztUI5bvqDHBfkvOF9NFGMibc9VzrGAIXTHoyvyN+1Zvl2howcY1
	 pd3oNlzmaZtSQwzwm+KMuuiuZJ4tJVK7HLSd3Pg+Xe+XSWDJ3hWv/2BNrLZ/Fb8upGFlu
	 9oI9dTHCRN27ogS79KI5tngaV/J06gXwKB2oYf2R5zH8T9snvPjNafM8nJm71Y/EV3nk1
	 7Upl+q1pX8aZmSbnAjOKPL6/+vuoATHucOBMQePQr6jyIyj0tzN/VJcPVLYQY+T/Qjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgE08+tI;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0AF0606A323
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 07:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0AF0606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IgE08+tI
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-843cf077f10so17256444a34.1
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 23:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196447; x=1796801247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MRP70dhh9/3gvegrcp2S3Wyup/dkLABu5ULfx1+QQwU=;
        b=IgE08+tIV1DFXs8a3ssrILRdzBHH4c1dWyh9v6If9RYgTw/n6fbk39w4ja6nzC3oul
         qf2kHm/IC30hRqI8eB55OFZKnHstqrXPLBy3Jehf89gYv81v/sZe9RuvYpuL/DAtQsSy
         ZqB3YzZXDXFg3VRLhoPysZNYVE5Xobbp8AZ3YUOAmqx/f3g6vtjcsgnEKGucarcDjvVl
         /rjKVwyQ02YW9YwVsSP4ywTWk2iUSXFCFnk7Az5chObVIU/DPyrCFaFb4t3cqIOBOmoE
         6XQXyuPVhe/4eKUGfb+gr10jC8aQyh9TEitpzyApzledcm0yYyjswfYqR4VNdT+vXFBI
         jtgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196447; x=1796801247;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MRP70dhh9/3gvegrcp2S3Wyup/dkLABu5ULfx1+QQwU=;
        b=Ecx6r3mn+4kTGxmOzfAFoeb3/bYQRC2B0EOMFbuWxfNpIf4t6/xxOFqy8/05aso+NK
         YRQzP78DWaMJnFCb8wF3pnT1W8Tpuu+943p79sCqBEILF32m2KyG5CuISOclKevQlo/W
         PkmOd9sygayA1vEARNduloEsqLatNPYcdZyKE6J9wwQgnEhQ85ABxiLTdldKZJBk5mJB
         Z5phBIuhDrQpc542bo0CaUGolhgIFrdfAfC9wSOsOk9sls75QKrgGOE9oSOHdYMzyMoz
         KlSugAs+j3EnU3TwhLkkLuLslePBHJmlCTrsAhAtQTHa+8Mz9VWAXwDYYEh2pcYlwcL+
         NDQw==
X-Forwarded-Encrypted: i=1; AL+hErF7GotmhAuE759jKFUwe0/4tUjpLhzrV/glMr2V/SeZ7BQ5gmANW9YLwuf5JRdKL9D7faaUQN4d7IGQAQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+EgTW4INTPGrl+oggbdLg3+jQdsz79bCpBgYgF1aOw0bhnk0xc
	J6NqG8dNI2EfUaPB0ZS8WqzNoxD6Fin32Qm5paJFnBarn/aO6tVHeUpq
X-Gm-Gg: AZFdTZe2osM1W4jtNJnNlRO+nto3cJBXPlseFMxz9JXg2NiIF+YA9N8jBeyNmezg5Hs
	s9hNlD7KLThKLtibBxwCRkZ6xFnUOmvbffoB9Pqz8OLPPCQaH+5mF+Vvr80/TgQ0PT5yZ0MH1Xg
	AkUhuMPYH+qqdKh0wvmBkJZd+XnzxUiWmQCbTFxuNTXRVUCjt5/FjwaQSAVgJxcEdZT3z1t2lAS
	tA9/WZ0yFC2kazEYgpS2yPtb41dY786F2zf1MhkzQkCevtyNZ9qAOHSY38kvLoJ98lhiWRlezR0
	uGKvJbAmtzfmyyPuuVv2QrVc03W11zhyoOUv5hW7Fu+LzJJgKvc/8UmoA8gdlTJndqYX2RfJx8A
	Tq6kL7NNQCWzdgJ+dMBLmyM7ze3ls2D/epTDGCExhMOb4yqAZBJI/Ww/QSgCBSYPHYTT3MU5QPN
	SHcovH+4nfZGzpmyl73upR/5gnRsxVV4PPM9DOiXo0CMFUnxo+cexmk1smKZafI5xjWDPl2GUcy
	foAMvPUU7rXhPZP/vb++u+kX6/n7XejPANLeDTnb9wA6gWkrM4izt+U0zrBu9cpcczPkz7UURzY
	/XAsAPSEKiCx2XUvIZ6QWdDNbmEQLuHpdE6EB1QTg2/Z/2PrkcnY4lFKxSVFBPNJw+NEpT6WAGe
	a9DHCCF81vI9O6+t4c6vy6FwGgJQ6RNMiN7pFmbySXO7bFIjMenHFgyvTFA==
X-Received: by 2002:a05:6830:6411:b0:81f:8a6d:7b52 with SMTP id 46e09a7af769-8631593a1cdmr39548256a34.24.1796196446774;
        Tue, 01 Dec 2026 23:27:26 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863168bdaf7sm29355597a34.5.2026.12.01.23.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:27:26 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: [PATCH v3 4/5] ublk: fail a short zone append
Date: Wed,  2 Dec 2026 01:27:02 -0600
Message-ID: <20261202072705.1288588-5-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202072705.1288588-1-tom.leiming@gmail.com>
References: <20261202072705.1288588-1-tom.leiming@gmail.com>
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

A zone append that the server completes short is ended in full, so the
caller is told that the whole bio was written while its tail never was.
Requeueing the rest, as is done for a short write, doesn't work either:
the rest is sent as a new zone append and written again at the moved
write pointer.

blk_update_request() fails a partial zone append, but only if it is
given the short byte count. A zone append is ended by
blk_mq_end_request(), which always passes blk_rq_bytes(), so that check
never sees the short result.

Fail a short zone append with BLK_STS_IOERR.

Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
---
 drivers/block/ublk_drv.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 61da50dcc298..ce4a5fe67b34 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1602,10 +1602,16 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
 	 * - the reply of report zones (DRV_IN) can be shorter than the buffer,
 	 *   and a requeued rest would rerun the report
 	 * - a requeued rest of zone append would be appended again at a moved
-	 *   write pointer
+	 *   write pointer, so fail a short one here: blk_update_request()
+	 *   fails a partial zone append only if it is given the short byte
+	 *   count, but the request is ended in full from here
 	 */
-	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE)
+	if (req_op(req) != REQ_OP_READ && req_op(req) != REQ_OP_WRITE) {
+		if (req_op(req) == REQ_OP_ZONE_APPEND &&
+		    (unsigned int)io->res < blk_rq_bytes(req))
+			res = BLK_STS_IOERR;
 		goto exit;
+	}
 
 	/*
 	 * Only a READ on a device without user copy, zero copy, auto buffer
-- 
2.56.1

