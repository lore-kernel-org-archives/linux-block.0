Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568527;
	b=Mgu/OzZjhDIL/UHz7YQvqYU+uVOlq/kv/hLqLkQ/pOpWtj3tfTnzJqCjugg19trclTlp
	 CQJhvOIKEpjKdhF6EcLmn1he93tQyNkggGog5/c5BEHajCcSujTN8ls3zg3bMTEnZNkC+
	 8ULCAOpHF349KefSgLc81NIS1web4sMhxhPnG3ruWIwMf92vHt7URp9cnI7NtJNnU/x/H
	 oH14xFrKVMnF5efmcePu09/bXLjcd46XyElu/q4JUUGf4dGQ+4IbMbfAxCsXlnm5l4KWA
	 pGL8t0pnSOOWz5/OeaiGGKf+nilrxR4YNYzQvA/6QyiuokmIzzhBuGgDV8A5UTzXSrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
	b=O62hUxhbwMIbxUCHXluIZeyvLaULIG3HVkxZi90ViRJvjMz7m+1JJRIrw5usJP4U8pdk
	 Gl2QuqErXkCRMMQtkIYwLwqYBkI9WB5F3DBj4o4dkT0xl6zcxfEhwARxrPmJ6fFeOs4T6
	 DwhOhEj8+8uGbQRVBeGYX+Ozn0IXl0DeB676I1FZ2q72Z6NYsguD+3v3iRLT7VB3uLbmB
	 IaX9xOdDd9CsOn7QNojvqzdcKSxrPcXX9n1ws6itUwNZHx9Hp3x8t4UWh+9RwnPmJMZkd
	 8jzkmwwo3oor2o3Su63grcKy4UBmwDfG/YVb63f/wuYdL1JwrscK0Eq1NNPXKs7cAIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrDkCSLF;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB08B606A31D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:35:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB08B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BrDkCSLF
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-46556b9e02cso246589fac.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797568526; x=1798173326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=BrDkCSLF4wjsA8REXQvCpKtc+SdVyFWF1XdqFzvyG/LRaSD5ysVd/2gFJbvLOryWt2
         i8s9g1OApyfyI6Kw1GaaFzTNH+hruIewU4C6mINCMIoy0Z1d71KkrFD74BlzTc/rFHVj
         0ofWpLbLdfuEP+sb1m6ogz32F87FCBMPyzSTo4tSccSBd/aR2BcDPfdllkqMr7TmDTyw
         Xz3+KSJ9jwjH21PqBe8yq11kaBeS5M4kIRfk719lh4z+dGRHy0hknSm8WAShNh8lUMKi
         JXIUMR+VWxhhsffo+KdFK0V0PxuwUtl+Cusp8Rx51bZIPprVpXmYwXh9fP31V6MbGKUm
         Hy3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568526; x=1798173326;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BqL++0ihKjRzbL/l+604DxU7m/7e9GzdNJV/TPpVBBE=;
        b=XXfh25bkcIM44wRMB3SS3eaEtEWLfX6frOtlaYgGfjah8VwyDsmioknAP0sKRZS5L/
         4eYpznFoTEKigvLumoLJZIMBUBxfiqevEe0h5s5RnrAksRz6U114JdQ0Sl4/uwxXvaLE
         uGh3eBH29xqJWuAWBnmgOnJNHuNLz/qQIK8LOdPEFxkLfQmuWuR6MyCtDltliqqs0GZQ
         wFdj8TWfGQCDfYgFJ1yrwgrjnqLOZedg5r1O+ElNT3z3fQwPgqPrmSYHydFJqD+8BR4+
         OG+AP9pMh0gY32ys8/zY3lEBr2qzC9PzzE9lsGs8c/aJmv5UbK0OwzHAl6ymZYU08XMt
         RTBA==
X-Forwarded-Encrypted: i=1; AL+hErFFY6m+UTBIG7CLsMzTdImNf1LQzx2Y8lDTx2FWsCvFqC9q0/RZxCXNbp5Yf7GltF2jNmRImcY1SNqoww==@vger.kernel.org
X-Gm-Message-State: AB4q+uHXjJvDIfJaVIHVd+4UloxzJD+rx0Tb9bsb5BYt8cB1GczREcjQ
	UXh2JmKaXMzqTdGX+3tc4KM/HSdn8K56xpsY2z6ejCRbEQw7CaErDeF4
