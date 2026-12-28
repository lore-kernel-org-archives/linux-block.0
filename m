Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466023;
	b=ZRmDhUefKNZOuxIKAW7P5QbNqhsghnmxs+qmuFR6GP43ThI20rReosm3i1W2bfNnpO7w
	 2ByhVfyvhmZR0mXnNQQ0L1hAVrYbTI6yq/pooCd6Z0unwxbngI4JUGekPVidHze8Mx2us
	 kR8upJXrgduJuVWX6yin13ewK5bs5JTIxW7vJkWhJD0cTeljzXE5Ty1dZWbTDsiVi5zEn
	 5BiGD1iMc8jt8/wnWVvFoiNPT2NxyU0lSFIri3LO84Q+2v+VLDD041H2l5KsPsmxWTajA
	 6d9WFCv4nF3dSEXiIZrry8hitbap4mAj3IjLWmGkc6XCuek7+ZKAzb0IqvkLFe/CiZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ybl0JiNgcE2ZRa8JzUUKUyWM7A4j+LSkZbkepUmR8Uk=;
	b=KBajpK7fKc0r9iEuoKHqzF06XABLKPdJQ/utc5pmelwW1BPRWRX7h8If1//MQwRjkROe
	 +DgaN4R2DqmVKyTYUVobKA/Cb7X727Ip614Bmp59o6Dcs5AlMYwVQVbtYBMaVxvnDFRvP
	 WP+Vp4iecqQg5Y2t6+V8/QKyNTNLkSRCVGnN+KeCev0g+SHQ0n4e3iDDFK2mc6qL1RCXE
	 eMVB93ZqbtSn9xOV4x10xDacSG8Zj4EeTdyEPUL+ySI1v/O2/QPFbynXror+TWe4p06Vh
	 tWzyEwbExlw6aNdbx+bEzEig2PdGg5i4j2wblN2TOhEQDQT0qLwtDoIAgErUahV0yhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxFfD7V;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE270606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 13:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE270606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KoxFfD7V
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86672d0adb5so3494138a34.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466022; x=1799070822; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ybl0JiNgcE2ZRa8JzUUKUyWM7A4j+LSkZbkepUmR8Uk=;
        b=KoxFfD7VNQmK40GgaZfyPzoynHckVgtn6TmwXcbYV+czEOmWBCvARQG/+3AT1K612S
         Q8SGbOaYSW2TULrurO0EPre5m1Qe5UUV4OwRTvic79rTtE5STfsRvex2HBXob9oB2w+o
         iRDSp2bcnme/TwD/lI7MQpFS/mWaD/z38OTr50JBdYIzyA121RDc6QCcuiJl4YjgkLgi
         tfjhrGrxGxmkgD77xufeBhe6+Sn5L4rmTJuQEmCAMhvjToFkvrcxul4/FuH80cscIPVy
         OsfAFQLojKkwJfoKGZUiWDaQuLlQielzZoKLYmR/yz6qS6ezV/JJEXsCidG6iUHsCOF2
         sKJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466022; x=1799070822;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ybl0JiNgcE2ZRa8JzUUKUyWM7A4j+LSkZbkepUmR8Uk=;
        b=UUaML4qSOSqgGrHzXl/DP3qadtV1YUIJa9i9LeysN7l4NtqgJiNHJq3YA9TVK8I7z3
         UiWTp5tnSWxXhfQTf5W8tcUfgXr2N4pRZZFoaLv3I1hqYf0zQF1aCe61KXpE+RpsrdX7
         t44k4bJ05deizCgf48wTJqAMyO/+AVBbmLKh5xP3y4cvjzG/xNRL3tWDesZX4PaA6s9m
         oJ4l/fxGm26yYr4GKXm+Z323r3E8IoKIYbve1t03fFvrHc7lYJ2EeVaVgSSx2I//a74x
         5r1c47UG6CUKVh8lu07UHLfDY20fBFtX67Rz8M6z8/QGXwtIToUzTbxPFXrdB9VE+oh9
         nlCQ==
X-Forwarded-Encrypted: i=1; AL+hErEwPAwNRDIIYr4nK2L8j9i8nwOfs/d8bwoDOmuMhNx+2MpuO/thPe2bjblpUBlNCB3qjRZeRH6okMeQ8g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEplyVP2JY+uTl/Gjumhk8/71gp1gYijiQx5MFnhYg0lfb2yJqI
	kOdYr9u/QN/6cFS2Uk7oBBTJjet+O9yY9xgCdyUY7oFfT78NbHnE42eslsg7BNDI0tU=
