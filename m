Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829945;
	b=Lzo+4pIAcBDpjcVRytXH1iGpR4MJXFbWvBazU2tKbvRVCG50sxUfNy/REhmLZ/bLiBNl
	 1OYj4U/ef00rs+PN6zR01V65VHSwNONaCP0BXtdeZbSMovU3/240C7OR+gyWoHB2GicxU
	 DDVhvaqRrQP40zwJFCtmMBg0+W6GIj7SWADgesPqXiwkSRlExObrgePRABROI9uo63Ej6
	 /+TsJQv/L2psON5m7KlZBhnKnVFZHffqaK46ajCm9K3KbBB1gPPeb65vKClMFD2GnILgY
	 wbW2SsoIs9rHd03p8ADNThcViTizfGpaMMVPpCFYP2Y8ksmYtkv40oPp0hg4pn8L9WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829945;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=bNeXgJ9pglynAytuScbfIllFWlr7dkyhbDMomk4h2b4=;
	b=UB0pUTLa1+zxlJo2vOxWtZpgPvb5qKto77sPAr1368EwvY9G7E8Usba5ln199sn5Uqiq
	 3jRGFnuTKLCDgbRJOe63YqW/F2j6zEasDaBKEt16E2iyM6bUdTjvOWzX+sZYYEwQQhFhr
	 0dK0rOgAp3IJvomMqNRfBLsSIdD7GkaKMNI7d0hIIg7in+w/XW83zipJz1EJxCqZRmKiD
	 UISf5b4pIh3S05xAKaR54miW7sLB5rJcEL+uy+PLa3xomnGRNBptZypJfmEWPqkfPGCDc
	 ZLLEZ0AAjmnOgTwbRFVvbFaNOpEbxIYL6ubDkQE1JbWEXJDcrHm8VXs7IMI3AlCSwjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CC3B606A339
	for <linux-block@vger.kernel.org>; Mon, 21 Dec 2026 05:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CC3B606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S8;
	Mon, 21 Dec 2026 13:12:22 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Jack Wang <jinpu.wang@ionos.com>, Md. Haris Iqbal <haris.iqbal@ionos.com>
Cc: linux-block@vger.kernel.org
Subject: [PATCH] block/rnbd-clt: use smp_mb__after_atomic() after set_bit() in
 rnbd_clt_dev_add_to_requeue()
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992657.3852368.7961398505417377515@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S8
X-Coremail-Antispam: 1UD129KBjvJXoW7WFWxWr1Duw1rtF48uF1UGFg_yoW8WFyDpF
	4rKF42y3yFgF4jy39rJw4jv34aywsYy343W3yxu3Zruw4avFWfZr1kWrW3JF1kJrnrXa90
	vr48Was7WF1DJaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	1Y6r17MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Xr0_Ar1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Replace `smp_mb__before_atomic()` with `smp_mb__after_atomic()` after `set_bit(cpu_q->cpu, sess->cpu_queues_bm)` in `rnbd_clt_dev_add_to_requeue()` (`drivers/block/rnbd/rnbd-clt.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `drivers/block/rnbd/rnbd-clt.c:1075`

```c
		need_set = !test_bit(cpu_q->cpu, sess->cpu_queues_bm);
		if (need_set) {
			set_bit(cpu_q->cpu, sess->cpu_queues_bm);
			/* Paired with rnbd_put_permit(). Set a bit first
			 * and then observe the busy counter.
			 */
			smp_mb__before_atomic();
		}
		if (atomic_read(&sess->busy)) {
			list_add_tail(&q->requeue_list, &cpu_q->requeue_list);
		} else {
			/* Very unlikely, but possible: busy counter was
			 * observed as zero.  Drop all bits and return
```

Analysis:
barrier combinator misbinding in `drivers/block/rnbd/rnbd-clt.c:1075` (`smp_mb__before_atomic()` placed after `set_bit()` instead of `smp_mb__after_atomic()`).

Verification:
Verified directly against the target source tree; full project build and hardware test were not executed in this environment.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/drivers/block/rnbd/rnbd-clt.c b/drivers/block/rnbd/rnbd-clt.c
--- a/drivers/block/rnbd/rnbd-clt.c
+++ b/drivers/block/rnbd/rnbd-clt.c
@@ -1072,7 +1072,7 @@
 			/* Paired with rnbd_put_permit(). Set a bit first
 			 * and then observe the busy counter.
 			 */
-			smp_mb__before_atomic();
+			smp_mb__after_atomic();
 		}
 		if (atomic_read(&sess->busy)) {
 			list_add_tail(&q->requeue_list, &cpu_q->requeue_list);

