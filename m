Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476931;
	b=2tgnahtCdoSVttmWmHGz9c9p5/nvA5cnFWWV3O0dCTxSB2r2iyUuL0cGwCaiAcdVtkFC
	 JhLy8rvgzDFyhyUc8qn3nTbrVVC2mjCyMN6R3y+oWzH3RjTTW7CRRblcmN2b7QwHRNNGa
	 quEN0fvGIUNMln94D+9eWZwx1FNU3Vr2ClMHJZ9kktcUM4zXvobIFc8HZDiAF+uaaFWZc
	 PjywCXkCSy41Zh0Zmw52w3AAhWMtLlP0Z764kwvHy/dh1E6osWSl8CuCX5cvkIhTeVaDW
	 r2Amh92zLj+Q5Q2uTS3xrVCaAdLHZTLKTGDJ8HQBhtMjDCBUVyH8sj1ZI7xY0DhT8rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
	b=qKNu7CBJ2VJ2jTXiwkuv+xP2TxbfgF0bOYyF6KkTTGuj/cC9TA3fqo9xYnl4MO5/Y2Rz
	 LnAdFT6xWY1ZtI1WF6VjhGCVIZjz4Fzfa39o6NAvfZ6as7sGqTj6YkV1zyNx68ijyAZDm
	 Lkeqlli3UiejNmB+hyIR5zmcQpd3hs+l+YPkbqIs2i8lsQnwxOCcjETQv3INYN/mFXa7S
	 hCitxrRHllD2DNnxwqpuVnSTHxzePPOhsIGnSAtj7YjMURqZ7pyycEb/bnklcPn5GKjXD
	 A2AMqQbmKa79aRDDG/GD7ssZUg2KGQxy+yIXk/bJKngYLJ4XFwXS+ztVpUISHgt5dGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rb6c0u2l;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6341D606A321
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 03:08:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6341D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rb6c0u2l
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f046b0adc0so1495925ad.1
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 19:08:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797476930; x=1798081730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
        b=Rb6c0u2l7BCEh1ZLk9/mtac5JaGEMPoDU5dHliJRkEvDwC3DK6lc411My87jXPyjQG
         bVG8HDzFD1Wk3R57IfE6D/87cA4rumt1jJE86+TGIuxQcNpGnReDQVbgXKaY4ygfL8pE
         CKHGzpW7tlqpKbgNZfM0o0H09QWrSyyFGZ99Ligs0uQQeKqtBgREP8Mgce7xKjKOhlBe
         FDQbBs/xzQCy+5r0RtAKHH35trqXpidCsrqv4Pa734ZSBT2tTvWdTszFiCvG2j3iqMNz
         k3nIGNjg+2C0F2B9er4TivzkW1UscsI4+Bitwc6J3Qewdmwr91RWssQ7vdl8QRpzTUx2
         OWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797476930; x=1798081730;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FTiyeTW28Hhn+UM+nKQTt8zTc8NOBY/Tln8kVJETRkM=;
        b=dmXxSbwa5ExNY501dY7yi9IRkbg3SDI0mUAwzmhRftzcLj4cqwN9xtaE0cibpEtcTN
         GBfa4snL9BA6h2mmu3OGtxiqBPn1PLkhmkM9J/Mzn9SrqP67TBRKCpD/93rg58OJx9Bp
         XkSqB2gF3XYBvKkkyxrYgUNJm94tWpU8xkbvXG8p5CJVNH5LS2uciit7u8PRYFe6TKRX
         WwKEKeNIRZ27/hOyZaA48v9dWYpBg9iieBjguOC45TSVmDYqJIMKfjwSWF/BKtdYOlIR
         kAzfDrMPlowzdEi9JbsFPbRVg6h+jQrNNCMg+Skt8kDtRh9FxfNRDc7Wcp7hxGQFHPra
         BvkA==
X-Forwarded-Encrypted: i=1; AL+hErHouAONJeHG3MbzFLoH7ESzcA3zWGxRYmIdR/b+489fi+B1CyrmisRdVdzB/3TZkmjdqP0l9vWYa9iV4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFAPxbcamu5hEMnB6EiPdVs1n2q63P6jihU/8zuQ58cSKdazer8
	2AKosiajSo2ApW8xWkx5TkO7wxy2SPkP3Gbgo2ZF4DONp+nQeIidbEA=
X-Gm-Gg: AZFdTZekNTmTMnC9zWBXaLCUSsZ824EjSlo8ewdrDCSuCS79PBBQ4PK8tqUT9ijbYS+
	98vuhx/xWE1tZQkv1ah854JPfu/GNZie1yAY9ahY/uvUwEUWmaPQdy9vXAu0qx7nqdxH/YmdzJh
	GRLxjLUJr5+zXNoNJtegoEmb48knWp138fy6wYZcFjMgIpUp08k6BOpkn8ulApwKMacP35j8e2v
	4z14nPDH/Zd+dZTuHKkaCYMj3wEPYdWTuwfOgwSssQ7SYkWs7TizFk73xflRVLjlO04jIHTjfYD
	nAD8XVqeNgtU/hx1t9vrzeOcdfeQ9r8udylFUVUoIQHaJOLR540s/0fFpvfVO/qmNt0GCv/Lx0c
	/gHrkefwdwMbFfPQK5isINDVrSqjBhc5iIwgzO/acxgjF5wpTst6TGD2wZoPS2EirUFMfvYW/du
	7YPQHfRkSSEp6T/eFJQUNFL1fRWSraoBWM4p0+wEcLJcY+2bT1NHyPaStWLElb1XWKzCswS6Dpm
	ns8s+OeE76ZiaR3tUQqVQXNc8vzlyiDxBeFUPc6MpiB0gUgij2+Yo/DHKh1nJqOU5qmpqL84s2h
	edutD8dZsS0alNTXEBFpeoYKuPc32K4YNKMf4YlaT8iNoQsu4kdQQPmrQ0DrJ2iE1VrNSu1M4MB
	y4sQ15pBlJdvkf7U4
X-Received: by 2002:a17:903:1a10:b0:2dd:ad73:5b6d with SMTP id d9443c01a7336-2f548b7207emr4380425ad.29.1797476930401;
        Wed, 16 Dec 2026 19:08:50 -0800 (PST)
Received: from localhost.localdomain ([103.175.98.14])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm18915365ad.2.2026.12.16.19.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:08:49 -0800 (PST)
From: Yuyan Dang <dangyuyan0427@gmail.com>
To: christoph.boehmwalder@linbit.com,
	philipp.reisner@linbit.com,
	lars.ellenberg@linbit.com,
	axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuyan Dang <dangyuyan0427@gmail.com>
Subject: [PATCH next v3] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
Date: Thu, 17 Dec 2026 11:08:30 +0800
Message-Id: <20261217030831.193-1-dangyuyan0427@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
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

Fixes: 0375d719bbc3 ("drbd: rework module core for DRBD 9 transport and multi-peer")
Fixes: 4e54202c982a ("drbd: rework the netlink core for DRBD 9")
Signed-off-by: Yuyan Dang <dangyuyan0427@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
Changes in v3:
  - Add Fixes tags for both affected commits and Christoph's Reviewed-by tag.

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
