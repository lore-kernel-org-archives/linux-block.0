Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798709220;
	b=3UdLAsKbsOy1zx76j7SfXC5vx1iAsXaaeU3jlzjoPSiWX0l/n2J/aSENPr/r2b+CmXNU
	 9pSHAEpQOByrkC2qfmepsI16K+Kjp+EHDx+GKpsVvfQEXiirqYI3RJkL3n6w2phGhy8Ia
	 QsXmaMydwbAtyVEtyRJ5aWmrhGOFS0VSwhMKGL/LnKVqJKSeCADPDbNsRipCXUVtpFo4Y
	 KQyxdL07feVqAQcjszrfkiSvFf0+s8izzC8/7lL8lQSu7++nhXVCPF96ycdflCATtOtTl
	 2kKIjwN4WtgSAaxh09O2INyX/eoP8tqSGQQJBu1UA/SJMBGjxcNhKHr7SHt4VRJT+bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798709220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8zaefNHMFlSAivlcVWrhL3qwdf31Zdoa9xsYWjRTbrQ=;
	b=z0xXOqOzZTxDOKX6b2duBzDJF4ajP61czJZoij9JtNjLgMQElWY0mS7JHTfLxR2LrwTL
	 G7Mn3kJOxYJ2QgvSsh6veXMyAV6IoYaazLynWi4L6SK83SCyuZ0rk9RKK3h/IjEKp6P5M
	 Ipt/TvO9uK1O7o4pkiOifin24AtGsnKoe7FyVR9W8F5+lS8B649Hi5KTHmRUvaKdAjPK7
	 RjC60IMuzDCq6CVIJO7+XJYr4pANHg+i9ESeC6yreM7w/rshJbm2VqIBvyqh8rbK1ERzL
	 /rOcaI1UIZ7gkT42gpMqCkKv4yqvigBx5DVkcAZcgRQ4lzggcn9M+D4+IVX31fmSu8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eShvqIbF;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A20606A683
	for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 09:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A20606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eShvqIbF
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71330bc20so68087355ad.0
        for <linux-block@vger.kernel.org>; Thu, 31 Dec 2026 01:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798709220; x=1799314020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8zaefNHMFlSAivlcVWrhL3qwdf31Zdoa9xsYWjRTbrQ=;
        b=eShvqIbFG1mDkiYUDqwd1MVwLzNsF+gyc5Rxw6m5EuyXO+uoeVD4fSFpkEoapMoX/f
         IRgA+7zGkMe0ITjFgDO1TDtq2OWDYjw0qrS/tp8te410XINtxLMxGHVLXo44I6v7bKcu
         rDbhQ+VPWhDJ7zEpd9/w7lSGYZn4zvkGuxjReG/GhFxrIZUdknPlhA9LpsvfCcoa8/mT
         wozhq2ElKH0pcgP2gbLfvm3qXy94eHkxPcQn8cvIQizq3U5z/DqzEqT0RAqulsd8uVdj
         SFAqK6fsltA1HgbMQbAp03TBVUC5UWFZyn4Dh7IIB49C5n7kMwRTo0hXyXqvPhjOuEXM
         t8DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798709220; x=1799314020;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8zaefNHMFlSAivlcVWrhL3qwdf31Zdoa9xsYWjRTbrQ=;
        b=HNW+R8LV9z7IzpNy74Sw20bKz2Kb03O9DrADqlSDwNI4SwAWDjXMm1TwU7FhOWlnWz
         zNlBsVAyckK7TlfcNU2sI15snts8almk+ce6ps6jLCBYtdAJHPtePQPpNLBgTCYj4+xx
         HSP05w6BpquAIswZIUjkM7ufZvJK7PBhJidR4wSA6DxnopFmzTS+aqbVLdEFooe4VYay
         KLuD+p+Pix4N08Kj+VGr1RxOI2l7bE/htyA34WVZlfPL307FDGlmDgAX+uClF22+V88/
         SuNRE5Ogidqw5gznEx8CHE0ga2hoIrStI1hjf0fbS9HKBohmO5SNAcSdoSCSMNZXj6Qi
         B9fA==
X-Gm-Message-State: AB4q+uEvgIRa9EQAJ+oxV9WDHwGVwpCnFKhPGBU1P5h+6ZEnBTSCCHOI
	4OZhy2beM0WhfJGpiOabglJtY12qyNFXMQoFWua1vxtOhUlrtAVN61dF
