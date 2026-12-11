Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988354;
	b=KyXanNR/IfibyiS7yuyhaEw9992wHY0SWPaJG35XDKQh2HHsTQl/xSo6QUY+GiMLL5sz
	 qkAuOrVoEnsl8acFbTyBQoI8zuOZETSMWCyR0On5h5qtsjOuCxi1B7GdlbhJas2LvIYlZ
	 LlJOZAsx7j8gaS7fQpj0IDbQTVKsQKbqhCnQAEJiN97+FfFg0+iWrOhmYS708mOu2+tvf
	 qb6NoJQ7yvbU4fNnjx/Cp0uyJ4VWWKCGLZMVGKqYaNsSEHy9pa+OeRpICJz2nNlkpuOk4
	 yKFS1lcPJefcI7GqiiWrsclEeTl9jKIgUkMyHJTo4WryFcwcr9S1LDnmPAPv/bFgH9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x7Uw1u/gAlyYGScsPZg+aGsBfNYWVn1jde1iNyL7DbI=;
	b=osoVmO/+0kljBUyFaW7h6rEZyPTjtVhEDY7XUThLNM9nCn22XNuQKEVc7SRB6Qek25l3
	 ztBdYJuF394bwpJS+YN502AsqBerPcWjR6SNtUxrhhe4zIH9ZZFBA5lSQ1X6oyKvBOess
	 beMM9ZA/UzwNBTASjV7ARvzTkj4Ws51iUy/ih8enNKhw19pMOBmPGxp+zbWRt+qGh3oyj
	 9yOqqI8rgaJ+oHDcd5U7II+0qDm/NKgryyS6EwceHtQV8fgANz7lq4Ru6DsV37kmXBre3
	 EU7WiCEaaB9bjNtuys6P9r92qRt9XKRnDjjBUj0gC3g41oI/CeR66GcoMGnkHTu2uMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxnrhwvJ;
	arc=none smtp.remote-ip=74.125.227.193
Received: from mail-pi2-f1.google.com (mail-pi2-f1.google.com [74.125.227.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C704606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 11:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C704606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxnrhwvJ
Received: by mail-pi2-f1.google.com with SMTP id 41be03b00d2f7-ce19e138c64so11377a12.1
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 03:25:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796988353; x=1797593153; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x7Uw1u/gAlyYGScsPZg+aGsBfNYWVn1jde1iNyL7DbI=;
        b=MxnrhwvJBzErcCtR1HfrgbzkKBUsNgsVAqLvJRA/U2SD7aNoBeCalc0RoF4q6OBeCW
         4UVu4IBbCZNPCq59B8tLigkbI+v/H63nWvdkztvOU86NE2+btaE72mKisSNXNQ33w+tm
         ckZeU/SqYz7Oalm5nTNzOvri5BGa7oBpw5icSvntC7adZiDNfRgj18WPiUKot9G31ct4
         8Lxo33xlmx4th1p5vaV5wL9UrdkjnzKfiwONMVMOKSLS/IpavPPS58z3h3f7CwVeNWWV
         YxJpwLkK3NDKSgLefy0NkH1jzTY7A+P6rudf+4DkLoLFjC9Gs5dNHYqi+f9VoM1PZjVQ
         ZTsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988353; x=1797593153;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x7Uw1u/gAlyYGScsPZg+aGsBfNYWVn1jde1iNyL7DbI=;
        b=N6Ti5QbbbNHGi+GAZje7vcSypHDh7lkHoNDWKBzXp9HTMVS0k3iQe1oevV8IgFrcR/
         YGrduB5HpiEukH8PQLzlCNhz/vnicSKATGnOtmi9nOcYCtX4QBOV9mxwU7ZOl1xryiJL
         4w+c5gtOTFerXQDyl2h58X9SG94yMce2BKLuiX6MQpr2Q2adK5jG9O++hGV9lReOBX9m
         lLUC0T9TAQwagx0LjMiEIjJWOLWFFVyUwv8GQDs5LyMcXMl75GZLFiwnall3ZT/s32u6
         OYL+03R1AS7OVsErN37L7Nsjey8jw/oJHmHRncbV7Nfe8unfRrw16yt8THFKQchXhhZw
         JmlQ==
X-Forwarded-Encrypted: i=1; AL+hErHBhlUPNDYRgszeXN6m4bnzsoSLwXQ9j6/+h8F6yvDrCvU0GGsd8B6iu+8hsxN6/eXITv7GtcTh2+/kpQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/+4762sQ9bzsdEF6gI7AhKdSk3sE7WQzu49TsLqScd46V/r4vW
	vvvH18r2A/cSL28FYovlBNeWWLkDrW/qO3j0pfslAquyeTbYPT8sd5qZ
X-Gm-Gg: AZFdTZcvZWkfofrk86KylM5kZ0mO6wAk5A7cgMC+7S4iqaheQE+oXE8Jau7cwytOuBp
	0En/l8xJs2dVMkRT1qluiXn8ELfX5T1Hunyz81qCpy8oHCCQd/XwARjrCB6iYr9+aAqXZXf5iE1
	HO1noMTr/ijZjx3rG0VtO5Q332HcZyK2jaoQ70Hnn+bLNXUh5xBkQgu/RoA48o4G2l2u/uz3m4I
	8aBEnW0Ov1q+anG2jhAzbGOsVNYAunPIIm05dkOjUJx+kz8/BoG/z7VDVPFs1Ot+z5RWAscRQ1N
	MYsrgc14xsMBJKyahYA6stEVgDx+ppHlqOifMhwS9TzCaZeeg4G8Dr/L9YuCPi1DxuWzJkXkE/P
	W8StmAgNeCtMoZd5fqXiwYEKZuortvY/CX143hRvcYI1oNTFLh87zJEnvDQYHmBYJB+xtKLAfPL
	nZTfFqJk9utFgJOiPdFLGlXstxrlf41shSgg8GBspe38uaV48VS12YkprlFcT383VSAp9iuOAvK
	7l0MlbaZ4vT8/1adKWT4FbwV8q9hUS81mP3vReydj5v/y/R1eBFe2V9z04yQFEhQlWz7Nxm5yol
	d0rIi8IR0/IBoMLYtM2ed1vmZJ3Z+hEUrUJuTHDd/VARgMH+BrEFiy+0tuESCQ==
X-Received: by 2002:a05:6a20:a10e:b0:3e2:91f1:387d with SMTP id adf61e73a8af0-41fadf25886mr979470637.19.1796988352838;
        Fri, 11 Dec 2026 03:25:52 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c708d7sm1313031a12.12.2026.12.11.03.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:25:52 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v2 1/2] null_blk: reset zone resource counters before device setup
Date: Fri, 11 Dec 2026 19:25:44 +0800
Message-ID: <20261211112545.962922-2-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211112545.962922-1-flashhhhha@gmail.com>
References: <20261211112545.962922-1-flashhhhha@gmail.com>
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
Reviewed-by: Niklas Cassel <cassel@kernel.org>
Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
---
 drivers/block/null_blk/zoned.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/block/null_blk/zoned.c b/drivers/block/null_blk/zoned.c
index 28689f15a01..3d78fa01c62 100644
--- a/drivers/block/null_blk/zoned.c
+++ b/drivers/block/null_blk/zoned.c
@@ -138,6 +138,9 @@ int null_init_zoned_dev(struct nullb_device *dev,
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

