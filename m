Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796636100;
	b=clwB6DLmEHV//2uEnJaKyYxDLdI4xZr9mMmTMJVR794vK0ZINaUt/iL2x4Ego0u418c9
	 NeXQNQ35AMMJF2+E+fcRkHUxfO3Bdc5h+yc5nWVBwoIxjvUO032n1EzWpdJ6rINY7HVmF
	 KFTj52XByEo4Z97FoIzdjVUw6Vs3yH3PHJvToh8Cze0UJNelqOZT13tQSlNuyjFJwCIj0
	 6W3lzCyUxpYmw3mqkdhZRq0nXqpR5CsiesBqo0KrFoer2XBklVLvew04OSyshSXyyQJZw
	 ZBfAvwxtGMtSvb4Dh0MnBA13D2T5JKSD2s/RMP18IAmKHg5+C/gCGWpqeulVFuFTVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636100;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JycOZIpVu6SB4s62v+zc14j3MIrd/uMxLekNAoiB3+w=;
	b=DPu0/cBtSRmZ9J+rpfP9GGFp3hIq+XUnfNe8uCtnBvL0ZK/bLHIgkUfTjZJ/ImbqW0CN
	 bMIgvstkcnLeaxD/3bZ0uHzc0MO45SXl8plv3n5iibL4m3ZTaqTf7TIvqgYsUbx9PW1jM
	 wofpFKEJiQCwx9GRoB8Yyybv5IS9FAZXiPQ2x0QFShy41T8K6lLTmvhUHBx69L9Q+e8Tj
	 ozyaIpnrPDBzltAvqwFxWkZksQxeBrLIeH8Earwax7x6X8Je7NiFGN5rpbV2MImHGWuQE
	 oUtFwGPLpUAq2BMTzaYFNnFWPskFC/GD6UkovMDkU8+vCg0JtbWnZIZbwX9HLCwePHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GSaqs9uK;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ADC1606A31D
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 09:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ADC1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GSaqs9uK
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7707eM1624393;
	Mon, 7 Dec 2026 09:34:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JycOZIpVu6SB4s62v
	+zc14j3MIrd/uMxLekNAoiB3+w=; b=GSaqs9uKFe5LV8P9VbAsuQ2cX3AWqpdeL
	qpkgAsqw/8ClJA4CsF0s/jaZPPoZVgybU5aH3X/vwvVaa6892fkptrXFOCORCPVh
	qucNFvgZwteagd/lIvc4YNZv3mzAVUg7pVl7DJUSkJzW8M/pl1Jb2wvOSUFLpaj5
	IafLQykb2BOTAPcKCqWxm34w+8rHOQOuJ64BxSLqJCrMTzXJph8abHzRNm1R2xIj
	4P1Yws1v3pYyxcLmsAz0HQvpTUGYFYA6WIPHE2aVM3Mj6hFrMuLu4vl3z0JPn2qj
	qJROn/GgKxL25FSrWtf9HpMa6jr3p5ThKVXFNPJcqYJC6W6kpRtBQ==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca4304j3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:49 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nDhK3554256;
	Mon, 7 Dec 2026 09:34:49 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk4hgc-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 09:34:49 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (smtpav01.wdc07v.mail.ibm.com [10.39.53.228])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B79Yl4D14418668
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 09:34:47 GMT
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CFCFE58059;
	Mon,  7 Dec 2026 09:34:47 +0000 (GMT)
Received: from smtpav01.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6EBD958066;
	Mon,  7 Dec 2026 09:34:43 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.bl1-in.ibm.com (unknown [9.123.7.57])
	by smtpav01.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 09:34:43 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v2 2/4] block: remove unused blk_mq_free_sched_res_batch()
