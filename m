Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122480;
	b=E90QkP21dBIV+uPu5oNWOhPXkanqCJr8hXum1r5rQhc3t4n9Vq7yBBBsXI37Nkz58zj5
	 y4CRpISOtHpsfPwl1T7ldhcGtqODi/vPoJdJ6ePVdwwNqrt9MvGxW8oRlQQGbEKW4Xwnh
	 Ymt3RmVXcQO8s3q+KGYhTJ3iyak+Fdwy1+DErDTb2/L/XDxFq+mnWbXagtOG/rzpNo8V5
	 0txlUVYst3ISj4snt9wX1lm9qTpzshWmMRZxA/hLkjTg3Frwsg0buvEmjtDbao6SSuRaN
	 TYmQ35nhTuGBiGU9duJN2wtn4KConCLP7jzfCbZ5Eo9Bbn3ofnpAhX6U4U4HkUQXgMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122480;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hpTFI0fOkXITolRx5fQv5ZN8ZN5vSVZfXWbbBNS8kuM=;
	b=gd3s3Mwca7flhgakqXhS524CJyxyuvBRnSrYJymUQaUth5J/Kl9aQus+XB24CLWtA70o
	 o6yKGS+WOVq16cmCTjsFGD1puZ/tpFYAYAKdLR9RGF85/hOoVcoJ/4M8md1ZNjroyipc1
	 Ia80Q3qgiI7oNidRvNMyV6RMqGiFF0/PkjJ7XtgQCUEoH8Cu9dUv1r2IqIctKJjo21GCO
	 d5LqQuRLU+Ik2BFHAurMTjdWFZ1GFeQKc+NCzbeg/7q2f54QCVSvOgIEV8YOXROyAgxfK
	 7oBnPXhHT5dO8IC482nW223+V33x+uOGP/WZeD0vpfA9pqFRw8NuaZ6Rqbd3Vj3M27w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=caDkCy9h;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96C70606A31A;
	Tue,  1 Dec 2026 10:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96C70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=caDkCy9h
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYZ0E1586012;
	Tue, 1 Dec 2026 10:54:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=hpTFI0
	fOkXITolRx5fQv5ZN8ZN5vSVZfXWbbBNS8kuM=; b=caDkCy9hVMpeePZJJsnH9l
	3OLlMZIgIXkcCtrzX/BwbLejsH7e9Z1TNQHS12JaccmkRQddN1DEedg36opSRibw
	q8P1gR7LQEoeGCB6QFbwH+uSfx/u0v3d18JbMmBV+4QeyVkqyMZEGNQkW1UcWVRg
	iZ31XjWS2GpkyAYGI8IubIOhSVrB7v8xbW/9KlHUITqqV7f2biT3yVmNxGS4mylt
	4iC4Isl776Tn58ghmZrR7L5S8M+7h/4T0G8C1O/HwRVN4gfmtZMiop99K8dgNQgn
	9qdBT65mu4caY/KWwayElDS7+fCsT9T4kdzKq988Tx9OpPPXfYTeT0Bgvn2oZFQA
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pp5v90f-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:54:19 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYOOE717026;
	Tue, 1 Dec 2026 10:54:18 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j89nvgwt2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:54:18 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1AsHJh11993638
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 10:54:18 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C4ECB5804E;
	Tue,  1 Dec 2026 10:54:17 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 059505803F;
	Tue,  1 Dec 2026 10:54:14 +0000 (GMT)
Received: from [9.61.17.248] (unknown [9.61.17.248])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue,  1 Dec 2026 10:54:13 +0000 (GMT)
Message-ID: <b890e4d8-a1fe-48f5-b578-4d4332b16dc6@linux.ibm.com>
Date: Tue, 1 Dec 2026 16:24:12 +0530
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
Subject: Re: [PATCH] blk-mq: take quiesce_lock when removing a queue from the
 tag set
