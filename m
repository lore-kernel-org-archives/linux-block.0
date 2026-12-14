Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236413;
	b=WqTuX/IMRsSXdtqLcaEamcMBiXsmPqEjVHWQLkrvH+dwtgZg4ACT/oO7urz/v/5nJ2pK
	 Ru1PiZWljc8OEHJoJ0fvpjnYLbapgrAMZ1ZZhM2dYSjvREfX6+UpicGiFENG6Sp9WP1Rb
	 Wa+iio9v1S0fgaPY0PKtrdIMct3vbWywiEHEoTA3vfdfy7VZWUrluIwcBIWuAXlfwT9fp
	 Z12jp5wFCbu7ykJ33kUMGjWP5VEUTP+y7ie3oqoX27ElK78Vaa0L9JHKnwkR0EyQarY/s
	 EPNz+nXmv4IRkUxyCcUG8lBPdW5Q1lVjRx7Ke4xHucp92687KuNbNKymaX8uOoBL9Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PRcnJG7cfGGwEXPL5p9av+AurXvi7yVmsM92rV1FPZs=;
	b=01btNtl4V+WRq0E9lNKaWw68d6xcQpZO4H35wcjhYcMYWYGzrKbnUx0cR0BFDXLMzKZY
	 5QJRxB3XngUlQaZtpSneHUVhT28p6rLUF7E64F6gdAI5c9tPjmQDHq8CfoetffGJKSBK0
	 aavxtBGTgpz6diA56i8O8AUIGlnI61PbFRDyxrOe09ZlY5/BYDsyyDg44s3VgUE7jW13c
	 TDJqf6/v9uh8WQxz6ZtwFz3Kd+BtMDwyfi5IuzA/jyuBH/JqQdXMEb8MFvqlN/thy3NHL
	 kqPq9Gy+WyiIaa7H2+uY6dRaAGPiAom2CCieJfkO4XHuRGEadfKmOy59RNPr+H32Geg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATMhAysx;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D4A606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 08:20:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D4A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ATMhAysx
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso4291132eec.0
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 00:20:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797236411; x=1797841211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PRcnJG7cfGGwEXPL5p9av+AurXvi7yVmsM92rV1FPZs=;
        b=ATMhAysxlU2hv/cKXTeCwndnxu3idVmhLXit1CpLDqKYeLj5kV8cWlN+t8W2Ff+keh
         L1KdiVz2wGLuyUKXoV8qdtLNepYjvCIQM4KJcYySHqS3uns1xoQqLIIkwU6mrk6tTtxZ
         fOj5nz3pxGIRsi5rSggWpD60KEeeHPPozLV4h7Zpu4EUAUIwdbjN9SimKyyRwb/2JxZd
         2MkQznmZt/eBdJLm7MSmy4/Asg7crYE3oImlvKBhoIQ2E5GsX3EKoIgnJKlieyE00Z3/
         ir5CsgpcZepKJoAws7dMJGP79zTMFp6BZPNFSwOPzrWNkRsmdMOVNueqNYZ7AYoLSecH
         q3dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236411; x=1797841211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PRcnJG7cfGGwEXPL5p9av+AurXvi7yVmsM92rV1FPZs=;
        b=Qq4hDBuD1X2oi9L9Jfk9JPz2myL3zmY8a8Rzq8nMWw+DFHk8yT/Ok0ULZyZZh6oYsw
         VLNOu66eM9RUbpSdoqHmEj/4FPAD3EIFVRgGYa+FNOsksOJRPjqUrGl4exXanlns/To4
         NvLbYuAhWzYsNZV6IddM8IVlL0S72PQ/3T5K0rOGYmMEwAZfCPcuuOWuj0+bDOt6WWah
         dfnlCx5unC9wweNF8vNpFq3TqFxyO/kSnhnPBn4366ttNW6g+rrSRsj9ZBsKQkwR3cBv
         zlVloHCuKY7IE7666FAk1CLgXikHqa2aWnN2GaOeG4CI24tfYucXydyIARhpe6n3m5hA
         slVw==
X-Forwarded-Encrypted: i=1; AL+hErH4TQk2hSY6zi2YG7U+s033b7ysMWFiTrEBwA75Vps9Xv54jlokMmf4vBNJ4/2IYB40j15fOhb2WQ9lVQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHUM3+Apj/JwrjaJmX5j6HAOBcSONdB3OU3H6oTHqTlIKCtlR4
	kyHuHkC5D1czQqdEkdTEcsp06vIoFxa5FmpjMGfJ03KpwLNvcvvv2j2d3LJ+q1dmcD16fA==
X-Gm-Gg: AZFdTZfXMy2bHXz4MC+6VYH743O99niJFvunQUwzUgps70a7NTqFbZZX9nb/2nDFi4H
	+7+ZkEd/Ju9eyOqJ8Npc4RbA6hPiIo1rHKDB7KCFvvgyaoAWXAIvGHs1NdEuWLqQM6QAzKjGDeH
	vKzhgsn8rWuVrPpMhtvS7Jg+tH8EonXvRz59LzWncpTaqxB90jHg5eZvRXLjfYj2rVy4ihKdq57
	uKaxjtWmGrlAph/Cv0zWMeaTgkl75peIkAOziCliktFFO30N4CQirzzqjXG3OrJXaLZ8SZLxJgX
	WaUx2VgSJG1Fs46O5MAvywTyRp3NYmYzEtKToAFyocj820uFgDghfLB4hpZ6xpmKtK1s4Trr1e6
	zvwyyfJkJ8lVON0yEHJheo7dJ9mTJUhZJN1lU2/LabauC/az/HZdoTcaaK6QnIOmZIoIDX/HWX6
	V8CXU4nzX9AJPa4FFEIU1xXS8IzfaH07ao662Md19bhgMddhMUoWq01tLOvC6L21T2np02e/M5m
	929yaKO4A9A5GeEc4uQk+0KeuyNbNiDY5oJGD8//olJpEu9CaQ0dfKq+SiBCZnFVEHRH7SM2jKT
	oDXLWyRw0SUIuudgb0kUEa+OyfKkv6wkOMadX9NS1g==
X-Received: by 2002:a05:7300:bc1a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-389fc97ad57mr6170393eec.30.1797236411222;
        Mon, 14 Dec 2026 00:20:11 -0800 (PST)
Received: from kernel-lab.tail5e91bb.ts.net ([38.80.189.151])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76d7677sm43349397eec.18.2026.12.14.00.20.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:10 -0800 (PST)
From: Yingjie Wang <flashhhhha@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v3 1/2] null_blk: reset zone resource counters before device setup
Date: Mon, 14 Dec 2026 16:20:01 +0800
Message-ID: <20261214082002.2819302-2-flashhhhha@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214082002.2819302-1-flashhhhha@gmail.com>
References: <20261214082002.2819302-1-flashhhhha@gmail.com>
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
index 28689f15a01a..3d78fa01c628 100644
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

