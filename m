Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000420;
	b=iz+DMYJKIBh6Nf/Uo6QAr4Pb2Fwd3xnNj74gi8mriH2adMjqUL6FV30QkYOBGFWkcc3Z
	 GoBWhwPYMy4c9VK0mjk6SqaLpuSmbXoRQnddj1eyEeRaqIEMNyqHPZnK+WCE1HQD/O3xA
	 r63RwU+pc9QxuCs3dwXLoJ+orBL4XRmnUUF27Cke3z+/1RZiNSarF4mAvvONCrRZ5Vf/E
	 qVTTtGEyXGcnc9W+KXCQqt7LLmno4FCP3rvrUggvaVU6y3Abo8cRc5yjunVPSPQBnNbYm
	 J3vBl1MQpd+MwaS/T1/Y7iDZGLX4oHFRfsI8rri9dDFihQdCzeq8VzC1XViFD+5T+Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
	b=chsz8szlohyxlrIb9Ko3yx6brO6mRw2lDhhGS2OtWrfEd/xeW5vytx9ktQuwr9rsze0C
	 X+P9U1iE7wZjEliyxaLF88y6Dn1RCJo1XqNiDJfeWYV5frcSF8vnwtpdi2lbePj4hbksQ
	 hzZZMfRmWwApTbUnJDh9MevFuKmJwyO54hbudD6PAYtuXAFkDpQ8Fq0/do5qKGIh5cqAn
	 XXN+/u4apw/NIg8HKKwuRkXgQimNOcC2hgRDFxmL+Xyws4PsoE1SsCox+JiYPk/O2h2Lg
	 84kqNNcxmxGk6P3gqDh76pKeZVGHSCGB9SO4QygZ9927dfWgahFCB40mmTBQDDy5ZHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kdy7QcZ6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D395E606A33A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 14:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D395E606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=kdy7QcZ6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso750340f8f.2
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 06:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1797000418; x=1797605218; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=kdy7QcZ6buazOxarB3Q9Eh/75PNom18MxsJIzwq6LKrMLymuLdcqab8XqQO4r9Gzem
         QN/nudw42N+4k8w/BrOxBe/phxY3xGz76KZwkAa0Pf7lhj7i5ofrOyOprQ0nXfYQCxsw
         XOj8hm/9T9pi7Axv9lUvwf4tgf1CbbDX45lJcpgJ5rGXc5iMpOalNCjbULmxHNJz/LxU
         V1Xtc/HApE5MghuJgnljsTuIEURTkvKQNEfm4vA2mrPiyZVYNVcyjsSIsMPFXj/gqh6O
         RtLAuXxoWh72XHnu5A9A7pDyKb5HWoOwSW+uu8GmzzL96tSMBUNIWH+PYMLLw0cOhx7S
         Jx/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000418; x=1797605218;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kUTTE2iY30VW+WJhI8ngIwM9XIUOv1FQb7/OnM+d+C0=;
        b=qXqwbsOwwmvlLZRwP3RlgFj2HKUkd9Io1G29yy4HKAHjqWqHToT/1bf4OGeqOcBpar
         GsTEpkk4VddaB69axf7lj+nnALos2tmrLXn4AqJcREFRqhDRDy1W7BJU25qtBoBfrBMN
         B6whoJO5O0kPRv6oeZU632pCcqHZ9xhsGNb9y4qSY42EUx20muSJTRYBL+786da//GIP
         pMoV0yzB9jdKhDkTV95pWSJvqmPf4Jv8rBaeAOPm10IKtpQVbqI7ntu6+TVEppUUXyBS
         iiz89P4AW6HUiOpMJweCNn/C/K6GQQS6wWHKbAoGnMmkGl5ycbgpx1aSSuBNlZE5XCsB
         D4tA==
X-Forwarded-Encrypted: i=1; AL+hErH36tkHer3bmKQlwBazbsQL7ecugWjwN7N6HWZgLnz1HkYVwL59YouuMlRIqik4MVy1aq5aF0bPx8/GkA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFiE8czJkuwoFGFOUT+qWti4VVpunW0RpKD6JkGwVV7I/Bt5vDg
	Qp5Vx85opab5F4TWsjgYdlvOprowabuombs/uN8C5ke0seG0jUpE5xs7t+VZ4B7I6n0=
