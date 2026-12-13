Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797146136;
	b=zW7gIZDDKCLBgZk/CAZeqa2MVSsNQ9QMbIj9fULiBl1xqmNo633JNjBjlytHkAQpyOlc
	 /K1j4dzRpUWlOYmmlLTnXeqpChe7qVgobKkdawhkMYLfXfWWKmboPnN2RcSp13ybJrd60
	 yK/dyeW8SvGIbO0oGAmrpbkDATCc08glM2jqQ1K9zGke4TD7z64tYT1dpKRDCK68/ix3B
	 Iipp8xfY8RL2v2yqRMh7TkGQGy2+eerVZhpsvcNQLCm/mOnOodvCPiNiQV3nNV28VRMWl
	 5eYG6r+G91yvzpeNKNO3JLgiGgOmrX9at/a2bv8o/xSUWONDv+OSJQB2az+PBPlRr9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797146136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u5MU5c/Og5CBUOfM27wV8MnT4iyaLvqQfxZtZiA1Uvo=;
	b=Ble0jG8x5idvF6GToddd4+GNVcjFaOb7SEUCZS7Y60Lyll1Kb5EUA4OINhaUbhaAmC//
	 1ZFLO/rsqFaU9k3UG3YIakKlAyXeLYUG34qc2/jdjGNF0T35qUsIGFy9K0FJZNN00P3Yz
	 YpjmJRFP1/QGPdJd87dNNYTd1FSqnXXcrpgRO1fn9cphFRLqFCHOxvBIxeFGyBWt0Ru51
	 9nEEydLUHhemFaY77AYQ9eaUM+uD0DYI+dLik1E1CDuLMKYhJiC+jqjdUP6WdahoDojS0
	 Tupoq0RTkKghc9P+t3Z3j+PFtyOuvOd4LoZpFnjnjpPXyodx7b5+cyuLtL3/MUXzncA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DRYpvqQ2;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4E93606A31D
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 07:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4E93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=DRYpvqQ2
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCJ0WAV817367;
	Sun, 13 Dec 2026 07:15:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=u5MU5c
	/Og5CBUOfM27wV8MnT4iyaLvqQfxZtZiA1Uvo=; b=DRYpvqQ2ueLrSZBZCjOyyO
	u3kyh45xemaNUdx4OVfFt3hKj+criP2uIsqlrK1GLL8tsoQaLOgOitplAQhOiJGX
	BiTB53zDBd/WaISKIPjYxIQGRpyTfNYXTOqtb47cmNclzKhMjeCSTSl8loK8bxWG
	IJc/fvHL17TkdssuJCmq6z0fv2JcwfMlMqb48XT7bd8D5rhad2QG7qeLfz2maj31
	LK6x19p5q1ZzPPPYdHA9AY85Hmykj218UASEF3URTb8wIo5jGhzEDROD3DL+NcKR
	VJm7pIDlZwEbqfMGTW1zv4mtaLPHyVMcaCr8C2kTv0xnCzWZtehXrburem64tq4A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygm462t-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 07:15:11 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD3FR5Z3004815;
	Sun, 13 Dec 2026 07:15:10 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9y8fqw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 07:15:10 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BD7F9eO46268900
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 13 Dec 2026 07:15:10 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D498858051;
	Sun, 13 Dec 2026 07:15:09 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6EB285805C;
	Sun, 13 Dec 2026 07:15:06 +0000 (GMT)
Received: from [9.61.91.65] (unknown [9.61.91.65])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 13 Dec 2026 07:15:06 +0000 (GMT)
Message-ID: <95edf2a6-d7a8-41ef-88a1-ebe60df2a9d2@linux.ibm.com>
Date: Sun, 13 Dec 2026 12:45:04 +0530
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
Subject: Re: [PATCH v3 0/4] block: remove RCU protection and add context
 annotation
To: Jens Axboe <axboe@kernel.dk>, bvanassche@acm.org, hch@lst.de,
        kbusch@kernel.org, hare@kernel.org, mt4022@columbia.edu,
        mkhalfella@purestorage.com, josef@toxicpanda.com,
        tom.leiming@gmail.com, gjoyce@linux.ibm.com
