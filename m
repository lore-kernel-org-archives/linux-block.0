Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438896;
	b=UfkFREBk+xjAlqloH2nYLKPDHVlvS4yf/4nig+HbyfLMbHW5qxCpuqjZApWKW+SGu9Qd
	 QIxJDEtx7o19+4huaplDvnEZyhh0KOaYF8lnJVtGIEYi7nQ61J6wKu7Mdt9r7hAyyJK4x
	 LKFQW3Qs7c7bE9u5tKT3zjUPfOqvS+aYD0SKljQY13/Buq+PqeJTYMVXCEsru/LbX25jK
	 JePnNvu6YCgeiN0AjsOANZRzDasxKzSC8EhSUZHGCXkDKAElLwhuMVRuVEuaeJyuIJPIk
	 vBjGFfsmcDNazIAC01Nu8Vsfp6LMNX6dUpbnpeLZY3kmOHkIKqP4zokLnxF9Tg8rH+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438896;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqBSpO1rhSJllUjBd3qJLF0aG+s1nR+58gHL0qFmJhQ=;
	b=nJCOn4BVVODqn193axMXDSZcjufihZz/dupuHRO2cJo76bO2pQ2HegZWIt8duXVjNcTr
	 m6PXvdlJ98Y8OOAoBVo1YYm/VdseoaQkn3Qi94MzgAANzFhlB9KgDilcNjMFkKrRUm5rM
	 nZpVoUqpLA1vMZi9iXzzWcnqbf/jpwIY7I/dPY/IMo98IW4uk+QNlVVKQX2Fyh4+jTIqB
	 T53FhVeXljxmiYU2+Vc3HMi6S2SNe/7SBkCXKFCx58NG5aWyd15qNtOAN2aUvUybXgvhV
	 QL852mWQHp60rVXLraV3kcuTipfn4yhwVOW4Jjs2Dv4u9LECcmYPcIOvnynlL9Qk7ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CEcTuCmy;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 870AC606A320;
	Wed, 16 Dec 2026 16:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 870AC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=CEcTuCmy
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0SaV4110126;
	Wed, 16 Dec 2026 16:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=YqBSpO1rhSJllUjBd
	3qJLF0aG+s1nR+58gHL0qFmJhQ=; b=CEcTuCmyknGaNZ1Vn2zTB1pDHbeb2L8k/
	vtWKYoVtYN5JJwpdNcGzsUohaW/wwLL82V1EruflrZvNdLSx3hSy91LVLb2IfFko
	HGVVCre7T2eD5fwl713aJL7vMDlvCqJG+f7PybXsLgZUFc3afwgGDyWoolrdfypK
	mD2KFifhF0FLMw9irui6hQY4iuOVQlroHJlgHgict4aj+1RQ9iCfroqRAipSYOrC
	5DIk21wQP6OSNMb7Z43R/NtF68F6vtjH/OBfKtQZndhqe0DELg7EZp20UkvnF19G
	4nEpUxbMNW1sVL3f6RFD/kocpiPzrtNkJdg14nK/sUmSqQi8848vg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbp2dc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:53 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnJkO106336;
	Wed, 16 Dec 2026 16:34:52 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725wetm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:52 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGYps015073860
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:34:52 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DA78558056;
	Wed, 16 Dec 2026 16:34:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5B39C58060;
	Wed, 16 Dec 2026 16:34:50 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:34:50 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 1/7] s390/dasd: fix coding style issues in dasd_fba.c
Date: Wed, 16 Dec 2026 17:34:38 +0100
Message-ID: <20261216163444.1812752-2-sth@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261216163444.1812752-1-sth@linux.ibm.com>
References: <20261216163444.1812752-1-sth@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: eg8sMMb7R0dTm_L8Db8-q65No_Cn30BM
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b22bdad cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=b9ARZ69NRhVa7M-wsr8A:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXwxnbWv7+9b/q
 c/6IbPhKrhab1oDg/ItxGPfTIhhHGyX2Y/VeZKLoOJRyTg3Q2vHdAqyRYpO7N4aqvT6eDWqbjDM
 2br+cyfk0/q4f1heIsA/ZtofR24PWuN+MskOqxMJ+eGHMfI3dIoOmcney4i95b0W2kqEV2Zynnf
 r9RBaBj9BVds3M0jMYZ6RQ8YyBre8epfOQ1/y0/ZwUocjNUx05bST6e6sH7bK/L4ugJy8VBw32v
 eKpMGgNCrSLDenCwOfCqJ2dpLg3mu53ezof4IIXgvJnZD2VUBLZFjMx9kppcbXr0J+eXb7r+I/1
 F0/EIxeYjFBmGdLIUdHjtvunLyHPVibjWcI0uiKf6lEGylAArIYI2xxWezUoFILE7xK5wK1ZS6j
 W1lHLeArCDvXkErWp9MXJDCBm1gZWZ3jFxBhaTdluLqFrFZzoU22HrHo/pmwobEQt1SS/sbKBU9
 iO0trGOu57F00ChZp8A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXzLNd07L0HU03
 4BvJkmBDUVObfzZ5VTGj3JRRRAJ3nntC/fhfrGPut7SqejNgsPYzeh2Ln0dGWG7NQYqWBOwVLps
 Tbu006f+OQsBc2QFghYVvyy8vfpCBwc=
