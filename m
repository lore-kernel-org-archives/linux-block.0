Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798332759;
	b=UlbzS/r5a/ZdRMGL7wsw9ZiZS6V0E2pZeBwGjHkESXzYXxHWOvkdwXqjz89pRM3nViPR
	 Y9GRbVOVXfExQ+KpVap1LY3tz3V760Wn/RsDgtF+O/MWWZR83Wb91yBRpeE4wMb0LCZ/8
	 gK2U4QwSwKcuM2PnGgZtUuZYsY16sfJEyjQXwNyJpLlnLDXWk1sQb4U+ITQSMY/Y86m/O
	 M9lzgMnQ8+QkqsVVI9aFmiWYiCh20TWxWChJssMy2iqepnKuvnnh2eVN1WAOvKwpqueo7
	 hdJOedC/X/tgk+Hyhgl/4iaJZaEwwSxxyHLidR5+nEVhuX166N7aJCZWb2x9vJsW40A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798332759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5WMRd0r5w3O13+kAL+yhjSxhr55z6Qn6pI+f6lkxsZA=;
	b=yb0qnrqSW59IiaHnesM/Hw1+Q02c+HOWYs7QeNpK+ks8kWpeVolqFyvgqbgv1mFbmN+9
	 6jCEz2JWJ+xBOXTijSNL3e4fxOuJaf8QJtL0BNqfLYCm++rfEK6EcPUCsSXOtWGscPMuu
	 652FfY709H+AQdo8kln9SsrDi4t96fxI/7XYGdvkvGAK2/V+pSv7nj2Svsg6ezPCO0y9s
	 qurAW51PPKcC3eO0ykD5w9dTYqSkCTZUWstvvdQa9Pp0cPdM9W+J20JnZAyWIP4z9mVvi
	 T8sXyeR9J1kUhkjrXaApvdoRQ62twryT7MaQX/2JGU3MmjQoXkKiypGIlmhfGV5EvjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHBKYxx+;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE98F606A31F
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 00:52:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE98F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sHBKYxx+
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eff4679153so3581936f8f.2
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 16:52:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798332757; x=1798937557; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5WMRd0r5w3O13+kAL+yhjSxhr55z6Qn6pI+f6lkxsZA=;
        b=sHBKYxx++pJoCMOBxyXkkxpTPQMgbSDswsrn2YS6ybKuARXr338/9zTqgl3bgxMkA4
         JBNQ53gUj8O3FAXtQR2VV48MtSbSU8klxCg5d9V3IZIHd+hAf0p/fOzuwRZZkJDMMu7p
         CAeLGaUDOWm+PpVk+8spv8Jes8ru3JCCEx79Gzdzr1KLSpfs3sFsyP9914hzc1EIjl4l
         gvNOva1337/bcK47IxeFvSYzdU3b6RACed5eD4P+fEs6sRvy3kM0Snm7EwHgSxnzlhXh
         CjUNWu77R7ZVe6AGPPbKKn1aPhFNCK1C0yKchsMtbvoulGiXLP2Jjc+Fh0PBrxh57bdb
         i0dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798332757; x=1798937557;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5WMRd0r5w3O13+kAL+yhjSxhr55z6Qn6pI+f6lkxsZA=;
        b=I/6DAhhfpoyBxWmbzbnR1qRmCwqZK1xnR4ExEbVarm/k1X8YYOty/M+/SON5o+sHgv
         d9xmYSbglNjq1KXyzaNzCiaFUSEfjnNWTB8ixkwx/DEGZlHzUBCoHL6+umia2DK5WRDh
         j1+tpcjKtfwP+f23iKCjEA6WHBpVCQ0KInE0YiSOOUkMEhqQNNSCqGZcmYGgqXEO4nbB
         +zrkf5wsQWh0x6y+MHl8yMaS6Z2fj9bB7+xsa2WfoCIXWtU0W6au2Vkn4Fj5iyHXD0qk
         72M6yx4BzxpECweIutsa1AeLg/3KmJV39Ny1c+1BUokV/keZxv1yO/R45XakCvwHN9K2
         JUbQ==
X-Forwarded-Encrypted: i=1; AL+hErEqqy4+kzw2WlxPSq2mL0fOAgb9PxJFMo+xWG/uf/mIBpRaWRXUXD60COalo8AGSpBMDZ2Oyc3B9gNkyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHQOZw2+kdbMxXwxHu4BHTWnvdprp2WZe83zmZSZlKZm1LUU7u9
	ywj0gDM1IXNjkAyUopbe9q0ZbFgWdgV8qMOpBfPZ3Fhjq+la1m6Hn/60
X-Gm-Gg: AZFdTZf+jk/yJPsJHQmHGQWkGPmjpoQsUAl6+76r1n/6/LigdHn39VruoxabwCQZ4De
	uMArnBaNd+7GWLPA3KQ6buuTSDQdSIUhkuJzytz/F2/20t+fRo/zR6i9iEIAshWW3X/KT8QlMCP
	8rujKysJPH0DzXM070XL3eOsEzExKy6a/8O+lurJLndKvw3rs8P7SDF568HlMoFxklRUFxw2Ofs
	ugZXp7XNjBL5p4jku10N1gNNeN/Hvba+SLkIcT7Af3oWJDjoo7OITSWzVPzWbQwjGSmYlYV4YN1
	XQzylpsh2xYakOYIm9DfpZBsv1esV/yj0UC/5pw+0sPKsoEKVK+cdUDwwsjLBk2fHCUzkDbyRCF
	mpTXyNtcHYSw4OpR+Q+iSWCyXS9LrHoXSGLdnhc0rI64FaWZ6YtmPDACdS9MSSjL+XF4/92Dyn5
	YskHWgW1qBtqxmNTFsH7lV1sKO3LeCVA6swiiJbudDDMtXx4jXdztoAoDMNPYpPm6LcnuUq/fD1
	o/5HMfbZgl8JkO+uMmGB1+Lz78gTHNGICtCV/QxXJI9lLbOSoHXXXXq2WiKmhSybNV9baQltQ/G
	C56A3upg76VJxAyVlfPwQomFMKs2XWz2b8tNeoziWDug80/2mqoyMcsFqKf+pCGO