X-Gm-Gg: AZFdTZeBI0d1T71d03jShSgLbL2SYztSyB8gHykv/lWH9EVXYtrGFGLq3wUICqsFSGd
	5IxhD6KV8UrKM2DFLWoT7Wwam+p+1rq/srMDWJVmoYKUUfuVxd7/mum/jM2UMS536TGi1uVDacl
	hDl40oNh7VfxI2tFsxgdwOWEJ/EmzpI8dBiKBt2UydNN5YKILyNvm34tmlweO/xLnIaowpcwmlR
	bQBQYQwlBidWHICRoZCc31JId0hRHbvI/WfTP00cMRqTZRBNXj6fz172Vu7eJI4rj2zlDxNe2l4
	w0f6Z8QyuwyMWM3ROrIBP8d59ufDuEt4mldAUKvQpfyFCnEO8jG/Qdxi4vGuMKDsdxPeCISjkQx
	BQhItOZ5uFcJR5tq16oNQvUFTvuJVH2HymITnY3FCAW7q1AdxuzpIovQRkcPO2eG+O4K1Otv2X5
	VQV4VtgIEtBVyfIh+tcyXBwsibCHLE0cgnW2dCMD1hg+Oy0L4kwCB80ih+iNXF6ZD+YkeU9vaw9
	DuRXGq5vnlS7QRMk+97DxlSyXerYx4X7saZT+k/rVmfD/mgojYzhYph6uxBaRNW/oJy3x3eAjLU
	kTIdfcuHOtmt92qH6FpRloi3JcTVZSw82WaJdfJwNvK3V8x80/fOU8FIKxwvKaV40wwuIKrZB6A
	fr8fMSiUToDi79jepkLwNeU54fxHNkjU3cAF3LLEWM2vi6JovsQQlzZVhhGM855H+wymxI0wuZE
	wJ2mtPlKRSYTsNdLEqA2pWVqx7fDr65H04xShrtp8=
X-Received: by 2002:a05:6871:3309:b0:4a6:d645:94a9 with SMTP id 586e51a60fabf-50c875104e3mr2612003fac.4.1797568525696;
        Thu, 17 Dec 2026 20:35:25 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506baa1732csm9485476fac.6.2026.12.17.20.35.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:35:25 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Cc: Ming Lei <tom.leiming@gmail.com>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@bacik.io>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	stable@vger.kernel.org
Subject: [PATCH 1/6] ublk: pin ublk char device over the quiesce cancel
Date: Fri, 18 Dec 2026 05:35:06 +0100
Message-ID: <7df73023fbc3e86d76956cbc45a2e1db19f83de6.1797567835.git.tom.leiming@gmail.com>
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

UBLK_U_CMD_QUIESCE_DEV cancels the io commands after dropping
ub->mutex, and nothing ties the cancel to the ublk server it is meant
for:

- on a device which isn't live, it returns 0 and still cancels. During
  user recovery that takes the FETCH commands of the new ublk server
  without setting ->canceling, so END_USER_RECOVERY goes on, and the
  next request for such a tag dereferences the NULL io->cmd in
  ublk_queue_cmd().

- after the unlock, ublk server may exit and a new one may attach
  before the cancel runs, with the same result.

Do as ublk_stop_dev() does: hold a reference of ublk char device,
taken under ub->mutex, over the cancel. Its release can't run, so no
new ublk server can attach. Cancel nothing if the device isn't open:
each command holds a reference of the file, so none is left.

Fixes: b465ae7b2524 ("ublk: add feature UBLK_F_QUIESCE")
Cc: stable@vger.kernel.org
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 61a5b69d1910..f974b23d05a6 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -5488,6 +5488,7 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 {
 	/* zero means wait forever */
 	u64 timeout_ms = header->data[0];
+	struct file *file = NULL;
 	struct gendisk *disk;
 	int ret = -ENODEV;
 
@@ -5516,15 +5517,23 @@ static int ublk_ctrl_quiesce_dev(struct ublk_device *ub,
 	if (!timeout_ms)
 		timeout_ms = UINT_MAX;
 	ret = ublk_wait_for_idle_io(ub, timeout_ms);
+	/* no release, so no new ublk server, until the cancel is done */
+	if (!ret)
+		file = ublk_get_ch_file(ub);
 
 put_disk:
 	ublk_put_disk(disk);
 unlock:
 	mutex_unlock(&ub->mutex);
 
-	/* Cancel pending uring_cmd */
-	if (!ret)
+	/*
+	 * Cancel pending uring_cmd, without ub->mutex: see ublk_stop_dev().
+	 * No ublk char device means no server, and nothing to cancel.
+	 */
+	if (file) {
 		ublk_cancel_dev(ub);
+		fput(file);
+	}
 	return ret;
 }
 
-- 
2.56.1

