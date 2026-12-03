Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311440;
	b=G4IkYxHt57OrpH11eGda4MNM/AdmOo/khSOd9jVlq1PzzE8UHjzGtVWz2R/gU6aG83gu
	 HqMZpYpeD3jQEd53tdltRM+g72ESGjQb1MDO/EOswK+nZDS767V64bMTMWi44Aw2vNO2J
	 7q4how03S7zvVWc4T05OaGI/fpbo+acYIIGhNcnY9o8UU8POOCCWAZNdzTJBRiDYhVS/s
	 i0aVh8/sQKJHz/fLq7j5BDYq4IDK4vGbHjzgEgsTkVlY8Gnvjre2rfVLXQQ3vMXeb927E
	 w3YN5jlTxHjekvT/GjnSyx4llbXXkZLs1up0PS3VbVRljeQAw0coecx+fIlcmGCWRYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311440;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Pq/+eHfLCCKUY2irhskpInKNgLJY+s3WYTDC0yyizAM=;
	b=LeypPvRnJYKrK3/QiLGDVD+BssKs1OkrXWkvzlFRdXq8xGKewyZ7IRwLkjKv9/EjPFHF
	 dSIGbGmHGd0F4i5x5ilAMFI9bKKPKl1RGtHSGWujwnmXSqEYwAilSTJBrs4rdxqgPBsqq
	 ArtHf+jdqvDVXs5PIIj8lUReTC/ct+slaBPFjC+/HE/oRweXK8Lo2RQYohprBV+424z3d
	 ClccHoNs/Y25+dVlnnNMKuPhU/PRyDYnvK2jYIJJeUlKAGuXydv+6/5Jjm8Jtriw4UTsP
	 bhhZ4EJ4vYL76Dch7jh2F4ZYt8l/+r7qd16B0F1fl8+L2iEQ0xopzejQvuzC5Ou6gMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="F/gGaF0U";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89841606A332
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 15:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89841606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=F/gGaF0U
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4XP73856695;
	Thu, 3 Dec 2026 15:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=Pq/+eHfLCCKUY2irh
	skpInKNgLJY+s3WYTDC0yyizAM=; b=F/gGaF0UwIgMKAvZmkgx+PNld1eCclARg
	LzOOTUDM6g0vhbCxAbk+z89Wmf0ypBjryhrQJXuX4aD9CFRyB97on0rL4ghW5G/+
	7Qe22OSUO5r7TLXmL46W0sFjOkez1/f8OTde7XBTAbXSzQVKhYPJ+Ha09ZSBAxol
	zov4sI79YyFI71wNygATwJG9ZrLqiqca5rRXivVar6tJ0AA+qkWnDql9M8kKkwIJ
	o5JJ+hEUHFkUF9VfvPEznJyCvpgSU1am0iQHaQowQIETGBT+BtJJkJoLDXLakrTH
	ty7phR+bmaDUcjai/1nxEoCx9W7WfbYgxpMCUnpVtpMy5qPoQUgCA==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pf47ngr-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:23:42 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4eBi2100281;
	Thu, 3 Dec 2026 15:23:41 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jb2wa1ty7-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:23:41 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3FMlwU11928198
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 15:22:48 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3915A5805E;
	Thu,  3 Dec 2026 15:23:40 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2144F58056;
	Thu,  3 Dec 2026 15:23:36 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.163.177])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 15:23:35 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, mt4022@columbia.edu, hch@lst.de,
        mkhalfella@purestorage.com, bvanassche@acm.org, kbusch@kernel.org,
        josef@toxicpanda.com, tom.leiming@gmail.com, tz2294@columbia.edu,
        gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH 2/3] block: remove unused blk_mq_free_sched_res_batch()
Date: Thu,  3 Dec 2026 20:52:38 +0530
Message-ID: <20261203152318.654390-7-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203152318.654390-5-nilay@linux.ibm.com>
References: <20261203152318.654390-5-nilay@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX8///KEtL+kb0
 fgoGF92b+NIBEVkEj3E7XeU0ZP6q7AXw4WY3t+09zSIEqvTrti1hjN8PYotHc+hdoatSYcwduIf
 cEABrRc/WsURNJUuEVwq+WOJbbMEbI0=
X-Proofpoint-ORIG-GUID: 5J31-FhLj3EGJ_IvnKxRjdPdAlV6giF-
X-Proofpoint-GUID: y1NuMzTQQR66bGP5VrC7ZslRVhXjsmH5
X-Authority-Analysis: v=2.4 cv=R6eWitRX c=1 sm=1 tr=0 ts=6b11897f cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8 a=jtSk_1F0F1fTgvG6bDgA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfXwkqwW4ojdz9m
 LzRgSPt1foOSny2SR97QdvorGA+I8P5kHrkk1XIKmdjA/HknJKmh8sX6ckmu3jdrtX968z66N3i
 mDXCMgx8aG9E2E5b6T54eG9BG9M1XR1MRRPRiN56cLVpqMEC/4dhocgYGm1YQUijxiYXAxJ1unC
 PYZ3UNJuGTAopJZQbLguYdI/WxWnNkSMV9ol5cNbJQdYagAKr7vrtXcK2l1e7rYBq+aMRRpV3gI
 B1IOd2yfHMSc2LuujuwF9J3y9RxYPLyRd9EAa2aAUHVnNBE3YmJIFJXazlO1pbCw3Lh9IXfnzpI
 Q3wiHfBNnerHHMKsCDNK3wusGDmUVYR/VZGNzDWXeLpz66ET8z1u3fbpF7KysrRkVzT8P0ZpfTe
 QNOqRJ68l0aEcOEPVSVzFGF9g3O02x6hU9OOXpQPT3CU1Zp9+YGN/jtTWG5YfETtEmGPMGF2Uk6
 qqZDqMC01yxQVA3/0rQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 phishscore=0 suspectscore=0 malwarescore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030060

blk_mq_free_sched_res_batch() is not used by any code path.
Remove its implementation and declaration.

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

