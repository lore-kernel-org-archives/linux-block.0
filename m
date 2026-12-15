Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359779;
	b=QnwxBFttikdcIwPkZpaD6pxP1VzHEOFxDpeL0bzuugmmjv+SOeedKhift69u/zPPHbYX
	 ut9FVDcxa/sPRyScEKWy4K/pJ+RFpEKcAjp41Ni4ik3a2FgmqS/GREP/fjlUUccsUa496
	 OFUI37pI5CBkloEC2f274OWIHz+DGz+HCg0iOSqqBCLF5laTHrpzOlywlC62ZqbleEWNA
	 JUJZmZ67KBm7kis/72ED25ups2Rm/ZM5/Wnm7s/v0MhoVZ+7JktSDCaxWwwVqWQxjbWiL
	 u9BLpB+iwqyXa0W56xUUhowEyZNH0Y5w59fMU6aNWx3/ihHQ0tWFX6yn/wuv8R1S6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359779;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=UzTQsLksduxi86qrc91dpg2ufCEpQDdieCivseRTZHw=;
	b=X1ytpGCQ6U9sqxPiOH3LkwrEIpOvei+8b8Bmjs+zk3HN/BAuidpaXXeYVA6rqZj5q1ra
	 HUJtgaGtJFGcr+PHOzlKfCIJF7X4rfy99csO5y77weRnrCs0Z3/9mDiO1acuPlxTHtTM3
	 mqarzpCvLHRsaiHd5rDsLrlfdbjH1j93RUfsFd4kSRa6HJUnrNEI0oUG6kJGQw62udCDB
	 xWlLzqsoF/7htDthMcUQnwr9QtvG3Zk2X2/+J3W3sQbE6PhO2yOlNxH/zPtZjMRu4v3TY
	 a7DfxuYUKO/mrKgdbmTW7Gx5liYN/nZCbMXEVDEbKQCS9xwqKUgj12ryUgvtx5+iSzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lQvjprgJ;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA48606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=lQvjprgJ
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0AfK1145935;
	Tue, 15 Dec 2026 18:35:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=UzTQsL
	ksduxi86qrc91dpg2ufCEpQDdieCivseRTZHw=; b=lQvjprgJhDQx6ub4dq7fDw
	Ux1pdDX+ZZ2zMTvNazK7F6e2HNUqG1nm7DjRQha8d82zUUv8Z52BuxfRXySbRz89
	mX4MLoPdvK8arlY7n72/4fr0QNmtVpvXVg9kgqK1C61DjLTlIGYmXDMbGOiUCQ8K
	VQdJ1YGAeKudff9W4BPR3IoXfe6iIGUgiY+MI5VBkRlESAjGjTOCJKFgo/ljctZB
	+q16pIW6v4nqPWaw2PHat0mKu0ywRuwl3SqUoS0LsOYe2z+SV+nSiknlKwzAcuP1
	fHjRTjxQq9OS5TLhQ6QMBTYBXFLYpMVulM4fvxYoxs3OUr80dbCNejU4hZiRwpWA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyfw9cf6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:35:55 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH4fsu1655036;
	Tue, 15 Dec 2026 18:35:54 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhjtgjr3c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:35:54 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFIZsWv17302138
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 18:35:54 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id EA92558060;
	Tue, 15 Dec 2026 18:35:53 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DFD7D5805C;
	Tue, 15 Dec 2026 18:35:49 +0000 (GMT)
Received: from [9.61.180.14] (unknown [9.61.180.14])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 18:35:49 +0000 (GMT)
Message-ID: <381a066d-e1e5-4c4d-909b-e1d6d5c2dbc4@linux.ibm.com>
Date: Wed, 16 Dec 2026 00:05:48 +0530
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
Subject: Re: [RFC PATCH 2/5] nbd: decrement nbd_total_devices when a device is
 removed
To: Yang Erkun <yangerkun@huawei.com>, axboe@kernel.dk, josef@toxicpanda.com,
        xiubli@redhat.com, prasanna.kalever@redhat.com, ming.lei@redhat.com,
        yukuai@fygo.io
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
        wangkefeng.wang@huawei.com, leijitang@huawei.com, yi.zhang@huawei.com,
        chengzhihao1@huawei.com, houtao1@huawei.com, wozizhi@huawei.com
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-3-yangerkun@huawei.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261107064629.4093489-3-yangerkun@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=Rb4FmFtv c=1 sm=1 tr=0 ts=6b21888b cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=i0EeH86SAAAA:8
 a=VnNF1IyMAAAA:8 a=obHelKiSbFAfYzkavsMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: A32uKbUCZ-JWJ2SlXpRkx3AmrCfSCju-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX6uFQ/Lyi5iUM
 Je3p6ywb82RgxBgwVeS463RmqqOZKMjTSDKTJ4BUuOYujD8tjviRgzpFjs2HynM63GjhTTI/mSa
 6iuclRzoPT6m9MHXZsC2YufssIacXrg=
X-Proofpoint-GUID: A32uKbUCZ-JWJ2SlXpRkx3AmrCfSCju-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX0QEwWh9f/3lI
 B9BCKMjx899HzvxdoNns5yXpZIbcERINY5VjXNcPUNFmtHfA5omGNDe17s6xsToFTRCTmgu2ROf
 oSgCgfR3RIBgx0dNBD+L+Gg/DGrhd+JLtIf7uGYpLL1iYTO+OVFRcsSpmqSKA1CWi/PUXqXZCZF
 vLOKkc4FmUV+gus7q1JLt5pIAIOpgwtUENyxVW9u/TP8Tl5uVAsfozh/xZ0rGV5wYc7AA+qrNO3
 9FISfsMV7f8D+qgnoLq5zwpkATg9dWEgFEjXl+AyHjAwn0/apaBDyYHsde5GlwfVWesoPLmvmm5
 FJcentLletnl0i9EhIDUn4x4djjEBvkdYy+Q/kgkYt5YuzLpRkZ+340c0Ck/taNx7DDd4v+rDOQ
 p3QSJaXrBylGsVBrTaR6pZbLkwMxEqfd/Y8KufNzn96rvIUKR8KV3s70MaMmlgAni3dQ3XoKW/p
 7DSwnmNQnI5M/EWrcgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 impostorscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 malwarescore=0 adultscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150073

On 11/7/26 12:16 PM, Yang Erkun wrote:
> nbd_total_devices is incremented in nbd_dev_add() but never decremented,
> so it ends up larger than the number of devices left in nbd_index_idr.
> nbd_genl_status() sizes the reply from it, so status allocates for
> devices that no longer exist.
> 
> Decrement it in nbd_dev_remove() under nbd_index_mutex.
> 
> Fixes: 47d902b90a32 ("nbd: add a status netlink command")
> Assisted-by: LLM
> Signed-off-by: Yang Erkun<yangerkun@huawei.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