Cc: linux-block@vger.kernel.org
References: <20261208072646.3132859-6-nilay@linux.ibm.com>
 <6b7edf2f-215e-4090-9ece-0b6eb5c28d76@kernel.dk>
 <bf57e6c6-6a04-4b5f-b5c5-fab9fb34faf6@linux.ibm.com>
 <87cd7c16-8c55-4289-baaf-bf9327ec8802@kernel.dk>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <87cd7c16-8c55-4289-baaf-bf9327ec8802@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Authority-Analysis: v=2.4 cv=etlKXYpX c=1 sm=1 tr=0 ts=6b1e4600 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=haqF_znES5fzLj-S9hcA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: w1gGKgv4Mpxg4I5wrZKJiGNfG1QfaMjy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAyNyBTYWx0ZWRfXxr/20LU+tycU
 p4CVkdDXySqgv4Pa7ZBnA4ibJjbspQ+PE4sxtNVWIkKE0T69sWrSl/jkf8AEpV7GHo/Jc9tsF6X
 gsDXCcH97enTgicDFEuZFQzl0WzrOTc=
X-Proofpoint-GUID: GsZg6aPFYepWEgXJy-guI5GWJuRX-3Sh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAyNyBTYWx0ZWRfX6PD5Ioa5zVVI
 VIBNRzDi4po8+uw/UvdDOztoXyE/bKlmY1v6sWn2z5PrMRrGVCLT4KmCgFPrMYp+2g4JvLuOPNC
 6smWV0a0IkSavaTm2yzal8JYUDkyhvlQFbXpvp6Gg8Wua59FnEEuPVk8pokYvPcwwixkANT2BTi
 P2v4vJWzbn8cVGssbjKK24baE8PXyi4i0jL3m2MATsKqXuZM/j+lBwfn/GqQvNG0U1cpA97fFIa
 eBSpP+Byzc5aAeTMQi35bNyTiKHyunGUgnoHCEtChFieLw8+cFTOSMQ9Y8POXveNXWfa1iNhl9X
 wo5ogSg6bkW9uyM5cVAhRemd0Nv2fFciEf3qU90BEfgn8YmdisY6HMUQdqPH8OCA4Bt0n/ZM3yP
 Cc1/T4zXquvTw2hHYIy2VsXpwwFfH9Rs0P1X+i9Qy3wcI/r60mmmWThl/mNgmK/Dfe2OD137jn0
 g9DKtnPxy5XA8O5zZPg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 phishscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130027

On 12/12/26 9:45 PM, Jens Axboe wrote:
> On 12/12/26 6:39 AM, Nilay Shroff wrote:
>> Hi Jens,
>>
>> On 12/12/26 2:50 AM, Jens Axboe wrote:
>>> On 12/8/26 12:26 AM, Nilay Shroff wrote:
>>>> Hi,
>>>>
>>>> This series removes RCU protection for set->tag_list, as access to
>>>> the list is now serialized using set->quiesce_lock. Both list
>>>> traversal and modification are protected by the appropriate locks,
>>>> making RCU protection unnecessary.
>>>>
>>>> The series also removes the unused blk_mq_free_sched_res_batch()
>>>> function and its declaration.
>>>>
>>>> Third patch in the series adds context annotations to struct
>>>> blk_mq_tag_set and relevant functions to document the locking
>>>> requirements for set->tag_list and set->quiesce_depth.
>>>>
>>>> And the last patch then address locking requirements for the
>>>> set->update_nr_hwq_lock.
>>>
>>> Doesn't apply to for-7.5/block, please respin.
>>>
>>
>> The series depends on commit 495f22c5a99a ("blk-mq: take quiesce_lock
>> when removing a queue from the tag set"), which is already in mainline
>> but isn't yet present in for-7.5/block. Could you let me know if you plan
>> to rebase for-7.5/block on the latest mainline soon? I'll respin the
>> series on top of the updated branch once that is available.
> 
> We're basically a week away from release, I'm not rebasing the tree at
> this point. And I have various merges from pull requests too. I can put
> it in a for-7.5/block-post branch that I will just rebase when Linus has
> pulled the main branch, and then send it later in the release.
> 
> Rebasing is something that can happen earlier in the series, eg
> for-7.5/block is based on -rc2, but it's beneficial to rebase on -rc3
> and I haven't done any merges from other people yet. Definitely not now.
> 

Sounds good, thanks Jens!

--Nilay

