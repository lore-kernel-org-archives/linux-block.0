Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714829;
	b=v7mZ0yE/6MRBusU1JsVH2QhtsQazCVpnFYWzOHnsenE0bZnoFIHdfFu/MHTEXCK1Yv9y
	 HYr9N4DEN6kQeC7B4FE+bpP7oERK9MKBeiFQD6GsvrpNS6NcyQ+bAijemeh3qY+eCGlC0
	 kW+3NuhvhL9Yc5wIYI/Qv+KDKdnNpgQrxc/nt3cKC8VUJ0BuBvBXdhk/Pk166cNUUeoIB
	 XabSsp9kwIP7YFHyUkP3k3XmpSy+4E2UsXQxemTCflmHzDwff/XjgXnP5u/wAR2a7wGHo
	 spfs6r3XRYqCrDvNogNnZeMdkGgmNAeyoKeRW6bnpxaK/p3R/PlqbzmSeFO7r3/Xsiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714829;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xfFAGJKyzQQuSSgyijEsOisZdMVjOwHhVcJig4XXY1s=;
	b=KqldKx7K55UuUAN3eHBO2/DW38SdpujSRU+HcftVc9mBzdGo+2cj744diaB56aurTr2g
	 b5699mTEWONaElBdW7QvnJmZvbyEIADJODqS1oxZNaT0Gv3GNQD+tVcMH+iWT7V6niVXQ
	 DOJouqETuQHn6GOucz0Os0oa7HZJt8mr1u9006fb37QF00E/TTJoihexSzQQjZGhFpk0W
	 woreaXLJYZp05HfXJgJdMxXAgG81nL5e96FwBRElr4fXZ21rY86ZX3Fd5rDV0s/o2gohv
	 Rm3AgoDpvZer5l9IUq9+LwDe7PKy4uj488QPMnUna3rr/Cuqji735XptlVAkxpploaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LtoBdF5x;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1744B606A32D
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 07:27:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1744B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=LtoBdF5x
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B806T1w3557475;
	Tue, 8 Dec 2026 07:26:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=xfFAGJKyzQQuSSgyijEsOisZdMVjOwHhVcJig4XXY
	1s=; b=LtoBdF5xcb6CscRvVFZLUnJ4tXzGaUlcuAuv2yxrVWjTjka0Ua4Z6qtd1
	3BdoPYeDKpjVKhcOYm358ZyTtNq2Q72UbW55Rd05uazn8nKl4AejNMuF3Drp3vOV
	X0g8OGLRWFwXFB9RIgS5fUg5aZRtTHvgbZNLrkauSyx2YdDX3ZOXMyoFAX9mkJWM
	os+XXbO4IFaUmoBMa/tXeFS+nTTrsV/y78jh/+bMAl5i9WtRsahzoJSbCLRCdRqX
	rQSk1ZYLcZUGxbT01kkdWriL0i/dArlPTCwHKukr5uNG1gYzNFBOOpz5Hw0qzoRr
	fyNtO2QJfBlxaukp0IwAYcBvOuD3g==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je71q9pxw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:26:57 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B82in703029640;
	Tue, 8 Dec 2026 07:26:56 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcymxs625-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 07:26:56 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B87QtRc19530282
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 8 Dec 2026 07:26:55 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1FD9D58241;
	Tue,  8 Dec 2026 07:26:55 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 407DF5823E;
	Tue,  8 Dec 2026 07:26:51 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.22.61])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  8 Dec 2026 07:26:50 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, bvanassche@acm.org, hch@lst.de, kbusch@kernel.org,
        hare@kernel.org, mt4022@columbia.edu, mkhalfella@purestorage.com,
        josef@toxicpanda.com, tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH v3 0/4] block: remove RCU protection and add context annotation
