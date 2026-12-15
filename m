Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359769;
	b=opmAL7YdhlXD3e5Q+A+7BI5viH6xeW4fO5tzhl6c2vZkOkCOAH+ij6eLFMaGoJHUXLxm
	 6v7caKwyKdCUa7XZCR8YgtPJP5/7Fo3Df+OIO6rLFYR9HRu03nCGloDnrbO5l2vWygdJF
	 XgcPNA8GuYGNaBIGNADToLpqX7MKSxxe+t3oMhaQdqGCB1l4v0SjaXewj3sNtW0kcNtQe
	 QDpc7+ewOHKuvDpmDYh27D6Trtolh9gwpx2dVHH4WulU5drlgGJjYHCzgYJr1P3af8nJ+
	 1AHCbLdN3XSmKtEMwgLgR1TfA3rYVJGD/Xw2RcQudqmQ+Is2fnjK2Es9QdwGvVLLF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359769;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8eELt8r9LSl1tOY6+WzqZ44IU/jenDaSLsosJguAoGw=;
	b=SE9k5euB7c9KdCp6BO83rgDBMXODVqzzekNG8e7q1NsgcFh0gO3mRpzQd3+1jVeNyknD
	 X+SrmTLHmSpM9AiYpLX/19ErvkYcu+5nQ+NmGCD9iCmuRjI7ENW1OSJEkN3R4WR8BUlI4
	 r4nqpVhn3+TRhsdwsrrg4FCc6mPvZXUj7CCZ5QtmZUebQunkt1FmVTD+BVmCWGaNyeOt0
	 XisWUGvQhY4Xr7l2lxgcdFifrIIfXTGT+dz6dHzT++GgVwEvCOMlyQbdyGmXTkd1xBH88
	 u7W7ngQMZihsuZhHBNJIJ+ywyN1OdLSmTY9iHOtAMYtRZw14Rf6AnzkrusXDWoyQ1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gCJcPqMF;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0711606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 18:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0711606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gCJcPqMF
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH0Fvq1206038;
	Tue, 15 Dec 2026 18:35:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=8eELt8
	r9LSl1tOY6+WzqZ44IU/jenDaSLsosJguAoGw=; b=gCJcPqMF7qhBW2fq51mHPq
	vt5/E4bIwpLRo+J32InBRSrxeYSPagw4XgeSfZHIrio/qHNzU3mbHe6XMw5HrGcO
	DAc6rEXXkwU1Wxh7aceNVbYkODOB6SuviVlAG2qevETqQfWUzp6Fov0ePDws6boZ
	e00AIjJWIaYjoYOKoUZcm0CX+LGvRKi9n28divF+6IvhUskeCREA5QSncPcyBGjg
	B8DQgyriYwUWymAq/l8S88BnPYlIrGRppu9XuQ66WxpcKaTDQeopYXPTXmFGQxRp
	jmzqfpP8lYhx7OhmTuNigBawBMKba3hjO39mL7KF/XmuDZNlMBV7oWSYlla5t/gQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygmgr0s-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:35:34 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFH4dFo2664868;
	Tue, 15 Dec 2026 18:35:33 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk4pt9tu8-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 18:35:33 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFIZX1a8913426
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 18:35:33 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 67B775805C;
	Tue, 15 Dec 2026 18:35:33 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72FF758051;
	Tue, 15 Dec 2026 18:35:29 +0000 (GMT)
Received: from [9.61.180.14] (unknown [9.61.180.14])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 18:35:29 +0000 (GMT)
Message-ID: <ca98fb94-2cf4-47da-beaf-973d475a890e@linux.ibm.com>
Date: Wed, 16 Dec 2026 00:05:28 +0530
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
Subject: Re: [RFC PATCH 1/5] nbd: validate the backend identifier under
 config_lock
To: Yang Erkun <yangerkun@huawei.com>, axboe@kernel.dk, josef@toxicpanda.com,
        xiubli@redhat.com, prasanna.kalever@redhat.com, ming.lei@redhat.com,
        yukuai@fygo.io
