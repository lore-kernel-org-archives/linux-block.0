Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815805;
	b=KckjWmGkTKXBtEzwrIh+7cfg+LmQSzY6agFR9HfFNFkm6w1IEk+603UNnoVCwzSQQoix
	 JfARgZF5TH+1mi6RMU00ng+7yVP5LKaq0fIF86vcSoo12BaULpHrWAPdNdlxwUK9XFEZM
	 ig6IELLHfs0RHE8jwyH4fyWw5wI+kpOFET+s2Jlvqbn7UfaMR8b58S77vBwYN1TMjIGum
	 1WTAoE9SRx2+cQBQMkQGxKJrZge4gHjUm6DXFi9yVm5T2RByH21ZJSoGmGTKMbjAXLQrN
	 7CYV/nmjkZas3Rof1WSBrQmX+BZjo2rbrD5/xB96oZu8mTrU8yLD6vC9MYuZFIT5ruA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h8FTsaO/xw4tciqm6i+v5K0jWgpDG5vpbMNW/+SG/Ao=;
	b=GHOONgBtarrx2JN7rTNKHhS71suX3Y4tD+O7ft11kXVjx3W0pRhhg5wQL0mPFuhKVCS7
	 wJoWP2Ko7UTrwJShtCdwxGjUZ8iwuGOEVnQcfuPWnXSs2b5UVNvTImhUA2QbNrBYvD5+N
	 aCaqqTk5kiuvgVPynRSImw6Hx9rqkkibVrrcbHgp1LCgawp0y0BUyJsUu//1KbOnTsQRm
	 fW7pVh421WFI8/+6ugc5JxquB12x8u43rxxPB++XJH9QGPokpksmNydSRL6KdqkmW8ujr
	 cKJ8NVs06UX6+mxnLx/NKPznPtbmR+V3APlrP0+VTZE4L4P4Vsz/b7v5epWn3QJYqrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Kpl/4QMY";
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA76606A32D
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 11:30:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kpl/4QMY
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-cdd9779aac8so183268a12.0
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 03:30:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815804; x=1797420604; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h8FTsaO/xw4tciqm6i+v5K0jWgpDG5vpbMNW/+SG/Ao=;
        b=Kpl/4QMYE8iEMEJmvxu9ZA7aKY/cOkkke0VyQODrsjspWtGC0u+D/tnmONg4Xl+l0g
         lJuslJcIGDNNNWhH+3Zghe3nKbQCSa2Rm1yez3w4eNKzHrWpZA/ygUdEkhZd6NCe1Oe3
         FKzAcvB/9j1+SprD3qju8pLt0H8chlkMQRWO5u/HCfT9zOjcX624wQjCi4SsJgby0W1a
         g42f9xWgUMOmcKtJ/dBgavjXlUU2VpL/mVBRqZveyP0jmWHmm+t3ZmCltDWpwO3SmT1O
         BFhXKK7rmvwck6a3Y4xr9p23+JBVd8KNZYeK9ycpZzgKkc+tFnUerwbt4SWLITLggF+5
         k17w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815804; x=1797420604;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h8FTsaO/xw4tciqm6i+v5K0jWgpDG5vpbMNW/+SG/Ao=;
        b=ZvXhAE9Gymtbf/vBHtGd+NbJD3MwcFSBDQMKir8e0NS+kGAZR5Hu9mcyMnI1Iruhd/
         od9Zub9lA2gfGe8mpEhocbbbbP1JkKEWe3fwDpEce5vuyYD6OycMbaVaPe8WMkk2ZtaB
         4rmfrJPpgKMIVQNxdBtW26M2uGODJZFzdLNErcxQL70/HzgYduOA9wbVXiLub4sSrBXK
         T3XvUG1ST5frhxnOwo6e57TWLM9KjX8boUy3eqDJX9SGzRK6xkAEvlQuTZkiJboH4Qnp
         WLEbT4ujrhPybbW77ofUYWDDWxIHQIfttjVSy/aFeaNqxQz6MJOhnJNQoTZzGUk2jOkI
         E4Kw==