X-Gm-Gg: AZFdTZcQlIVZySq4JkgPKUY7zBFlywefKSdad542k7HKSL4JqJ+wIcR1iCLZtS3z1J6
	4KJf5Ref/i8vtkcsmRYMwepRwUfOK9EsyouEbkFxEjhmRMOTVOrekunstUoQTHV9Pmo57ksRed+
	gdjULCXx+KYiGj8tmLl8Q3DL/bBd2tQ4u4L7ZQr5baa4tvP1fBcae//6iYoQR1f5Ocu3OD8ATL2
	/kPwFY5BpKGQwezonEkZBokbN1ugzYtWt8IM2JCyp18EiQHUqfNdkqEto1c9kOcKnjVGlGHr68A
	qi0mq6hddlwz381yh9LFpLccaEGywoZ/l8zhrltfiqwRdUrtbQrwroZvKHnL+lHx/HLYragVYDS
	aGu5Qy/4/ZmPsZux5spFsWzY+O6lwVOiXpKH05KfLxc2MP1xN4IGjewXRqVap51NHdIj/kBAoRc
	H+1UIzXqE7QIFLo1goXor6uvAyiwwwoaHujOq9ICp4nuYjgsKEW5yM88gPkjfOEo1jaTIvUEN93
	eWLln9lEUDlCsbvGWvHd3dAmQHvEeHQ6EHiZ8VAEWVNTgBnMBCo9lhBREvKzcZsC4G9HlV7Be8r
	qBJ0rlBDl2UdLzjjJyx3N5yYdRtgfbSet8hsOMwnyt1axkkc9w5WYkB7gEKuJv1PWdEJILc+Dq5
	6QtA9NdmthQGML2G1q4vkv1Fi
X-Received: by 2002:a17:902:ef12:b0:2f7:6c31:2784 with SMTP id d9443c01a7336-2f77233b4b8mr238628855ad.25.1798709219675;
        Thu, 31 Dec 2026 01:26:59 -0800 (PST)
Received: from DESKTOP-9G03TQP ([122.167.101.79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f76b81967dsm201875145ad.3.2026.12.31.01.26.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:26:59 -0800 (PST)
From: Avishkar Lot <avishkarlot.work@gmail.com>
To: haris.iqbal@ionos.com,
	jinpu.wang@ionos.com,
	axboe@kernel.dk
Cc: linux-block@vger.kernel.org,
	Avishkar Lot <avishkarlot.work@gmail.com>,
	stable@vger.kernel.org,
	Claude Opus <noreply@anthropic.com>
Subject: [PATCH] rnbd-srv: validate zero-length requests
Date: Thu, 31 Dec 2026 14:56:46 +0530
Message-ID: <20261231092646.1295-1-avishkarlot.work@gmail.com>
X-Mailer: git-send-email 2.56.0.windows.1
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

process_rdma() allocates a bio without bio_vecs when a request carries no
data and takes bi_size from the message. That is only valid for
operations which have no payload, such as DISCARD, but the operation is
not checked, so an inconsistent message leads to a NULL pointer
dereference in the block driver.

Fail such requests with -EINVAL, like the existing size mismatch check.

Fixes: 4ac9690d4b94 ("rnbd-srv: Fix server side setting of bi_size for special IOs")
Cc: stable@vger.kernel.org
Assisted-by: Claude Opus <noreply@anthropic.com>
Signed-off-by: Avishkar Lot <avishkarlot.work@gmail.com>
---
 drivers/block/rnbd/rnbd-srv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/block/rnbd/rnbd-srv.c b/drivers/block/rnbd/rnbd-srv.c
index 1c80e8fe02..abd2d16aee 100644
--- a/drivers/block/rnbd/rnbd-srv.c
+++ b/drivers/block/rnbd/rnbd-srv.c
@@ -158,6 +158,13 @@ static int process_rdma(struct rnbd_srv_session *srv_sess,
 		 * For special requests like DISCARD and WRITE_ZEROES, the datalen is zero.
 		 */
 		bio->bi_iter.bi_size = le32_to_cpu(msg->bi_size);
+		if (bio_has_data(bio)) {
+			rnbd_srv_err_rl(sess_dev,
+					"No data for request: rw (%#x), bi_size (%u)\n",
+					le32_to_cpu(msg->rw), le32_to_cpu(msg->bi_size));
+			err = -EINVAL;
+			goto bio_put;
+		}
 	} else {
 		bio_add_virt_nofail(bio, data, datalen);
 		bio->bi_opf = rnbd_to_bio_flags(le32_to_cpu(msg->rw));
-- 
2.53.0

