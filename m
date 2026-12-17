Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537119;
	b=I67tECRZ4OCdFlknjhy+C1jSzXHJuIXb5TeVd1JcTbLXs0O9+g86kLJgNwjLeAzt/lT6
	 wAs6O19M4kPcirAh5QSdtajLNuoHDEkYMwE2yDAQJIJQc53vu6O9ErdQKAb/UM9L+bq+b
	 YrcKjTcR+GGMQ8GVbFwjGD89b8k8/WgMbBLWzcHPdyPKF/aJw5FhLKUTJ7CeW4X1gcgMt
	 NLp0vtFyWmxt5OYtmLvlSvMTZEk7N1vKrrJSTdLU5pJtBDVQTn5oinT6L0TiymNsSXoF3
	 ShPNaU7RZI2zvZOKdPq37m+Ut+Z6DggDX6pESvxVC83OrEmRPIQi+CGtm9wXfW1CrBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
	b=naKhbGT96bMKfROGRQaXSkBgw6cPFMiG/xcC67AGK2LxU2zC5t4B9uPIeIfwt22gUFaU
	 PMC5LyJDffL3iayb4P6wJOH5WdQi3ZoeACik5ESmEA1Mw+yIjoHNK/Qo5LjtHKIjSwyFF
	 R/xI/NVVSgTv7+TtteGKneOuf+q7/4DjTJADerBF3CG9hvMySH+4IGhgWYw1PuReC7g3T
	 nDy6KkVh8a9pWuAwGlKbiHzpN+NwF7nKhUdKVAXfLlCIU7DWXHOVPilfAYIlcpxG38132
	 fDV8yz/v9pHAvO6a+nJpzM1VQBaWkx3tMIFRe+HtgpzbWPGKzVLFcYRr3IWjKpU6M4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQLfYtlU;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C3B606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 19:51:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C3B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQLfYtlU
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ed488691d9so6364f8f.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 11:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797537117; x=1798141917; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
        b=NQLfYtlUDZ6VPi1i9NPCLMvj+ub8mkfqJjA1B3SY92HhD34f9iW1r2Sw1kGTI0wSv6
         +nBP0N74+ptvSLx4osc3gW/CpMOv0vHrNdXp0U9BKJUOCSZ4hn1LJ0HQu3wlXQpMKf2l
         SCB1bClr3xb5EF8H6DsLJbDaLnR7zKK6bJAgZEE5oUc8eP+K86TptZzYoKeLVg77E4FI
         wkZsl3FCawzHvt5gM47t7JhYv/YWrpz7d+KSi62h3EOrjjM7sRWLLH6cnO9pd5oDW2fv
         EZ6cb01jBp9X4Dj5I7L5M4gCPqYoNsugDH5VSvnJ01NNP/6V7r6yA4OZTHTMFUo9EaM9
         pLjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537117; x=1798141917;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Zov3vton9Wh5Mlx86oHfzqxXSmTzvGj7VK8z8q0PqVE=;
        b=qe7Pl59uRzQ3OZX06HW94viypZWFAnjl/j4Xt/F3sNMmJrs029lUdkJS8eGBFYSndO
         LBzsZAQsbJ31uc8OC0Z6OMKQGQhdupcuYVooNw/USHgrLvXKqMGpDhLFWBYbis2zfgOF
         XUtx3+x8lQK3UmSHvvsp64BXIOqJCdmkwxR6h0Q1naN3LK4c75InXsKiR2YkyjZIArlx
         jDCReqlE6kdoBWmHlQSJn1DPZXQCjmXTPPLlcZOOw6oF3QMdwU7rpi11pBv2yW6Uw2LW
         0KtuBE+tdo9JabZGnAo97kS07hOWdZgkEuGW+pFdVLxCIxkB8mJgk0YwwPgKdIkDd8Vx
         WekQ==
X-Gm-Message-State: AB4q+uE/pQVbBKhgtw+ecjSEHQYmr8LndwugUnfXr9vbUZhM0bp7rAJC
	FSFlAjrpNpKi/nDfNaKnLGgJeWR9OleTARnAMMXi5grp0zD/NdCeSp3FKm2T4na4MmmS
