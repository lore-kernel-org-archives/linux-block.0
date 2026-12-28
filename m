Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442864;
	b=uYii52QbFnWi7GyraJWc29uiEAzFH11UwE+tkSRK91OvVI/5LCJSrMamh56cyVmrRu70
	 IvBtNYcM3LMXggimRBHyYsAbZse0CS2wZcIzDK67BC9jlTuxU9uLdEtkmEndSSATYZNXW
	 3wBSPMK0ZL1s3DHyWBe9IeqTl01PU6FoclBUN7l8kiikthTvh99HEjDRVqjpbZ7Wc+9h4
	 9zizLyPXGVYBsQVjeqrT5/EgE9wbwxnCV+NwLaiM4aEvdvO9j8np+QAF5XrGUtrpdwIJH
	 xq17UgcyjuCqDWEtK6YUmyfkIiRFw6TsedPkUWMq2bNGkeVdBpLPShQFFkAoxN4vioA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442864;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7rWw8e4bam9+eZH0NMVYfTm/SQiUyUqUpKqMqIzh0xA=;
	b=5ovrND8iF094Wpw1GlUJhDX7k2mf+ciELSJV2W7vKrUORrUFLbHd/OSeobRGCPPnukcI
	 /MQAmGu8GyNARWj0nV3kZqALm05rkVLy6L0mKRHmg8HNg/tJ9qPk6qT/1LvafplkySfGb
	 Yvf0sOjzXHdVJMXHRf+17kFIQ2Ou5VIP4sVHXF6Gml/UTaSI/qGjWJNCXhEd8pPGuaygA
	 LTRcvO1UhbvY1vgkWedfEaRNPOGc+YE3+7llmZDvnx5LZRAT4g7WynTEExTXShq5M/Qkh
	 mHB1yOCCOO89Qc04W25NP6BxYfEnAURbIlgKG/5aTGLXyUMBpRqjOBx5cy1h6F+FERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FA40606A31F;
	Mon, 28 Dec 2026 07:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FA40606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08397736|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00487633-0.000288872-0.994835;FP=4334508027670249063|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=chenliming@kaihong.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kXaMrQT_1798442856;
Received: from ubuntu.example.org(mailfrom:chenliming@kaihong.com fp:SMTPD_---.kXaMrQT_1798442856 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 15:27:36 +0800
From: chenliming <chenliming@kaihong.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] block: reject max_sectors_kb values that overflow
Date: Mon, 28 Dec 2026 07:27:36 +0000
Message-Id: <20261228072736.1955522-1-chenliming@kaihong.com>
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

queue_var_store() accepts any max_sectors_kb up to UINT_MAX, and
queue_max_sectors_store() stores max_sectors_kb << 1 in the unsigned int
max_user_sectors.  A KB value above UINT_MAX >> 1 overflows that shift.

Writing 2147483648 wraps to 0.  blk_validate_limits() treats a zero
max_user_sectors as unset and restores the default limit, so the write
succeeds and the previous value is lost.  Writing 2147483652 wraps to 8
sectors and is accepted as 4 KiB.

Reject KB values that cannot be represented in sectors.  Zero remains
valid and restores the default limit.  Values that fit in an unsigned int
but exceed the hardware limit stay capped by blk_validate_limits().

Fixes: 0327ca9d53bf ("block: use queue_limits_commit_update in queue_max_sectors_store")
Cc: stable@vger.kernel.org
Tested-by: Chen Liming <chenliming@kaihong.com>
Signed-off-by: Chen Liming <chenliming@kaihong.com>
---
Tested on QEMU/x86_64 with nullb0.  Writing 64 is accepted and reads back
64.  Writing 2147483647 is accepted and reads back the hardware limit
127.  Writing 2147483648 or 2147483652 fails with EINVAL and leaves the
previous value unchanged.  Writing 0 restores the default 127.  Writing 1
still fails with EINVAL.

 block/blk-sysfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 520972676ab4..4f7103285621 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -322,6 +322,10 @@ queue_max_sectors_store(struct gendisk *disk, const char *page, size_t count,
 	if (ret < 0)
 		return ret;
 
+	/* max_user_sectors is unsigned int; reject KB values that overflow. */
+	if (max_sectors_kb > UINT_MAX >> 1)
+		return -EINVAL;
+
 	lim->max_user_sectors = max_sectors_kb << 1;
 	return 0;
 }
-- 
2.34.1
