Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568537;
	b=bH19OHwWePkRU//WwTteKkgac1HpwToEY7QVwrTV4RhZP8WrGI+D+ypjldPETrqW6Opm
	 jjBWGYuOUkBdKQi5H4Qd3nXTRsgA6FBtfKUU2q04kWCvOvZdiXp9zZTNKjAljOtTTCPNI
	 sWrqWP6k2qsAHYD1oviBbPNEKaBDcM9rNrTGqmMvYcBofEe03WhP6avf4Rj0LW1SyO4wW
	 uGSgBLiwZW/WD6nuiXO8zTey0iL4UpfBYJgyzx0qpQHZ4McBzsYxVN2EdsWUCVAQ2YdaX
	 HH8V8bqxOUSkzzLpCPDQthjIuAczsvgUtdJ2ENLv2X30VeZH9Zt7o2jjKsfTku4B3uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
	b=I7L4/lTjMSdtR4WKA73M0YLkGleJzos5h0P3yRUq/hM76C2ixf+za9fdngYyuyoj1GrC
	 bi7i8pBJgb/r42OxDaKMASGitcokv0nLOPzayOky18p5BN0r+FuilbnX7SdtAj3d6cwJj
	 3y1u8E6iSinNux0jXvp3emJ+jNgvucEZC711fgVOeGq+AHCQMltjhWQzsC+B00Qm4TZn6
	 kc5SMhTKT2ft8/fNTHCvb2SwwFyKZ9B98j33TX5Z4vnnAMJjl1Fx9wKE0AB2qhJRSWN4a
	 qSPdPDXyMaaYxEoWQVkSu3g4URPQZyXwD3waN3D6H5rkCFszRCiEk9k4bWFU3DmaoMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiqtohwK;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF42606A31D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF42606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DiqtohwK
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71e022635e7so842401eaf.2
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568535; x=1798173335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=DiqtohwKwI3HrelBBTsuDaCOn7otSVZWPf2DlGkwXdCBQIb6y9T37XwSNAN1+MxHCd
         Snypwel8IZOfANCf27apHeBBJpJk4+Ez4BN5cpACbUSATn2EfAsmzYf6Bwq2aR6l7XBQ
         xszNvhkmLQh4MsNT1cQPIvK1G0QXt/qr1lBy4XVVfSbBsGbrvfus2D8X0tFItt5Xvtcs
         +JNT0wiv0oirhRAeIQin+zi9FPJ+olRf9eSxvT9wwMiqhLDlUaC/b2ssY2zU1NRvhOP+
         /TvlwNsEng8fCuOqasQVKxjrsf5Z1/EUX3BA3m/ZWGAMhp87Xs6spLr7gYbFHS/NL+dS
         tesQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568535; x=1798173335;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lpbgdKdevcSiVC22Mcu+m2FqA1I7vWHj+5vrnsSms7U=;
        b=q+8HhjcB3JuZJJDKfZx8aZGGOutPwM8lo3JEbl84vtWLlZgtiK1UOISPVVn8kM7X26
         XAuvO9Y94O9hH/l8zsjsDztJifNbndSqRUtNTVJ2Pt7BDqDFvrrbzGIc0eKR/1mCX5Aq
         CnWGuEzS03hGP1cMiLNwXSPtBcX4PmZ/D6qw0js0z208AmdZi1pT5/8yRhMexds3i72K
         q9SsRc/DD4orjgRm3rEQ612E02AjjClK526oMyvkTDcsCsaew1EYM55Q0Ev1Hprj5aap
         otuXNOaWtiHY4gL0PdB7kr4nwmtU9EOQEvMPWz7lZLZjtSyYOo5xr3uVNrgNUC4/qpQX
         Te1A==
X-Forwarded-Encrypted: i=1; AL+hErHjzEQErw4cD30f7FAtqjdTw5WdeMs84bkl4xyeHlYgIIl0raT2BJk1ueBggXRfLD0v/xCfRsgguORrUw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEhoNNjeGkcuwRUAn22PxtW5K9VElMpPf0q29Ms4dgLEy4LYJ5c
	Kv8bnONn5jWvaTrsqjtxuM7vzQDX/qc+8amyJUcVvjtC3SbDNltdAm+k
X-Gm-Gg: AZFdTZeulIb8ooSEDB+L+AmZ+llDIsZf7LrIHDCMTa/LwWYBqtgIhZC6v7XprbsSDAb
	Pl+QvncnTKqWN62VYmtY6szdqQcTWcB7T10m259fPSGrhWo9TGe9TUCkzlBw2Udzwnu+i6Xjj0P
	b0mqF9gSBCj2pt5+77DZ/pBtnmePel8Wy183HDiOsQGYve4pe2w4JLhNMCSWz0HHIqAxH6dxxvY
	3SeeiiocqEPrmFXd3BQgIcpIPfHtizdeNuUv6QHQ0712xvl4LPOHaCmQRkVsnbQIwcq5CbAk5EY
	57UYGaFQ0HS20HXYK+8Fb57w4817CE1BG1CuOUbNPTZ/zT37/gntrAJIC1q2aWGUfYVmGpKyoEX
	4PFLdUngNxoQcTkikcGAzrsEBzmSxu1Fc/bwnnZcSSvfgx65j1jPdjAk+YC7OcJ4o7F9S1GwYsj
	HePUxiWVGpF58MZOB1lWLlNwewuPJVFst0sOz3jPShyn90reUNO/t+0kmZX9iN63al12ZNVUAbO
	Mj5Cs0hI2AChrJR2dkGMg2UPNq8b+vc9ZvSF0nIMDiAQJXOShhqFRS+E7zg3rwBa+TAF+m3q6XQ
	LKhnKoUaflyfxl8HIs1fdOJc2fEo6pyDJkD/x7DTlU/bmvTUb52a4Qln94F1fKEWuIZ7e7JjF2Z
	OAmts9LVIuDYZdo7hY/PcQ6H4ZI0YRFhmt/yJFubpYp1PWrHYNf5L6xuVZJzY8E1lkVe1MjQ2io
	XO8ovMTY0aJLkAznPCXPZPLV+af87DKy3dE/n0YGs=
X-Received: by 2002:a05:6820:200c:b0:71a:e645:ddc3 with SMTP id 006d021491bc7-725d7e58aa7mr3173082eaf.34.1797568535617;
        Thu, 17 Dec 2026 20:35:35 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:35 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH 2/6] ublk: don't wait for a completed flush data request in STOP_DEV
Date: Fri, 18 Dec 2026 05:35:07 +0100
Message-ID: <7c2c48e8129e8b2287a6df88830c87f14862137d.1797567835.git.tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797567835.git.tom.leiming@gmail.com>
References: <cover.1797567835.git.tom.leiming@gmail.com>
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

