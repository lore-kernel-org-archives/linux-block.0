Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449777;
	b=0r1/b4ubqg37DmzvKglgKpRYdTRBGV1PaICKzbbtimlunIWkdhnx7yZSg55cL5CiZJZK
	 jF+AMd7gFuqDLSpTXtow9+6aYgFFUGYUNbrpFUmC4jd97pfLqmAdVXy24M5I+hhapCWHc
	 dD64xOdTnnkVLsiq/V7+GW8kNZHJwhuU/SsNnT/61uELX87GKUPkxGZQMrUPWfKzwvz4n
	 EbCB5wmimD7dSUAVNojpWuSu+yqfUX/gVJSmFuM9NhVZE/uJF/A3k5X7BInsekaJxsLpM
	 zdWJLx8KFX+1B7F/0y21Bco8xPJTENr2INmWyAXJJWMMHlG95p01wI3CbsJYa/AR2gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449777;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=AkOGOHPYEWNpdwAYRF32B8dKw79upZ2uLMx0YaoNnyQ=;
	b=cBAEZ4OX8Qnw/N6OdbjQQWzJftVNvFioMxyK04xoCa+RLttwWPYDB1QKq/T2iM91pmJr
	 dl3TOvbq8dmlhJtHqjF4KF7MBqYR+SMP2Ly99ZvNF2PnszOj5I5kLcqxh0XjTpiRKgpUz
	 mK/9Iddyah7Xrm6wZeuZmk7nLH+KqliWewjqNA1om7ipT6uMNPuUeTm64B9A/YE6ITL8m
	 e1FfVBzp/BwdN5/3nmwhECzKxFuf/N/bWXV/t8X2qD9pYjzfXYJl3OsV0jZBRMc9KkcH/
	 iEvMpgqmVk0YBPbn1qjnta7WkNRpGHor+cxIsDA2BNe4bF4RfpvL8dc198Wftn3MIjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.52
Received: from out28-52.mail.aliyun.com (out28-52.mail.aliyun.com [115.124.28.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A950606A31F;
	Mon, 28 Dec 2026 09:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A950606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06713867|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0071772-0.00537857-0.987444;FP=12537165092253987388|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=lizhenqiang@kaihong.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kXbe6my_1798449764;
Received: from ubuntu.example.org(mailfrom:lizhenqiang@kaihong.com fp:SMTPD_---.kXbe6my_1798449764 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 17:22:46 +0800
From: lizhenqiang <lizhenqiang@kaihong.com>
To: Jens Axboe <axboe@kernel.dk>,
	lizhenqiang <lizhenqiang@kaihong.com>
Cc: linux-block@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] loop: validate LOOP_SET_BLOCK_SIZE argument as unsigned long
Date: Mon, 28 Dec 2026 09:22:43 +0000
Message-Id: <20261228092243.1976723-1-lizhenqiang@kaihong.com>
X-Mailer: git-send-email 2.34.1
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

From: Chen Liming <chenliming@kaihong.com>

LOOP_SET_BLOCK_SIZE passes an unsigned long ioctl argument.  The value is
then passed to loop_update_limits(), which takes an unsigned int.  On
64-bit, the high 32 bits are dropped before blk_validate_limits() checks
the logical block size.

After setting loop0 to 1024, ioctl(LOOP_SET_BLOCK_SIZE, 4294967808)
succeeds and logical_block_size becomes 512.  4294967808 is 2^32 + 512.
An ioctl of 2^32 also succeeds and resets the size to the 512-byte
default.  An invalid size that fits in 32 bits, such as 768, is still
rejected.

The ioctl argument used to be validated as an unsigned long, so the high
bits could not be dropped.  That check was removed when queue limit
validation started covering the stored block size.  Queue limit
validation does not see bits lost in the conversion to unsigned int.

Validate a nonzero ioctl argument with blk_validate_block_size() before
updating the queue limits.  Zero continues to select the default block
size.

Fixes: 9423c653fe61 ("loop: Don't bother validating blocksize")
Cc: stable@vger.kernel.org
Tested-by: Chen Liming <chenliming@kaihong.com>
Signed-off-by: Chen Liming <chenliming@kaihong.com>
---
Tested on QEMU/x86_64.  After losetup of a 1 MiB image, setting the block
size to 1024 succeeds and logical_block_size reads back 1024.  ioctl
values 4294967808, 4294967296 and 768 then fail with EINVAL and leave
logical_block_size at 1024.  Setting 4096 succeeds.  Setting 0 succeeds
and restores the default 512.  Setting 512 succeeds.

 drivers/block/loop.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/block/loop.c b/drivers/block/loop.c
index 0754c2b0aea0..b4014c16d30d 100644
--- a/drivers/block/loop.c
+++ b/drivers/block/loop.c
@@ -1500,6 +1500,17 @@ static int loop_set_block_size(struct loop_device *lo, blk_mode_t mode,
 		goto unlock;
 	}
 
+	/*
+	 * The ioctl argument is unsigned long, while loop_update_limits()
+	 * takes unsigned int.  Queue limit validation only sees the truncated
+	 * value, so check the full argument first.  Zero still selects the
+	 * default block size.
+	 */
+	if (arg && blk_validate_block_size(arg)) {
+		err = -EINVAL;
+		goto unlock;
+	}
+
 	if (lo->lo_queue->limits.logical_block_size == arg)
 		goto unlock;
 
-- 
2.34.1