X-Forwarded-Encrypted: i=1; AL+hErF/7iAK6/yeiMBiY8ZWpWn0r87Exblq9Dm046OehlEYvgvNFpb9GPCkyUoaPdWQoCsXrbEanttitPa6gQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2xkx+4mfMIFGh2qeJ0BeD7lGeKoRMbgGj+q4zAMRWNX1AjPkN
	R7/+rJN8nwpjojLnoHkq25cfBhSusUkb/Ura+8dQ3gY1yKvBXCU8ZRTAGUW1wn/i4FKvGWUQ
X-Gm-Gg: AZFdTZcZ6uJDNNjMHt7bxT8nNhE5UGOv/lPL3J1u6AMGFr3oCZ0/D4eIuID2ZscBpNU
	juZVS+aCWrzI9UtbIJHGB7Lbsya/LU1YTpzWEmX+DBeeuRoxpSABe3+Lqrnkrse+PXPl6az8kXO
	0AV6KeiINnpTbCBu5czLD5RqU2+v997m7ccfeFymknCL9Q1EbrOksOqyGV6rAhh1uSfo1/yER3w
	CAkoHqHPIuuW5ISXfvZjTkw6AYWsbN5l/5JnvxOFH9LHxpms9tmwLBmH/sqEATmCSPUI/CvrYFv
	uo3e/TX+b20NCF1dO9C/jSb8A5wbSPgCKu+5dReTr+Lf14Y7fPPqjH8I6IszjVFQLFEK6e2hMFK
	vqUs+B2MAwK08ZFnfeATYYni4j/qbz8Zrjnvnvh8WZNe9yLthlTM2KnThZ3lujJ5FPTPdnWEn+K
	6EJDEB/vF+SIEznzHaMuUlB9oC/GnLDMdL6uvTJrcsQGpOh20+Ac3LPMVDlm0lL0dyN7N4gLQws
	6zmxTFN9VQHCBtbE8XG90H5k2lafgXJcZes/RyGO08zBpaHGnX/nLBhTyj1pN9uy1V3Uj5uEN/O
	f6QB3EEXNSJvSiSbZ4wHFRKg50zTjFgBTgzqGFHe
X-Received: by 2002:a05:6a00:94ed:b0:8e1:898c:4471 with SMTP id d2e1a72fcca58-8e4fb7b6e83mr2803609b3a.5.1796815803808;
        Wed, 09 Dec 2026 03:30:03 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f5ee83cbsm1521173b3a.0.2026.12.09.03.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:30:03 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH 1/2] null_blk: reset zone resource counters before device setup
Date: Wed,  9 Dec 2026 19:29:44 +0800
Message-ID: <20261209112945.125012-2-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209112945.125012-1-flashhhhha@gmail.com>
References: <20261209112945.125012-1-flashhhhha@gmail.com>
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

The nr_zones_imp_open, nr_zones_exp_open and nr_zones_closed counters
belong to nullb_device, which outlives each powered-on nullb instance.
Powering off a zoned device frees its zones but leaves these counters
unchanged, and the next power-on recreates all zones as empty (or full)
while keeping the old counts. Zones that were open or closed at power-off
therefore stay counted. With zone_max_active set, writes to empty zones
can then fail with BLK_STS_ZONE_ACTIVE_RESOURCE even though no zone is
active.

Reset the counters in null_init_zoned_dev(), next to the other zone
resource management state.

Fixes: dc4d137ee3b7 ("null_blk: add support for max open/active zone limit for zoned devices")
Signed-off-by: Yingjie Wang <flashhhhha@gmail.com>
---
 drivers/block/null_blk/zoned.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index b271d0a88ff..1d0b04d22b0 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -132,6 +132,9 @@ int null_init_zoned_dev(struct nullb_device *dev,
 	}
 	dev->need_zone_res_mgmt = dev->zone_max_active || dev->zone_max_open;
 	dev->imp_close_zone_no = dev->zone_nr_conv;
+	dev->nr_zones_imp_open = 0;
+	dev->nr_zones_exp_open = 0;
+	dev->nr_zones_closed = 0;
 
 	for (i = 0; i <  dev->zone_nr_conv; i++) {
 		zone = &dev->zones[i];
-- 
2.43.0

