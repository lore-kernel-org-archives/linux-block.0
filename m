Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358787;
	b=i2gh62lZWYnES4GuQX6ee/U8QnmhePPiLSagdX8KNbEnswmp4PqHtTlVKBG7WyVnNtbE
	 Nz0IlTDWK1c8n9mZSisbiemSDohXb9XudM3slhDgdkaNkrgLyXBhe94SX5VrzHNy72TcZ
	 lkA4Qr26m3SIPIGqq0kesh6FwYHMhHGr+YX7peQHA0duSY4pROGcubImSVHjBi9KRpnt6
	 F2bxAv7fd+V/zyEdMZTm8euhC3o9AtVu0lBQtglz5d9detCVAauDnR01IoJ86HPriqdSe
	 o+98lW6B7PgbK88bicPEmCRnBJI2WFzHAV5cZM9aiYCpskYsNYc4HEkBf/F6N7lgg0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358787;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ipuwd+904KHp6RQJJ57eyoPTEoPFxke/C/TcXWspd/U=;
	b=15l8XX3zGnuXNbbRnTi23O+T7UHAleN6/1Bi6HAOWk+z1m34pZHo/MwOB3MPd6xAgze7
	 iYttLUjjz8eYKiqTXlkfSCrzOj3t5URc/x8AjGhWb49asrFZF8HoV3gwuOPpD427jYocn
	 1HkskbDZycr7Dkmb6xikCuuXkTfskXtTlHxqhEya6zJMlafSaeLOvD1nKGwG3bSedMj7K
	 GVAdlYjVb9H8DRICBsLal+Ak+06gYIZYkQlrHt7Jk5e2xWTxZGmIVz9llaXgXB8niWRmV
	 3fumaKGkm2LvxGjkt742bV5lkvbzB5EvQ+y+409GEXK6fdwGIEOgFQIdy6oHwqVKeWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mogJdjZw;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AEB606A321
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7AEB606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=mogJdjZw
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0QQR1289336;
	Tue, 15 Dec 2026 18:19:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Ipuwd+
	904KHp6RQJJ57eyoPTEoPFxke/C/TcXWspd/U=; b=mogJdjZwk1dn01MLmNIdiK
	eCeXVtVDr+JLwpn9gbOWokWlQnGkIHEGnI01P7acx5iPVcVfSIQHPdAs5rgoshUy
	kx/uPcF/MRQ6PJ7pkQ79c/W0j+dIV9bk5286B1+uqwfPQ4hdjlIS31PRhjCKg1Zc
	4fYa8fMofZMQBWg4Eh5+b7mcsU9X1UkHdTmrXKfJAywB+dQACcla30+7U6n3QWqf
	seKlrWMtzeyHbAGbrtXUTcqwdP1QBbxZUcZdy564YBcrY8nnicyext6TTSezIx/n
	4AQBiB3Eb+v2L39C6IcCJsl1LsrcDN4hzl60Q5Qtp29p9QDLVxgbqOVMwyjFJOzQ
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpns5a-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:19:21 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH52kP041458;
	Tue, 15 Dec 2026 18:19:20 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k31xys-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:19:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFIJKxp29819482
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 18:19:20 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 010CC58062;
	Tue, 15 Dec 2026 18:19:20 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F02F858065;
	Tue, 15 Dec 2026 18:19:15 +0000 (GMT)
Received: from [9.61.180.14] (unknown [9.61.180.14])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 18:19:15 +0000 (GMT)
Message-ID: <aebf5fb8-c13b-4cde-90f0-ad14e22f9470@linux.ibm.com>
Date: Tue, 15 Dec 2026 23:49:14 +0530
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
Subject: Re: [RFC PATCH 5/5] nbd: allow genetlink operations to run in
 parallel
To: Yang Erkun <yangerkun@huawei.com>, axboe@kernel.dk, josef@toxicpanda.com,
        xiubli@redhat.com, prasanna.kalever@redhat.com, ming.lei@redhat.com,
        yukuai@fygo.io
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
        wangkefeng.wang@huawei.com, leijitang@huawei.com, yi.zhang@huawei.com,
        chengzhihao1@huawei.com, houtao1@huawei.com, wozizhi@huawei.com
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-6-yangerkun@huawei.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261107064629.4093489-6-yangerkun@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: WPEiQHONedYf6sWRZb-4IKvQ9QOXqjFq
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b2184a9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=i0EeH86SAAAA:8
 a=FMoCjDaBe4sQn2gEar4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MSBTYWx0ZWRfX6QaDkdwbV8BK
 SKnxcWTMG660FEbS5iHIO7czqVya2pcRpKJOkSLla0jp9mJGYWk9Flc5v1S033UqsVrraN1nqSG
 QmsuI1VGaZy+FVbrxQgbuPfimLIKvCQ=
X-Proofpoint-ORIG-GUID: WPEiQHONedYf6sWRZb-4IKvQ9QOXqjFq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MSBTYWx0ZWRfX1AiYwrsjcOWm
 QHMlA1Gyb/YpjsntiZQ2O2jDkG8+gTfFBHsDUw7NjzJ31bZPialOOs/XG+4Bbz/NUoQssW2N2gm
 TY5SrqBbI/tByKO0MXt/7SAp0b0WnXxf8XXCR5kS0AyGjOoaYWDoC+pAcxAydLh9TGLpKWuVcie
 4zqrDJoLuVkvLejtYTx2JruDhWjuzm7/wBLeFSvp+GNw7zx/6wrErFn3i/y5Im9UJHLYN1PLdb4
 rWPGxryJNprF749jY+p+IV4O4JMEUegnCUiuoL69fK/Mqmdl23/lgIpBNrovWSTqwVWUZMYBJpC
 zUbMVCB1Q3UlL5ax2jS8hMpW2dd9483hF5/E0kolPtkvGgFN5Df8Ur+11PQbkDvSu2FDa73LzFR
 7ygmAVkp1uzOoiZcwX+tcDJWBlTS4PMYyZ7yvYo/oTRPQeciQEz3SZ65QzqDNr8cQpPKDBJLjhn
 GmydBIAYdEUpxs8ErmA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150071

On 11/7/26 12:16 PM, Yang Erkun wrote:
> Each nbd doit only touches one device's state, and the global state
> (nbd_index_idr and nbd_total_devices) is accessed briefly under
> nbd_index_mutex.  genl_mutex nevertheless serializes the whole genetlink
> doit path.
> 
> The cost that matters is teardown: nbd_disconnect_and_put() calls
> flush_workqueue() while holding genl_mutex, so a disconnect blocks every
> other device for the duration of the flush.  Enable parallel_ops; the
> preceding patches make sure no handler relies on genl_mutex for
> correctness.
> 
> Test with a minimal netlink client in an 8-vCPU KVM guest, 32 devices x
> 10 connect/disconnect cycles, median of 3 runs:
> 
>    parallel_ops=0:  378 ms
>    parallel_ops=1:   27 ms
> 
> Connect-only and status do not improve, since their critical sections
> are short.
> 
> Suggested-by: Xiu Jianfeng<xiujianfeng@huawei.com>
> Assisted-by: LLM
> Signed-off-by: Yang Erkun<yangerkun@huawei.com>

Sashiko reported some issues with this change. I think those are
worth to address.

Thanks,
--Nilay
