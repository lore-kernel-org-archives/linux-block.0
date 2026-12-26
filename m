Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324907;
	b=b6Qmy+M2vrFXhn9O5fjGQzux1cgKW6ih8skrL7KKnRqWk6C4FdIFtrVwy8MN7saZE3jz
	 riaHnnDL8PIoJPF8r6/YJIHjUnTWKK3PSvGLhPQiPUBHRCUu31G+6UDSiz5RctTpb14h/
	 0epEMNIu4rNuiXSeQRFhZ4d6ZgceGVPRjW9uCClDgM2MTG9T05N5r2JS7HwOGzJ02OCLp
	 ZhshR01Rudj01UfurfJCIopxf001GkD1ObaTQRcz327DhNXoKT8OiDdfHKiVbBTt4XDTE
	 +IXFp1YZebaMFC/hIDB0H7flUa/0akm2IoRD8/Avn2Xpp9suULlrYuTb1t9xagf87Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YCiXSNLBg6PQ+J4sbCU9uKFSoe+E0o0I5bk06MD2vCI=;
	b=M+rFZcBh0R7cKP0oOnou8gjbrxF2qHR7kf6vILFgxYFT97UR6EL6szVLYtWRb3J8Hf4b
	 aRwb8RQpJxEblGcbBS0CvFVVx8av/PaHYIatikquFbOlen4SXRWoC74ekXZCDRsAR12ik
	 dBtDuSdId1aXnCFuJ0NwOiouBNj9y+QYB3hXlww9IbOx5gi4BKDSK1qmnZ8WHOZTlUCmS
	 Bs0V5ERzyE78jk9sHpX05t11TkJlm8zgSf3rCyzatdV5+bb2BjGOh2jveBM8MBacrkknR
	 uCpWJnsnyo6OO/CQ23oA49exdxUqYWbcnWDYCj8vTYzOD4fXvO/IDiaksmZ9mS1mmyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ7ldfWR;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47511606A321
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 22:41:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47511606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oZ7ldfWR
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so1404936f8f.1
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 14:41:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798324905; x=1798929705; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCiXSNLBg6PQ+J4sbCU9uKFSoe+E0o0I5bk06MD2vCI=;
        b=oZ7ldfWR/U6aiWHEDhIzhLdLlQaFq0QyGxx0YWAIRyGf8rHJ8AY6ZSSaMbUZNMqfxl
         w0emFVitZSjiuKQrv503prtfJFSWfcMgo/r4sZ+vR4SQOi640QQ9CbLyJ5c8Ir51byF1
         LS3KWj5Csb1qgqzKIMXFeY1jdKz+YO8kNmieqgkPf5H7us+Rwr5xqqlwPTkjjfJlSXcs
         4pcfXA3LCR1dmbt1t6j26MoVm19ii8oGkX8kaXcHbPVBD516TB201NfSU1C4rv74M1t9
         Mpa/EYJsp+BaOu70jg8o+ACovGBGKg1Hg9RulkPPUL5tg527tuVgoPj6ZHOkeMvp29gZ
         Q53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324905; x=1798929705;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCiXSNLBg6PQ+J4sbCU9uKFSoe+E0o0I5bk06MD2vCI=;
        b=fPWVE0W0Ap6IZMz6IwlK3WXPpW7kxss/lEhK97GhXz8/txNn/3g+ftaAQ9zLxoRMBJ
         +GO6DJhIJwpm6ovRXh/ZB5x1Lo5Fp7W5JW/V+kqzMkUx0nDpoPf5d6fG5FHrzOYnid6y
         2F4740yhrSj/QJFLSRBkelos7Q2cj16rQ/ASJ68O6AALUlKS2QuHEYr+yJYqEP/5D11o
         /fJQdXU8tLY1dx+LkhX7+Xl96Hi0168IOy3Y4tf4jfZFdRpcHqa6HbeP49vp+nI8f1gn
         EfnyGrcsaOBT6ilfB73wiN9KsimmR8zS3NAtVC79cBluI70lPm7DVyq3fmkVa9fgBIaj
         L9HQ==
X-Forwarded-Encrypted: i=1; AL+hErGPEBVL54uezPJBwQ+1VxlYgaDyAGkcYKYefGKbvlwNPgnKCT9881ZPIcwU6L5qdkOzAdTdgJWd7evq4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy57Meu2grSNWITVdSyIH92ZWkMdRpfYw9tfKDA9gICYsqslPB
	IrzXa1qhUvfbpM/QKZZNatufqVkxbaPSw2AHx95RGYK0Uj0S73BgN+e1
