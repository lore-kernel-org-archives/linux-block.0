Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798449246;
	b=1AGXVnhOR5u64b2EqsDtgIW7XKVrIXBY1R7WrSl9w0rgUJs1OIG2nRKspJiM7poCjy/m
	 OMJI1l7d7Pmp1PdmMNBkbsU/3b+yeZKF7KgiHk0ClCnirBxcBvmF4Czsd9a5ERtAWmfeB
	 GTqBDW/qbsJ1g1ABl4kf+ZCcOsJxr/0WMXsfPd3IcoamKs+MN8tgKtZxhC7R4hkYAR0lQ
	 VaMWZLJHSXdW0QPHmJofWtW6I9aK5nmRkYYvK7SdXZrWmJot/68xPBEbs8KzBAkWqQgFI
	 xHTsSkEgFQzaHotMiKDRTAkPPlbpbZPUNsMrYSocixkFAT/+AJGOBEwLDcEqvrW9xHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798449246;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XBRPlCsMOgNJOUUHJRxHb4zsC9WpztE/ceLPttc081k=;
	b=k0bDOnYoE2WF9rDMrQ+q2eq2EtWabLs6nnjMU74bUDyhUfHrYOw2b8m8p3f7KDvfQE/4
	 k6WrVqNkvLOkIxx8xXcDSqgA9bfXIeLl3eUGMuYOhtCYK89HSW6mIheiCTnut7D+rT7SB
	 u/0WQP8Dz8On9lS31RE9+2WqKISwh8DNdhLH9q4uZ1Wpyx53NZPHLfs4G8efCifE8+bwM
	 ZZ/vaSeVK9Kh1d2zkDSqIX2iMj+Ldp4MN0iBnBPP7TYbb7n1Zo+TUnpN4MVDFhpbsMaMM
	 yIY/2XVVF+Z5mvTqe051i5+ChhCP3qCw20NiOByFC5v4u3PRkJ3Ch4Hgat5W6eqLiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62E7606A31F;
	Mon, 28 Dec 2026 09:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 04afd540029f11f29a56ed5b684f684d-20261228
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:8fdc7195-0341-4c28-9e3b-16e0b9e3af00,IP:0,U
	RL:0,TC:0,Content:0,EDM:-20,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-20
X-CID-META: VersionHash:7db8b62,CLOUDID:a5b9639d10eb37432f54d64720f08300,BulkI
	D:nil,BulkQuantity:0,SF:102|850|865|898,TC:nil,Content:0|15|50|99,EDM:1|19
	|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA
	:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 04afd540029f11f29a56ed5b684f684d-20261228
X-User: fuqingshuang@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <fuqingshuang@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 239050343; Mon, 28 Dec 2026 17:14:00 +0800
From: Qingshuang Fu <fuqingshuang@kylinos.cn>
To: Yu Kuai <yukuai@fygo.io>,
	Jens Axboe <axboe@kernel.dk>,
	Paolo Valente <paolo.valente@linaro.org>
Cc: linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Qingshuang Fu <fuqingshuang@kylinos.cn>
Subject: [PATCH] block, bfq: fix unit mismatch of bfq_slice_idle in injection condition
Date: Mon, 28 Dec 2026 17:13:55 +0800
Message-Id: <20261228091355.69280-1-fuqingshuang@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

In bfq_choose_bfqq_for_injection(), the idle-timeout check reads:

    time_is_before_eq_jiffies(bfqd->last_idling_start_jiffies +
                              bfqd->bfq_slice_idle)

bfqd->last_idling_start_jiffies is in jiffies, but bfqd->bfq_slice_idle
is in nanoseconds (default: NSEC_PER_SEC / 125, i.e. 8 ms).  Adding a
nanosecond value directly to a jiffies counter makes the right-hand
side millions of jiffies in the future, so the comparison is virtually
always false.  Consequently the "temporarily raise inject limit to one
request" fallback is dead code, and the drive may waste bandwidth when
the baseline total service time has not yet been sampled.

Convert bfqd->bfq_slice_idle to jiffies with nsecs_to_jiffies(), as is
already done elsewhere in the same file (e.g. bfq_bfqq_softrt_next_start).

Fixes: 2341d662e9a2 ("block, bfq: tune service injection basing on request service times")
Signed-off-by: Qingshuang Fu <fuqingshuang@kylinos.cn>
---
 block/bfq-iosched.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/block/bfq-iosched.c b/block/bfq-iosched.c
index b21ddba30df1..12b94e4f38bf 100644
--- a/block/bfq-iosched.c
+++ b/block/bfq-iosched.c
@@ -4681,7 +4681,7 @@ bfq_choose_bfqq_for_injection(struct bfq_data *bfqd)
 	if (limit == 0 && in_serv_bfqq->last_serv_time_ns == 0 &&
 	    bfq_bfqq_wait_request(in_serv_bfqq) &&
 	    time_is_before_eq_jiffies(bfqd->last_idling_start_jiffies +
-				      bfqd->bfq_slice_idle)
+				      nsecs_to_jiffies(bfqd->bfq_slice_idle))
 		)
 		limit = 1;
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.25.1

