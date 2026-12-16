Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797393533;
	b=5mFmUwJVjzENVkjdX40PIKuWCI/xb1TMunzISY9ZZtujRvzpkM0UcigpOLe/EhCV9zA6
	 oevDUWKaVW+NQVGp9wSOErCo3mGEdLB1WcLFwjgI48ElHj2ZSEBAO7u2dpDN58YsWWV+Y
	 ctEzCw4xe7bZGmohAgEj8PhMsSGOHAIfmIxW7sPP9axT2hDMWQ0RfGK2QaCd9BzWL0N6s
	 eC+4DegrfgOTABO4kUbOWKiO4ij/NaPKf0pQMv3O/8XB41dRqaorWRJ44lgmCtSn7AroH
	 TJxeyO0Rg4KAeF+Kglu6CfsFMnN2kqkfWqnUPYqjrKiKyxf4gp1IgcpLcrIJLsrXb0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
	b=KgqriY3PrC/aaP1a8GrTXfE6023p0T5q2ac2A86OzaovdOTeTbvGQDtpJhKUIyXNK3pq
	 GVKLgFHtUERYcACvaoX1nhkhLsKFuBXXKzufqR14pO2BFZRoBueh57YWb4CJDNWXPZQud
	 efFNWYMFZsTg/0Wa5oL7aZmu/YfhI/6wAmxrR9ZAJZ1r5fPSYLu4GSYwSd3kgpQm+rpD5
	 /yCd4uIsow1sszZge1qH8RmCWYnUZKVy4+p01hj1skvKr+wMTLt13RHhp7DuPOauEvioh
	 6688CB4aa0eIg1vVUeJhrkF+PXXQIeHAzxLftUTfZYAeYIhRrmmt9050nzNwfKgXq3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCEkEWHb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBA4606A322
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 03:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VCEkEWHb
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8650c6922d4so667686a34.1
        for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 19:58:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797393532; cv=none;
        d=google.com; s=arc-20260327;
        b=VZpSW561zXGW9somG00piT+xtjJ5wgS7kBpxXlFk9feaaVQH6HwxqhGuaSuzre0Vy+
         xD9yy6IbNvuE1IYxs/bYkPb4bwcwC9hSygHHDYZxi/wzQsnuKJQ8kL3HhDkrYcdQwlul
         hnYiat61iCVDYfdhxdotlMIz0wSoEn+j0L5O/Z6TJEVUMMg+z3Add3BMtXi24SsHvZ+r
         RhFzhl6P74Oug3m0EOmJYq1v891U94rvo4P5vp+ByUtz2BtQdxOoDX2JX/dnqFnxoYfj
         S3kUwAqaeQoxiVUrfL5qUX3dp+bw/WHpaPfzI882kEOdmPPL8tkor+D1DkmYFhC9jU+L
         +1/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        fh=bZV0S3zd8syivkWvcDJGVxHdXnQK/JLxCCLKMVD76mY=;
        b=dbx7YKn4vZU2CNnccD8uL0jtj924eRO4pNOLMr/AbOG/VwBoWiSfNOVv56RqplPiXK
         C+xr6guP40PgRAsDuZruhdEETg6Yo/B0jHlfx8Kq1p0Q7ExG56GIIfmZgk3OWqNz1pZz
         DTRzHAsODSn96NcG/MdwRRQwVoZZNkE4a2IaWiOkd/JPkUkZ/DYeSlPJ7h6EB3dGK1w9
         1Ry5r3/42d1Xk+vvT8voCqBsl7/l4yXtumbQhruNendopvvrkm0AMOzCBjM+YVOYqtus
         KLlIsSSGkiJf0UdyLlVEHH/hGo3c40X0F/zCV1a4WDuAL93FksJJibiNl2SSkw7H6iC3
         pyhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797393532; x=1797998332; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        b=VCEkEWHbVqJmC+FItXBRMXVx1wD9owuyTkD7Tq0Meet+m6dV+DzGSgOXEdXemGp8/w
         Jo7EdQswzA6uGRKb/cFBsYUp14AEfIPkzQ7xoQWuoQK8ZXy/5qIAk69VjCk0mh4SS0fF
         VBo0JQRH18KQ4EKHdaTXFVxm16pWZz3Rno2G5F76FPE0M38kNCm9aVGSo+6WUEllS7oX
         ytieOcg51xbyK22KPwgLaiXaXa4vCtKVdhZngSdgZA20uTyGkdn51Bg5KFXWPA38yzRv
         5bxgPbtO3Q5NwUnayQMdVlh/DKj1aLMs1y5RwGnpoPSfcYCrx/gZ3/Sx7vmzxIwbk1l6
         HXiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797393532; x=1797998332;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vhiKDUU2uLNk1gALobwpgFWtd2WKwF474X0XLjG2T1U=;
        b=xC6G5mzi9smfLPTsQHc0fuP5sD2JckePqW8cP8YnYSHtDPTS6OQBaGq4v8fZOoHKyP
         F3H8Y1eyydl+YNlzasr4X5lfbNxGohAAtZKJHNouc6rkw218h/yrSLTHuNP4uamSvQIt
         IUe66rhdZzyMz+OczEb4yG2gOWVRUZC2TB5gqieuMCJJf314Fogzjhumvfeuw2XNV/HI
         n143+Gp/ct/mV4NuRecdwFfuuWtbHoWx2Z2NLY94mkzvJF3W+vXF4RZ2ws+losei6JQR
         7F5iOKyxOk8NexfGkXnibVKQMSsRdI37cGPS4xyg7feTSwTjJRUA4Naufs9ArsJCSD1k
         Gdng==