To: Mani Tofigh <mt4022@columbia.edu>, Jens Axboe <axboe@kernel.dk>
Cc: Mohamed Khalfella <mkhalfella@purestorage.com>,
        Keith Busch <kbusch@kernel.org>, Ming Lei <tom.leiming@gmail.com>,
        Bart Van Assche <bvanassche@acm.org>, Christoph Hellwig <hch@lst.de>,
        Josef Bacik <josef@toxicpanda.com>, linux-block@vger.kernel.org,
        linux-kernel@vger.kernel.org, tz2294@columbia.edu,
        stable@vger.kernel.org
References: <20261103-blk-mq-del-quiesce-lock-v1-1-04aa29a481f6@columbia.edu>
 <b7d03393-79a1-4457-8ddf-e0d141e4b3e9@linux.ibm.com>
 <c0a08333-c236-4e41-867f-d94bc34ede6b@columbia.edu>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <c0a08333-c236-4e41-867f-d94bc34ede6b@columbia.edu>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: UMBwzWMNcJt2WC5r78kH0AE8aPIyLkoW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX4hfcCPlgq+jv
 /78VUgAKDWa+3Dctl4JdVP6xfaNJ0V38GKqDPZC1RLy9EaloeYdS62AsZDyVwtmDmAY4f2TcWHD
 9P4Aqfhw2WnUyc6OPIePtCrn+k8H7XA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MiBTYWx0ZWRfX9/MvTX8DJwZs
 nhkeU7tfSlkk3phTUXNWh0PMTpsliPdu5G3gRnFXPVHiiF0kJ5n67P1K/Gq2CmLLA4hQqfUfPMa
 el/Hp3dsUQDXK4uiBQaUZ5psAPLhz9K5Vd76LWTMLpGMi2RCXrkuRWrn2UUb9ATUAemKxtulX0y
 3yg4vN9AcBV8QhtA850Tqql2GlpawqpEXKvRuvixQOhKGNbrSdH+f97MHV/VbH76Au2FgPAY7WY
 yFSaSXpIhkcL2iSwD5Cdzj6JZj75PNA/LVWZiHO7tJ2GiyRFb/gJHk5SgcZPHX8mm2q9BQ6q6KL
 z9X6rIIsf/N8uTpoDoQHbdXPC9FkC1fyRyAxvn2t4JmKkSMUSkpcKs2XL1im4KPkBooeHld9ojC
 up/6Z4Um8Nwtl8GZ086DJwUNoxzWQO33pn15O4R9ZTLDacZrQ/GOljUZQPaL+jhSDhuaxs3G7lU
 xEshvzw/evH26cxRhyA==
X-Authority-Analysis: v=2.4 cv=Ae8kjHXG c=1 sm=1 tr=0 ts=6b0ea75c cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=tfcsQkEWQEu4_Em8WawA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
X-Proofpoint-ORIG-GUID: sNNwgezwa5t3-yNzCqSZ1UVQuJ2Dkm0j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 spamscore=0 malwarescore=0 phishscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 clxscore=1011 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010042

Hi Mani,

A gentle reminder...

On 11/6/26 9:47 PM, Mani Tofigh wrote:
> 
> 
> On 11/4/26 8:19 AM, Nilay Shroff wrote:
>> Now that set->quiesce_lock serializes both traversal of set->tag_list
>> in blk_mq_[un]quiesce_tagset() as well as modifications in
>> blk_mq_[add|del]_queue_tag_set(), do we still need RCU protection for
>> this list?
> 
> 
> I don't think so.  The quiesce walks are the only users that don't
> hold tag_list_lock and I didn't find any other reader of the list in
> block or drivers.
> 
> 
> I'd like to keep this fix minimal for stable though.  I'll drop the RCU
> and add the __guarded_by() annotations as a separate cleanup.
> 

I just saw that now the changes were merged upstream as well as picked up
for stable, are you planning to address the above comment? or if in case
you're busy, I can help fix it. Let me know.

Thanks,
--Nilay