X-Proofpoint-GUID: eg8sMMb7R0dTm_L8Db8-q65No_Cn30BM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Ellen McIntyre <ellen@linux.ibm.com>

Fix various checkpatch warnings/errors in dasd_fba.c
- removal of spaces between functions and '('
- correction of pointer declaration spacing ("foo *bar")
- removal of the space between sizeof and '('
- fixing a trailing statement in a for-loop to avoid misleading formatting
- the "Possible unnecessary 'out of memory' message"
- quoted strings split across lines
- uses of %px in diagnostic output
- the braces {} warning in the if/else chain

Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Ellen McIntyre <ellen@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_fba.c | 57 +++++++++++++++++------------------
 1 file changed, 27 insertions(+), 30 deletions(-)

diff --git a/drivers/s390/block/dasd_fba.c b/drivers/s390/block/dasd_fba.c
index 029acb83ecab..396707b54acf 100644
--- a/drivers/s390/block/dasd_fba.c
+++ b/drivers/s390/block/dasd_fba.c
@@ -42,9 +42,9 @@ struct dasd_fba_private {
 };
 
 static struct ccw_device_id dasd_fba_ids[] = {
-	{ CCW_DEVICE_DEVTYPE (0x6310, 0, 0x9336, 0), .driver_info = 0x1},
-	{ CCW_DEVICE_DEVTYPE (0x3880, 0, 0x3370, 0), .driver_info = 0x2},
-	{ /* end of list */ },
+	{CCW_DEVICE_DEVTYPE(0x6310, 0, 0x9336, 0), .driver_info = 0x1},
+	{CCW_DEVICE_DEVTYPE(0x3880, 0, 0x3370, 0), .driver_info = 0x2},
+	{/* end of list */ },
 };
 
 MODULE_DEVICE_TABLE(ccw, dasd_fba_ids);
@@ -72,14 +72,14 @@ static struct ccw_driver dasd_fba_driver = {
 };
 
 static void