Date: Tue,  8 Dec 2026 12:56:20 +0530
Message-ID: <20261208072646.3132859-6-nilay@linux.ibm.com>
X-Mailer: git-send-email 2.53.0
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
X-Proofpoint-ORIG-GUID: 95WVnIeC0ZmrR61vRjSu0WvBvBtSL6CK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX4oVdmOZrEiFq
 lWgFx3LEMy4BJvodCLsJOypibFHxFLpWEuL3asdiL2BdcrAxjBnTwmV5GtWQPiqb1oilCA0XsO8
 qhH3NsYDw0TcgVSn2mD0i/XnRm5G1C6Y/fU36wnOFSfcUQhSlGoq3gWJYdPyu4nIQqn5+RQU1Ga
 q0C/io/0L0n2Q6QOzVlbbajVdnpf3XTPsfhAzfDLI3kC58XGkJltYzu7mui8AC1Us93wLWHYveO
 Fp2TAkqK4K1Bd0UpqH8FvfF0SCm1i8P1oWrDVNpKj4MHWghDY1sfHYtYZ1+6R+3rDu0wLcYJCtZ
 DM7dZwd2MTrctGVacU7fBeL/WzukhXB23tWmqjIn4G6m11VITdyeL0K/Wl7j+7ChOc0fTZWjtPV
 ITyVvjHP8g1GntfSArCmYKsN1i9ajtsY54ufKsjxSrOZmmKaMDXRVtWhsetzZqsda6WQakM7kss
 QefmYMUzALKBMbU8MRQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX+a0OKTfbrdiA
 sm2yRyishBetW5fbxqHai7P7wssX6CNEgfy7FWwTEGx7tmI4SiYxsBl5Ux3Rj0sHw/AHbkFbw/O
 7N5W9Y002p/GR2XwHZ/kdDEzK8fa6QE=
X-Proofpoint-GUID: vKYExohFtCo1BVYmjSctpsG1_NvMgHYx
X-Authority-Analysis: v=2.4 cv=EotHPicA c=1 sm=1 tr=0 ts=6b17b141 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8 a=VnNF1IyMAAAA:8
 a=qS3aW3Pyk9Z_jKbn3KQA:9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 clxscore=1015 suspectscore=0 spamscore=0
 impostorscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025

Hi,

This series removes RCU protection for set->tag_list, as access to
the list is now serialized using set->quiesce_lock. Both list
traversal and modification are protected by the appropriate locks,
making RCU protection unnecessary.

The series also removes the unused blk_mq_free_sched_res_batch()
function and its declaration.

Third patch in the series adds context annotations to struct
blk_mq_tag_set and relevant functions to document the locking
requirements for set->tag_list and set->quiesce_depth. 

And the last patch then address locking requirements for the
set->update_nr_hwq_lock.

Thanks!

Changes from v2:
  - Address a few nit comments in patch #3. (Bart Van Assche)
  - Drop Hannes Reinecke's Reviewed-by tag from patch #3, as the 
    updated patch includes non-trivial changes. (Bart Van Assche)
  - Address minor nit comments in patch #4 and add context annotations
    to a few missing additional functions that access
    set->update_nr_hwq_lock. (Bart Van Assche)

Link to v2: https://lore.kernel.org/all/20261207093421.2548886-6-nilay@linux.ibm.com/

Changes from v1:
  - Clarify in the commit message for patch 3 that the Clang context
    analyzer treats passing &tag_list to list_() APIs as read access.
    Consequently, annotating tag_list with both tag_list_lock and
    quiesce_lock does not allow the analyzer to enforce the requirement
    that both locks must be held when list_() APIs modify the list.
    (Bart Van Assche)

  - Remove the __context_unsafe() annotation from blk_mq_alloc_tag_set(), 
    as it prevents the context analyzer from analyzing the entire
    function. Instead, move initialization of set->tag_list and
    set->quiesce_depth into a context_unsafe(...) statement expression
    to avoid false-positive warnings when initializing these
    lock-guarded fields. (Bart Van Assche)

  - Update the kernel-doc comments for @tag_list_lock and @quiesce_lock
    to accurately reflect the locking requirements. (Bart Van Assche)

  - Add patch 4 to document the locking requirements for 
    set->update_nr_hwq_lock using context annotations. (Bart Van Assche)

Link to v1: https://lore.kernel.org/all/20261203152318.654390-5-nilay@linux.ibm.com/


Nilay Shroff (4):
  block: remove RCU protection for tag_set_list
  block: remove unused blk_mq_free_sched_res_batch()
  block: add context annotations for tag_list_lock and quiesce_lock
  block: add context annotations for update_nr_hwq_lock

 block/blk-mq-sched.c   | 29 ++------------------------
 block/blk-mq-sched.h   | 10 +++++----
 block/blk-mq.c         | 47 +++++++++++++++++++++++++++---------------
 block/blk-mq.h         |  3 ++-
 block/blk-sysfs.c      |  8 +++++--
 block/blk.h            |  9 +++++---
 block/elevator.c       | 11 ++++++++++
 include/linux/blk-mq.h | 15 ++++++++++----
 8 files changed, 74 insertions(+), 58 deletions(-)


base-commit: 348d25516523c3edfec477d56abde2b2491dbf9d
-- 
2.53.0

