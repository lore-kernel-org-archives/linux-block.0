Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797062819;
	b=rWAmYQCcbd0Gx0YlFhJLgYJFsCViYFmmRYJYeJ5jkSH5InI9sMmPQuaDtIvejGksVsB5
	 m+omQkN6J1qd24WeYUMQfKRaeA2AwFmg4pf17MFAxxC5Tn4Qzg683fdw5gHUOJcLhFyLZ
	 3qslR21APnc+XeTK+ElUU+0YGe/mVPlgOjD1d6b/LQAlx/EknCGJLsS+1zSrcSIYTe8ob
	 nR2PVMX7XfSMZK6LQTqtdAaXFDUHCixi4la8eJvA8Sg7mC4NKWh9eLx+aF6v3oVq3yXqe
	 ACA+Nvq5XQpGYYG+s3FKHwfs6da1iGXJqzmhwo11c3dl/08fnodN/EKL1MZSbKncmDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797062819;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Zatc6/4h3we8MMPCjvx+Aaq5k58l6eBn0db0K6qxEKA=;
	b=IYaEIeZoQ9xal0CmWn+genI4Hi/5uT1hryW+wyj3PjW+NtlDgLVKwlH/AJO7c9wRZaRg
	 0KQ+Pit2bWDZdIrdEktAXV8is5u62b1lyJNSZGWB351tItkAlJYbh3TtT3co4yjWzeBz5
	 KesGdL3gUzqfuuDO5FQYvna2Sz2On9+VLdGn/LvvaEgsODIZnBygP3rwUJOv14UDK/YUn
	 AFEwDpvahEJwHNeUeCx2hr5x6IZrYsDckPbNxLurVsBc+LWX/olZ+EJeG7g4rrqr0n/om
	 pGcJWiarycYXiDb+l1Y7lYbmd1inSJrnUZGIX7bdbct9GTCe9l8XA5MtxQXs+VW44Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BhxQRW2I;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0486E606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 08:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0486E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BhxQRW2I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Za
	tc6/4h3we8MMPCjvx+Aaq5k58l6eBn0db0K6qxEKA=; b=BhxQRW2I4nHtKxJmUw
	FZwlSNX4JOf+5SuzD/u7KibJzXIuXeS0QUeZKF2MhRT9wJYBxovREvXRvyJFxqma
	0LCS01N63lRNm4fQDB9paTqlCwCE3dMkVa2SdVzBZcAvz8tf23Ct4kT0q6G38Pg8
	TJufw08WXaV0REL/5iIsCoJPw=
Received: from user-ThinkStation-P920.. (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wA3FiOHAB1r_u_lOA--.61940S2;
	Sat, 12 Dec 2026 16:06:32 +0800 (CST)
From: Forest Huang <foresthhys@163.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Christoph Hellwig <hch@infradead.org>,
	linux-block@vger.kernel.org
Subject: [PATCH v3] block: validate discard_max_bytes in blk_validate_limits
Date: Sat, 12 Dec 2026 16:06:31 +0800
Message-ID: <20261212080631.2986685-1-foresthhys@163.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <179700275471.1310084.7313570491056635418@163.com>
References: <20261209175254.845810-1-foresthhys@163.com> <axukkzkEnEISef-E@infradead.org> <179700275471.1310084.7313570491056635418@163.com>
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
X-CM-TRANSID:_____wA3FiOHAB1r_u_lOA--.61940S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZFyUAw13JF18JryfXw17Awb_yoWrAw45pr
	WUGF43tw4jqF42ywsFg3WxXFyY93y8Jw4rWFWfGw4kCa12kFnxurnYyw1aqF1F9rZ3Cw45
	Zw10ka9xCF9Yga7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jy6wZUUUUU=
X-CM-SenderInfo: 5iruv25wkk52i6rwjhhfrp/xtbCzwlES2sdAIkrOgAA3n

block: validate discard_max_bytes in blk_validate_limits

The discard granularity need not be a power of two, but discard_max_bytes
uses a power-of-two alignment mask.  dm-thin can report 192 KiB, so valid
values 196608 and 393216 are rejected while the non-multiple 262144 is
accepted.

Validate the user limit in blk_validate_limits(), where queue limit
constraints are enforced.  Use do_div() for the byte count and granularity
remainder so that 32-bit architectures do not require a 64-bit modulo
helper.  The sysfs store now only verifies that the byte count can be
represented in sectors.

Fixes: 0034af036554 ("block: make /sys/block/<dev>/queue/discard_max_bytes writeable")
Signed-off-by: Forest Huang <foresthhys@163.com>

---
Changes in v3:
- Replace the native 64-bit modulo operation with do_div() to avoid
  undefined __umoddi3 and __hexagon_umoddi3 references.
- Verify the result with an x86-64 runtime test and a Hexagon
  allnoconfig build.

Changes in v2:
- Move only the discard_granularity compatibility check to
  blk_validate_limits().
- Keep the byte-to-sector representability check in the sysfs store.
- Shorten the commit message.

v2: https://lore.kernel.org/all/179700275471.1310084.7313570491056635418@163.com/
v1: https://lore.kernel.org/all/20261209175254.845810-1-foresthhys@163.com/


Testing:
- dm-thin with 196608-byte granularity: 196608 and 393216 are accepted.
- 262144 is rejected and the previous value remains readable after the
  failed write.
- The power-of-two and 512-byte granularity controls pass.
- x86-64 bzImage builds successfully.
- Hexagon allnoconfig with clang 19.1.1 and LLVM 19.1.1 builds and links
  vmlinux successfully.
- The patch passes checkpatch --strict with no findings.

Original-bug reproducer and logs:
console output:
https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/console-output.txt
kernel config:
https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/kernel-config.txt
reproducer:
https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/poc.c
helper:
https://gist.githubusercontent.com/ForestHYS/d41597d14665e622b96bdf3e14831dc6/raw/ae8a3698a9bf3e97208b5d7cc963600e3dd2162c/poc.sh


 block/blk-settings.c | 16 ++++++++++++++++
 block/blk-sysfs.c    |  2 +-
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/block/blk-settings.c b/block/blk-settings.c
index 1f5ee2453269..96eb7fb48f1b 100644
--- a/block/blk-settings.c
+++ b/block/blk-settings.c
@@ -348,6 +348,7 @@ int blk_validate_limits(struct queue_limits *lim)
 	unsigned int max_hw_sectors;
 	unsigned int logical_block_sectors;
 	unsigned long seg_size;
+	u64 max_user_discard_bytes;
 	int err;
 
 	/*
@@ -450,6 +451,21 @@ int blk_validate_limits(struct queue_limits *lim)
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
+		    do_div(max_user_discard_bytes,
+			   lim->discard_granularity))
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

