Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853805;
	b=vMEbAYKWI0bxKM3dTwC2QnVuNF2DeWxkPIRlq2iQl0abGaQYCqgo8wYH8nzqOM1NLJCl
	 cWe9a2LOhI/rv758Z0EdbGEPD+iptBZSMpwi5Joe7J8vGqd5ObgWf42P38fWM8RMgy25S
	 QEGg+/X0QDIH881B6EhehdUNQUkjbQmxlfKF3/RB1Zh3Lp6yBNTQ3act+UbE5uxRo9xHI
	 qYIHBMW9GGbxOnJflWmTXkBrDQMZ2lVZ0rhPIGcGvno+env/vgrwc7v1GWzjcGHKqJXHt
	 phIxVM93JcInEg4bCjq9vbb5bHT2XVQWJHv/0nQY/Dra6a/4vn4zvTOL+6c6BUkXWFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853805;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=4RPkMPY35fyGq8C/YEkJ6lAJwCZhcTjtcValSja6vsk=;
	b=mIiSm3jstDgHmiRcRaRTMfHDLpCWmqWBikFhygvhf+taCq382YStzaJtpexR98aMvm0Y
	 mgy/STwV9Bfrx1aX3Hbm32jZudCOFvaXJxjwBUnR5iWgIypaqqf3sMDBa1FuemuApaR06
	 b1tBI+pWue2ilonB2nF59f9bUjh+HgXpYhqnnkhDZ/RXu4FTyuyNxwzRS6xW8NKUtSOl1
	 Dj7xX2pBXDhp7uUDQ5V6GGJlQFXnT6q/MIgYeJTuNYm7S10ck0jZIAYMYCjbUosP7I4e2
	 1vWPaGK5L/IkAaFMm3EDsfdfzDyYY/BKpvfpSJIrNtlqB4CgQwTDUrDIJB80k11G6OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.81
Received: from cstnet.cn (smtp81.cstnet.cn [159.226.251.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2754F606A31A;
	Mon, 21 Dec 2026 11:50:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2754F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-03 (Coremail) with SMTP id rQCowADHU19nEilrw+OSAA--.5973S2;
	Mon, 21 Dec 2026 19:49:59 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Josef Bacik <josef@toxicpanda.com>
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] nbd: use refcount_set_release() /
 refcount_inc_not_zero_acquire() for config_refs
Date: Mon, 21 Dec 2026 11:33:28 -0000
Message-ID: <179785280884.659214.3777342501581088215@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:rQCowADHU19nEilrw+OSAA--.5973S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZrWfCryxJw4rCrWDWry7Awb_yoW8Wr4Dpr
	4UCF4Dt3yktFs5JrWDA3y8Wr13JasxA34xGry5G3s5Zr9xC34Syr1kKryxJFyUAr9xJFW5
	AFZ5Wa4IyF97GFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq
	07x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r
	17McIj6I8E87Iv67AKxVWxJVW8Jr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcVAKI48J
	MxkIecxEwVAFwVW8KwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s
	026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_
	JF0_Jw1lIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20x
	vEc7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE
	14v26r4UJVWxJr1lIxAIcVC2z280aVCY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0x
	ZFpf9x07bOjgsUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

nbd_alloc_and_init_config() pairs smp_mb__before_atomic() with
refcount_set(&nbd->config_refs, 1). Because refcount_set() expands to
non-RMW atomic_set(), smp_mb__before_atomic() does not order it per
Documentation/atomic_t.txt (it collapses to a compiler barrier on
architectures whose __smp_mb__before_atomic() is empty).

Switch to refcount_set_release() in nbd_alloc_and_init_config() and
pair it with refcount_inc_not_zero_acquire() in nbd_get_config_unlocked().

Not build- or runtime-tested on hardware (verified patch context
against current mainline).

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/block/nbd.c b/drivers/block/nbd.c
--- a/drivers/block/nbd.c
+++ b/drivers/block/nbd.c
@@ -443,16 +443,8 @@
 
 static struct nbd_config *nbd_get_config_unlocked(struct nbd_device *nbd)
 {
-	if (refcount_inc_not_zero(&nbd->config_refs)) {
-		/*
-		 * Add smp_mb__after_atomic to ensure that reading nbd->config_refs
-		 * and reading nbd->config is ordered. The pair is the barrier in
-		 * nbd_alloc_and_init_config(), avoid nbd->config_refs is set
-		 * before nbd->config.
-		 */
-		smp_mb__after_atomic();
+	if (refcount_inc_not_zero_acquire(&nbd->config_refs))
 		return nbd->config;
-	}
 
 	return NULL;
 }
@@ -1738,8 +1730,7 @@
 	 * So nbd_get_config_unlocked() won't see nbd->config as null after
 	 * refcount_inc_not_zero() succeed.
 	 */
-	smp_mb__before_atomic();
-	refcount_set(&nbd->config_refs, 1);
+	refcount_set_release(&nbd->config_refs, 1);
 
 	return 0;
 }

