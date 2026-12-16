Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438906;
	b=mKHBFWCids4Z9T+wvoHfiZjq1A5hJguudtlY7SHBwXeK13J91D+JhIsPFHMamMR82Fux
	 Wtn2Bo+pten9tsMQHYrEbkVe01krb828HYRa6mf7TN/bexJQ4e/Bwqjl0gHLr5TYMeNOV
	 E/ptGM74nlPVBTwXjHFkNsxgi4cIDG8OUQddKyLvtnuLlG0rnj/uLmZaL/f+chmWvVPkH
	 Oi5h3TisFKfXw5oqF9NV+gw5dNlY+p5ys2/9SF99JWdnL03zwnAg1xp/YOs9+nb4beC44
	 FlXfqinxybBMsHqDRFhcRDOm3jrF116AJ9m8zfi29tXOFyHJTRhl6MCohRdk0DzF2MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438906;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TQYvXwTUChMPklp6T7RAvhfzEJQ750zeGAIfGiQzVtY=;
	b=T0JUydjT0/SKGRgqSDQBqx4MB5/2flBtE3ewo2tOswWsG68MV9SEBH7mJ1K8HOE2iIwD
	 b/YRAkcrw/MAonQW9sdIDFpRYXRA2MVKnNwICzmp/yPXai6astwXB47AI1ZFiQqvM8SWK
	 P27jAcv2cMFWPPiRRl7ewvk4U46/+ZbQdF6lyZGO/BNtBBBL3WAstIQkl0agdB50NvTG/
	 ShXdz/Nkxp9R8dy4gwrki2PsC48gx3hVPRotuxbo1NuqqiJ5a5R9HxvYSj70ArbXmp4xH
	 +v4znQQXr6nSQuMwtonjRlqzg0OS1fJopTe/v+3s1GTy6Z38O/hvNUHWJ7RzC/5dnUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H0jg1fRi;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138BC606A31D;
	Wed, 16 Dec 2026 16:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138BC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=H0jg1fRi
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0Qg84110106;
	Wed, 16 Dec 2026 16:35:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=TQYvXw
	TUChMPklp6T7RAvhfzEJQ750zeGAIfGiQzVtY=; b=H0jg1fRiBdI2up/gD2a0Gh
	ZVlCBcEs2nUrbQOtSRF8TuMsXD9lFu5Ph3KK6bKc8N2w4EICN+oPP9hGtRc9AzX7
	hB7o/4yg4i1jAT9I7AD5wKM80SgGWCNNxUnwqpM2jEvcAzqmM346vtUSZ7qNLhwp
	SIc4F8kwpGryPnYDzMRUz1p7OFlIG9drhuw1H71rmX0EoflN6uqpvBxppd4D/A4i
	PP3HRE9BiU7B6T3RqPZpeoDmtEg1VRRAWYXmcg4zrL8Z30iqjEirTKhjeXuPwkN5
	duEFQNKxRVfoBZ07nkkEIOd0Zu8V3ZVDKDfNYWuYRNRLTmiSohVaCLjic8b9byVQ
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbp2e5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:04 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnMPn106384;
	Wed, 16 Dec 2026 16:35:03 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725weu8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:03 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGZ1uq63701414
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:35:01 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6793958063;
	Wed, 16 Dec 2026 16:35:01 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D3E1C58060;
	Wed, 16 Dec 2026 16:34:59 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:34:59 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 5/7] s390/dasd: Fix memory leak in FBA driver initialization
Date: Wed, 16 Dec 2026 17:34:42 +0100
Message-ID: <20261216163444.1812752-6-sth@linux.ibm.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: m-gWBMqM6XJZTOQXPoWDX78IyNK3kjiD
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b22bdb8 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=OZ06gVdjTFqNWBltAnYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX1AHwxkI70ioG
 KChZ3gi/JpNB3AEnQTav0jOVSg+FaCDk0NEiiSQ3aS0kGRpLMxpyRTqgcYHNaEIiOe0TZFGYge3
 z5f5iNLzfAKjZN8NeV6XgaAN1Lb7EdKwU7Xq9+LHbquaGj6V/BMOCz6z1pHQPY/kUq5BRPL26i1
 EOIY7JmuG01iRxb6IJccTNSlWY2oPtigEioA53kB2T7B/BpuWgbqwZuGA/c3nxe9HfgKU3d78ZN
 ZkCnd23D5ghKOedYplpQj3SDiUOLmt1Ji4LeA4sb0ZfxoCMoaX6pM3PHMUmvQTiw4jjXBkQ+inw
 irknCr37sea7cR6DPpwDksQaY604y/+I6Gu//ckM0qcM/YhAKDVGrzcyjO7BQ9wL/pDEHjGwsmT
 TzRShXYsg3KzlXyUnXNRSJHNO5XQ2uRPe79Qr2lPCXhwzG8Y00eq2OAiZN3sJSS1Esr8FHCooQ+
 krmJlAdF6VIiYuFD+XA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX7RCNcemhCY22
 +P1Fv21D6AHrvVfz2XIu/2bwi3BerXJFjHLD0yFk0Cbt9UBtIDPFXLL5SmoEd0HSMsNhUblyvDm
 M0mXh+xNLnYI8SSwXC8h249P5C5dKSs=
X-Proofpoint-GUID: m-gWBMqM6XJZTOQXPoWDX78IyNK3kjiD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Volkan Unal <vunal@linux.ibm.com>

Fix memory leak in dasd_fba_init() where the allocated zero page
is not freed if ccw_driver_register() fails.

Reviewed-by: Jan Höppner <hoeppner@linux.ibm.com>
Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_fba.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/s390/block/dasd_fba.c b/drivers/s390/block/dasd_fba.c
index 3f56b353b868..3b8d15e9a2de 100644
--- a/drivers/s390/block/dasd_fba.c
+++ b/drivers/s390/block/dasd_fba.c
@@ -804,10 +804,13 @@ dasd_fba_init(void)
 		return -ENOMEM;
 
 	ret = ccw_driver_register(&dasd_fba_driver);
-	if (!ret)
-		wait_for_device_probe();
+	if (ret) {
+		free_page((unsigned long)dasd_fba_zero_page);
+		return ret;
+	}
 
-	return ret;
+	wait_for_device_probe();
+	return 0;
 }
 
 static void __exit
-- 
2.55.0

