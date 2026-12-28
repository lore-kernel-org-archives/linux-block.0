Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466080;
	b=0WanStUETW1z8aphZVzOmDx/J923m7zZ7s48E/woEZ2/YJFSkLXoP0TR2XD2zHOKO+Ui
	 nLPW1Ce0F25HtSUCqG4W25cNAXf5YxrDtQvOXId5iKSjdO4lEaYvqJ8o56pIMQVn4qETG
	 0e2GuIfXIFbWCYAb6rg8/ufWpkhIcwY0Ox6Qw5e6ZS/1XbnupnWoQOYWMYbkxwRiQ2CVs
	 yIyxwQvYRTejB/Fdyl+GYYViCIJcmLxAmrR+c96RG3TUBQF1pTJ+l8AEcGVwyhj+4VgZ5
	 gxDW6RtyYzxFsXkCAwD7uvwqZ2jPqwJ+MxO5cyfmS0OyuBse/YaCb4KuwKGlOiZ+kzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kQJqwOXeCuvviFNAs9W5SZ0XcwlXBi5Y5jEgoch978g=;
	b=qgFoRi/OiUIWMwWOR2D3kVnPixnOoIj7EVdDJNt1i79AAKlIIrbSsBD8uxZBRTCYNUsO
	 ZoMcZWzDwrtTfKSgC2OxJ8c+YKUy3mzJD1H4kg9PgB4x9XKR/JSH8crt4LUh8X5ySgoXL
	 VZ5YOVr2iEcdJVzr3vdDWHH0N66Jia9zQ+8DDWy3cHhX+szs+ZzG5wrpjIHagTh/cYB2c
	 iQh60kJcADfXrPcUsVD/CbhA22jTcR3FaSfTAlDkol44dPkXskuiyQSAoWSqWIWAkw7Ag
	 q8qRgkLnrLCtayYf+a9xrqypBle+lHeJc97FBH4hQb6VGoJdoQ2JFnRsjsa61GEqbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJh+bN5w;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93627606A682
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93627606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XJh+bN5w
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86649c37069so3608059a34.3
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:54:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466079; x=1799070879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kQJqwOXeCuvviFNAs9W5SZ0XcwlXBi5Y5jEgoch978g=;
        b=XJh+bN5wEIjOs58rmf7Rl7vdEpOlBupj8sucWqnUmhLlBH0FH+c5A1cEYuo3IjmIVV
         03PCrwQY+cFS3kiG+jUs3vh0YVHkbO1ztWTzwvZjyQbJDtIkrppIr4FpqOTt5XlvPdAd
         Zns1lP6J42qhjKGo2JHaJVoCKteXRdAkq6Osw3KVUY4IfOnZPBhAlg5WqKR6IypHbE10
         h4eNyW7JaiY7vNsHbCYncyBl9P6WQ9mGH4vh3It3tCkqmh6u7O6o1O5MlBm2Ax7rxpfr
         V/xDWNYVTPKSkjLgOLWM7OMx0MywF1dp993xUj3n2AeWh6fdVWbk82Kk/99XTYOrBsi1
         ztVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466079; x=1799070879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kQJqwOXeCuvviFNAs9W5SZ0XcwlXBi5Y5jEgoch978g=;
        b=p4VRJRPohMKFE3Y4XMcZgL8ZT4u7MKE2cAJJuBD7fAEvz+4XALwWRiwZr2YIz1SWf/
         ExFUM/VjGJY1sestk8gPrLTQ/KF0fffQ9b+gxfz3jFop1hoDutq64wM8brThRuygzBkN
         43fbUFsHSVAXg/H4/Z/Zepf97U/NS8pYa0eOy5ZcZsKyBb3lo4+x/JgQ4scgfSzG0EXN
         2UHG/Zt9oG/42DZJAvMK2Vm8aezBRf2JkTX00KP+iMbJr/pYdHtEUa5Lj79nqvQPwq++
         Fg3CPHJX51Lf/y8dg2dKE0nSRCQXT8ayAaFn02Cm5bcW+vR8wMfC3LxBegH4A2M/1bSi
         eUZw==
