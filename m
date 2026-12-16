Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438901;
	b=DgcOph8yUs2iZWJ+TPKF/g8iioXtC8IxDkLgGfWHyQZnV1t+lU56z01i+IN0PbPns1Ir
	 APU0pHEpFNdt5YzHjpxJE4uFgKtbOnxmB5WM2dG8EOHDN0H1v0lwhqgEBzifukP/JRd31
	 s6gIIFwFjfy849H3CQOV01Cjv2CoS5rAgVCYXk9AwQbRBjuyaaLxrokFkGIWNmS7PtKjX
	 35bEgTNwUMK87Y+lXGe+8vgtLHeCDwa9wVvmARWOKq3+GbWrJmfWwejPuO+umxSB9G4EF
	 b6N9lRjLyGUzc6frKJZUlAvyrCXlqkOQipfUJN9TpPEJSIqDxg9WjEpdFm/zqjQcBOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d+Pz5+jUoUq9K4c6XqWa4KJYnio0FzCyTiSLCGCnf+4=;
	b=nXWPsaq6w6/lHCNu5ncWqgwBXvmaQ9D0TZxM21pqn4ZKbWahoJzaGyvuBdP37Td+y4ud
	 hWTakpiM6ueFnL1c82fXSN0UyYEecQtY8RqucW819WduZktnB3T64loItODnSTGDD8DxP
	 aO9z2lHlim4+Nx7gr/fUU2kIPMVOq1AJnDG30ioA91neR+vETq5l/wtbZtEz0EQsVUD22
	 vHsODTwBmW66nBD7k/j7hjwbepoK/6Fi5TuTp0zbRyyne/wimt4PEijQtPmcbLXS2CEdQ
	 +m8lNt6J9da9h+VsivUZ8t1GWRlpFxaoyIEyKthLdbQHI5AT+oTWbatyMt/Weodd8fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kRGfKrfA;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 981E7606A32C;
	Wed, 16 Dec 2026 16:35:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 981E7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=kRGfKrfA
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0Lid4109791;
	Wed, 16 Dec 2026 16:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=d+Pz5+jUoUq9K4c6X
	qWa4KJYnio0FzCyTiSLCGCnf+4=; b=kRGfKrfAxTahrdtNZQ1OQzwa8GDPDS8BG
	ugqwlZSzcmBe1d6rj7m+ZMyiEwaN6l+60DEqqZh9Ze4+QrdWsx/NwfQ1c0cJmUjg
	oyJYj4P90GqeJXhgfob42a/NFWf8b94yViXZTeQ1SfQ/BfNapBPPWiwozP15UGuz
	a309ZJYqeKBKri62D4kEjZAX5wmpLkdZzF+UyumAbQ4e9Jubgmu2ux42B4BrgP2J
	ii7yEwLxo6c8DLRMuYwTyEvWtfo3Hf0HcEFm/QTCsRSnoSSAu11KoXjwYBg+w2Kj
	ylZudnaZG+B8ryFKZE5dYO0r1KOKpQHFebK4NaTAyTbxf1bmYY2hg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbp2dk-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:58 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnaLh1210322;
	Wed, 16 Dec 2026 16:34:58 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h72ma-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGY2oB22020774
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:34:03 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id AD46958056;
	Wed, 16 Dec 2026 16:34:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2F2FB5805A;
	Wed, 16 Dec 2026 16:34:55 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:34:55 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 3/7] s390/dasd: Restrict discard support to virtual DASD devices
Date: Wed, 16 Dec 2026 17:34:40 +0100
Message-ID: <20261216163444.1812752-4-sth@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: bstr2vxdIdV3aJu5lxHV7yUdnfJO-yJG
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b22bdb2 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=akDfLVMwLNQjmflmbuMA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX4XNOsxC9IQ5U
 MCyIeJmdPhUARr5rk2AoonPaCCAFgkiAxtXTNt0kwhAq6HLGldZ/vPO2Hs3/g3yzWuVeDuAnJA6
 LL6yYT/xFDfqmhuvcDwlljeSz0yh54lNIPXgYSmr53un7DJJ31r/luMTNpTrFBxyhOa+CQ3oyXu
 NQpYpU/GdTyc80IBrgjYXCl0D8beJDYsJe517CYz3ph79fNAbUFLslKEM4O4AVHtFZP1sd9su98
 0Afq6cm5oR1TrLMBuRiVWXSQDM3kpHuy3G6FAkaVU1d8Y9WHUtauvEKf0kb5/ySMsO3Xnr9lEav
 OrM11KzA+6+U8w+uAZiQS7H/UrsRecZgLPEdwEKNOo+dDvgXt035C58BLbRnIolotFfxdE6oAEC
 A6BJ77/Z0y3+2r79l+DtCNCplNGVr/X+X/UUJog7/HuLo6in9YKT2aScQ0LNPc0+RcagHv1JEQC
 wzEFYT7Qt4pJXg9Se4w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXzQ0gPb+eXTE3
 D0fpWhxZQZWgJDNaPLMp9Ije1gkE+jFgOHJunjvujaqfI7gDqCyPYp3Qom4J7Ke3LZo6yvEwEt7
 fmLJAdQN+SCQF62ECAOUHdZg//aa0qM=
X-Proofpoint-GUID: bstr2vxdIdV3aJu5lxHV7yUdnfJO-yJG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Volkan Unal <vunal@linux.ibm.com>

Enable discard operations only for virtual FBA DASD devices with
control unit type 0x6310. This includes:
 - Virtual disks (vdisk): Discard triggers page release in z/VM,
   allowing the hypervisor to reclaim memory pages
 - EDEV devices (SCSI/NVMe): Discard is accepted and results in
   zero-byte writes to the specified data range

Physical FBA DASD devices (CU type 0x3880) do not support discard.

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_fba.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/s390/block/dasd_fba.c b/drivers/s390/block/dasd_fba.c
index 3adc4997d50f..3b8c2c8642c1 100644
--- a/drivers/s390/block/dasd_fba.c
+++ b/drivers/s390/block/dasd_fba.c
@@ -115,6 +115,11 @@ locate_record(struct ccw1 *ccw, struct LO_fba_data *data, int rw,
 	data->blk_ct = block_ct;
 }
 
+static bool cdev_is_virtual_or_edev(struct ccw_device *cdev)
+{
+	return cdev->id.cu_type == DASD_FBA_CU_TYPE_VIRTUAL;
+}
+
 static int
 dasd_fba_check_characteristics(struct dasd_device *device)
 {
@@ -164,8 +169,12 @@ dasd_fba_check_characteristics(struct dasd_device *device)
 	if (readonly)
 		set_bit(DASD_FLAG_DEVICE_RO, &device->flags);
 
-	/* FBA supports discard, set the according feature bit */
-	dasd_set_feature(cdev, DASD_FEATURE_DISCARD, 1);
+	/* Virtual and EDEV FBA supports discard, set the according feature bit */
+	if (cdev_is_virtual_or_edev(cdev))
+		dasd_set_feature(cdev, DASD_FEATURE_DISCARD, 1);
+	else
+		dasd_set_feature(cdev, DASD_FEATURE_DISCARD, 0);
+
 
 	dev_info(&device->cdev->dev,
 		 "New FBA DASD %04X/%02X (CU %04X/%02X) with %d MB and %d B/blk%s\n",
-- 
2.55.0

