Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002794;
	b=FvsSenpn2z2BnnOEQbP64H0+8O+C1ZGYEJClX0od88WNySnbH8rqIffhoCntws1SEI0P
	 AwZglLRCXDj2KyyrwdSfFbEkn07mxaZBW0XEr4BiNWKdaC/Qx+NBkpCSzgvbohEBx3F4y
	 aQf8CYyTm04ImIr271whJYLKBl1zDpYa0nGd9f7qTP0g6stavtxudcpTpN0SvkhZNJmyK
	 0E0yK0XHdAXYfOzhoRX56BpfdVAvEOXl2oW9RCnUwDZIjAC5+Yvn9wb2bTCooSlsjQEpG
	 kKIhuzL0zBQ9KPjIGdxuiGprtaxuy/lHuIxaPrwpo94pAMapPL9iiN4yycz2UgHefhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002794;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8uXskrnQ6oEQ1GWZF4h+mKaW2S72YMErs2cL6uqnObg=;
	b=yTCGJWqmkuIiqMyewdMEnzZQIyXucsK4t3lOLbI5ocldnmsCvAgJC1TZP6H23Cfn6YRW
	 c7lYUDrYO5OzEwWsw3vZ+sR7wm+VDm7Mjq8Eb41e96YTcm6DIrvHl/tTSXIOiOYaQA76q
	 Khc7l1+0VTWVSu7nrM315MEQdxQQka4bLIjQlfuidEivXx9LkUd3/vqDYyneqh3Yaw1hT
	 P4hOIViFJ0b11MHMKs0KywIoG5LvE3foRhQT4DTuUDObTUx8PJXl8hD7PD0uZReARf3IS
	 uxNi6jUjpsU+gIiJCr+GMWN/0hxW1Jp9St8evN102KmBi5aorTLm8tUHhbbq0L5f47Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dGqQWDkr;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA7D6606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA7D6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dGqQWDkr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=8uXskrnQ6oEQ1GWZF4h+mKaW2S72YMErs2cL6uqnObg=;
	b=dGqQWDkrox/wPFnr+CKn35POjUyF2dAr+dOCYmskrI9+EKus9Oi6fR8Sq3g1Yu
	TCK0vslbg1yScwWxFNvZCfHu3wtyWvHoJpU7c59bTs1lDm1BvPQfeSp8j0LtMq72
	redyJgDMnzP3ne/JPgxYdUAhdknw/I9lBG4bd/Eq+F/SU=
From: Forest Huang <foresthhys@163.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@infradead.org>, linux-block@vger.kernel.org
Subject: [PATCH v2] block: validate discard_max_bytes in blk_validate_limits
Date: Fri, 11 Dec 2026 23:25:54 +0800
Message-ID: <179700275471.1310084.7313570491056635418@163.com>
In-Reply-To: <axukkzkEnEISef-E@infradead.org>
References:
 <20261209175254.845810-1-foresthhys@163.com> <axukkzkEnEISef-E@infradead.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:PigvCgDX30UCFhxraIN+LQ--.63769S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyUAw17KrW5Kw4ftF1fJFb_yoW5Ary3pr
	W5Gr43tw4jqF42yw42g3W7XFyYv3yUJr4ruFWfGrZ8Aw4Skr93Wr1Sya43tryI9r93Aw4U
	Zw40ka98CrWF9a7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3AwxUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbC0ANnbmscFgOLLgAA3d

block: validate discard_max_bytes in blk_validate_limits

The discard granularity need not be a power of two, but discard_max_bytes
uses a power-of-two alignment mask.  dm-thin can report 192 KiB, so valid
values 196608 and 393216 are rejected while the non-multiple 262144 is
accepted.

Validate the user limit in blk_validate_limits(), where queue limit
constraints are enforced.  The sysfs store now only needs to verify that the
byte count can be represented in sectors.

Fixes: 0034af036554 ("block: make /sys/block/<dev>/queue/discard_max_bytes writeable")
Signed-off-by: Forest Huang <foresthhys@163.com>

---

Sorry for the overly verbose v1 commit message.

Changes in v2:
- Move only the discard_granularity compatibility check to
  blk_validate_limits().
- Keep the byte-to-sector representability check in the sysfs store.
- Shorten the commit message.

v1: https://lore.kernel.org/all/20261209175254.845810-1-foresthhys@163.com/

Testing:
- dm-thin with 196608-byte granularity: 196608 and 393216 are accepted,
  and 262144 is rejected.
- The power-of-two and 512-byte granularity controls pass.

Original-bug reproducer and logs:
https://gist.github.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6

 block/blk-settings.c | 15 +++++++++++++++
 block/blk-sysfs.c    |  2 +-
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/block/blk-settings.c b/block/blk-settings.c
index 1f5ee2453269..b35567b8849f 100644
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -348,6 +348,7 @@ int blk_validate_limits(struct queue_limits *lim)
 	unsigned int max_hw_sectors;
 	unsigned int logical_block_sectors;
 	unsigned long seg_size;
+	u64 max_user_discard_bytes;
 	int err;
 
 	/*
@@ -450,6 +451,20 @@ int blk_validate_limits(struct queue_limits *lim)
 	else
 		lim->discard_granularity = 0;
 
+	/*
+	 * A user-provided discard limit must be an exact multiple of the
+	 * discard granularity.  The default UINT_MAX value is a sentinel for
+	 * "no user limit" and is not subject to this check.
+	 */
+	if (lim->max_user_discard_sectors != UINT_MAX &&
+	    lim->max_user_discard_sectors) {
+		max_user_discard_bytes =
+			(u64)lim->max_user_discard_sectors << SECTOR_SHIFT;
+		if (!lim->discard_granularity ||
+		    max_user_discard_bytes % lim->discard_granularity)
+			return -EINVAL;
+	}
+
 	if (!lim->max_discard_segments)
 		lim->max_discard_segments = 1;
 
diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..bc4cd478e1e8 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -283,7 +283,7 @@ static int queue_max_discard_sectors_store(struct gendisk *disk,
 	if (ret < 0)
 		return ret;
 
-	if (max_discard_bytes & (disk->queue->limits.discard_granularity - 1))
+	if (!IS_ALIGNED(max_discard_bytes, SECTOR_SIZE))
 		return -EINVAL;
 
 	if ((max_discard_bytes >> SECTOR_SHIFT) > UINT_MAX)