X-Gm-Gg: AZFdTZeGKUnQr0gUGi6ytrq9JaucBTS64CMuxjw0OQ7dXrzJ6UsUvG4isiDP2/reDic
	KjCJgniOj+4SQo8Ntp7s6yYc0XppUXt1prk+Y2OGBG2MPJ4TSGfFOSToRJW5Q9Ejn0YI9opdcMN
	VyWV8kMSosDHpgv5zVFku2mf70bta2eAYhy4AFgK6h2QztDsXWfCCVhODVkqXriEPMxmHHqEX+O
	7EpP3uWqdBZ4rn6/YIbhP7cUaI0I2GMoXdGEdnelwPqmjMXC0hHvJFGbaJeHdqwFH3FO/w4oaZE
	z+y3E3YPx1V/0oFYemc8ki38QF+rMuymRvqt0VpH9mQ5OoqQfuyHmCssTkO9YikjMlSjRQ2mrbv
	4HeEDkK9W2K7lB+Vp0qSQHdiMbFk2dJoh3+xt24u1w5876GZm5VFim8UQ84AR8Pf/XE1i3A2xlD
	CKVZrqTTzk8m+Z5BVNBvSjfH3f4Wh+eAxetTTJfjz/cno5KxCZmK5j4uEKibOOq4rlUdQPwUISu
	p37ysoeyO3mrIrisLn4sylzfUOH/+8fFuUi9GG+EB5GHdO0VyTc0jUY8PirAqZ4v2mio5iaHq9M
	vuAnZPH9pavzR6Ri9nubRi8QzlmGlEVJCcR9HM4jWilr6R6TxINr9Rh476IwhYKKZBoVqdq/blH
	BvDto/tyWbV1q7lpJ09PY2HgvOJNZJHl2vKhvO79CJWCNl/Klfvjv8ZL+zB4zpcTiXq3hEhFoEm
	TIwjoJHicvzx7/5Y4abLi4x72jOOWUG3x/NHU72+E=
X-Received: by 2002:a05:6808:1703:b0:588:70fc:3f49 with SMTP id 5614622812f47-5899cdb9d16mr16553914b6e.27.1798466021684;
        Mon, 28 Dec 2026 05:53:41 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:41 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 01/15] ublk: validate physical_bs_shift, io_min_shift and io_opt_shift
Date: Mon, 28 Dec 2026 21:53:09 +0800
Message-ID: <20261228135323.3014430-2-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

[ Upstream commit 86f33ca9bea30cf011f2b1edad4593faea9c6e98 ]

ublk_validate_params() checks logical_bs_shift is within
[9, PAGE_SHIFT] but has no upper bound for physical_bs_shift,
io_min_shift, or io_opt_shift. A malicious userspace can set any
of these to a large value (e.g., 44), causing undefined behavior
from `1 << shift` in ublk_ctrl_start_dev() since the result is
stored in 32-bit unsigned int.

Cap all three at ilog2(SZ_256M) (28). 256M is big enough to cover
all practical block sizes, and originates from the maximum physical
block size possible in NVMe (lba_size * (1 + npwg), where npwg is
16-bit).

Also zero out ub->params with memset() when copy_from_user() fails
or ublk_validate_params() returns error, so that no stale or partial
params survive for a subsequent START_DEV to consume.

Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260506082238.22363-1-tom.leiming@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 443054f89244..822f266705c5 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -534,6 +534,20 @@ static int ublk_validate_params(const struct ublk_device *ub)
 		if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shift < 9)
 			return -EINVAL;
 
+		/*
+		 * 256M is a reasonable upper bound for physical block size,
+		 * io_min and io_opt; it aligns with the maximum physical
+		 * block size possible in NVMe.
+		 */
+		if (p->physical_bs_shift > ilog2(SZ_256M))
+			return -EINVAL;
+
+		if (p->io_min_shift > ilog2(SZ_256M))
+			return -EINVAL;
+
+		if (p->io_opt_shift > ilog2(SZ_256M))
+			return -EINVAL;
+
 		if (p->logical_bs_shift > p->physical_bs_shift)
 			return -EINVAL;
 
@@ -2851,13 +2865,15 @@ static int ublk_ctrl_set_params(struct ublk_device *ub,
 		 */
 		ret = -EACCES;
 	} else if (copy_from_user(&ub->params, argp, ph.len)) {
+		/* zero out partial copy so no stale params survive */
+		memset(&ub->params, 0, sizeof(ub->params));
 		ret = -EFAULT;
 	} else {
 		/* clear all we don't support yet */
 		ub->params.types &= UBLK_PARAM_TYPE_ALL;
 		ret = ublk_validate_params(ub);
 		if (ret)
-			ub->params.types = 0;
+			memset(&ub->params, 0, sizeof(ub->params));
 	}
 	mutex_unlock(&ub->mutex);
 
-- 
2.56.1

