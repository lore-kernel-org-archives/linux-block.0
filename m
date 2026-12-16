Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438894;
	b=kUcbGPkSuwTX4/o5PcvHV7v2I+aQu5/Y1FSEiZiPtLvB4ubNCMi+hqFUselVD+brI0N9
	 i6K82Q5qbdOfVAeuKZeEdr68bnOQmFvyS9WU0aLPgPsgfhdaqQ3hD1jBZSIHPd2+ThNWo
	 qLDOgPtsq6s2SZj4FGEIVEPIJZ5unY+JRigQfktyw3QA7nKTypoxapcXxxM0iLXaESPIX
	 JdTGCwCKPagzzt4ApFFxjleJhQ41HLsOAw67NxADPsR9OuxLPyfY0UtV5MPMf8rK9TepJ
	 Gtc9/9x1lwTjq/r4tVSRwLNWKmvEv9ssbOCjoMh/eOX/+emyCbKFEjCfXBpHAPQ7h2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-TM-AS-GCONF:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kHp27WEBzVquszy3LWA1VA7uw6XvDENYpotnCDTDXCA=;
	b=xnf11TwakTK40imDLBl838Sshvk4297MQhCoU4/yDBmYmDWA3jOj4BhRVYtoLpag1pIt
	 xaAJ4ibSuNGO3BG+Si8WWgfyT6qnBxLUihuXTXbt/NaabSR/ExkH0Os3q31ja9lVhbwVH
	 oYnIPuvGaZwwQ2tqoxnTNdJRk4Ns8mxUzwFLPzAQZYnD/nN7vGmk6dOomaN03C64aEHNO
	 5Nw/qB1sCDGOCsMkp/ObNRGIqZ8um9pZ3EK+/8wa/EZVcIKMeIgXJj33NX+zVnz1Bboiz
	 rxDLENiP95U/GqqcsPTjG6qn2k3hjoEAREa9fvw8aznO1zg97v5y2hRBL6ngsgwLorg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I8KQ7Yl3;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB407606A31D;
	Wed, 16 Dec 2026 16:34:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB407606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=I8KQ7Yl3
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGG08nS054328;
	Wed, 16 Dec 2026 16:34:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=kHp27WEBzVquszy3LWA1VA7uw6Xv
	DENYpotnCDTDXCA=; b=I8KQ7Yl342MKa+yuN/lg0P8n4OlN0E9ASL6+ZazpdEcQ
	DXuBK76+BPta7CDl3jxqOGks+urXS7ch1KmVjW8B2RE+M/gFbg+zx0Fh4cfNwOWM
	w2g/c8tr8xz7tvNlXqLKm27+J4prQxNQ397jPL+FZR+xhChheC4uVcITW1hmrtf0
	MHsoW/TiMKfxiEEM/urqcWX3weMSJv72H6BLIYrGt6uveiMgl9IIR98IQpFKXSHd
	oNcA0tSYZ4Si9VaVvFfbcXCPIxnpZv9ncCkhrW77fUVdd345AQjtOZozWl+p8Cwt
	8jKDxlj3YMFObYw1mQ0TCLdocNK409LP2qu6GYeEzg==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpu8kx-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:52 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFnQ5g106419;
	Wed, 16 Dec 2026 16:34:51 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725wetk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 16:34:51 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BGGYnoG18219598
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 16:34:49 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 56C8D58060;
	Wed, 16 Dec 2026 16:34:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C1AE858056;
	Wed, 16 Dec 2026 16:34:47 +0000 (GMT)
Received: from tuxmaker.lnxne.boe (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 16 Dec 2026 16:34:47 +0000 (GMT)
From: Stefan Haberland <sth@linux.ibm.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Jan Hoeppner <hoeppner@linux.ibm.com>,
        linux-s390@vger.kernel.org, Heiko Carstens <hca@linux.ibm.com>,
        Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@de.ibm.com>,
        Ellen McIntyre <ellen@linux.ibm.com>,
        Volkan Unal --suppress-cc=all <vunal@linux.ibm.com>
Subject: [PATCH 0/7] s390/dasd: FBA cleanup
Date: Wed, 16 Dec 2026 17:34:37 +0100
Message-ID: <20261216163444.1812752-1-sth@linux.ibm.com>
X-Mailer: git-send-email 2.55.0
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
X-Proofpoint-GUID: LVPxJDI2SHznCVfziwpIiHuJWrVW-04f
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b22bdac cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=TGdGXzTk8V0K1tdk4cEA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX+oycw8Q6fhcz
 0G9EObLXFiWleGCGmTgimaZcW4SvRJZEFS6grdeQz1EROCBy8AXEvwBZEtbiw6chPku9upcwhOc
 UQd9RshX+SOCJOMI92U53Rux2m1QlnY=
X-Proofpoint-ORIG-GUID: LVPxJDI2SHznCVfziwpIiHuJWrVW-04f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NSBTYWx0ZWRfX9bIjku04h2Ti
 Z3gE1VJP0I7szy5VweysCMFOW4JEwA9IsnEjRFzkBZA3lpPgFlNAzkcUw3tfN/h/1l0vW64n2Ti
 DZbNiAlnSDBz+N2YV4AVV8R0K5vS9g4iiJRXNwuAEYu1/XQX9ve7ijPJMXUYZbKLKt5BmVstJ2N
 U4Q7OzzlbdbErGaIC1c3RqFAOUZVmONM6C64qtquVxOVz3RFdd7Oe/vYycIWjdRcZXcXqLP6dQ2
 QTuNheBQNlt0k+PPkH+dTDLT15wnasXB0OxGOowQw9CywZGoW5mp9FnMXuDbP05oALkA8plQGoM
 ju4Po+I/J7wheucmrxfhqVqSNSu/VxPkCmh4bOazqpbsoYiO2HN9nfwGpuqs/73gFcac2n6k0Zx
 dTWWNNHkyg1/a308WpL0hk/JGHl2soDYSq9Pm63bMYbWfwZi7w8pUe5MyXDTp7RfpwzNNzsLWND
 TfFDvspIhQcx0BfIrNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160065

Hello Jens,

please apply the patch series for the upcoming merge window.
It applies onto your for-next branch.

The series contains some small improvements and cleanup for the DASD FBA
driver.

Ellen McIntyre (1):
  s390/dasd: fix coding style issues in dasd_fba.c

Volkan Unal (6):
  s390/dasd: Add device type defines for FBA devices
  s390/dasd: Restrict discard support to virtual DASD devices
  s390/dasd: Make FBA discard support conditional per device
  s390/dasd: Fix memory leak in FBA driver initialization
  s390/dasd: Fix dasd_vol_info_req leak on module unload
  s390/dasd: Fix off-by-one in FBA dump_sense CCW print loop

 drivers/s390/block/dasd_eckd.c |  1 +
 drivers/s390/block/dasd_fba.c  | 87 +++++++++++++++++++---------------
 drivers/s390/block/dasd_int.h  |  1 -
 3 files changed, 51 insertions(+), 38 deletions(-)

-- 
2.55.0

