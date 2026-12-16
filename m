Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438902;
	b=riZsKwiascAppeIVxzbPiKBvK12fN5W325CpcKk1ReMMuD0aXMAeog3hmkisVz3Xmtep
	 QSNnB7tHqHy/GTja1uGcwpV1OZA5AekT9KireVeyiHdfJdHeJC4lhy6jupfvxvKyr6que
	 WgokGTJEqAsxcVsVuDCKGLtLvGP+VMPe1+WrKLijDJugk5qyyCsGPsJ139vdrbazPzeL+
	 da5f7O/NxS/DfGHftGyKukHncIdu6yZRaW5hUIFK32WmWgTcxexHBFzTYhaIAHqqUzjO7
	 6Uf3rHL30obpOSdLYfCh3jcEmhBQ2fZXrfomteROykCbdoDTs7xSnUmcyoQ0xTJFHvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QIuGajVmTQYgrKnG63OcgaJSu5/5Xg5bPhar7xnfp58=;
	b=MlOekd+KbvwtGuxql0yfPphJ7PlZTnHBL+hnsZFM6UXIPS0+GeJ6zUFKBdyBKzMua0xQ
	 3L2gZRjnBUgiAqdpdYXVEk7/5QwkRrujVcpIDUdk0+1zpchqKEQoo135+1G4kZndA0O4h
	 byuMcY2s+bOYw4T8dEo2Hv764Qf95CIfGQl/MlBh4tSUnymPuM0IvSji0hMYrZUP6ruoi
	 UlY5vWPVSmihyUjhdTdVLFpgp6At4iyT/18OKiggf/1UE0vZFbHQYvF0H+YKd44n1LqPD
	 KiNFDTcnhaiMdQ7kGd3JrW8fFS6xYOX9VIUV0rjLzvPfyznVB6xnI5o0JHUvUu6Xrig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6s5Zaaz;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B15606A326;
	Wed, 16 Dec 2026 16:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B15606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=q6s5Zaaz
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG0QMv4110109;
	Wed, 16 Dec 2026 16:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=pp1; bh=QIuGajVmTQYgrKnG6
	3OcgaJSu5/5Xg5bPhar7xnfp58=; b=q6s5ZaazmNkrU56o+fbzzMxcxG9UT7dVP
	cdtAy1uIYcdjNr8vJspstnhMbcxxRJKd+wiYfH0dv1A/qo+TeYN8RVcXuRReY8j8
	Sg/oBG8VaCd4QZ96+WiL3/To3iAAPODHg5u0PPnSbjE6r3pNu9rbFS6W455wfaMU
	enMpqPJCL5wIRvnc8T4AzoG16Whn+zoG0sZ+sxFmNS+fiSDBRSgLBh2YNR3YGHoT
	ZqFFyZ9zTJMejwgB2TBffcCiO+GpyLg5ROPukOEQbUM5O93+/p4cD/fNh4Jfu4Ja
	h7mulO4Z6y70fd28FTbwAiibmO38kPhePXtshwu/lg9+RriQ5aHSA==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbp2dn-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:35:00 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnMPj106384;
	Wed, 16 Dec 2026 16:34:59 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725wetx-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:59 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGYxlu18875018
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:34:59 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EB29F58061;
	Wed, 16 Dec 2026 16:34:58 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6CD795805A;
	Wed, 16 Dec 2026 16:34:57 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:34:57 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 4/7] s390/dasd: Make FBA discard support conditional per device
Date: Wed, 16 Dec 2026 17:34:41 +0100
Message-ID: <20261216163444.1812752-5-sth@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: Gb47w5U9876uYkgMKY2zkBr1lrbd9w_R
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b22bdb4 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8 a=ekaeMpeTTSIQ-mz2knIA:9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX4GYoe+CKf9qu
 7puxxe7HHflI+sERNBBYQvNp/SBhEpoLJvxpDykIRT9pIacpFMOpnbBalWBAlqiF0Q/U/HEXfnj
 xiKaYzf4CWMUeL30kuyyoE0uRvsWR1aki3Ia0Yb8g18zqJBm6VoePYlRooBVZpevYFPKsPzI6dC
 0OvRCcWDiD0ICrY+OOQvYkI6W0hsQ1orplnS4BGvLQs2MvaFHyJ/HNH9nJmB1dxpgLaMgT6FCTk
 CWP1dzBcJEQv93sp0yauU/+/F7SvKi8KQxIrP9rNumAQpzmmSjZE3D2uCMKh+lMdhg3Y5nTp/PC
 L/M3uWDy5o4TC4v+6IwzZVUuHuAzjuHpBTtDyoJcAo21br6HJQq5i0AZRGyOcjewtabo2X9S72X
 HKUrHSxrVPMhzkEntyjkdqNUwRttLvoim8iD4hIRNSArzst5ZKktait8P1tPgamasQgTIJNcHuh
 bNaz7OdtywO9Cm8zHSQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+Jan6g+9ltTb
 fzN7CjvuocPdhKkbUbm6/p2WJChdJfNk/WSjY3dVjL1JChJtRgTLaMKjbYetSUbnvuxHcs/06Lt
 C27G8Ayp9LIdpgUvRZKeAgQAPWXJvY8=
X-Proofpoint-GUID: Gb47w5U9876uYkgMKY2zkBr1lrbd9w_R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

From: Volkan Unal <vunal@linux.ibm.com>

Replace the static discipline->has_discard flag with dynamic per-device
feature checks to allow conditional discard support. This is needed for
FBA devices where only virtual devices (6310/9336) support discard
operations, while physical FBA devices (3880/3370) do not.

No functional change for virtual FBA devices. Physical FBA devices will
now correctly report no discard support.

Reviewed-by: Mete Durlu <meted@linux.ibm.com>
Reviewed-by: Stefan Haberland <sth@linux.ibm.com>
Signed-off-by: Volkan Unal <vunal@linux.ibm.com>
Signed-off-by: Stefan Haberland <sth@linux.ibm.com>
---
 drivers/s390/block/dasd_fba.c | 1 -
 drivers/s390/block/dasd_int.h | 1 -
 2 files changed, 2 deletions(-)

diff --git a/drivers/s390/block/dasd_fba.c b/drivers/s390/block/dasd_fba.c
index 3b8c2c8642c1..3f56b353b868 100644
--- a/drivers/s390/block/dasd_fba.c
+++ b/drivers/s390/block/dasd_fba.c
@@ -774,7 +774,6 @@ static struct dasd_discipline dasd_fba_discipline = {
 	.owner = THIS_MODULE,
 	.name = "FBA ",
 	.ebcname = "FBA ",
-	.has_discard = true,
 	.check_device = dasd_fba_check_characteristics,
 	.do_analysis = dasd_fba_do_analysis,
 	.pe_handler = dasd_fba_pe_handler,
diff --git a/drivers/s390/block/dasd_int.h b/drivers/s390/block/dasd_int.h
index 53c450036fe1..1ff5188f0b97 100644
--- a/drivers/s390/block/dasd_int.h
+++ b/drivers/s390/block/dasd_int.h
@@ -302,7 +302,6 @@ struct dasd_discipline {
 	struct module *owner;
 	char ebcname[8];	/* a name used for tagging and printks */
 	char name[8];		/* a name used for tagging and printks */
-	bool has_discard;
 
 	struct list_head list;	/* used for list of disciplines */
 
-- 
2.55.0

