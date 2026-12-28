Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438285;
	b=CqYDVb5LyNFgDnPLQ2t6yvalNsgJNIwM3H8Ke/vogHD6wM864a+2s2jDMlPeyecEJTW0
	 JZrbP3EMirbNFcizf2QVOKnPwxRaNcVWhSH7JL8bbgerHw6LoGkYSf++zqJd5EAyQNQ3d
	 q7iyQi0NdZm8PZX3/2shJKz50auGGiVCUDAGq8CrM7QxGLM9dTX8S/Dif0AkIANkpBz+d
	 sUqfa8WVA2kn47hbxp6kaog3pwA6xQ7JsGugemZY00Fj52YjqPOtekTKP2MKVICfHcsfe
	 FBF6dzFNLbvn+4shi+19gIte5yfPqyz4db8xWx0sJhzn2tXXTKjr+8qA4YxTAzxJATg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438285;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6prUUZwk6LzLqc6iF34NmUBIO1SzocG/bvYARdaA44k=;
	b=Iw9nhJtt8No4B/IoX7P9JelV4f57hR2tpDa+MVKtABHenykE9kWatAj2lU3t1y1lQ3Et
	 d62QHjOGb4wWLRMx4+wzDFBTfyxzUISBT7CizynaRRLV6J137tsHbvsNOICGsaleM1w7W
	 Yl7MOPax1wRzAHmC0duLIRaHlCZybPuFIACiQ8OjsuNSHs8aJ9EPMrgL7U7A0KgMBc30c
	 zqb5vCbUF9h2+lV2wp8LL3JEZ/sLsmIgaJlnj/I8j+GIERhYeyS+gzVoNvfc0I6cQDA26
	 BMsPw+7IiLyEHGJ0JqsM93pLeFlWSSehyv6DJASVxzGtNCTwmDnDA6xKBWGtY92zhsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B111606A68B;
	Mon, 28 Dec 2026 06:11:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B111606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07921319|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00206244-0.000837616-0.9971;FP=2688618304085143056|1|1|4|0|-1|-1|-1;HT=maildocker-contentspam033071069091;MF=chenliming@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kXZhPSa_1798438271;
Received: from ubuntu.example.org(mailfrom:chenliming@kaihong.com fp:SMTPD_---.kXZhPSa_1798438271 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 28 Dec 2026 14:11:14 +0800
From: chenliming <chenliming@kaihong.com>
To: Jens Axboe <axboe@kernel.dk>,
	Damien Le Moal <dlemoal@kernel.org>
Cc: linux-block@vger.kernel.org,
	stable@vger.kernel.org,
	Chen Liming <chenliming@kaihong.com>
Subject: [PATCH v2] null_blk: reject invalid blocksize in configfs
Date: Mon, 28 Dec 2026 06:10:38 +0000
Message-Id: <20261228061038.1944650-2-chenliming@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228061038.1944650-1-chenliming@kaihong.com>
References: <20261225103813.1913953-1-chenliming@kaihong.com> <8f7d5ad6-4c52-43e1-b7a6-50faa1d1eaa7@kernel.dk>
 <20261228061038.1944650-1-chenliming@kaihong.com>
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

null_validate_conf() never validated dev->blocksize.  configfs accepts
any unsigned value, including 0.  With memory_backed enabled, powering
on such a device can spin forever in copy_from_nullb() or
null_handle_discard(): the block layer may present logical_block_size as
512 when the limit is zero, but the driver still uses dev->blocksize in
min3()/min_t() progress calculations, so a step size of 0 never advances
the loop while nullb->lock is held with interrupts disabled.

Reject invalid values with blk_validate_block_size() in
null_validate_conf() so power-on fails before add_disk(), consistent with
the debugfs behaviour.

Fixes: addc3a68de85 ("null_blk: Don't bother validating blocksize")
Cc: stable@vger.kernel.org
Tested-by: Chen Liming <chenliming@kaihong.com>
Signed-off-by: Chen Liming <chenliming@kaihong.com>
---
 drivers/block/null_blk/main.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/block/null_blk/main.c b/drivers/block/null_blk/main.c
index d3eef8d3bc46..9e2e46d57200 100644
--- a/drivers/block/null_blk/main.c
+++ b/drivers/block/null_blk/main.c
@@ -1932,6 +1932,11 @@ static int null_validate_conf(struct nullb_device *dev)
 		return -EINVAL;
 	}
 
+	if (blk_validate_block_size(dev->blocksize)) {
+		pr_err("invalid block size value\n");
+		return -EINVAL;
+	}
+
 	return 0;
 }
 
-- 
2.34.1

