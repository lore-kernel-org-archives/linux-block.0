Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438910;
	b=YFA5QJ3UfWCjVqELjxLxBD5EIaolfnAZ8snKnF3gxvT5piZaeOTiRiaQOkZqujxNJCJz
	 L8GDXhs1STIJqShzLaAh8jvGzofX9Dyh3Q/RtevlGEtd19n5+AdiQ5E15ifwqf5b2pzUm
	 cPkKA/lzd04XROi3zEgKEKrXPLINXus0exAMcCncKbIb+8t3tfWx4dyZbY3xNo3g+hR+T
	 fWr616GyEbypTncS8ODKmeKybJC4bqGIUmcxjE03P9AM+5+3Jugl3GnT9Vqs8yjnUraHl
	 LCjaRBr0FpKrlyF4CoMlVBpgoxOeTZHGDNcMGOpc5J5czy/EzdYRVrsswy8baS6tnyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438910;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i1hzSn6UVlm4eUGEnGkBk7UGFKXFSVOCjD4fgxUue7k=;
	b=n+HAungDnIupL3dC0vjRNmp6+TQsRUeTP9ssWkqpKJUkKswAeoyIwbbdR6J7mwDA6eB9
	 gF766Qj5Cb/9PGmlq/cuEkhXrdGoRSE1lQ1iQJPM7hExD+6KOwrjwAjK3i23CxVycTGn2
	 knXToUYrajgNdoRhUbuVHspDHFeNQaorEDCEq34RV43+F7SlS9505SKu9lx6E2gnRrf6u
	 9XciBmF85HJsdQRSLixlebnF3RSkVNfJZ827ZSeI4SJYxPFeeAYxMOxbrICXINPQBxUkP
	 uJGK5HWdE5/LRtQ+fItJO8+Tah8rXUyviWTUU/THV5DnYbl9ZpOSo+8SRZMIE9tLNyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QlB7AeQ3;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0E6606A321;
	Wed, 16 Dec 2026 16:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0E6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=QlB7AeQ3
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0F4P2860136;
	Wed, 16 Dec 2026 16:35:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=i1hzSn6UVlm4eUGEn
	GkBk7UGFKXFSVOCjD4fgxUue7k=; b=QlB7AeQ3DRE8GYH7jBWtX0PHWH5Ojh7W/
	26V1gNYzYmIJ/7JLL+T8jGjyayC1257Wtpzvg2ovkQwWbVQxPumtd6bXAqNvsudk
	nWzmuAozlWESEW6SayEtGzzNivUUvb9vdg7YWc7TU0v4uQ5YWhKIhBZDfr6JC6mj
	/ZM8G9jtJQg/9MUiJgNuA+ib0nYHOH76MMxjxuBEtKE277SD5uFTNeDVy/MVh6le
	htYwyU8lWQkp+tnY9H24cRT+3nam2AnKAeUdeuF/Y2ocN30ROjcukiSDjVKupYP0
	VTSXcX30RkPSV+4uVCGDrIDnNgc/vxSfFoDV7GE/R8JCBU3A+95Og==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfwyfm-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:08 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnOXQ106402;
	Wed, 16 Dec 2026 16:35:07 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725weuy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:07 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGZ6WQ28377832
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:35:06 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 571A058056;
	Wed, 16 Dec 2026 16:35:06 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C352D5805A;
	Wed, 16 Dec 2026 16:35:04 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:35:04 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 7/7] s390/dasd: Fix off-by-one in FBA dump_sense CCW print loop
Date: Wed, 16 Dec 2026 17:34:44 +0100
Message-ID: <20261216163444.1812752-8-sth@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: neErxugJarb3KxzmpizlS-suuYJXCkl6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX++kH4sbAsF9q
 z5aJ8faxdB0nipun4UE5AWT1ZzLHEOXaUPhLN3zVo2TYXKTzgHGinXzTZ8w5afKS1FNN21NvXzs
 XVQQ7Yo7/pFMw+AxzA4SNe9YjisNPpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX9YUQgn2oVQLz
 MDg5lQud2YkK0PoOBVIY/1u3r8u+z9WbNIanbUy30GB3A0d6dB+ovJ8Pf8XkLfPg3VQitwnwjzt
 gGf9rhP3qSSujmZ23FBOXrT6uma3d468bKGl2XVPeQ+mzfps1SJld5xwxdr9h/R897NkXwyPoYs
 jSxcp+JXXwp54fpEKTSEfLufgMA2KWqwtinDcgTUs189xHnJXZ0FkcJ6NNQb6SzUrMdviPmUl54
 ALEF+8A+7HIkqMFsPPO8+pGguYatQ05zA6XWB6XEdbmA4QD/EIPe6Ru2+3J/DcQxtNCWEuc1Av/
 cDdO7RbMgKlDUe8hsHK4kCdxZg3tnHogSnooQA80pGB+4QgxG404UWDIRhu7kg4AC0v2hSfM9N0
 692SniYmUgXoN5LUF2EpwbhDkzAPvqi78Bfij8HTqHBoCI43IuARw9SzUw9p1B0wmLuLcpkXdO0
 FaxNENvihehGE7mqe9w==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b22bdbc cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8 a=R7jj_ABBSPiATaKYOEAA:9
X-Proofpoint-GUID: neErxugJarb3KxzmpizlS-suuYJXCkl6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Volkan Unal <vunal@linux.ibm.com>

The comment says "print first CCWs (maximum 8)" but end is set to
act + 8 with an inclusive loop condition (act <= end), which prints
up to 9 CCWs. Change act + 8 to act + 7.

Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_fba.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/s390/block/dasd_fba.c b/drivers/s390/block/dasd_fba.c
index 3b8d15e9a2de..6efaedee77af 100644
--- a/drivers/s390/block/dasd_fba.c
+++ b/drivers/s390/block/dasd_fba.c
@@ -704,7 +704,7 @@ dasd_fba_dump_sense(struct dasd_device *device, struct dasd_ccw_req *req,
 	act = req->cpaddr;
 	for (last = act; last->flags & (CCW_FLAG_CC | CCW_FLAG_DC); last++)
 		;
-	end = min(act + 8, last);
+	end = min(act + 7, last);
 	len = sprintf(page, "Related CP in req: %px\n", req);
 	while (act <= end) {
 		len += sprintf(page + len, "CCW %px: %08X %08X DAT:",
-- 
2.55.0

