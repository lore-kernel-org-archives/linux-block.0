Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401910;
	b=ykMxup2OGOrkndq+z9McPUUzhjgWMguY5MRqtvDXHScgDNAkuREPvs4jRqJDlXRwzswA
	 Ql+82PH4m3FSOPqA07RfUXw8j46Thb0ee8jUPFY7vQ9Dhr2D3wVIsq0Ol2SrK01bbseg8
	 10JZg0vHZ4go/7JlvBLCTJPKBR+wqpI67WHIohfOTySqHkrIs7gw4o38JIw+YyPA2jD+H
	 Hvt4GrCQydM2iMp4hJJA4SYB03tmefy4YYez7wa9zkmbeipRdU5I/nRmZGvf8UK4PPJLQ
	 kHzCX8CWg6s3ugxdooXHS+de7+dGhnhhPquh5LZrBIOOigioNxTqn3tWNqHj5db+veA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
	b=Vjggvma9M5Zq63Hv0+Icf3/xHJM7tHEE0vadPIvdi7RoWSwNuA2S5cKUpAd3OZQDjxqa
	 9pc/AP1q40E9WuKbvCBySPA5ihd1jIbCYUuwH2/mI0l12nQuXMekp/tKVIr3dZo9ckUEc
	 hb5LzKURYsf+YTP2xfk8+ke1e0tWtUaxFGx5quWP4jyVJiQ1zY4kps2JerjdZR82w5F2j
	 ko4RAREMBcAlyArYHiMLIbIvgjpb4+NYibuCmfNL0ddmH9OcsxsnkBipUbSn1gpa5hSvH
	 M3XyOFz4KG1nUFvxwBFlAdDbNzQp0zYqgsA/Vgcft9AZrlkPSVesw8b9xXh3dGu2nMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jypTA78R;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D886606A322
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 06:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D886606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jypTA78R
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1156830a12.2
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 22:18:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401909; x=1798006709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
        b=jypTA78RWn4g3w12jq8gPPtdNjwNM0HIxaxyAmMVSPzZvwzEYRVHrJG9lPCHSUU1XB
         2P88J3eow5MeFt/oZ1Tpp0hPMY0qHlxOn/KpEvM1WbIV7luDaJM5jXQv5ohougU7OPdn
         WUmvKtdaxu2e/lV51DFQkV2f5YZO8f9oZ6xmeeOeChZGXr62NcixYEa3BIZuh9S9K5wX
         n60L1XpZCB91TfSXaTs/Eevmm2+kDszhsK3xWNUlUCfJ5yU9lcAboozQ+xFvSQFr+DuT
         JHF13WtA/FkvKv6gUg8H2VuvXxl1fr/yZtzin3E8SdRS+EKbRN+XVTeewNAuPSgeQmXf
         MrZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401909; x=1798006709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GobeQ4rwj08jWUE85f80waoXtJzssElcADJu0Wq935g=;
        b=jVpwYoIDkMRL+gWtGmFAnvkHKjQd6tBwPYeaZmiSYf8wgMMPOu13H3DK9Phip+8Vej
         xsgi9lt4M+S3k6cpig3a8TDDQrzxB+x1SZoFVGUn9F4SCHMwTteq0RIfSN09BUarfje5
         OZJh3PRCrLDpv/x5ujqE6BOiFXnrOhgj3L4NjApvpBdGybd+GO53tsGzXMH+3wR8csDa
         T6NC5QE0DnLVLncBaromKsTsalqxxGIvVLT6E75rgHoGp9VBaM/WA+0qCjXgg21k8Jop
         PybqHJ+ZNk5TisqIQDEBSG04h6muaENvTExdwZBIZhR9pnDYYwiHdVBsVYR+b8qydYoM
         xjZw==
X-Forwarded-Encrypted: i=1; AL+hErHpud7rzZ4+cGQ599RYUWr91p7EkI/r8f3BNXon9zcc2isfVMKIsWbdxaX+EKOovBj1n1lQ4F8KT/pl+w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHrK+EN25DLbK/Q2jA3/MUjhhcLjOPnfPS9yQDA8NZdt4ZoKFwS
	lg/5AJD9D+3k5NzwQtQ2MU0GpKy215eqJkfhjPi+rg1GS0M9+iroiRZnZJu1DuvTlAxNOmk=
X-Gm-Gg: AZFdTZd7Z4tuq1b7OoQGoNYu/lyrT7P4hI4deznbL6iOa3qxEbiSP4kRLl4CEegfiHc
	MV0zDQp5gO+tOpDj4oTA4885YqFynFTjg0x69jRFwvEjMT7Tr1IiI/eugPapSBBX+7YfCoNDoGq
	oFhtSzqJNUFRUNFmFBqv+NK00VLcqjl9GiTD0Mqr2wdIPENSOGllfoLjJM8mM/yFSQiNfDOgS12
	38WBYK6Zi1BmBdsrTyc8r28xLH69NBJmeCO1FNTi9HW2QFE26Zbd7PQd+P859qbJFVKsqakvNlE
	sTj30O1VdrDteZgq0GN4LfGjmjZJvXEw57fO5ZG2wFxT3nfdFJVoItltiPC3DwBVg3SQnMtHXZ4
	wUpgTrLPwvWs96R7d5JHqYz6021ZirHb0i+Tur96x4kbAi8koZ5YaZVQeRberBoKrufN+76CTXN
	3SFma8sACctQNG613KCMxreelBnFIZCSUrvmZJqdrdUuty2cOleMHeihOeFgChZDt6DFExXkBaH
	rOeBInylqMbWZlaKGB9lOCzHDA5QnTFFEH5Kq84NcwhPV7WJqT/ZBP9aQEZw2h/Gg6D0pQsKArr
	DTZdfV3A10OPBWGlp1oetKLy/ipIme7yj8vVKIU3Hg0/ijPnFH+0yxVwZ0A6QtOPtz6ENuHPsxS
	TnX19fHwXsCD5wxdz