X-Gm-Gg: AZFdTZerCD77nUvq1KK+yKmA/H/jJIToiyAY/EuAqmyg3stM4NeLYeRbqUGraoLtFb9
	FJUfM/RkTUPlql4Pdg7BIvFHdY2u7Xh4Ze7jQZZHYRdkaiFe+jspzrA4EQTsv+1N2UjugbvgLJc
	f8skDyLob4EPEx728MTqPw6RTXnAwQcO4/P8FaMacux5ACmDxZGCTanDahxPK2cMF3soewnrXg7
	AfNE0xCrUh9szrwC5DBsTLf1e+po2POHG91ln2dJr+tZiW7ZcrJpKUDpOTMWr5kiafDciAxMyr/
	t3MoALiLil93KVvz7hR2lJsLkdb7ipQRu5rJqNH6r8z2xtGBPue4FPiL6+rePebd/wl/18qHyea
	39+GQSAHdNxxeKDH/6+Pbnwjl3uola+osQnInZG8GmhiQ4i1suoBplHFgxDQrdEQzZBxwEsWy5d
	ueX+qSKfuxdVpXbqErZwJ5hPj1iObYcxea42/avpDkqTbSL8Y6Fvb2Aain8dEM9rJtzjhoiKodw
	Yh2Ww6CfgH4dBKf7m+OwXBF288W4b1DUg11epRcJtwMmGEJI71DAoccal/xbV4qPR7pYFW5ffKW
	4i6LnxVT2WZ5aAUrtgAKNYd9ge0cDv0nTq78XN2HqIdB/onvGA5xcqaQdR7A+8mJbe6PQew1uLU
	yL+6Ih5rUbv6yxaayVQdXVgeCj/GzIEP1WZ5i7QlSxaLrg3VEa6pZtZSpVXln9ny30iVI1CWldK
	E=
X-Received: by 2002:a05:6000:2502:b0:4eb:3bdb:4421 with SMTP id ffacd0b85a97d-4ec1f1ac011mr5413452f8f.39.1797537116710;
        Thu, 17 Dec 2026 11:51:56 -0800 (PST)