Date: Mon,  7 Dec 2026 15:02:06 +0530
Message-ID: <20261207093421.2548886-8-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207093421.2548886-6-nilay@linux.ibm.com>
References: <20261207093421.2548886-6-nilay@linux.ibm.com>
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
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfXyLRB++5/6vhb
 Dky2l3MTrRxe1TzraZWe/7dOJXhhhi59RffSI8IHiB5OgGXBkTumboaeB1MR1puLNaKSzgkL3+a
 oR+IH7CAzSexKJg/SI63fj3zSlwClEghqtDihQqBdZUBrm8qh71oPq7vpwrZXdJDIc2URkDY2lu
 sH5gP0Q5G9Tv2MML7+J2UFXNENiouN8y05qqHmVA5r6TZ2qjQPRcq1gQoQ49PChho2XmEC8g3xY
 jfT9cXjwdGIMsM7ypLTnu8s5Dc57PT3nmXrEBonOE299ZNumTFDacb/NocdbcBqsSnwDVDhj6+w
 cjODTnwDF4Y2cpdfpsKeLqggFU8M6Cpzayz4dpobMVyXVNX0r9OjHUo7H6XfoOxB/p2Jv1GoIjF
 AFVgQ7ljBjiiyBziiOCxGWHUnKjAvtu0Zshs1GtyeWavy3et/jivF52q2lJ8JVWNWGEAy4HZ07k
 jRmsB0vB7DakSmNrLOw==
X-Proofpoint-GUID: hwjWECnlvMi62EP-M8SNb2KhLoWPwuSN
X-Proofpoint-ORIG-GUID: -4vtjpRD2a6VTZ-gpg1mcX40OWo54bW_
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b167dba cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8 a=N54-gffFAAAA:8 a=VnNF1IyMAAAA:8
 a=jtSk_1F0F1fTgvG6bDgA:9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNyBTYWx0ZWRfX6b2MGOS4eDjU
 Pt90EivbgHoQNbJnfDv0zo4ZnSBcooazL97IbBg78aEvHWcnEKo/3TqmmtaAgJqUerSrY/Ncr4p
 Ww5LLJQJn+jxRhbwx7Srht0iKlbuV0M=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070027

blk_mq_free_sched_res_batch() is not used by any code path.
Remove its implementation and declaration.

Reviewed-by: Hannes Reinecke <hare@kernel.org>
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: Nilay Shroff <nilay@linux.ibm.com>
---
 block/blk-mq-sched.c | 27 ---------------------------
 block/blk-mq-sched.h |  2 --
 2 files changed, 29 deletions(-)

diff --git a/block/blk-mq-sched.c b/block/blk-mq-sched.c
index d7b45778732b..bf501f772f9c 100644
--- a/block/blk-mq-sched.c
+++ b/block/blk-mq-sched.c
@@ -446,33 +446,6 @@ void blk_mq_free_sched_res(struct elevator_resources *res,
 	}
 }
 
-void blk_mq_free_sched_res_batch(struct xarray *elv_tbl,
-		struct blk_mq_tag_set *set)
-{
-	struct request_queue *q;
-	struct elv_change_ctx *ctx;
-
-	lockdep_assert_held_write(&set->update_nr_hwq_lock);
-
-	list_for_each_entry(q, &set->tag_list, tag_set_list) {
-		/*
-		 * Accessing q->elevator without holding q->elevator_lock is
-		 * safe because we're holding here set->update_nr_hwq_lock in
-		 * the writer context. So, scheduler update/switch code (which
-		 * acquires the same lock but in the reader context) can't run
-		 * concurrently.
-		 */
-		if (q->elevator) {
-			ctx = xa_load(elv_tbl, q->id);
-			if (!ctx) {
-				WARN_ON_ONCE(1);
-				continue;
-			}
-			blk_mq_free_sched_res(&ctx->res, ctx->type, set);
-		}
-	}
-}
-
 void blk_mq_free_sched_ctx_batch(struct xarray *elv_tbl)
 {
 	unsigned long i;
diff --git a/block/blk-mq-sched.h b/block/blk-mq-sched.h
index 5678e15bd33c..50e19f5ca90a 100644
--- a/block/blk-mq-sched.h
+++ b/block/blk-mq-sched.h
@@ -39,8 +39,6 @@ void blk_mq_free_sched_tags(struct elevator_tags *et,
 void blk_mq_free_sched_res(struct elevator_resources *res,
 		struct elevator_type *type,
 		struct blk_mq_tag_set *set);
-void blk_mq_free_sched_res_batch(struct xarray *et_table,
-		struct blk_mq_tag_set *set);
 /*
  * blk_mq_alloc_sched_data() - Allocates scheduler specific data
  * Returns:
-- 
2.53.0