X-Forwarded-Encrypted: i=1; AL+hErFNE/QfPdkgzQ+QstYHo69UcmwjXCpZO/1tWVNrfbxYZAxPJ8ryxgYPXWe1MEnYDoheLDgkznReBr0vfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2I8RNm0j4XMCV79m9E1a2oZqVKQabnqLdaadwNpyhLZuyFqer
	E3s8/Ofk8bDuFdXYBJrQXlcapZRn3kN7yQ0oQnwtSYD9pDUoz3bfOv8K
X-Gm-Gg: AZFdTZdfI8bl9KlBACvuQqM/0Seeg+6pl/Iu1J4/TUzpbU6pG9+/JX/2j4WpZLookSF
	kyG8pS9O1LtpN58fFYd/RRuskEfPUXqZ9wQE7RRNaGFe2qEoq/As8jV14RdRR01s7ju6QP9e7+C
	TY8HgzFnwEPBVDo9IsmFwQziDNVP+vQt7yJtc1NG7Wu95ITyHM1TLUMp5QRh6UaRfMay68BLC86
	kB2uWT04Y2UAFtC+Ut87ClZEX3miiUEzFL9ir3VMOVDn4Qbc4zhoGCtKdLlWhk93XOO94vzoQ1A
	MxNLcHuevcreya/O92XuHi2KibkU5G5Ch8fcJ0A/ikeacLOSU3C64uy9vKi+fZf7flsZd2fRaRo
	GLAWF+Zit/aaXHvbS0C1rlq6Pdj0G18nSICz1Jz6PNkDp4hChk8y0vj4TRXExBy2eK2pZiFCojM
	rKPmzZ1I1sqTK6cLJPwcKDEn0kOMOakw5AJxfP78XEvOILO3lNOhdRfDttInHxiG+7ZL3erpMY0
	ZqxlR7NgATMZGzrqDEoK77H8g+Q1oT4zVYa/rkysifiwpTdbx0pUufYh+88cgqhissAvempMIWh
	ByjGxznTUmnqFfhVlHg/hkwwwyg3+GtnY9tQuNlvNMpN+dx1m6O6cyRym02aoi3Flpn9d8WA5D4
	9+xK/ajqmhgJPP/ybZsjLEr/x/cuACV4rRaWoIBO5QgkkvkVKNtKWESwVxZBhtVTp+H4LZnjfQ6
	f8nJESmg2yE7MJdHzZ/OE9XLNWrmUKwKkcLuDVL4c=
X-Received: by 2002:a05:6808:5093:b0:594:f22d:8986 with SMTP id 5614622812f47-594f22d8b45mr980802b6e.54.1798466079582;
        Mon, 28 Dec 2026 05:54:39 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:39 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>,
	Josef Bacik <josef@bacik.io>
Subject: [PATCH 6.12.y 13/15] ublk: don't wait for a completed flush data request in STOP_DEV
Date: Mon, 28 Dec 2026 21:53:21 +0800
Message-ID: <20261228135323.3014430-14-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit 6e20d7392e86ea14c6a3e20a83cce9c2220106ec ]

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

[ Ming: 6.12.y has no batched completion of requests, so there is
  only the __blk_mq_end_request() call. ]

Fixes: bbae8d1f526b ("ublk_drv: consider recovery feature in aborting mechanism")
Cc: stable@vger.kernel.org
Suggested-by: Josef Bacik <josef@bacik.io>
Reported-by: Josef Bacik <josef@bacik.io>
Closes: https://lore.kernel.org/linux-block/1797484374.ab37f673ca09@bacik.io/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/7c2c48e8129e8b2287a6df88830c87f14862137d.1797605771.git.tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index e92c559bf059..bcfe09372369 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1046,8 +1046,14 @@ static inline bool ubq_daemon_is_dying(struct ublk_queue *ubq)
 	return ubq->ubq_daemon->flags & PF_EXITING;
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
@@ -1120,10 +1126,13 @@ static inline void __ublk_complete_rq(struct request *req)
 	local_bh_disable();
 	requeue = blk_update_request(req, BLK_STS_OK, io->res);
 	local_bh_enable();
-	if (requeue)
+	if (requeue) {
 		blk_mq_requeue_request(req, true);
-	else
+	} else {
+		/* see ublk_end_request() */
+		blk_mq_set_request_complete(req);
 		__blk_mq_end_request(req, BLK_STS_OK);
+	}
 
 	return;
 exit:
@@ -1712,7 +1721,8 @@ static bool ublk_check_inflight_rq(struct request *rq, void *data)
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