Received: from [192.168.0.173] (2a02-1810-950a-eb00-a90e-161c-9ea3-63c9.ip6.access.telenet.be. [2a02:1810:950a:eb00:a90e:161c:9ea3:63c9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm14706871f8f.30.2026.12.17.11.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:51:56 -0800 (PST)
From: Daan De Meyer <daan@amutable.com>
Date: Thu, 17 Dec 2026 20:51:54 +0100
Subject: [PATCH v5] nbd: drop stale partitions on NBD_CLEAR_SOCK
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-b4-loop-nbd-stale-partitions-v5-1-705fe1209499@amutable.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43O32rDIBQG8FcpXs+hJsa0V3uPsYtz9HRxJDGoD
 Rsl7z7tYJRRyC6/8+fHd2WJoqfETocri7T65MNcgn46MDvA/E7cu5KZEqoTveg4tnwMYeEzOp4
 yjMQXiNnn8pe4clKQIyNBASvEEunsP2/869tPThf8IJurWS8QEnGMMNuhjiZImWJdDD7lEL9ux
 VZZgX92WCUXvDOIRkPvDNILTJcMONKzDROrNVZ156l2x1PFO/ZSgzbGEroHXvPrSaHUjtcUz1j
 dkwXsjrZ/4LX3XrPjtcVTCGehqUVl8Y+3bds3LWcvMOYBAAA=
X-Change-ID: 20260806-b4-loop-nbd-stale-partitions-2d10ede71a2a
To: Jens Axboe <axboe@kernel.dk>, Christian Brauner <brauner@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
 nbd@other.debian.org, Christoph Hellwig <hch@infradead.org>, 
 Bart Van Assche <bvanassche@acm.org>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, stable@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, Daan De Meyer <daan@amutable.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797537115; l=4347;
 i=daan@amutable.com; s=20260712; h=from:subject:message-id;
 bh=8HKW28kgHjo/72XiJMJsuhoYqBwhZt05am5SVPjj0fE=;
 b=5qfuFHG6A+URN8MjRomqhHg9h9buREMiSteEdjV6gF1QIc9qUFnJIXjGEEjXOwMO9AHU+sVdT
 OudDPT3JpHGCLraLtDYedB0wjIL71pcvrrWSZhpuaoIFy8pEte2Vi7p
X-Developer-Key: i=daan@amutable.com; a=ed25519;
 pk=I1l+WwrtmzRgofA5SQ1wTuJi18fjh91w+f5uRkFeZEA=

Commit 267ec4d7223a ("loop: fix partition scan race between udev and
loop_reread_partitions()") stopped disk_force_media_change() from
setting GD_NEED_PART_SCAN. Besides requesting a rescan, that bit was what
removed stale partitions on the next open, as bdev_disk_changed() drops
all partitions before it consults disk_has_partscan().

nbd_clear_sock_ioctl() relied on that. It zeroes the capacity through
nbd_bdev_reset(), but no longer sets GD_NEED_PART_SCAN. With a nonzero
max_part this doesn't matter, as nbd_open() sets the bit for a
disconnected device and the next open drops the partitions. With
max_part=0 nothing sets it, so the partitions of the disconnected device
are never removed, even though nbd does not set GENHD_FL_NO_PART and
partitions can therefore still be added with BLKPG.

Set GD_NEED_PART_SCAN in nbd_clear_sock_ioctl() so the partitions are
dropped on the next open. Calling bdev_disk_changed() directly is not an
option as it needs open_mutex. nbd_open() acquires config_lock under
open_mutex, and nbd_clear_sock_ioctl() runs with config_lock held.
Taking open_mutex in nbd_clear_sock_ioctl() would invert that lock order.

Fixes: 267ec4d7223a ("loop: fix partition scan race between udev and loop_reread_partitions()")
Cc: stable@vger.kernel.org
Reviewed-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Tested-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Acked-by: Josef Bacik <josef@bacik.io>
Signed-off-by: Daan De Meyer <daan@amutable.com>
---
Commit c4f4c0fc551c ("loop: remove manually added partitions on detach")
fixed the same partition leak for loop detach after it was reported as loop
devices picking up partition devices from a previously built image:

  https://bugs.debian.org/1141434

A regression test has been submitted to blktests:

  https://github.com/linux-blktests/blktests/pull/260
---
Changes in v5:
- Drop the loop patch. LOOP_CHANGE_FD is removed in linux-next by
  d4fabede1da0 ("loop: remove support for swapping loop fds").
- nbd: Fix the commit message. With a nonzero max_part, nbd_open() already
  drops the stale partitions on the next open. Only max_part=0 leaks them
  (Josef Bacik).
- Link to v4: https://patch.msgid.link/20261023-b4-loop-nbd-stale-partitions-v4-0-2baf05e4b2cb@amutable.com

Changes in v4:
- nbd: Fix the lock order described in the comment and commit message.
  nbd_open() takes config_lock under open_mutex, not the other way
  around.
- No functional change, so the review and test tags from v3 were carried
  over.
- Link to v3: https://patch.msgid.link/20261022-b4-loop-nbd-stale-partitions-v3-0-7c58ecab69c8@amutable.com

Changes in v3:
- Rebase onto current mainline.
- No functional changes.
- Link to v2: https://patch.msgid.link/20260824-b4-loop-nbd-stale-partitions-v2-0-9815a577cebd@amutable.com

Changes in v2:
- Rewrap the comments added by both patches so they fit in 80 columns
  (Christoph Hellwig).
- No functional change, so the review and test tags from v1 were carried
  over.
- Link to v1: https://patch.msgid.link/20260806-b4-loop-nbd-stale-partitions-v1-0-67bb75a8d7be@amutable.com
---
 drivers/block/nbd.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
index ffce519bf008..322dbd16dc93 100644
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -1616,6 +1616,15 @@ static void nbd_clear_sock_ioctl(struct nbd_device *nbd)
 	nbd_clear_sock(nbd);
 	disk_force_media_change(nbd->disk);
 	nbd_bdev_reset(nbd);
+	/*
+	 * Drop the partitions of the disconnected device on the next open.
+	 * They can exist even with max_part zero as they may have been added
+	 * manually with BLKPG. Dropping them here would need open_mutex.
+	 * nbd_open() acquires config_lock under open_mutex, and we hold
+	 * config_lock here. Taking open_mutex here can deadlock against
+	 * nbd_open().
+	 */
+	set_bit(GD_NEED_PART_SCAN, &nbd->disk->state);
 	if (test_and_clear_bit(NBD_RT_HAS_CONFIG_REF,
 			       &nbd->config->runtime_flags))
 		nbd_config_put(nbd);

---
base-commit: 7be4bc52fd9e0e55dc9a2e0232b89427d2c4b614
change-id: 20260806-b4-loop-nbd-stale-partitions-2d10ede71a2a

Best regards,
--  
Daan De Meyer <daan@amutable.com>

