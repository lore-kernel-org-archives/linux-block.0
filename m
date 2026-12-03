Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307430;
	b=tN1A6XgfNu0qV2KV/Bf3vcuCrMgB9eumMjJMTBrmaIHYHHFTgXUNIN327B2IclOeF4Ch
	 PDt7MP2ST6SQ8By6fhcMEuVLTeoi3moiZiooItjLFKbAeGPMuqZcJGFqPq+TkCnOtC1T7
	 QLQxwyNYAEbPj3k+iScB51Tl0H1mO6gVfDRRB1iyrllv2qvtIsybj2styLeE/fCYDlxtD
	 j/jBlcGDKdRyE3XQP5e5I4stg4E1l1MAIkO7v9Ddbvn6mE5a0q6OmrOjhVxhb3vsWtOqb
	 ns3a2qwEV8s9vkPB80VmegcMYRhmQ4zx6ikCEa5c0KxKBYM/JS9t7dBf3lu2rrUMnig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307430;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:In-Reply-To:References:Date:
	 Mime-Version:From:To:Cc:Subject:Content-Type:X-MAIL:X-TLS:
	 X-ENVELOPE-SENDER:X-SOURCE-IP:X-CLEAN:X-Fangmail-Anti-Spam-Filtered:
	 X-Fangmail-MID-QID;
	bh=dSH7JB+ygAwEiAR93v/WJGMy2+tMhHOFUYRXn0Lqwbk=;
	b=tueJGVRzZOttpJOXA0Xf57Ms9lHPNwSBHzYmI/sltfTmkCrLs8ITSA6vv8SSH1RYTdBh
	 DafDRG3wt1xeQ57VZJFp5Exg/rwjC03G63rQSaS9wM3iiRWjaA90aSUi7BnsgyQMMXVB7
	 qPk55hIeoNRdmAqqxBS41PrUGkQKcfnalLv2aTqkiJb0TQVz7aN+vTYSxyHK0/c72A1YY
	 dWb0ntkNUDYKk3yjbeZpIQmBq6YAizzxniFT2YMRT1duNitfKVsnkGYiHCUBeDOagcZVB
	 nf1gxTOjExSICWRm9S4wMcdPxjU5RwVz/yQ+IajVxKm80j2Jy2WdYEfuM+WB3U2Hvag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=H3JLV9Rs;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D846606A33A;
	Thu,  3 Dec 2026 14:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D846606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=H3JLV9Rs
Received: from mse-fl2.zte.com.cn (unknown [10.5.228.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jgGsc35d8z530jG;
	Thu, 03 Dec 2026 22:17:08 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1796307428;
	bh=hdNvubJ0Kqau1JQd5+ryUgQPFqMcgD4UWqPK+m/Zbys=;
	h=In-Reply-To:References:Date:From:To:Cc:Subject;
	b=H3JLV9RsylMCwJG27sboRs8gnuU8szhLrAnAOHNEV76kWdgOJJcHreMDNLaEQtKff
	 QEuJO/xwhzZqzphzqXhLfuj+QX1mloSdLNyFvvNVFgu56bQDSYOFyvplBp6k8QgmCV
	 b3X9Azbp0E4vUIseWDNPnxBeqTqSBg/m5bMgookSaEuOpfcf0WDPxk1kQiZCwiOG2f
	 +gNmKSvraBC+U098iaL61Q6yYDKR4s+14du2ZA5otISuEl14J0Ol7TdN2MmTFYWiZ6
	 zY4HWPoNud7GDWRVVVsTup4ovS77uQcmMrpbkS+y2yQE8vXW6vheqkdeg5ujDWT+Li
	 HHNSdYJZ78gWA==
Received: from xaxapp04.zte.com.cn ([10.99.98.157])
	by mse-fl2.zte.com.cn with SMTP id 6B3EGvuS031461;
	Thu, 3 Dec 2026 22:16:57 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp05[null])
	by mapi (Zmail) with MAPI id mid32;
	Thu, 3 Dec 2026 22:17:00 +0800 (CST)
X-Zmail-TransId: 2afc6b1179dcab2-cb636
X-Mailer: Zmail v1.0
Message-ID: <20261203221700848CUOGyfFYi73vQomOaI429@zte.com.cn>
In-Reply-To: <20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn>
References: 20261203221653261x0AJFl6sJzpbEVtvd_-sh@zte.com.cn
Date: Thu, 3 Dec 2026 22:17:00 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIIDQvNV0gYmxvY2s6IGJsay1zeXNmczogcmVqZWN0IGludmFsaWQgcnFfYWZmaW5pdHkgdmFsdWVz?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl2.zte.com.cn 6B3EGvuS031461
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.133 unknown Thu, 03 Dec 2026 22:17:08 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B1179E4.000/4jgGsc35d8z530jG

From: Shao Mingyin <shao.mingyin@zte.com.cn>

On SMP, queue_rq_affinity_store() accepts any value: 0, 1 and 2 update
QUEUE_FLAG_SAME_COMP and QUEUE_FLAG_SAME_FORCE, and every other value
is silently ignored while the write reports success.  The attribute
documents only 0, 1 and 2.

Return -EINVAL for other values so that a wrong setting is not silently
dropped.

Fixes: e8037d498354 ("block: Fix queue_flag update when rq_affinity goes from 2 to 1")
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Tested on 7.4.0-rc5-next-20261130 (QEMU/TCG guest) with a null_blk
device created through configfs.

Writing 3 was accepted without changing the flags:

  unpatched                            patched
  write of 3 accepted, reads back 1    write of 3 rejected (-EINVAL)

 block/blk-sysfs.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/block/blk-sysfs.c b/block/blk-sysfs.c
index a66e572a489b..22a536c9c77e 100644
--- a/block/blk-sysfs.c
+++ b/block/blk-sysfs.c
@@ -507,6 +507,8 @@ queue_rq_affinity_store(struct gendisk *disk, const char *page, size_t count)
 	} else if (val == 0) {
 		blk_queue_flag_clear(QUEUE_FLAG_SAME_COMP, q);
 		blk_queue_flag_clear(QUEUE_FLAG_SAME_FORCE, q);
+	} else {
+		return -EINVAL;
 	}
 #endif
 	return ret;
-- 
2.34.1
