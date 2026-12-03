Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311428;
	b=rNsEBubwRXy7TOL8NamD4JBJMEFanVwfDoFYe9BpCeTmrsrNMEOzu2B3pym+jjRGsSXE
	 CW0I0Y0w3evyAwyWifyIh4qx9jV72cvPH/FDFD/9CtmEsP5y4wv7XC0OulqpWxnlPCaEK
	 cli4U5cC5Q8KsOfqAMQMiksRnj+3LzBqa9RO2RjyHxNguWq0PoZRtlT+uqzxG5SGNHONF
	 UydjATp4DyCiG+TpL/SbbuDJNQAYq5SKjQnYpmHaDLjE0mT47FrOVWCp5m0lBVIBUarjf
	 Ly+lvWvdu2Hd6ofdvxxcWZ9/sXa1D/jDjUET7uHuReN+PVwKj5MMJ8fftejTs7fPXeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311428;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sYwJQ0SkKcxuORQbwKtFwlHw1hg8obPOFNiVUxuKI7E=;
	b=hAV6lB5wNP0BAzAMwLIrbrrjuEkiRSXkW+/avZOHOz4ajSmj2bCSzS9lRwwo6M8e0cB2
	 iv1Otq5bslJDyQsfVnjExj6Qh/FgHxIrbv/9BLF5tvnwhk88TFcGYzHGXa/H5MU6P8MK2
	 yzYWEuxtQSl1nLf/MFBJvWf/P/innBdghwkjx9C07+v/AGTP418LAvzlTfI2zyJe1XI9l
	 5GfU63yc4MRkbME4y49zUUg71UMKP3RxciIzxRRzfJRBaymzrRuyMg8p3p916vpzwpOtR
	 +b5Y2tr5fOTDnjbcBv82OG9rRJSjSJcZ2Z18yphldCVVpWwQaSiXjWx7t2TwZKs44lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hd5G2qNR;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 280C3606A32F
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 15:23:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 280C3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=hd5G2qNR
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4xKD3720004;
	Thu, 3 Dec 2026 15:23:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=pp1; bh=sYwJQ0SkKcxuORQbwKtFwlHw1hg8obPOFNiVUxuKI
	7E=; b=hd5G2qNRXYOC4LZAQgZ0XYcKUUoj796MLfr0LF9P0f9MEuBngQS3CBpTv
	kVA9qhKda7FT/PdfZbyEk6Nvm6qImw7Z571rRO1eRed7rVsYkwi0ppzm8A6HER1K
	69FQGIOhI3He4hikxvXb6xAHMlasis0hYNrkodjzXbQYW02s3s2fb7pfURVi1JOd
	D2FMWhQSN1L6DbgK19FDJZ8NmmpBYQT1GlgYEHfd+cU6pFXz1MlmUitw6oqHRQeT
	oq4f7PQ7H0khJN0A/JfArk+8NNF1LaR60uhjoHKoq3xG8tRtuQd5/y1qIve913UL
	eUVjAnUdYwyU6cfExfi/2Myf3+eWg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pkufkv1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:23:32 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3F4UCi1785171;
	Thu, 3 Dec 2026 15:23:32 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4ja2uv8e57-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 15:23:32 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (smtpav04.dal12v.mail.ibm.com [10.241.53.103])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B3FNV9w30016130
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 3 Dec 2026 15:23:31 GMT
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 075005806A;
	Thu,  3 Dec 2026 15:23:31 +0000 (GMT)
Received: from smtpav04.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 085695805A;
	Thu,  3 Dec 2026 15:23:27 +0000 (GMT)
Received: from li-a84c74cc-2b13-11b2-a85c-acdd023f0674.ibm.com.com (unknown [9.61.163.177])
	by smtpav04.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu,  3 Dec 2026 15:23:26 +0000 (GMT)
From: Nilay Shroff <nilay@linux.ibm.com>
To: axboe@kernel.dk, mt4022@columbia.edu, hch@lst.de,
        mkhalfella@purestorage.com, bvanassche@acm.org, kbusch@kernel.org,
        josef@toxicpanda.com, tom.leiming@gmail.com, tz2294@columbia.edu,
        gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org, Nilay Shroff <nilay@linux.ibm.com>
Subject: [PATCH 0/3] block: remove RCU protection and add context annotation
Date: Thu,  3 Dec 2026 20:52:36 +0530
Message-ID: <20261203152318.654390-5-nilay@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b118975 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22
 a=RzCfie-kr_QcCd8fBx8p:22 a=lJ1TNWwKh_ntaba9Y4wA:9 a=zZCYzV9kfG8A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX7dBzdKgkNgZF
 A9YMWzLcSoh31U0zel8ytGYi1+bAd+53J2C+UY1ov+a/isjWwJUw19S2uJpWiL22oKnQ/TshqMQ
 HollG20y0ymwnp9ksWvlZUJqCd8nUI9J1SnKv7Sczd0adCGJWdpXZFuVOgeGcVflbeEBBVo8pG2
 nfdiI/t+qDZ5tVB6YrXT+KwU+yZ8qQTBNnXj3hNJQa6DYnFpzyVnts7IGjrURy+WtAR1bn6i9pZ
 8l5LMTJo0XRT+zbmWa6BNg0zmmvvxUKKiSsl6icMpO+/q1mn7Y5IdZ8dkTYsBFyoBuuXyHU559g
 gucdyoT7uPKiMjNkOvkVN5Mkm1ov/7W4JSJNbk+fBqP1DUg/8r5sbnIONEfOs0IZrDt9PO1xhAp
 DVjS/JBveDt09kYgBAqgemYh8oMpeQB0TGu+cmUW5ZZfMJ+NnY7S7/CCtIKfK0UdafN3RDbPNOs
 Ep2ck6ViYmgN63HMiLg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MCBTYWx0ZWRfX4BZfWPFI20H+
 SA0sICZJic49iGK3Yuj0TMJscqls9zabD9l+i/x4X+S3d5DdLNYpIEovtFjqCa8gkwA1Bs7/aiL
 KNbrSY2g5GNRM/fUEt4w7mDSMFw/DPI=
X-Proofpoint-ORIG-GUID: o5_GfRSPhkSCaYaWjx_hffh7sNqE27Lq
X-Proofpoint-GUID: 2GBu3FKoO7XTOAa9b_-Rj-0u8EdtmLps
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030060

Hi,

This series removes RCU protection for set->tag_list, as access to
the list is now serialized using set->quiesce_lock. Both list
traversal and modification are protected by the appropriate locks,
making RCU protection unnecessary.

The series also removes the unused blk_mq_free_sched_res_batch()
function and its declaration.

Finally, it adds context annotations to struct blk_mq_tag_set and
relevant functions to document the locking requirements for
set->tag_list and set->quiesce_depth. 

Thanks!

Nilay Shroff (3):
  block: remove RCU protection for tag_set_list
  block: remove unused blk_mq_free_sched_res_batch()
  block: add context annotations for tag_list_lock and quiesce_lock

 block/blk-mq-sched.c   | 27 ---------------------------
 block/blk-mq-sched.h   |  8 ++++----
 block/blk-mq.c         | 17 ++++++++---------
 include/linux/blk-mq.h |  9 ++++++---
 4 files changed, 18 insertions(+), 43 deletions(-)


base-commit: 348d25516523c3edfec477d56abde2b2491dbf9d
-- 
2.53.0

