Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606994;
	b=b+Tl3R1RESfKt0xMA4UGBINibeE7CD7pPCnh3JPIDGmYWhS4uUcSgruI2el1NQQRE0h8
	 0T0bIl+y7vL+iGZINNJjOB/ZNK5r9vhDR9gnz2oWP+SL5xThXGevnrfKgMKkiMwMwYfQd
	 aEwnLRD48XhBB2les76acIZFiwnLC50mnemhHKoUfRvwSPjM1fK1MluEzjGKNMEY9gaPU
	 K4kuyLL+bu9vcVhG66M3uf4fKFGBQEkoH4bgKJIHElWtF55F3Gb1KiGVtWjYOrXTkiseM
	 mgWBkRKFWX5Kr6CxKzYWcRMRfH0pvawkjRep1XaCtiol1/GBtVd2IomYXxKcIUOUSug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rgDbBkkGEnPBatuunsECWWm7l4IueXXyBArRpr24nwU=;
	b=bhK3IE2+/otnfqWX6zLn4/Y+JZA/DgECpiOta6iz2osBE9+cXjVhn+8Pw//XR8Ylkz7b
	 9kSf682I5PMjiMhye5s8sklgsjX7ymirvxHce9YZU03eoPL27os8RKdHnU7bIVFzD0Djt
	 l1gc48CVXIpv1F4JsJGUV6xpu0WaqhLIgK8jsgt0CprYxNMUTJos9M/uihsLH+QPg7q+Q
	 lMbQcG1Ioia1af0c2Mz5llbmXJMKOA11LTuQZVcCRt1l70ijH0sPXr/JHTHpo2oG6+Q1l
	 BXoOJE1s/136V1UcAky7chC6UxOWk5pTBfTxyEJuqALjx5nZabyy64HgtR38VTJ3YoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gy8t/Iyr";
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C0CB606A6A2
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C0CB606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gy8t/Iyr
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8629ef8613aso758246a34.3
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606990; x=1798211790; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgDbBkkGEnPBatuunsECWWm7l4IueXXyBArRpr24nwU=;
        b=gy8t/IyrfPlXjao16O2U7ABqUzJUmYLCZQHCMaoZASSOmmKGilPyn8NJKCR23TKr+T
         bG0eCAOVGoO7duAwikNlIHWeL/ECh7rq6cuf1hBYUy2fyeMWdGWMM5OGpV+rK4lrbGZf
         +0+2mUjgm3O/0GLNKbvGJjALOblgyy/K8H/o4ft12f4/c9G8thWLZwhUXMRy2++NtutH
         ECAgfbf7TDbrgqffwAHVqQvB+tAr3hQFj1HOxwD2ZJ/P3XjhGPvrJO+MIq4Ku+wUJXPk
         e7l/5lDSQuIlOmx/oQcrWcbq0a6IqVLVWFCl0xrnGSFYibpciSQQzfItcU586I3CC7UO
         9wJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606990; x=1798211790;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rgDbBkkGEnPBatuunsECWWm7l4IueXXyBArRpr24nwU=;
        b=OfrDvxbP15iMMoe8NbrtmlQv5u6YC6c2ONNajQWzeClgqXqhdevqG/SE0GW96D2v9b
         ox24NhGJF8FnpNAFOlIM103b73iZaKjkGtn+aGo+Dz4f5v6tcbGU8uhdxb+jlhtO24UN
         PK7t+3G3Bf5bk/+1Kv52elP/F7GIOct0KUyGrEjeIxIxsW0gxjNeHPb8ljHY4wqy97vU
         IMTyOda/JsagKTEHGDjO5G+ylg4yip7Xq/ztkjHkbgOh1OH8dOTMPwuP61o2Eh1tPwO8
         YA29TgzEXd6zW3SyElJnhsfDvin/i0x733bBGdNlNIsDZcv0WsldSE5jh7Ln3NtxP9Oz
         0NHg==
X-Forwarded-Encrypted: i=1; AL+hErHsQvelyRxTcu1eLSIw//6cZkF8YSfd/XidmOwXyzvrJEjPrD1zfm7bJI2OMWa/2LRQ7GObTjgWHmivfg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKftRVHr83KxMK0m8rk8dXccmtkRjVPIlPzdgbhxmzQBq2egoD
	NeaBPgL8P6oI9wbw1yoQut025kMyx1aLG5dCvALLWJIBAAPrvNvTbDeJ
