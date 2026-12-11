Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000415;
	b=RKmDaDIqYmP6KogHiUMltAHSzUVSYjoZagzXAevWcgAE31J2HjDLVkLdJWN4T4v0WEB0
	 6LwNWAkTJ+BSrxGse8WmFpzqfPZ/ELO4pRtm9I1TkLL9LyI9AG8TA8CLGOtOIkvONSlxE
	 TSAjEjatoOvknx7xiMc01YCWcj7kQx9g/ov9oenPAOeKMkT5a7TY9vdFQiB9daUzc0VqH
	 RcHsbN7n6mJciTdyBud5WMNcrQLhIrIcaj5znNp7pKmEw2TtrfEsDiGWrCgtIUNUdOoCb
	 +rs/Zlw8cyzMOn6f5DysqMSG/aNr37GE/fFJjdXrJnG+Rdvz5CdIQNQ5M/xzmarqHDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
	b=e33H+9jbPA8JGVLSMVdadJ7ltwHwZSx9GYiqAbLjHEGnSxpC8ipnNNF90+0GE9Wyj5WO
	 Ud8j0PoUUbQQ0wPXh8FbpemN8vhg5fCm0D5i7aQhEogDSm32OxoQo1uBsiyzsWlf47UNa
	 8Ksp86xwJChQYJdHSl5oARitQf+08XO+h595FOvUOwttwCyvwaQyh+/cS5TZCvugak1od
	 xo6A+++GfJKbOOmch4jvoKBneqU0DATPYgGKoSQanU0+kC+bHPc7fGMqri06c8w3dccV3
	 XBOqaVN9lpblY8DLVg/wqw4rDQuCb578IavoZpWfU+XNH+NTYA5eTdOBAxKAqQx56AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=inpLnLgR;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD2E606A335
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 14:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD2E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=inpLnLgR
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so8268545e9.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 06:46:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000414; x=1797605214; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=inpLnLgR82+6GeD1mj94I1N8EUSqEBiZ55cvvDTbCfFgemQanieChhYO96tmia8aNW
         73b+uhLdEciDb3WdAabkrPjXGBf32ddSH2KmESnl3sW61a88nhTDCsJep0YYTp6Gge+J
         d8Fdyb3QbEviRRkv/sl0x58/9sE9btXmPfnh4sSDvBt/cN98mvNrlnJKx4WUiKg+RwlP
         5Bn4UI26LUZk/C4IraP15zm6Dp8TlQuPvTOLCw4d1TcYjbeier9ovt57lVvA4LUa0msd
         iyzIOA+BWzsQQ9pfXeAHpyEV/qL+RKArOhd18FphyywrkIB0ztltzE+MoJBrRQUW+vlD
         NsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000414; x=1797605214;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V4vAgbDNm5GNHYNO9lZwGs68CHOdeEeEnuRUA+rvHUI=;
        b=jvoc/oDnjf7pzYdtVxCQ3bGCEnGTKlI82Vn3eamP6RNBgqOeXPTR4zIZgO4jGpjDQV
         EGj2Ex0rEV1q4dX0KNwqc2DIaUavbg9/YwWor9G/az368QxkGncyt/diINFelanvlwPp
         Ow+f794NRFsc/MWUHLf6Py7RM+Mga68rC83te0lTZ0WH3NHw3Im8oWToOP7Cdni2uHYN
         9P1YdKoAKY0eQ+AjN/eHlIg0a9HLRcLP3gWxQtk+rirKlnOTsraB6Gf/5eO44gGR0pjP
         qR2TmGSwUKWnC81fjj5qWFcNT76mbEITAATRKTxlPZds8grZthCmm8nlauj6cT43cHzr
         Fbaw==
X-Forwarded-Encrypted: i=1; AL+hErEXQS97kOwNUABhHzn9h558WgT3wmEb4zeA+TM1quYmpCueRedBtPs6rPGGMDk8xLbrKrBT9soC3pr0TA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8VwnmhVdrw3StiK7keoHkHxYM+MxbyTaSQzilFtelmNTBIis0J
	cTT1l94Vywau7jI8mfg284N74wWlbBWBMiL/wjnLD2OxqwpCTsle9NuksaBYHW/DHSU=