X-Gm-Gg: AZFdTZchhe97nX+LTpEJlN9+1LeuUEA0jl4jeGeSFUrgrIdfJF6cW/rYyXHmwirmkQ+
	Ugqq4sNFAQCVimPxxXvmmBTIxfrjBUFdi7ROWqjrezt/cAgll2Yapg4Qp9rKuN+y4KaB05srKHc
	SHf+QJRDMwoemfq0DUK2752sjYI0USoC4igw2YNQkR3HLTBKVxdaawi13m+Cva/zBGhWRYTSRy0
	MQFmqwruR29C5Zb7V7MS/dfxUuHhUfQ6+LMhgoWWe7rC0voNy367ybmcSwxmogyc3YV45uvdrQH
	94LZBLEEmyddRaHjUGUv1iqxQezSPlasdFVL3QF4oXEg/DdjkfocVNaRTDWKSazD6WgVT8ANZfm
	LfthI5gweTCJQ9Y4N3XPYHsc09ZPPy74Tsmz5QPfvd2iaLyP4cSyQD1HBoJYJ64ITRhLiyuoZMb
	yLo+9N8uL+SDkTKnHW544KuZe7IW2A4JiF3nJXUqGrDwiRWBrZPtyedZekJlD3flB4+uCpXzT5U
	+pfrjn2MxHbNUibVIoZylTd7oMnCqVFpzeh2JRksTodAFeerhx80zh18ncvKwB5UC01C9NT2CTy
	/0mOnMm7C2p9dkZor+CToJtoGS3sGMXPShvbQ39SCI8=
X-Received: by 2002:a05:6000:2c0c:b0:4f1:4fa6:62b2 with SMTP id ffacd0b85a97d-4f14fa66482mr14576776f8f.20.1798324905513;
        Sat, 26 Dec 2026 14:41:45 -0800 (PST)
Received: from beelink ([187.40.48.200])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm47867978f8f.12.2026.12.26.14.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:41:44 -0800 (PST)
From: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
To: Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org
Subject: [PATCH] drbd: reject a Negotiating peer state that comes before the UUIDs
Date: Sat, 26 Dec 2026 19:41:23 -0300
Message-ID: <20261226224123.1682694-1-qwe.aldo@gmail.com>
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
its disk as D_NEGOTIATING. device->p_uuid is only allocated by
receive_uuids(), and nothing makes the peer send P_UUIDS first.

A peer that completes the feature handshake and then sends P_STATE
with the disk state set to D_NEGOTIATING, without a preceding P_UUIDS,
makes the receiver thread dereference a NULL pointer:

  KASAN: null-ptr-deref in range [0x0000000000000028-0x000000000000002f]
  CPU: 0 UID: 0 PID: 4072 Comm: drbd_r_r0 Not tainted 7.4.0+ #1
  RIP: 0010:receive_state+0x14cd/0x1780
  Call Trace:
   drbd_receiver.cold+0x5fc/0xa95
   drbd_thread_setup+0x142/0x240
   kthread+0x3cc/0x4f0
   ret_from_fork+0x300/0x850

When no shared secret is configured the packet is accepted from any
host that can connect to the DRBD port of a node that is waiting
for its peer; the source address of the incoming connection is not
compared with the configured peer address.

Treat the packet as a protocol error and drop the connection.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
---
Testing (QEMU, base a79543c10b20, KASAN; a user space peer that speaks
the DRBD protocol, no shared secret configured):
 - without this patch: the Oops above on the first P_STATE.
 - with this patch: 5 boots, 2 attempts each; all 10 are rejected with
   "peer is Negotiating, but sent no UUIDs", the node goes back to
   WFConnection, and a well-behaved peer then connects and reaches
   Connected, UpToDate/UpToDate.
 - a well-behaved peer alone: same result as without the patch.
 - W=1 build of drivers/block/drbd: no warning.
Not tested: a real DRBD peer on a second node, and a configuration
with a shared secret.

Not covered: device->p_uuid is also freed and cleared by
drbd_adm_attach() under req_lock, and receive_state() reads it without
that lock, so an attach that runs at the same time can still race with
this read. That is a separate, older problem which this patch does not
change; I found it by reading the code and have not reproduced it.

The DRBD 9 rework that is in linux-next replaces this code; the patch
is for mainline as it is now and for stable.

The test peer is not included; I can send it to the maintainers on
request.

 drivers/block/drbd/drbd_receiver.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 4869434..1495ba9 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -4244,6 +4244,10 @@ static int receive_state(struct drbd_connection *connection, struct packet_info
 
 	real_peer_disk = peer_state.disk;
 	if (peer_state.disk == D_NEGOTIATING) {
+		if (!device->p_uuid) {
+			drbd_err(device, "peer is Negotiating, but sent no UUIDs\n");
+			return -EIO;
+		}
 		real_peer_disk = device->p_uuid[UI_FLAGS] & 4 ? D_INCONSISTENT : D_CONSISTENT;
 		drbd_info(device, "real peer disk state = %s\n", drbd_disk_str(real_peer_disk));
 	}
-- 
2.53.0