-define_extent(struct ccw1 * ccw, struct DE_fba_data *data, int rw,
+define_extent(struct ccw1 *ccw, struct DE_fba_data *data, int rw,
 	      int blksize, int beg, int nr)
 {
 	ccw->cmd_code = DASD_FBA_CCW_DEFINE_EXTENT;
 	ccw->flags = 0;
 	ccw->count = 16;
 	ccw->cda = virt_to_dma32(data);
-	memset(data, 0, sizeof (struct DE_fba_data));
+	memset(data, 0, sizeof(struct DE_fba_data));
 	if (rw == WRITE)
 		(data->mask).perm = 0x0;
 	else if (rw == READ)
@@ -92,14 +92,14 @@ define_extent(struct ccw1 * ccw, struct DE_fba_data *data, int rw,
 }
 
 static void
-locate_record(struct ccw1 * ccw, struct LO_fba_data *data, int rw,
+locate_record(struct ccw1 *ccw, struct LO_fba_data *data, int rw,
 	      int block_nr, int block_ct)
 {
 	ccw->cmd_code = DASD_FBA_CCW_LOCATE;
 	ccw->flags = 0;
 	ccw->count = 8;
 	ccw->cda = virt_to_dma32(data);
-	memset(data, 0, sizeof (struct LO_fba_data));
+	memset(data, 0, sizeof(struct LO_fba_data));
 	if (rw == WRITE)
 		data->operation.cmd = 0x5;
 	else if (rw == READ)
@@ -120,20 +120,17 @@ dasd_fba_check_characteristics(struct dasd_device *device)
 
 	if (!private) {
 		private = kzalloc_obj(*private, GFP_KERNEL | GFP_DMA);
-		if (!private) {
-			dev_warn(&device->cdev->dev,
-				 "Allocating memory for private DASD "
-				 "data failed\n");
+		if (!private)
 			return -ENOMEM;
-		}
+
 		device->private = private;
 	} else {
 		memset(private, 0, sizeof(*private));
 	}
 	block = dasd_alloc_block();
 	if (IS_ERR(block)) {
-		DBF_EVENT_DEVID(DBF_WARNING, cdev, "%s", "could not allocate "
-				"dasd block structure");
+		DBF_EVENT_DEVID(DBF_WARNING, cdev, "%s",
+				"could not allocate dasd block structure");
 		device->private = NULL;
 		kfree(private);
 		return PTR_ERR(block);
@@ -145,8 +142,8 @@ dasd_fba_check_characteristics(struct dasd_device *device)
 	rc = dasd_generic_read_dev_chars(device, DASD_FBA_MAGIC,
 					 &private->rdc_data, 32);
 	if (rc) {
-		DBF_EVENT_DEVID(DBF_WARNING, cdev, "Read device "
-				"characteristics returned error %d", rc);
+		DBF_EVENT_DEVID(DBF_WARNING, cdev,
+				"Read device characteristics returned error %d", rc);
 		device->block = NULL;
 		dasd_free_block(block);
 		device->private = NULL;
@@ -166,8 +163,7 @@ dasd_fba_check_characteristics(struct dasd_device *device)
 	dasd_set_feature(cdev, DASD_FEATURE_DISCARD, 1);
 
 	dev_info(&device->cdev->dev,
-		 "New FBA DASD %04X/%02X (CU %04X/%02X) with %d MB "
-		 "and %d B/blk%s\n",
+		 "New FBA DASD %04X/%02X (CU %04X/%02X) with %d MB and %d B/blk%s\n",
 		 cdev->id.dev_type,
 		 cdev->id.dev_model,
 		 cdev->id.cu_type,
@@ -210,13 +206,13 @@ static int dasd_fba_fill_geometry(struct dasd_block *block,
 }
 
 static dasd_erp_fn_t
-dasd_fba_erp_action(struct dasd_ccw_req * cqr)
+dasd_fba_erp_action(struct dasd_ccw_req *cqr)
 {
 	return dasd_default_erp_action;
 }
 
 static dasd_erp_fn_t
-dasd_fba_erp_postaction(struct dasd_ccw_req * cqr)
+dasd_fba_erp_postaction(struct dasd_ccw_req *cqr)
 {
 	if (cqr->function == dasd_default_erp_action)
 		return dasd_default_erp_postaction;
@@ -439,11 +435,11 @@ static struct dasd_ccw_req *dasd_fba_build_cp_regular(
 	unsigned int blksize, off;
 	unsigned char cmd;
 
-	if (rq_data_dir(req) == READ) {
+	if (rq_data_dir(req) == READ)
 		cmd = DASD_FBA_CCW_READ;
-	} else if (rq_data_dir(req) == WRITE) {
+	else if (rq_data_dir(req) == WRITE)
 		cmd = DASD_FBA_CCW_WRITE;
-	} else
+	else
 		return ERR_PTR(-EINVAL);
 	blksize = block->bp_block;
 	/* Calculate record id of first and last block. */
@@ -458,7 +454,7 @@ static struct dasd_ccw_req *dasd_fba_build_cp_regular(
 			/* Fba can only do full blocks. */
 			return ERR_PTR(-EINVAL);
 		count += bv.bv_len >> (block->s2b_shift + 9);
-		if (idal_is_needed (page_address(bv.bv_page), bv.bv_len))
+		if (idal_is_needed(page_address(bv.bv_page), bv.bv_len))
 			cidaw += bv.bv_len / blksize;
 	}
 	/* Paranoia. */
@@ -614,8 +610,8 @@ static void dasd_fba_handle_terminated_request(struct dasd_ccw_req *cqr)
 };
 
 static int
-dasd_fba_fill_info(struct dasd_device * device,
-		   struct dasd_information2_t * info)
+dasd_fba_fill_info(struct dasd_device *device,
+		   struct dasd_information2_t *info)
 {
 	struct dasd_fba_private *private = device->private;
 
@@ -638,8 +634,8 @@ dasd_fba_dump_sense_dbf(struct dasd_device *device, struct irb *irb,
 	sense = (u64 *) dasd_get_sense(irb);
 	if (sense) {
 		DBF_DEV_EVENT(DBF_EMERG, device,
-			      "%s: %s %02x%02x%02x %016llx %016llx %016llx "
-			      "%016llx", reason,
+			      "%s: %s %02x%02x%02x %016llx %016llx %016llx %016llx",
+			      reason,
 			      scsw_is_tm(&irb->scsw) ? "t" : "c",
 			      scsw_cc(&irb->scsw), scsw_cstat(&irb->scsw),
 			      scsw_dstat(&irb->scsw), sense[0], sense[1],
@@ -652,7 +648,7 @@ dasd_fba_dump_sense_dbf(struct dasd_device *device, struct irb *irb,
 
 
 static void
-dasd_fba_dump_sense(struct dasd_device *device, struct dasd_ccw_req * req,
+dasd_fba_dump_sense(struct dasd_device *device, struct dasd_ccw_req *req,
 		    struct irb *irb)
 {
 	struct ccw1 *act, *end, *last;
@@ -692,7 +688,8 @@ dasd_fba_dump_sense(struct dasd_device *device, struct dasd_ccw_req * req,
 	/* dump the Channel Program */
 	/* print first CCWs (maximum 8) */
 	act = req->cpaddr;
-	for (last = act; last->flags & (CCW_FLAG_CC | CCW_FLAG_DC); last++);
+	for (last = act; last->flags & (CCW_FLAG_CC | CCW_FLAG_DC); last++)
+		;
 	end = min(act + 8, last);
 	len = sprintf(page, "Related CP in req: %px\n", req);
 	while (act <= end) {
-- 
2.55.0