X-Gm-Gg: AZFdTZf56MJjl/T1B2/TXRuzZisf0T/8b7VieLv09FSVxK0BLVnYG8yGdCEJf9xDSPe
	t8XF5q2oL3I31M8DbKDBzJA6GZYMuqmyooMhBGKVFPQtdlTdGZiWL7t+rzWmnsahE/j+MgwlFmA
	7b75Xw0/Gycu2tCJGVoW+y2b0ogJNdA6dC9RoR4QRl2h7zuNuuvGV8Jhh3U323IT2ky77AfkKER
	mqDaWWsSO03IVSqgM3FSqsmgud2JIAHrH5ZgPzp+BP97mtuTrRkzrOyFSqIWNxoDGONhRBcSPCu
	W26NiGuY3yGGorerihXk1xQrmslifr4pRPPAYBPMMdFurFFZqHzUgc6MTLqxaxx2Zr1OSFNl0Uw
	6S10ENEmdlWcSP7gabukNQkxv08RnC5wh/XD1N4fji+75jL55pfePa+z1GNhSOQ8c0XuK2y2zF5
	wCXco5azlth057VwNe8oqVK1apvK1LmGaXxLVaMch1kiVyzRJUGfHyYFWK8ULXvH1/oLZG7pm+K
	vW1jzR8518HEaTKZUzjedJqn/A7wKvLQUlYBGd65TYhaAPLFKU3QhiG7ds47NhVHtQ1KYKouCbw
	/LdDRx+r1vv6T9D7apOXHDGFkAfIG8TebBzfECEsjeRTU1JyWhHRkeG+g75vnViFtpLTpa7PZFk
	qVl1/SLdDRS0RkbshiZ+T8mumy/pUo0UWG67aKG/tthOLB9zpUSAjQvSK63Wy6CbDcvjwNLIfqj
	/BqCePcWPclOZshLwHxc/OgPAwyEQu19tzW6s65CC9v4uxtPtdb/S3b48j9tWM
X-Received: by 2002:a05:6830:2e02:b0:864:4f11:4e35 with SMTP id 46e09a7af769-866303f8ec8mr4374054a34.14.1797606990184;
        Fri, 18 Dec 2026 07:16:30 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961ab882sm12000639a34.18.2026.12.18.07.16.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:16:29 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/7] ublk: don't skip a completed flush data request in ublk_cancel_cmd()
Date: Fri, 18 Dec 2026 16:24:34 +0100
Message-ID: <9172bc9fe8c44aecff68be1e6528be57c880ee58.1797605771.git.tom.leiming@gmail.com>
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

ublk_cancel_cmd() doesn't cancel a command whose request is started,
because task work may be queued for it. A flush data request stays
started after ublk ends it, while it waits for its post-flush, and
ublk server can fetch its tag again meanwhile. The cancel callback
then skips that command each time io_uring retries.

So killing ublk server while emulated FUA writes are running hangs for
ever: the commands of these tags are never canceled, ublk char device
isn't released, the requests owned by the dead server aren't aborted,
and the post-flush isn't issued while flush data requests are in
flight:

  kublk add -t loop -q 2 -d 16 -r 1 img
  echo none > /sys/block/ublkb0/queue/scheduler
  fio --name=fua --filename=/dev/ublkb0 --rw=randwrite --bs=4k \
      --direct=1 --ioengine=io_uring --iodepth=8 --sync=dsync \
      --time_based --runtime=30 &
  sleep 1.5
  kill -9 <pid of ublk server>

No task work can be queued for a request which ublk has ended, and
such a request is MQ_RQ_COMPLETE since the previous patch. Skip the
command only if its request is in flight.

Fixes: f40139fde527 ("ublk: fix race between io_uring_cmd_complete_in_task and ublk_cancel_cmd")
Cc: stable@vger.kernel.org
Reported-by: Jens Axboe <axboe@kernel.dk>
Closes: https://lore.kernel.org/linux-block/50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk/
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index d3459f11c695..6a39464c275b 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -2879,17 +2879,20 @@ static void ublk_cancel_cmd(struct ublk_queue *ubq, u16 tag,
 		return;
 
 	/*
-	 * Don't try to cancel this command if the request is started for
+	 * Don't try to cancel this command if the request is in flight for
 	 * avoiding race between io_uring_cmd_done() and
 	 * io_uring_cmd_complete_in_task().
 	 *
-	 * Either the started request will be aborted via __ublk_abort_rq(),
-	 * then this uring_cmd is canceled next time, or it will be done in
+	 * Either the request will be aborted via __ublk_abort_rq(), then
+	 * this uring_cmd is canceled next time, or it will be done in
 	 * task work function ublk_dispatch_req() because io_uring guarantees
 	 * that ublk_dispatch_req() is always called
+	 *
+	 * A completed request isn't in the way: ublk has ended it, and it
+	 * may wait for a post-flush while this command is fetched again.
 	 */
 	req = blk_mq_tag_to_rq(ub->tag_set.tags[ubq->q_id], tag);
-	if (req && blk_mq_request_started(req) && req->tag == tag)
+	if (req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT && req->tag == tag)
 		return;
 
 	ublk_complete_cancelled_cmd(ubq, io, issue_flags);
-- 
2.56.1