X-Gm-Gg: AZFdTZfG3X/ulq2dYI8wid7+qi6ZwkuCEnUlQmy0RfJZELc221NYbbBzcqDGObr6lzj
	ulIbRsxQvxCN+AgH7aCs5YEIum/+iG0tba+bDjR12KLqGy+9wOkiZTgYmT3w1JAgxI4+0aVIA0x
	Iw8iowZ3tFMXAZd5YhayNvyHhaGO+5dFW9sGi5dlHdHuOKY2buBvZpVcbucAOQYFA2Ab6FAXBFj
	7K6fSc+Co+MqecnVxshXtzm+AWvB53i2lf+lblzlR/fCLglXaLDuSUTS3Emjtfs3/Ggn94g5FEm
	UZZfbfnecG23lDzdEvJj8MAlW1WUJVzn38cvTVleAp1cBnTKALlccguiEWzB2CN3NAa0FgVPy6y
	1yi9rTScUKuVdtvE2ocDFH3BKwrHfPR+IY3nZCE0jMxbwXiW+RM1XdOBH7XXfWhpqULxpHGxUWV
	UyUnXByM37gSC3A3zhlaPol4O9C4HVH+1taEXqL8XoczK0obKbRaavid+JE/kaJCNeTznwce9MS
	QVX0/ky1tpU9/R+N83SqlWRpoOuJOdUpLWNfbupvgKa6VLmfMGHE9Ys9cRrDhnMv7moFDBc9EtF
	oizKs9bRS3ibdFVoYd0Y3kF+tzVwbCF+F33BYF/c/Jbr0np0iYT00SiiwvDYYJyJy5qTsvn8kmr
	kgnfpun6d+NDy
X-Received: by 2002:a05:6000:2482:b0:4aa:bcd2:c3ff with SMTP id ffacd0b85a97d-4e33e3b6b4dmr5515931f8f.31.1797000418327;
        Fri, 11 Dec 2026 06:46:58 -0800 (PST)
Received: from localhost.localdomain (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b3450sm6391811f8f.12.2026.12.11.06.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:46:57 -0800 (PST)
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Date: Fri, 11 Dec 2026 15:46:55 +0100
Subject: [PATCH 5/5] drbd: reject out-of-range sizes when draining data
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
Message-Id: <20261211-b4-drbd-7-5-1-v1-5-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>, 
 Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Linmao Li <lilinmao@kylinos.cn>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

From: Linmao Li <lilinmao@kylinos.cn>

drbd_drain_block() receives the peer-provided payload size through a
signed int argument. A wire length above INT_MAX therefore becomes
negative. The receive loop still runs, converts the negative result of
min_t() to an unsigned length, and may receive more than the single
allocated page can hold.

Commit bd910a7660d2 ("drbd: reject data replies with an out-of-range
payload size") addressed the same issue in recv_dless_read(), but the
error paths which discard payload data still use drbd_drain_block().

Reject negative sizes before allocating and mapping the temporary page.

Fixes: b411b3637fa7 ("The DRBD driver")
Cc: stable@vger.kernel.org
Signed-off-by: Linmao Li <lilinmao@kylinos.cn>
Reviewed-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/drbd_receiver.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/block/drbd/drbd_receiver.c b/drivers/block/drbd/drbd_receiver.c
index ead4ce1b0952..4869434dc73a 100644
--- a/drivers/block/drbd/drbd_receiver.c
+++ b/drivers/block/drbd/drbd_receiver.c
@@ -1767,6 +1767,11 @@ static int drbd_drain_block(struct drbd_peer_device *peer_device, int data_size)
 	int err = 0;
 	void *data;
 
+	if (data_size < 0) {
+		drbd_err(peer_device, "Invalid data block size\n");
+		return -EIO;
+	}
+
 	if (!data_size)
 		return 0;
 

-- 
2.56.0

