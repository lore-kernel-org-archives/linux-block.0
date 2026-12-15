Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358701;
	b=y2SRUxL9h7prqO+08uwi4c6JZUOou76qYDPv6C0arRfF4kMiiW0PdM0bYrVxAiTS5jZw
	 LJBZYjt8gY0spRCFpQkjcIKIeCgp14o92NNqfWzwNz2udWGi24HOOZV4syLgVjbSSVgOl
	 c5/30s9YVstRQ2wDbAA5FCOnH91hWssu2QD+ISqBi8CFc20qKmcYlFz6I78GG+2DPh5LP
	 0uW4KS8iFhG/WzCqANpHl2A8gEaxWm5zUsuvfRrwK0HbxAnfCnz7VNWN9OEdZJIPEG2Ei
	 B+ECCkI7S2kvVyc+LJhuZLrl3gcIXPfAh3Myd+SAYrlSfn1uZGHivgzqve/BPZ9gaIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358701;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0FX9W5oUnhREOUFPJhBFKBuGKC87uEtNtlgqj5gSTLQ=;
	b=Ks8qFyrdVFmQsBW6ffSSnHL6g968QMLmLadDh4bNQGU/IWn8YgkY8gJj7pczXm4A7lB4
	 kGuw6mZjiglZ4QROCcpNqvfObmwQKYgffBO38E8Z68AbA26DeuRxcwOaPxI7mUwzhcFc8
	 S4nUkV5FElC7zOTDG4xhSkjBmh6Ct2Ynjl9sx5qt4R/38nbPVupW/nARE8J0eJHjWrdr4
	 NwMQvDGgCFQ16K50+YKJQl34BQxKrF+Ei2LqKqdjVe2l5o//QEqkhcq/VCCuQ0QRfxNX4
	 wHA9jUiYUWZoVeie7EE0PgR8j6sEcDeIQdMaZopPAallkn3RpUPrM1JYWtazVf9EmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Oye++dC5;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217C6606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Oye++dC5
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0P8F1206347;
	Tue, 15 Dec 2026 18:17:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0FX9W5
	oUnhREOUFPJhBFKBuGKC87uEtNtlgqj5gSTLQ=; b=Oye++dC5fSdLPje7iajOf3
	u+o/pRyr43EC4Z5pp6pLASPbsP1joieQYDeBR61tELSXgFZIvmZovI1bnkelRCEX
	fqWf72fXB316F/uLGxOIYWvFeVOdp+orlla/EtWlyapztVGfsIWfPwxm4y46iyb6
	hmi7Nec0LZEnid6r0/6i9WO4RXBmXWXKRISEEe794Pltl4v0qwF6dVOj/5qnd8/8
	LLOFVWL4OuXdyRHfPu8QfLnh8hhNkwnJ/50Z+2q0KFlp0lms1VARy1IqWMcE8lSn
	4b8Ze8M4M1I4T6zrloNLjROD2jPhBL8L7ZlRWgtSM2qEEmclOP+ql8vIjyT1of8A
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmgmnp-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:17:43 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH4eZJ2056122;
	Tue, 15 Dec 2026 18:17:42 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jhgyvjwme-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:17:42 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFIHgZ031916758
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 18:17:42 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DB4535805E;
	Tue, 15 Dec 2026 18:17:41 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E8E2358060;
	Tue, 15 Dec 2026 18:17:37 +0000 (GMT)
Received: from [9.61.180.14] (unknown [9.61.180.14])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 18:17:37 +0000 (GMT)
Message-ID: <2a7b447d-cd7e-47d6-8955-243915932b22@linux.ibm.com>
Date: Tue, 15 Dec 2026 23:47:36 +0530
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 4/5] nbd: hold config_lock while updating nr_hw_queues
To: Yang Erkun <yangerkun@huawei.com>, axboe@kernel.dk, josef@toxicpanda.com,
        xiubli@redhat.com, prasanna.kalever@redhat.com, ming.lei@redhat.com,
        yukuai@fygo.io
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
        wangkefeng.wang@huawei.com, leijitang@huawei.com, yi.zhang@huawei.com,
        chengzhihao1@huawei.com, houtao1@huawei.com, wozizhi@huawei.com
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-5-yangerkun@huawei.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261107064629.4093489-5-yangerkun@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b218447 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VwQbUJbxAAAA:8
 a=1XWaLZrsAAAA:8 a=i0EeH86SAAAA:8 a=QQ0KUAHRbWvWxtr27XcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: 9piQg_-tmHKGRM_0UZQU39k585w3JWCj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MSBTYWx0ZWRfXw+B3WQU31TkC
 K5tmHrtYu9Q8YRHOff0S+UUWIy5WmEHSnJRFL+Z1f5mJGtSVIlEcWFmU6m+gzmoxJAkRfJkgbp/
 7vQ6kHSzr9EOlKFV4E0yEsZeguIZh/c=
X-Proofpoint-GUID: 9piQg_-tmHKGRM_0UZQU39k585w3JWCj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MSBTYWx0ZWRfX0SIRXTfx0awF
 rvz6LHBvyWJeOnniOgK1bCsh4U7+y3yHQNMLjhXlMvBN6PjIHc4rqLPT5LdRnUaovGm8FwiRkUm
 toPV7Dzwxq290MGF19Xnq/GJkt9yB79GvMs6K+ei2rZWxwYDhPxW4doJegM11tm7CZC/Pr06Lff
 BjdEP9DGGY83kLXfy2qDNZV2cu4gWvJGjs+Punr/8GtUcLc+5nZfeyyCS8BWQcIfYk/c+RboNIy
 6Wzfawk6qyTUBULpx+dBGDslDzQajlzR2L/4ftBfGjWhgQBP8xOMqGf3w2nRpoe4j8pc9tbkvo7
 UJmCpjbtkqwsqe7TYXwNiOmm2zy0s2Px49Imiah0ZmjFvt3LdmG4HnoE4fa8m8cHrcVGZ2Chax2
 UQIIfP3nKk3meWbCvG3/sYs4Foqu0B/zECuhHsZSryliYw9Xzi5p8qHsOmDGDazht15mF3V2rYK
 k/eY/TLqma9Pr1LK1Hw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150071

On 11/7/26 12:16 PM, Yang Erkun wrote:
> Link [1] reports a possible deadlock, and the discussion there shows that
> it is impossible.  In order to silence the warning, commit 8b428f42f3ed
> ("nbd: fix lockdep deadlock warning") released nbd->config_lock before
> blk_mq_update_nr_hw_queues(), and then relocked it.
> 
> But releasing the lock has a real cost.  While nbd_start_device() runs
> without config_lock, a concurrent disconnect can shut down the sockets,
> and setup continues and reports success with a config that is already
> dead.  This patch fixes it in another way, by using mutex_lock_nested().
> Only nbd_genl_connect() and the NBD_DO_IT path in nbd_ioctl() reach
> nbd_start_device(), so only these take the separate subclass; the other
> ioctls keep the default one and stay fully checked by lockdep.
> 
> Fixes: 8b428f42f3ed ("nbd: fix lockdep deadlock warning")
> Assisted-by: LLM
> Link:https://lore.kernel.org/all/6855034f.a00a0220.137b3.0031.GAE@google.com/T/#u
> Signed-off-by: Yang Erkun<yangerkun@huawei.com>

This is already fixed here:
https://lore.kernel.org/all/20261107064629.4093489-5-yangerkun@huawei.com/

I think you should drop this patch from the series.

Thanks,
--Nilay