Cc: linux-block@vger.kernel.org, nbd@other.debian.org,
        wangkefeng.wang@huawei.com, leijitang@huawei.com, yi.zhang@huawei.com,
        chengzhihao1@huawei.com, houtao1@huawei.com, wozizhi@huawei.com
References: <20261107064629.4093489-1-yangerkun@huawei.com>
 <20261107064629.4093489-2-yangerkun@huawei.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261107064629.4093489-2-yangerkun@huawei.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b218876 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=i0EeH86SAAAA:8
 a=VnNF1IyMAAAA:8 a=JJWPPH-qWOoC9X1V7XsA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: -itviIpeyn2doiHuM0C9URdg6yHWWFQP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfXwRZ5zY9SetDd
 sZiWbwBJBuYwuLS2hExcYwZIuCLfKtbQbsv0Giy+IIpxVmrbhe10qBWRyOx+XZrq+KWJqpxi2w5
 1+6FOnIjxthiJ7FLY0HRDy/LsOUjZZc=
X-Proofpoint-GUID: -itviIpeyn2doiHuM0C9URdg6yHWWFQP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3MyBTYWx0ZWRfX5e/zIa1ssWV4
 UVRHJqanSzZB1IycLVIKWSa3B7NAnJK0HTVnYzoLvQb5NpckiSG2lvcrkY7V30HntUauZp37aK7
 loqlMpIW1qEg6WWVcRZeh0bYSTCFhR12bl7g5taUkBLIVLZ3xdtsQ0uuHR4KeZYdZq+ztkH6+uB
 qXi7BMRBlNuZFejxg4KQ9V/akv1hfQ8EiS3eExRw24x491jCzhUkvguyuVEWtXW3PqQffRd/aAr
 WF65Iah64vuDsXa1xMXXB9q6iJ8uKZaBJpSELIytpd9RYFbva/3bDAUaxA0+Z4Ljrt8Kasq67v3
 1nvobOcmtapesTIMA/K0+Wu9HX16n/TxDoI4nk/MqXLYqblOj4XkxSZnIJ4AQ7ZjpfQFLwd/UZO
 k4Pa9qjIQB5sLEBsIKn1k4uA/c9VlL6g8H+qhuaGjYq47SYiqfHr4j46x+4mZm8HfCOARFEfX8a
 apSTyrjTh7OeADD3RjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150073

On 11/7/26 12:16 PM, Yang Erkun wrote:
> nbd_genl_reconfigure() reads nbd->backend with only nbd_index_mutex
> held, while nbd_config_put() frees it under config_lock.  A teardown
> running concurrently triggers:
> 
> BUG: kernel NULL pointer dereference, address: 0000000000000000
>   #PF: supervisor read access in kernel mode
>   #PF: error_code(0x0000) - not-present page
> Oops: Oops: 0000 [#1] SMP KASAN NOPTI
> CPU: 0 UID: 0 PID: 819 Comm: a.out Not tainted 7.3.0-dirty #11 PREEMPT(lazy)
> RIP: 0010:strlen+0x4/0x30
> ...
> Call Trace:
>   nla_strcmp+0x20/0x100
>   nbd_genl_reconfigure+0x1f7/0xd00 [nbd]
>   genl_family_rcv_msg_doit+0x1e5/0x2c0
>   genl_family_rcv_msg+0x35f/0x5b0
>   genl_rcv_msg+0xa3/0x130
>   netlink_rcv_skb+0x12a/0x390
>   genl_rcv+0x28/0x40
>   netlink_unicast+0x7b2/0xb30
>   netlink_sendmsg+0x6fe/0xb90
>   __sys_sendto+0x325/0x380
>   __x64_sys_sendto+0xe0/0x1c0
>   do_syscall_64+0xc1/0x5e0
>   entry_SYSCALL_64_after_hwframe+0x76/0x7e
> 
> Validate the identifier after taking config_lock and a config
> reference.  A device that still has a backend identifier but is no
> longer bound, for example because it was disconnected while the block
> device stayed open, now reports "not configured" instead of a backend
> mismatch.
> 
> Fixes: 6497ef8df568 ("nbd: provide a way for userspace processes to identify device backends")
> Assisted-by: LLM
> Signed-off-by: Yang Erkun<yangerkun@huawei.com>

Looks good to me:

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