X-Gm-Gg: AZFdTZcsCh4KbFJAUEfiUGeCtz7IZ07hYgvFnlWMRKLOB5fs4Cj2FW2EZeP53+11SaO
	Fo7MzajC0uHM2xMXRhnr2XQkUZviwtKLfcb5QE6I+Xvzs2D8nWtRKSwzFpeZhMXb/iCQsiN1S31
	DI+MVaWvsFHz/CE8QDpm6fArpwZ+oBeGevezJoSbFoA5sGsGiLdCURIiZT0uvaX5hpte/3egUDe
	voS6dL2nc1S/SHsMweAHij4cVsHbg+4w6uuF8NAHduOrVu1KaGeWehKdxzAdjiyB7YRA4HPajQG
	DWpDzy1d/kl1+F7RNM+DDngqpWAWPGIH+hVlk9Mcx7VZPfnE7mpFMqkxjEBDTYsyjJGZcw/+Sv5
	kx15DCdwpOlSLBEspeSULZ0c8GXM7OlVIgcYuj74dM7ru7YX6P8XyK6RPrlUMnGzCUrENY0L51S
	/nZwoG9ypV/NosYZ1K0N+z+H+pm+D9nzWEZBB4jNZURyZkSpoiwbqFnXP3UQj3dVSGXEo+YzlhU
	K+JDH3NzG+CJyZ471plRyiZ1LhaDm5X9CTjS6/dy8ExhJsMvW3b0WI5dceuTSSbLb6SUCetz6FD
	7nuMx/RIoBFSIOM/JBgDCq4on72dn6Yty1Dqlhy0WKScQr+Vh5k+ofXKaAWTN4GpMqmVHw8bGAC
	qNnv/L2Lv7tDL
X-Received: by 2002:a05:600c:5486:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bc27a33e47mr57378045e9.23.1797000413644;
        Fri, 11 Dec 2026 06:46:53 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:52 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:51 +0100
Subject: [PATCH 1/5] drbd: keep discarded packet size unsigned
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261211-b4-drbd-7-5-1-v1-1-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh
X-Mailer: b4 0.14.3

From: Weiming Shi <bestswngs@gmail.com>

Packet lengths are decoded into an unsigned int, but
ignore_remaining_packet() stores pi->size in an int.  Values above
INT_MAX therefore become negative; min_t(int, ...) preserves the negative
value and drbd_recv() converts it to size_t, allowing the receive to
overrun the 4 KiB rbuf.

Keep the remaining size unsigned and clamp it as an unsigned value so that
each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.

A KASAN reproducer reported:

  BUG: KASAN: slab-out-of-bounds in _copy_to_iter
  Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
  Call Trace:
   _copy_to_iter lib/iov_iter.c:197
   simple_copy_to_iter net/core/datagram.c:521
   __skb_datagram_iter net/core/datagram.c:435
   skb_copy_datagram_iter net/core/datagram.c:537
   tcp_recvmsg_locked net/ipv4/tcp.c:2846
   tcp_recvmsg net/ipv4/tcp.c:2949
   inet_recvmsg net/ipv4/af_inet.c:896
   sock_recvmsg net/socket.c:1159
   drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
   drbd_recv drivers/block/drbd/drbd_receiver.c:331
   config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
   receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
   drbd_receiver drivers/block/drbd/drbd_receiver.c:5366

Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to device in the receive handlers")
Cc: stable@vger.kernel.org
Reported-by: co+4618907cccdeffa@bugs.sh
Assisted-by: LLM
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index 9cc41bc07ae5..37ede990e714 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -3623,10 +3623,10 @@ static struct crypto_shash *drbd_crypto_alloc_digest_safe(
 static int ignore_remaining_packet(struct drbd_connection *connection, struct packet_info *pi)
 {
 	void *buffer = connection->data.rbuf;
-	int size = pi->size;
+	unsigned int size = pi->size;
 
 	while (size) {
-		int s = min_t(int, size, DRBD_SOCKET_BUFFER_SIZE);
+		int s = min_t(unsigned int, size, DRBD_SOCKET_BUFFER_SIZE);
 		s = drbd_recv(connection, buffer, s);
 		if (s <= 0) {
 			if (s < 0)

-- 
2.56.0

