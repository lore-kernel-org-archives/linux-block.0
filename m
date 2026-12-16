Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438900;
	b=458fLBwiZCaUYJmQHZXXF/EiNQMKly2hMEpEyEQDub9qlkSZ6pX9ZSdXryYuqD4I9tdl
	 Ssb6pRs5R25AthANi5D4DQYythGCk6dm8PYDzT8yDT39gwElZd3lXyB0QqJMqEusFnjBG
	 6lJLpxGqUoB3sluL0chVEcYJ7VPP+ue32ewq3BOYR8El+d8DAWHRt4YHsrneYriJqwazY
	 nqsWLivFG+WenYIAOWMoaT4sBwcavbvextYp/WW7nV1qdSBBi6Ob3+1nVRD1P5XbEa+re
	 kBQslIVsl18UBIx7pTuEebSA9cvrdRhuS8yVgZk3WO7SGiC7NEkSihEBjAyyFoFAY8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FVRYleqOYWZIQbJ4/wvA7eab57I3inaDU2kijuMbozc=;
	b=NeQK/y0qtgRjLJP3huvlJemS1qCBjUbRxLEHHE89e+n5bKi1khcWit8dhwW9suy8g7ZC
	 uFyabzKCQEVl20aDTeoqVCu4t5Li8cr+vD2Sx1sgxdou0G2GUlKWqDbg8mfJvEG+cfRB8
	 NkEinrii9o4dc+XKxxqLpt5L1n5XmZBrNXD6BOZEnV09KeAWK9tZSyo/QTUHbX+B/cycw
	 WvNsiGmxClZTrp7Y0VYJ2YI/1WtF7+IPtvS8Mb9biueeYpVz+opy2Wg+lBiMgZDW/XqwS
	 eZjsWg+LAvQGloiI291HOeP4X9Cv5iyrKqLrRze8VPXNtr5L/KEsvmVH+941l5RctRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lA0NboEM;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB9F4606A31D;
	Wed, 16 Dec 2026 16:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB9F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lA0NboEM
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0RbV2860773;
	Wed, 16 Dec 2026 16:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=FVRYleqOYWZIQbJ4/
	wvA7eab57I3inaDU2kijuMbozc=; b=lA0NboEMIQKx44g1FKP9tAnphGi6GM68N
	Eii2nVBml8EELJwksd52U+D4wKqy5EqSiPAHj84NHOy709gteuFazfx5vrLBwbmc
	1nBn7aiGpf4gDTvHJUWNk4eac1hWzC/cD/F/tWsieUJb5EJAgss5VysPCuOJFWxW
	0d9oiM772dbdWr573B1fYdvy/Wm/J+n7aOh2ol798vCLldgb71GfccEHlSF5s2Ph
	cMRYxee0oLkXaVKJZ0Wpw6zgiMZGP3+pSN33S/S7nh60TEpQzy2Vqeoo6CM08lOh
	0elUavf1BMZpRkyBJMxeXfJr6n86czu0OLDkJpIGtDFT+rmXRuHhA==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwyeq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:56 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnIjZ1210152;
	Wed, 16 Dec 2026 16:34:56 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhj3h72m2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:56 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGYsTL7013156
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:34:54 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4C5AE58060;
	Wed, 16 Dec 2026 16:34:54 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C13E358056;
	Wed, 16 Dec 2026 16:34:52 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:34:52 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 2/7] s390/dasd: Add device type defines for FBA devices
Date: Wed, 16 Dec 2026 17:34:39 +0100
Message-ID: <20261216163444.1812752-3-sth@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: oOian3HDQ80Jhg_YUwZePZeDzAVhK8yi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX4X2Iuwv0QgYj
 8EyOW8Jli1t1e7vdWcguya6+RPS4czteVAgO30MmVEJQNPgqLGm1oIRiSm/4LFl5TOJZqVE4r5L
 HPmqfRSW4fwMCbCHGSKM5k6LM6lwMfc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfXyBnNfvznMgba
 CqvDCOGn/CEYWRQsjDcjeGMvTrGjAsWz+qG/RUuvQEdSc15L/UbuMOsLZ/ru0EbrYwdwyPqSvM6
 ajHyYBU5iYxOaVnUcz06hBzVzlFVmwQBdCbMHZC5Ro/cO4Rm5/Cggdotr5xsKW0HW7OWpHTPZOf
 fPPLRo95uwVybBs4lOda/lWUBH2DXuhVVHdMhYWI33/XbLDlQEzLZaQXN+jtcbX50ZuNOJrG73f
 r4y5A9zlNZLIsBPwQcEGXLwGRrM4t/GFaPz01a6NBRyPAZS1/CIgffL87I/eV5YuwhB1UR86P43
 g+GuGYTI7ytxIj37lpjVzE+OB1SVegutPUub2H9DbYyyXHNfI52jjr6tKUWyubQ9Rr9Sj1bz6rb
 nIxMZVLK+bLiaWmmufEvAmpOGJZOFnYoJ6CTl0NM6oOWO8jjDHYtWOFudsazOIF4RcilCrRfrlj
 EHqjV9notFEidA2Rgdw==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22bdb0 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=oPwCWnqw_SgioW4XjacA:9
X-Proofpoint-GUID: oOian3HDQ80Jhg_YUwZePZeDzAVhK8yi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Volkan Unal <vunal@linux.ibm.com>

Replace magic numbers in dasd_fba_ids[] with descriptive macros
to improve code readability.

The defines distinguish between:
 - Virtual FBA devices (0x6310/0x9336): Memory backed virtual
   devices.
 - Physical FBA devices (0x3880/0x3370): Physical 3370 disk with
   3880 controller.

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_fba.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/s390/block/dasd_fba.c b/drivers/s390/block/dasd_fba.c
index 396707b54acf..3adc4997d50f 100644
--- a/drivers/s390/block/dasd_fba.c
+++ b/drivers/s390/block/dasd_fba.c
@@ -31,6 +31,11 @@
 #define DASD_FBA_CCW_LOCATE 0x43
 #define DASD_FBA_CCW_DEFINE_EXTENT 0x63
 
+#define DASD_FBA_CU_TYPE_VIRTUAL	0x6310
+#define DASD_FBA_DEV_TYPE_VIRTUAL	0x9336
+#define DASD_FBA_CU_TYPE_PHYSICAL	0x3880
+#define DASD_FBA_DEV_TYPE_PHYSICAL	0x3370
+
 MODULE_DESCRIPTION("S/390 DASD FBA Disks device driver");
 MODULE_LICENSE("GPL");
 
@@ -42,8 +47,8 @@ struct dasd_fba_private {
 };
 
 static struct ccw_device_id dasd_fba_ids[] = {
-	{CCW_DEVICE_DEVTYPE(0x6310, 0, 0x9336, 0), .driver_info = 0x1},
-	{CCW_DEVICE_DEVTYPE(0x3880, 0, 0x3370, 0), .driver_info = 0x2},
+	{CCW_DEVICE_DEVTYPE(DASD_FBA_CU_TYPE_VIRTUAL, 0, DASD_FBA_DEV_TYPE_VIRTUAL, 0), .driver_info = 0x1},
+	{CCW_DEVICE_DEVTYPE(DASD_FBA_CU_TYPE_PHYSICAL, 0, DASD_FBA_DEV_TYPE_PHYSICAL, 0), .driver_info = 0x2},
 	{/* end of list */ },
 };
 
-- 
2.55.0

