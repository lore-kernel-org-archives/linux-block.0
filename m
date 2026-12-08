Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714839;
	b=zSstM/u7USZmTJnfO+JB8qDGdsISeXw3oFPMXjN678HK7yPdpzgje7GFiq9YC1Je7/go
	 +gZIHVawl27Nl4DaFgSVSpdE+wPxi9YdWqSQC8OoJ8ZzE6jqFnK72GJ4g6Ms1YVcXDdqX
	 KZKgtfJctj+Xk0rgjD9jNHeJcldbigQmj5h8GAGGZir0JDzGg7sw0F763ig7vt0D/0NBw
	 8fXJAf3k0dX0n4a0eId7tawhFmz7a0JIPF0of1JlME3SEQ+oOXe6p9gNQL0+g1TpF7FxG
	 NWte7vEZahrQB82oqHk6h0yh1kldPUcg9UML9V72OZyPDE/sV9MwT1GUxMUNbC1nxnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JycOZIpVu6SB4s62v+zc14j3MIrd/uMxLekNAoiB3+w=;
	b=2KIYzerqReMVSY1lRTMhTBdA7rjolc+oQTxP7HIwhvtYBPVwNl7SoDdYupOs0VI+u3yu
	 HP1Tmd7AmM9sOdh6TIhDREtjSW6PJLUWfbTo4mPzNyp0r05ID++jdX5VE6D3M7zz9xIli
	 uskeiM0OpHMZ0j1qP2T9543Hc1t2pGqdquP7+SKBLV9EXCpnEOlucWIBxyNnqFoW1FRem
	 3hSGNF/lhYFwaU0Fe3jyTWCZRqwOgTXF6oEf62/eqRaeiZ7J3TR9SsD6aBXsya07GHMns
	 gm2367J383QBUTzcBhpz2HqvwVLD75Dt4IocrBs2WMi10Odvcp59Z9kZNLjPFYUePpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZCwaop2J;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E011606A33A
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 07:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E011606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZCwaop2J
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVKrX1382501;
	Tue, 8 Dec 2026 07:27:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=JycOZIpVu6SB4s62v
	+zc14j3MIrd/uMxLekNAoiB3+w=; b=ZCwaop2JP6tNIULHdbdGHboInp8vzVz7/
	Hn9heDXp0dd+jAeSTg5ozn/HcXJ0vFOd0pIh/XQSUnVrjKNi4TEPu5MOyGlKNtxE
	FH+Du9MVT0OD8hcmDhao9hJYJAaVWfbGjFgDQ0wYkgIPlpuF6I4DOdEGet1By4Rl
	TmpPZE8/IX3LRcmvX83p+iN/6ed94y9qA6p1th/D+/EnKuuCT9qBYdgQIqZwO7eg
	fLNW3j1oaY2uJcgLZgXy59crPr0fD2YD4KbcWpziylBY4pOCIs4I+WbU+9aaF0Qa
	iFzBHgpgosc8UCY9jMbl5XEHVzf7Kwj1mXIyF46nI/eaYUBhBLpUA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca9qn063-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:06 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B83GOEm2272470;
	Tue, 8 Dec 2026 07:27:05 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavshwa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:27:05 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87R4KV27722246
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:27:04 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1B79658246;
	Tue,  8 Dec 2026 07:27:04 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3EA5658241;
	Tue,  8 Dec 2026 07:27:00 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 07:26:59 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v3 2/4] block: remove unused blk_mq_free_sched_res_batch()
Date: Tue,  8 Dec 2026 12:56:22 +0530
Message-ID: <20261208072646.3132859-8-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208072646.3132859-6-nilay@linux.ibm.com>
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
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
X-Proofpoint-GUID: 45ZtXKsxDgO0hR_evDbzhJjH41Os1jJ8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX4NB625vYyNzi
 xFlTCGybhgI1H8fEgv2nWGKT0hzSG/KqNsb/sWEY9/ylL6hwP/pG8DnqOP/bHQJaaeFFOHOiRXV
 PnDUvJjbowIixG0gids3L3Xc/KfThoaaix/BEoO8IDmB1pSG1Cxrhvjm8I06ViRXKokEUwPEsqe
 Vx2T9veKzrUWEJuWyvCEN/95W2X4v+3oG6ePv1I5jvJDqCBIc1ZBNMS98RPHz1vgDFXjGFyP8yL
 vIqpzv+Hd7LiEnuQ/5j27dS1U3aGH+mUCJ3DT0Py2yQheIgoJ+p2U2InOZ3kacaeEzvKAb8R5f0
 796QWt3bpwiabw/yEoTqTanM5HK3b3Zjy6DlhOy4Vv7DU4TOlry8gqdpPE+mxX9JOSx8MOn+8yQ
 MFj4vrNMeZ4FxHzildLDPdcKkkpK52BlhzXgggpqyCkYnazoRvNT6Y4GTv37P7W3st+aKvSYAvA
 /UI1NowHSpcQna3X4aQ==
X-Proofpoint-ORIG-GUID: DzGH2uErdWFPqdt9O83EEGDuAvdQcEFN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXzxjmLAvYt8bh
 p5pefJJidQkuk1RHncwFDJ24CZjGhcJEyUGxLDY9Ngow2XNmDaHdjVGC5Ug/xqIsXU3yR6+NBEB
 nJHSM/78x0tMENSYLyUKI0U0BpU/rck=
X-Authority-Analysis: v=2.4 cv=a5elZkSF c=1 sm=1 tr=0 ts=6b17b14b cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8 a=N54-gffFAAAA:8 a=VnNF1IyMAAAA:8
 a=jtSk_1F0F1fTgvG6bDgA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 clxscore=1015 impostorscore=0 priorityscore=1501 adultscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080025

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