X-Received: by 2002:a05:6a20:a10b:b0:3fa:e66a:fc52 with SMTP id adf61e73a8af0-4285efcccb8mr1184744637.26.1797401909457;
        Tue, 15 Dec 2026 22:18:29 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d89dsm1494864a12.4.2026.12.15.22.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:18:29 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH next v2] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
Date: Wed, 16 Dec 2026 14:18:02 +0800
Message-Id: <20261216061803.397-1-dangyuyan0427@gmail.com>
X-Mailer: git-send-email 2.39.2.windows.1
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

In drbd_create_device(), create_peer_device() allocates a default
peer_device->conf (32 bytes) and peer_device->rs_plan_s (128 bytes via
adjust_resync_fifo()) inside drbd_create_peer_device_default_config().

However, if a subsequent step in drbd_create_device() fails (for example
idr_alloc(&resource->devices, ...) returning -ENOSPC when a duplicate
volume number is requested with a new minor, or
idr_alloc(&connection->peer_devices, ...) failing), both the
out_remove_peer_device and out_no_peer_device rollback paths directly
call kfree(peer_device) instead of free_peer_device(), leaking both
peer_device->conf and peer_device->rs_plan_s:

  BUG: memory leak
  unreferenced object 0xff11000028301dc0 (size 32):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_cache_noprof+0x55a/0x720
      drbd_create_peer_device_default_config+0x45/0x110 drivers/block/drbd/drbd_nl.c:4822
      create_peer_device+0x24a/0xa20 drivers/block/drbd/drbd_main.c:4363
      drbd_create_device+0x14b8/0x3410 drivers/block/drbd/drbd_main.c:4569
      drbd_adm_new_minor+0x451/0x8b0 drivers/block/drbd/drbd_nl.c:8192
      drbd2_do+0x63/0x230 drivers/block/drbd/drbd_nl_drbd2.c:1967

  unreferenced object 0xff11000039011d00 (size 128):
    comm "repro_drbd2_lea", pid 9396, jiffies 4294950542
    backtrace:
      __kmalloc_noprof+0x5aa/0x850
      fifo_alloc+0x22/0xf0
      adjust_resync_fifo.isra.0+0xc4/0x680
      drbd_create_peer_device_default_config+0x95/0x110
      create_peer_device+0x24a/0xa20
      drbd_create_device+0x14b8/0x3410

Additionally, in drbd_create_peer_device_default_config(), if
adjust_resync_fifo() fails, the freshly allocated conf is returned
without being freed.

Use the existing free_peer_device() helper in both rollback paths of
drbd_create_device(), and free conf on error in
drbd_create_peer_device_default_config().

Tested on linux-next (next-20261211), corresponding to the DRBD 9 rework
series ("[PATCH v6 15/21] drbd: rework module core for DRBD 9 transport
and multi-peer", Message-ID:
20261211175147.688458-16-christoph.boehmwalder@linbit.com).

Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
---
Changes in v2:
  - Resend via git send-email with intact tab indentation and no line
    wrapping (v1 was whitespace-mangled by webmail).

Reproduction & Verification Notes:
  1. Create a resource via DRBD2_CMD_RESOURCE_NEW ("r0", node_id=0).
  2. Create a connection via DRBD2_CMD_CONNECTION_NEW ("r0", peer_node_id=1).
  3. Create a device via DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=0).
  4. Request a duplicate volume with a new minor via
     DRBD2_CMD_DEVICE_NEW ("r0", volume=0, minor=1), which bypasses
     pre_doit and fails at idr_alloc(&resource->devices, ...) with -ENOSPC.
  5. Tear down the resource via DRBD2_CMD_RESOURCE_DOWN ("r0") and run
     kmemleak scan.

  Before patch: kmemleak reports unreferenced 32-byte (peer_device->conf)
  and 128-byte (peer_device->rs_plan_s) objects on every failed call.
  After patch: kmemleak reports 0 leaks under the exact same reproducer.

 drivers/block/drbd/drbd_main.c | 4 ++--
 drivers/block/drbd/drbd_nl.c   | 4 +++-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/block/drbd/drbd_main.c b/drivers/block/drbd/drbd_main.c
index e5fb543c3..090ef0148 100644
--- a/drivers/block/drbd/drbd_main.c
+++ b/drivers/block/drbd/drbd_main.c
@@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_adm_ctx *adm_ctx, unsigned int
 
 		idr_remove(&connection->peer_devices, device->vnr);
 		list_del(&peer_device->peer_devices);
-		kfree(peer_device);
+		free_peer_device(peer_device);
 		kref_put(&connection->kref, drbd_destroy_connection);
 	}
 	idr_remove(&resource->devices, vnr);
@@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct drbd_adm_ctx *adm_ctx, unsigned int
 out_no_peer_device:
 	list_for_each_entry_safe(peer_device, tmp_peer_device, &peer_devices, peer_devices) {
 		list_del(&peer_device->peer_devices);
-		kfree(peer_device);
+		free_peer_device(peer_device);
 	}
 
 	__free_page(device->md_io.page);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 1e879a3f7..9db0e9f9d 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4825,8 +4825,10 @@ int drbd_create_peer_device_default_config(struct drbd_peer_device *peer_device)
 
 	drbd_set_peer_device_conf_defaults(conf);
 	err = adjust_resync_fifo(peer_device, conf, NULL);
-	if (err)
+	if (err) {
+		kfree(conf);
 		return err;
+	}
 
 	RCU_INIT_POINTER(peer_device->conf, conf);
 
-- 
2.47.0