X-Received: by 2002:a05:6000:2485:b0:4f1:4aaa:a361 with SMTP id ffacd0b85a97d-4f14aaaa515mr16612491f8f.7.1798332756822;
        Sat, 26 Dec 2026 16:52:36 -0800 (PST)
Received: from beelink ([187.40.48.200])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm48356461f8f.12.2026.12.26.16.52.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 16:52:35 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [PATCH v2] drbd: reject a Negotiating peer state that comes before the UUIDs
Date: Sat, 26 Dec 2026 21:52:27 -0300
Message-ID: <20261227005227.2027811-1-qwe.aldo@gmail.com>
X-Mailer: git-send-email 2.53.0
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

receive_state() reads device->p_uuid[UI_FLAGS] when the peer reports
its disk as D_NEGOTIATING. device->p_uuid can be NULL at that point,
for two reasons:

 - it is only allocated by receive_uuids(), and nothing makes the peer
   send P_UUIDS before P_STATE;

 - drbd_adm_attach() frees it and sets it to NULL when a disk is
   attached on a connected node, because the peer is expected to send
   new UUIDs. If that happens between a P_UUIDS and the P_STATE that
   follows it, for example from a peer that is attaching its own disk
   at the same time, the P_STATE finds the pointer cleared.

In both cases the receiver thread dereferences a NULL pointer:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  CPU: 0 UID: 0 PID: 4072 Comm: drbd_r_r0 Not tainted 7.4.0+ #1
  RIP: 0010:receive_state+0x14cd/0x1780
  Call Trace:
   drbd_receiver.cold+0x5fc/0xa95
   drbd_thread_setup+0x142/0x240
   kthread+0x3cc/0x4f0
   ret_from_fork+0x300/0x850

The first case does not need a cooperating peer. When no shared secret
is configured the packet is accepted from any host that can connect to
the DRBD port of a node that is waiting for its peer; the source
address of the incoming connection is not compared with the configured
peer address.

Treat the packet as a protocol error and drop the connection. The
nodes then connect again and exchange their UUIDs and states from the
start.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
v2:
 - describe the second way to reach this: drbd_adm_attach() clears
   p_uuid on a connected node (pointed out by the Sashiko review of v1;
   reproduced, see below)
 - reword the error message so that it does not blame the peer
 - no change to the check itself
v1: https://lore.kernel.org/r/20261226224123.1682694-1-qwe.aldo@gmail.com/

Testing (QEMU, base a79543c10b20, KASAN; a user space peer that speaks
the DRBD protocol, no shared secret configured):
 - P_STATE with D_NEGOTIATING and no P_UUIDS at all. Without this
   patch: the Oops above. With it: 3 boots, the packet is rejected, the
   node goes back to WFConnection and a well-behaved peer then reaches
   Connected, UpToDate/UpToDate.
 - P_UUIDS, then "drbdsetup attach" on the connected diskless node,
   then P_STATE with D_NEGOTIATING. Without this patch: the same Oops,
   3 of 3 runs; a debug print showed p_uuid valid before the attach
   and NULL afterwards. With it: 3 of 3 rejected, the local disk ends
   up UpToDate and the node reconnects to a well-behaved peer.
 - attach, then P_UUIDS, then P_STATE (the expected order) and a plain
   connect: same result with and without the patch.
 - W=1 build of drivers/block/drbd: no warning.
Not tested: two real DRBD nodes. The test peer fixes the order of the
packets and the attach by hand; I did not measure how likely the attach
is to fall between P_UUIDS and P_STATE of a real peer. Also not tested:
a configuration with a shared secret.

Not covered: drbd_adm_attach() frees p_uuid under req_lock while
receive_state() reads it without that lock, here and again further
down, so the two can still race. This patch does not change that; I
found it by reading the code and have not reproduced it.

The DRBD 9 rework that is in linux-next replaces this code; the patch
is for mainline as it is now and for stable.

The test peer is not included; I can send it to the maintainers on
request.

 drivers/block/drbd/drbd_receiver.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434..3277250 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4244,6 +4244,10 @@ static int receive_state(struct drbd_connection *connection, struct packet_info
 
 	real_peer_disk = peer_state.disk;
 	if (peer_state.disk == D_NEGOTIATING) {
+		if (!device->p_uuid) {
+			drbd_err(device, "peer disk is Negotiating, but there are no peer UUIDs\n");
+			return -EIO;
+		}
 		real_peer_disk = device->p_uuid[UI_FLAGS] & 4 ? D_INCONSISTENT : D_CONSISTENT;
 		drbd_info(device, "real peer disk state = %s\n", drbd_disk_str(real_peer_disk));
 	}
-- 
2.53.0