X-Forwarded-Encrypted: i=1; AL+hErFuxZ2ckMDHpyaYWcanOeFgSMGP/HVwuaVlS/xgwjauJma/a68AUMSB4kNMtEKqu3LdmoPO4Aw6cTA2xg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEk2L8lyYa2DNUBUm1Qu3nxpY4yNyUxlXET8z5Aj9gfvrCBo24W
	1D0+RPl2rGUt0pcnumYa5YwsE5G/vdsnMixyJfH7bUpGLgav0jCFkC1+LNS9M6XmLebHnjb84L4
	2aHHNyLx82GgvA+pLUJ8AKl/upoGEmmdGzsc196dH
X-Gm-Gg: AZFdTZf9N/pZKETUbCtTypiNvGQeTyiHIhoGOMqegFIv0UnVsfWsh5r5sFoBn12K3+g
	MaOE0frktea/uG2Oo6fhsmkDBdf6X+y1RgJyIqD2UevtcFcRmbWsS8sTffPXFlOrLqE6R9OGMtZ
	kIckwxCROSZ+xVszEmby9Ze++IPCAz03SMA24RrT3vzJoYaGFBKZqWAPGQnijqEKc8Lx+slPrII
	93zgO8plebYLdgAlyJZvq80zSWFXXxv5B9f0F7gSdhofUozUiHdaWzcJwzRVzPdbEB6S3wxpe4I
	l1HU4nOTzAcGSt7HbsW6UWlU6spVWaTJknzkouxHwiyZOjDrscEqd6/djIzwg2nCZAQWrzo2hUU
	RB/MChmO0XHe74kornc8JfUofqsOEwLpSdFXdArLTHmlXw2iUUPGHSK9S
X-Received: by 2002:a05:6820:ec1:b0:71c:2189:a8b with SMTP id
 006d021491bc7-71f6759472emr1068723eaf.32.1797393532442; Tue, 15 Dec 2026
 19:58:52 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: yy d <dangyuyan0427@gmail.com>
Date: Wed, 16 Dec 2026 11:58:39 +0800
X-Gm-Features: Aa3M54q4fJuf4rC9Hegrufrxz3EAFvtd7qnzSQDtQ2e9Fl-dCl8_byow_I9mU50
Message-ID: <CADCevRaGbVn6W6vqJAyKxzOa9mFUw73bVSSYV7vkYwnb4dEr2Q@mail.gmail.com>
Subject: [PATCH next] drbd: fix peer_device conf and rs_plan_s memory leak in drbd_create_device()
To: christoph.boehmwalder@linbit.com, philipp.reisner@linbit.com, 
	lars.ellenberg@linbit.com, axboe@kernel.dk
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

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
      drbd_create_peer_device_default_config+0x45/0x110
drivers/block/drbd/drbd_nl.c:4822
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
@@ -4662,7 +4662,7 @@ enum drbd_ret_code drbd_create_device(struct
drbd_adm_ctx *adm_ctx, unsigned int

  idr_remove(&connection->peer_devices, device->vnr);
  list_del(&peer_device->peer_devices);
- kfree(peer_device);
+ free_peer_device(peer_device);
  kref_put(&connection->kref, drbd_destroy_connection);
  }
  idr_remove(&resource->devices, vnr);
@@ -4679,7 +4679,7 @@ enum drbd_ret_code drbd_create_device(struct
drbd_adm_ctx *adm_ctx, unsigned int
 out_no_peer_device:
  list_for_each_entry_safe(peer_device, tmp_peer_device,
&peer_devices, peer_devices) {
  list_del(&peer_device->peer_devices);
- kfree(peer_device);
+ free_peer_device(peer_device);
  }

  __free_page(device->md_io.page);
diff --git a/drivers/block/drbd/drbd_nl.c b/drivers/block/drbd/drbd_nl.c
index 1e879a3f7..9db0e9f9d 100644
--- a/drivers/block/drbd/drbd_nl.c
+++ b/drivers/block/drbd/drbd_nl.c
@@ -4825,8 +4825,10 @@ int
drbd_create_peer_device_default_config(struct drbd_peer_device
*peer_device)

  drbd_set_peer_device_conf_defaults(conf);
  err = adjust_resync_fifo(peer_device, conf, NULL);
- if (err)
+ if (err) {
+ kfree(conf);
  return err;
+ }

  RCU_INIT_POINTER(peer_device->conf, conf);

-- 
2.47.0
