Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438908;
	b=ccIumzCruyqMsTnee6/mDW8HIxSTyF9nPveGAEYpI+GSBLQQ+0zabr0PZWmJ9fU2FqsT
	 uyAYqi6PqqK6uqD8CDN/sGWAHdr8/egstjRy+JMZuhycjh8I5+daC7+SBKxLjIgw3d6D2
	 smnRv7fRdAAfxOg4pqMi31NxYs5SV4ivY0oxSW92XS4dquVaVliHbMFfDUY31sVgrIdiK
	 YtylS5P+PXegSKo+v6BYvmoRreA3b6KnHykJ8GrbSmgxHfMLnRosMk11JbArBc0LUcpzQ
	 qUAx+rQrnJv4sAChwZXXpqKHPm7gEN+oq4b2nJISyx+Sy6NqCSmbUWVqACTQDFLpnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qyBI70MMknR2vkho2PkBoXeWgE6GTzCK16ffqn2l8aI=;
	b=Pwh9MH3B0DgLDZAa3+5R4VWufEh82BeKCHIG/YnvFKsjeMFv5IR0tsHZrhis71g0BWjv
	 vA9Uqrz80+oHICH76dlVy97IZoK35zEoImo2NpM62vAXDpnE80ZPkag+6E8wolicAfWOh
	 vRhH73OS8tVOyXdPNrB4Lc97NpsboNKf9Z24PmR31vnQmvgn/lbS4La9RRcZeGr7zcvFt
	 lF7qqJGsD9LSlmtR8sFTgJpWWyywXY2burHaL3GxL9sqdlTjIstlvRV95doEykWil0Udp
	 TtupNnllZj8Kecf65LHA49ZSQw4d9RB9c+cbW+Eu4OEtpu4gqN2iNHy5CNz/stH8adQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="A/S9Fegj";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AE7606A331;
	Wed, 16 Dec 2026 16:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AE7606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=A/S9Fegj
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0Dn92450454;
	Wed, 16 Dec 2026 16:35:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=qyBI70MMknR2vkho2
	PkBoXeWgE6GTzCK16ffqn2l8aI=; b=A/S9FegjPrhkwzeuorThTOwTeq//CXZDa
	jtl/5Myi0uh/vzy/Lym/EeLbOhGl/fMi2vHFW/O495qMBIh89WjtcwWC3G/Lpk+e
	zmNkmsoc0LmZNyJ8ndO5XtnpbnJaRBOcoeMAFesrqEwQR/tBYuX1ESAV3G6Y8SDA
	UJu4LLYOkDum1RgNXQGj5SgpZ0NNiiEHGCxvRMOzMoxHoHYOmtmfh1I2Tke2loeh
	NEJU0f0juaHQm+0SSbN/5Jzx15iB57aX0FRL4skUgjATmuRNB9zcqnlBO6uqxz+p
	MMjWghIy3B1NmIRnMV0I2o9BK5I3+KbInb4eea4vGW/pmX/8JZj/w==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemprpy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:06 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnQYk1564018;
	Wed, 16 Dec 2026 16:35:05 GMT
Received: from smtprelay03.dal12v.mail.ibm.com ([172.16.1.5])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k369bv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:05 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay03.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGZ32K4850320
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:35:03 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C79FF5805A;
	Wed, 16 Dec 2026 16:35:03 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3F5A058056;
	Wed, 16 Dec 2026 16:35:02 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:35:02 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 6/7] s390/dasd: Fix dasd_vol_info_req leak on module unload
Date: Wed, 16 Dec 2026 17:34:43 +0100
Message-ID: <20261216163444.1812752-7-sth@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+d6Znps0j6+3
 bRFPBT3e6971YNvXszqyGWUn/ZxkEj1y6xTJal5AD7ZOsKuEScIAomgAghPEVjmagSHValc8tyL
 Za8+yItWsUF3Iky8ZTve4X2ZQWmlTAY=
X-Proofpoint-GUID: 7NNO8cw6CNT0YbpT9e-l39ZmcJnaCGmC
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b22bdba cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8 a=2uJ4lBtF2Soh-gm0aBcA:9
X-Proofpoint-ORIG-GUID: 7NNO8cw6CNT0YbpT9e-l39ZmcJnaCGmC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX7hL45dUTxu8u
 FKS4jiJS5qPxs25po2UdOiKIQdnW2etsDrNoP2Ku3h3tOzSMkEY+Q27EQ6IECFDef0c7QmVoJuA
 Cq0gMi5VliSiQVGt/0qnbMsac35VlEG1zrMf+j2hsii1mEGepBb4TXn9pBRX/wldpcN4CZmosJi
 EOFkxPT0SzCxspZXGgwBR4nc49q4tGoatIfjYJz9tSkAfG6WfXLa7VkzzrmsEqjrPPOztjjzOS/
 8OzdtSbX1k2oEj0vmftI5tQIxUFWLSXLcf7Ij3BsIEyInwTAsUgLriPuKvrFLjtN+NXYf3Z0jNa
 qEQHjB/7UsAPT3BhIERdGJptCDOdg75PlPB1IwZGv1FjXzuO4SPHPywgte0mraO4wFVmBsaZ3hp
 6I2Dzr18o0wZbMcyq5a1AGt+CvbavUbNOjjE+IppA01DAurMi4i/P1P8ErXorEEg/XB6rnOn59K
 7UHJyTpVqYl7OOn65aQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Volkan Unal <vunal@linux.ibm.com>

dasd_eckd_cleanup() is missing a kfree() for dasd_vol_info_req,
which is allocated in dasd_eckd_init().

Fixes: 9e12e54c7a8f ("s390/dasd: Handle out-of-space constraint")
Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_eckd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/s390/block/dasd_eckd.c b/drivers/s390/block/dasd_eckd.c
index 7e60d5b3b343..687350504c3e 100644
--- a/drivers/s390/block/dasd_eckd.c
+++ b/drivers/s390/block/dasd_eckd.c
@@ -7953,6 +7953,7 @@ dasd_eckd_cleanup(void)
 	ccw_driver_unregister(&dasd_eckd_driver);
 	kfree(pe_handler_worker);
 	kfree(dasd_reserve_req);
+	kfree(dasd_vol_info_req);
 	free_page((unsigned long)rawpadpage);
 }
 
-- 
2.55.0

