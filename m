Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797941521;
	b=OQF78N50cFM0fULhxSD6wIxVE6PA7SMYUPoKZkjjA8R2RAYyddGQ57H37hkQ/03uwL1S
	 xIyGiKxM2SlWbafrmnOX1OQdBQneJ1efwlPKjWq2iIa39e9X1KmNagDqyTEK/KDDR5IoO
	 INGBOrrlLaXQFP5G6PSqw6sspS3XWxqQZdJ5Pct/yDyDHw32ulfs+O/CltiMwaczjRYVt
	 owasvujQxKuHNsMNHSBA9d5E8Hl05FOXTHqHh5vpWFAwvWhGx17Uq6Unzn+8Jwchb2++P
	 jgcc2Jvk5B8AY/H71ZqDYmw1uxsu4NpaycuT2HBVr1T0AF3vxLj8lUbQvVur2cUI3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797941521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
	b=b/JMP6SW9i+RKrY/e3HkIz2wT3ICz0YXyzW3BOI/zTKppHGCaGYFQTuOHNkUyhcUM34U
	 5WKE9YEqLjeiKSlMqzK7WfEFiP9Fip/KsEuNBQeY3k7ROgOqBaRqQpsayJRl/bdKeE/8f
	 m5Ik3y6wBuzW2kiHAivUNotkXVzgb5Ft0jxnHqoTlIreTbwurCDMOoLqzTQrCdgRZq0hZ
	 pU0qYiTc7ELDyqoP6855E9QJTKWVQJ9dab4PxRbr4p+EV/tOUFMP7uv5vBHchg0PEQFzi
	 9A4dAJszzWxrbu3xPqF1wMigWIvCg7duX5ArBhgcld+pza8NWwc2SuulePtdHndoiww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6qtj6m;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 834E5606A337
	for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 12:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 834E5606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NP6qtj6m
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e62bd929acso357516b3a.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 04:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797941520; x=1798546320; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=NP6qtj6md1f5aOoSfr8NLRT1QKKPwlK8LFaGLU7l8+jA7McTuo4SM/C4FtKyUetMiF
         MOY0LdvnJlw1zawCa97/PS5GJGUkplTwKMX0/XVYqvmLPNbNw+ThkCVqepdACu4axrG7
         IIM4ZUBPgqVe7dZpz9wKtPmW1dyECjG7h+Z5RZD8CPqkdui2fbQrh0B7p/T0tCPilCG9
         wOuEaXOPUAeRuenRucLYauBG28lLTe1g19N8NGsdbxjZ9Cxswb4eLc9TBeYk9LsLSZ5X
         QurMyHvuh3bNusjuD1EpjRlsAbc0DCSMd6BqBpgsT7pf9GEXX8rPNwpcy2hLjr24slR0
         Gf1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797941520; x=1798546320;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rHZSphUQwIYs12halUFruN8klL433q6elfl++AzVVss=;
        b=ocT88SEYvvDFcFt/aj9tETVli/H2szKySnV+yIBAmTX+yHXBsTLRFHESriC//3a1Hv
         zR90UZKDi292yi2AP4ciXyRXlrw+1azNEezbW9KvxMa5RU6PL0SeIu2uzxA+zMYc7uh3
         16MZFwzm//ZfO2c9eqRXzEB3gytN+Thn0HTeMwcISwCJ3yNCNGnI3QfUs+jgKF9of/xg
         uMkm25ogFzDIZw/LvcA+abJU7H1g4v4zKkHVEVbuy3oeNqF8XoV0t6qV+j+i/MLZX2Bj
         qAB33fbOP9RJS9NiZcxaHdRcpFaXPeLM/XElX7uor9DBrpb3ilSkB3YnhCKPFEwBt0z+
         fPvg==
X-Forwarded-Encrypted: i=1; AL+hErHnPYryVYg/lDjNS6Rb9xzOkMcjG3qcJ8t1ywSHIZLJhDrcM/nC1tMQubq35hm3Rg8DzYNz2Y/zkoWCSw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE7YinBeQDee5j0r3Ape6MC7yrqLi3ZK2aFWqcu7mS8YQDTdGLk
	0R/Ntb7CBnsw+DDAvViQnDI9vtagHXp7qS3uKCTYCldXqqg0fhlMNnav
X-Gm-Gg: AZFdTZfe/shVM2Lu8sGUDHqbPHJFin+DY1YDaEtbxtpAI+3+GYFvQWYHQVsgfmZ5eOb
	Ystjh5yRcv1zh6chguoXDoVFuycu18e2M2Q3IaOWG6cXwln0rCGfoZJnST/KCUHhTbJHLa3n9Eg
	IG8Kq7Uk3VYCsRUJ7+c6UTlodIox1mStK394RAPdsfJIvYYtIdmeQMjSaQRXJyyF96ksQo511hC
	S+CbgbhYUWq7EW+6TMsjNFBirPIAKcZmMg4uoHS1BIB2l8C8YK2Uf4SAIyeYvf0xvzIsDCfXCz/
	fCvhLL6lZIMxyCtZg6g+LrEaDu+g4E0BmMmOwt5d4CigJEJlHZJr4sZqvNNOmRNXlvtuMMmtUuF
	MVc0ap8+24odQNRuKz7GJiFMf6toQNTSNHQ6lYH71iyiZyjOixjV9RzLOflqi0LSoichnyZFtt9
	ommywCADS/zzydDjpIsW4lKxnyuYmsi2fLYxXlTO+rom1F3Cy994GJgQv75GmYBeIUnOr0KSQUV
	1FIz0OP0Uq6HJzdtzeMHO19ryk8lWaoGZt1OIONiiN5mkNO5VNPWjF25romBxCSrdkAlrrUaBWX
	pBsTOgpDMzO6oZ+6pgIvTYv2wzzV1muTm+QaX2vol3tlovqTHwTwrTG9aSFkomoursrqHeJuh1b
	eZ2RUScSHlE5ouKJWHPzZ
