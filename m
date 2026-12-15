Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359817;
	b=Z23s5Hjt4IpTCb31OWA2v54RbSQYHKyIdeDc7M0T6iH7/o0UgqVOpzw8KcfU7fSeItn0
	 4YXN0foUMeCLHyFhYTGtVwbOqeIkkTm+Iwqh9uv/VGQtH6sigyiY2XJ6DhIs/zkc7jduy
	 6Lahqe+MCGFte1M+q4xeh8Q0iFpCoRlX9u7nGy4wXwRG6Dmg0rFdK6imddwwfRS+xlutF
	 SeBf3dAwX+R6eUu7gr31/rxgHiH+rBhSLMBR/p23w2eAs4MkkZVhZC1Ma9k8RpT054B9+
	 ElwTjdrs2yN3yGV0JIfG4xTvghXSQLgLf39W2i5Z0gfz9e7o3cvX+FbJSDNCQarXubg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NtULqQC1qbSirGgrBoWJQaxchIeDTx53crZ9BEU9ILo=;
	b=msg3KtrSXNd4jZCH1vjpfqM+dIqAhdBLHpgErIan4fVAYUQNKaPSBHpz1TaHnytuIE2r
	 ogC0wVkPlQ5fSVg1MK9RepW7zX/QAxWCgrN2hEERrdo5ak3fTuV6eOJClkl83LcTbV+K3
	 DS4tXWaHkG0pw0UBxRankIDiasAA/WpwL6AmBSENAaPyGC7KXVQxXY8PmuQX4CooXXxkQ
	 aWM8r0iAg/ldyo9yncmOc8x7kR7mrRwHxcn6JwJ3PdqiAz5hiB5mSnSzzuv04/QIUw5AU
	 F92753FY48pmyLEqU8B7nRq8nXdpu5Rq/tyXTvOUy7UgJSfHmbFt75B5vB1yHmtkhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NVPfTpk1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B34D606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:36:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B34D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NVPfTpk1
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0ZRa1148506;
	Tue, 15 Dec 2026 18:36:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=NtULqQ
	C1qbSirGgrBoWJQaxchIeDTx53crZ9BEU9ILo=; b=NVPfTpk1gYkHFOdDcQxx2e
	kmin4YphQJLITQ33iGGJlADwFKaTSPNUTonjo/Z0NMbLEmAYITLZ76sfrz6p7Y9r
	i77BVJXFQhYVRVbxGNIirf2QNJGgu4C557+F68ZCJhsIOgSVoZBeW+Ia+zsMZSaK
	ijIbQZKzXEOHPnXGKC9mtLBSQZmJm29KoMma2NdYhy4aO0TkD0avTTvyZo1DPhT6
	A3ahz7DspFQ+v6uO2cDfdvImzo7OGwjXf8d2zc/b/ElSgGh8WO4LOh7rCmC0slTU
	TGtEhcgX1MyZNDrLxRGZjcKpDasmqpPTISPp5Qg1+WT3Q3h/hT1FMGP8OxcbFriA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyjbgrat-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:36:29 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH52pa041458;
	Tue, 15 Dec 2026 18:36:29 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k321ew-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:36:29 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFIZYKX30540330
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 18:35:35 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 692725805A;
	Tue, 15 Dec 2026 18:36:28 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3143A58060;
	Tue, 15 Dec 2026 18:36:24 +0000 (GMT)
Received: from [9.61.180.14] (unknown [9.61.180.14])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 18:36:23 +0000 (GMT)
Message-ID: <b62fa8d1-b5f6-4952-b6e6-38fe9bac847c@linux.ibm.com>
Date: Wed, 16 Dec 2026 00:06:22 +0530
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
Subject: Re: [RFC PATCH 3/5] nbd: publish devices atomically
To: Yang Erkun <yangerkun@huawei.com>, axboe@kernel.dk, josef@toxicpanda.com,
        xiubli@redhat.com, prasanna.kalever@redhat.com, ming.lei@redhat.com,
        yukuai@fygo.io
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
        wangkefeng.wang@huawei.com, leijitang@huawei.com, yi.zhang@huawei.com,
        chengzhihao1@huawei.com, houtao1@huawei.com, wozizhi@huawei.com
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-4-yangerkun@huawei.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261107064629.4093489-4-yangerkun@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: l6Z81yOkoS9KhN4ue12JWkKOxGygxnDy
X-Authority-Analysis: v=2.4 cv=aJZlOr9m c=1 sm=1 tr=0 ts=6b2188ad cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=i0EeH86SAAAA:8
 a=VnNF1IyMAAAA:8 a=U2y2Q4zRYcjV8676TcIA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX9+YMihVXUmxq
 2DOE2AZhiJ5mwFTPj0zXj3wv0CgaX68jV5rAtjmPqgFAQ56fMQqvFBfbhz+bp/DiVInyRQG9voo
 L0ArO9sDV4WPXm+d6jfc+Y2hvPtetZKnjza/FYfOU+NPo9G58dIMHZmv1ObiiJAlE7CCxUuYPXO
 qAUB6huIuO4RhxnHhuD9vapWofAiC4xbAPYcl4s5XRdHlQiEnN3EA4tPb+kpTmCTxdUbIFlPyYD
 O7NIQhDbLuXw3p9wa6oqMVdeLLv1MG/o5Oob10R/D5aq9dIQDEyfk+aluYMWu9lSPjBvPzSf2UD
 5h/QUAC8cd1nUOVB7wqmYA0ragKxNP3yqrHwSAfjN2Rk3XBIoMX6w6hClgRfUVlDZ+6frEFdJah
 WXspqDvAzVK6jTaGKVFqjESgTToI3Ea7GMXXEg+DkgP4ScZaF8MH326LegD705e8iXO0TY8Y9Rv
 h3dnyQuBia4C/fprzaw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX/tK4CHiJQP6A
 r2X+XTJfxXiWBRqZfDPzoj3C1dRpaxLy9XZ4CZWAnF/0m3JsBEwmEYf7S8m9b3xj8YMVKSMvg4P
 R54cV8Qiz7zdFUHBUnb3DLzwv+xaHko=
X-Proofpoint-GUID: l6Z81yOkoS9KhN4ue12JWkKOxGygxnDy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 spamscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150073

On 11/7/26 12:16 PM, Yang Erkun wrote:
> nbd_dev_add() inserts the device into nbd_index_idr as soon as it has
> an index, but sets nbd->refs and nbd_total_devices only after add_disk(),
> the latter without nbd_index_mutex. With parallel_ops enabled in a later
> patch, a status walk can then report the half-initialized device while
> nbd_total_devices does not account for it yet, and overflow the reply
> (-EMSGSIZE).
> 
> Set nbd->refs and nbd_total_devices together under nbd_index_mutex, and
> skip devices with a zero refcount in populate_nbd_status().  Then
> nbd_total_devices is an upper bound on the devices status reports, and a
> reply sized from it can't overflow.
> 
> Assisted-by: LLM
> Signed-off-by: Yang Erkun<yangerkun@huawei.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
