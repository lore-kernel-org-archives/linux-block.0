Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307430;
	b=EMY3YWBVAnMbULmnTK5zC99sfdYAIe2H1yvGxJMEkQkpYIYh9x01ZSIS1nbtKm1VUwAm
	 7f7/aGK3+4ETzvMZ+EQSfyFDeKwldQBTxfbUCyDyKro6NB7faBF7YZSSM/3M9WF92fBF9
	 un/bkQooehVY9PPh0NWg6Txj327FP/I0GmFXnyVIyL3wkM0x1GMWG9lSGL3UIq8MLVcNV
	 yiKRvCau/hWOk7xfNXIC3bRLBgKd7tFlL3Bvt27XpOq7SiUCeKauj1uldZbZZn6EjCkG1
	 zNaWBP9Tk4N6bpodnvc+q234cWnZaRsladMg5HEj4wglFOHfgKkne5kk4V11O1xF6Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=MjkRyp0KnQMNRYJAbGKl8yXl1/trRLLDK9JoaKtBAvA=;
	b=c4BFOaQqBNcFW/oqg9Ahs4LaBHt8SZFyRY0WrvgZ7vOISEAc1xHkfq8jeSz1pQ5ASEHE
	 LM+ohuWtd4pRswnJmgCFqDdJxGu6iPTvGFsY3crsuSIrSl+sEpSmcm3PmIkUZx3BWL29y
	 eyxSkgKZOFM+7hXm6HI0c/bVlQXGd8zb+qlJaLUOns2H0rlLkleb78K30M0kiZ67zGRBV
	 b4PvLRlFBz3jQLS5qlLTuF62aS8V+D0MoRWI+AGrQqTlxqPPNm3N6nM3zRCndRyq9bhEP
	 JPNxHspsvpiQAs7+M4DNFWMkjOMBBjjs1HmQlwYUqvtS5pGgIj7lNUBIK/eIjkhJCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=4wTiiMK5;
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C172606A683;
	Thu,  3 Dec 2026 14:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C172606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=4wTiiMK5
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgGsc5s1Zz8Xrkn;
	Thu, 03 Dec 2026 22:17:08 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796307428;
	bh=O3rLMI5fvXo1yRxu1ECYP3L1cZJKcguWwdVXgtnRidY=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=4wTiiMK5B+y7zGrQuMs6DRf5BTVJnbMG1dZsInmua89S32nB1kT39zYnsFhnVUeue
	 daz/3ANDGK13tgcPaY1pasmreDRnaWRdNhgqLW7klmoo4AfblA0RSOaSBzBmhlHj1x
	 Us6tWFSIaS6YXO+dY1lgWvHKGiGmG+vz+5DfgeIsHfE2RZj5Yf+5NlGN+ylgJjX3Ze
	 RoxC1DF4PYHYmKIusM2833utBeEwZuKAvXjk6fhKwdSkvQ9Lw1PNhVTCsaaOuTaiU0
	 zeZU+bDdelDJYfbsbaqWOG1cdvFg6/TjpOonNo41rXa97d4KdELV6RUpt3vZ80Tqvp
	 7/y3rFFGl2xdw==
Received: from xaxapp05.zte.com.cn ([10.99.98.109])
	by mse-fl1.zte.com.cn with SMTP id 6B3EH0Fm018369;
	Thu, 3 Dec 2026 22:17:00 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp01[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 22:17:02 +0800 (CST)
X-Zmail-TransId: 2af96b1179de0c8-d3c43
X-Mailer: Zmail v1.0
Message-ID: <202612032217022367dWkv11WvkG_QX8QspYAy@zte.com.cn>
In-Reply-To: <20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn>
References: 20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn
Date: Thu, 3 Dec 2026 22:17:02 +0800 (CST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <axboe@kernel.dk>, <linux-block@vger.kernel.org>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIDUvNV0gYmxvY2s6IGJsay1zeXNmczogbWF0Y2ggdGhlIHdyaXRlX2NhY2hlIHN0cmluZ3MgZXhhY3RseQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6B3EH0Fm018369
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Thu, 03 Dec 2026 22:17:08 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1179E4.001/4jgGsc5s1Zz8Xrkn

From: Shao Mingyin <shao.mingyin@zte.com.cn>

queue_wc_store() matches the write_cache settings with strncmp() and a
fixed length, so any value that starts with "write back", "write
through" or "none" is accepted.  For example, "write backdoor" enables
the write cache even though it is not a valid setting.

Use sysfs_streq() so that only the documented strings are accepted.

Fixes: 93e9d8e836cb ("block: add ability to flag write back caching on a device")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a
memory-backed null_blk device with an 8 MiB cache.  Writing "none"
disables the write cache; a following write of "write backdoor" was
accepted as "write back":

  unpatched                            patched
  write "write backdoor" accepted,     write "write backdoor" rejected
  cache re-enabled (write back)        (-EINVAL), stays write through

 block/blk-sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index 22a536c9c77e..48d866e425e6 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -571,10 +571,10 @@ static int queue_wc_store(struct gendisk *disk, const char *page,
 {
 	bool disable;
 
-	if (!strncmp(page, "write back", 10)) {
+	if (sysfs_streq(page, "write back")) {
 		disable = false;
-	} else if (!strncmp(page, "write through", 13) ||
-		   !strncmp(page, "none", 4)) {
+	} else if (sysfs_streq(page, "write through") ||
+		   sysfs_streq(page, "none")) {
 		disable = true;
 	} else {
 		return -EINVAL;
-- 
2.34.1