X-Received: by 2002:a05:6a00:408e:b0:8ef:5962:8c4e with SMTP id d2e1a72fcca58-8f2749f6572mr1474913b3a.0.1797941519828;
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([203.18.50.8])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm8288943b3a.52.2026.12.22.04.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:11:59 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Minchan Kim <minchan@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-block@vger.kernel.org,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 1/2] block: add BLK_FEAT_NON_PERSISTENT feature flag
Date: Tue, 22 Dec 2026 20:11:45 +0800
Message-ID: <20261222121146.209419-2-wujianyue000@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222121146.209419-1-wujianyue000@gmail.com>
References: <20261222121146.209419-1-wujianyue000@gmail.com>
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

Block subsystems such as hibernation need to distinguish block devices
whose backing storage does not survive power loss from persistent
devices. BLK_FEAT_SYNCHRONOUS cannot be reused for this purpose because
persistent NVDIMM devices such as pmem and btt also set it.

Add BLK_FEAT_NON_PERSISTENT to queue_limits.features and a
bdev_non_persistent() helper to identify block devices whose data is
lost across power loss. Include it in BLK_FEAT_INHERIT_MASK so stacked
devices such as dm-crypt on top of a non-persistent device inherit the
property.

Set BLK_FEAT_NON_PERSISTENT on the RAM-backed and virtual drivers zram,
brd, and null_blk.

Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 drivers/block/brd.c           |  3 ++-
 drivers/block/null_blk/main.c |  1 +
 drivers/block/zram/zram_drv.c |  3 ++-
 include/linux/blkdev.h        | 10 +++++++++-
 4 files changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/block/brd.c b/drivers/block/brd.c
index 00cc8122068f..92b6b14f3486 100644
--- a/drivers/block/brd.c
+++ b/drivers/block/brd.c
@@ -310,7 +310,8 @@ static int brd_alloc(int i)
 		.max_discard_segments	= 1,
 		.discard_granularity	= PAGE_SIZE,
 		.features		= BLK_FEAT_SYNCHRONOUS |
-					  BLK_FEAT_NOWAIT,
+					  BLK_FEAT_NOWAIT |
+					  BLK_FEAT_NON_PERSISTENT,
 	};
 
 	brd = brd_find_or_alloc_device(i);
diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index ec0d7ba4d938..725303c84abd 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1968,6 +1968,7 @@ static int null_add_dev(struct nullb_device *dev)
 		.physical_block_size	= dev->blocksize,
 		.max_hw_sectors		= dev->max_sectors,
 		.dma_alignment		= 1,
+		.features		= BLK_FEAT_NON_PERSISTENT,
 	};
 
 	struct nullb *nullb;
diff --git a/drivers/block/zram/zram_drv.c b/drivers/block/zram/zram_drv.c
index 6e1d25f51da6..b2c8bf80e445 100644
--- a/drivers/block/zram/zram_drv.c
+++ b/drivers/block/zram/zram_drv.c
@@ -3137,7 +3137,8 @@ static int zram_add(void)
 		.max_write_zeroes_sectors	= UINT_MAX,
 #endif
 		.features			= BLK_FEAT_STABLE_WRITES |
-						  BLK_FEAT_SYNCHRONOUS,
+						  BLK_FEAT_SYNCHRONOUS |
+						  BLK_FEAT_NON_PERSISTENT,
 	};
 	struct zram *zram;
 	int ret, device_id, cpu;
diff --git a/include/linux/blkdev.h b/include/linux/blkdev.h
index 215753171cef..2d9388679e1d 100644
--- a/include/linux/blkdev.h
+++ b/include/linux/blkdev.h
@@ -360,13 +360,16 @@ typedef unsigned int __bitwise blk_features_t;
 #define BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE \
 	((__force blk_features_t)(1u << 15))
 
+/* device does not retain data across power loss */
+#define BLK_FEAT_NON_PERSISTENT		((__force blk_features_t)(1u << 16))
+
 /*
  * Flags automatically inherited when stacking limits.
  */
 #define BLK_FEAT_INHERIT_MASK \
 	(BLK_FEAT_WRITE_CACHE | BLK_FEAT_FUA | BLK_FEAT_ROTATIONAL | \
 	 BLK_FEAT_STABLE_WRITES | BLK_FEAT_ZONED | \
-	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE)
+	 BLK_FEAT_RAID_PARTIAL_STRIPES_EXPENSIVE | BLK_FEAT_NON_PERSISTENT)
 
 /* internal flags in queue_limits.flags */
 typedef unsigned int __bitwise blk_flags_t;
@@ -1400,6 +1403,11 @@ static inline bool bdev_synchronous(struct block_device *bdev)
 	return bdev->bd_disk->queue->limits.features & BLK_FEAT_SYNCHRONOUS;
 }
 
+static inline bool bdev_non_persistent(struct block_device *bdev)
+{
+	return bdev->bd_disk->queue->limits.features & BLK_FEAT_NON_PERSISTENT;
+}
+
 static inline bool bdev_has_integrity_csum(struct block_device *bdev)
 {
 	struct queue_limits *lim = bdev_limits(bdev);
-- 
2.43.0

