Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111932;
	b=tWJOOeERuEc6SsOI2BamRvIephl8njkO+rESI+jdbLxOpB1wKLdUoerdpPq+Z/Z2/Gzw
	 OaNYMCsl7xjWeDXvfW/HqkZl8E4xc3rknZUF8Jx+ao2r3RlBx47AdD5AZ88QPexfEQSVL
	 GEUng+EiEat8QDio7q7YQTfVXJc6h+3e6y5OgrPUuvz+C1NPLnJRhYnLgqnypCYGT2VL4
	 Pv4WKqazFLBsJZLinS8GoOVwUUG/UWzQZ4kwnZ7fn1cz1zNODmyuiOzhcrT7u1beNPZC5
	 guznJkBiSuz4EgoBDo9A0bJUQHN55qCxvXEmeHTWC1PZ5xoBQLvec5iGzwkrmTT4eLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rioxQZvd4wnSb6TPra8vcRlgKGMtIQEk4XphOyzgWEU=;
	b=PcIHC90qxAY5T30tvNxuu4d1gHrDkLR0U26tw0QXboNPIGKZtwisFcVJ5r224NNtd2Yg
	 +ZOa83IVhEbmhd1tacvp4+4HxJyFREoBOhTlOYCTCjPgmKAlyDMYhWlja4xczyGVZl1Fx
	 EqTe++0fqPIH6KalAwB6xhrmBe2OmAtIAJtsQiz0ICVxuZyZ4IGqwZ5ctto+0y91FqmEn
	 yvlPefu6qHqiuuGSf5f1wZQ0RolIPxNSbhW3ea3XMATvniOjouPCzlHVzzjeLAAaNqoRq
	 2BFBvjjdsHtUQxxMcjzVo43f3UrlQOgK+Xu122NEE2d0odtav2o73ssZhfk1nkNtiAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XDYQXhqv;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00437606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 11:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00437606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=XDYQXhqv
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO9Uci02059440;
	Thu, 24 Dec 2026 11:32:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=rioxQZ
	vd4wnSb6TPra8vcRlgKGMtIQEk4XphOyzgWEU=; b=XDYQXhqvgjZvCdTTJTxjl3
	XJp+Nzo1kHJA3tlmT23EXExAYsXdHfJjokM4RSKQo1B9RBaYKldcHw51ufHXkKvu
	sI0M+PpuLMey/UsX6WO5YpDOt4Y/rcFNPQzIaN6RlMfGa8A+ZSsPNvJzMu8lG7yP
	2aPAzJZ94Ue13OlFGNRBrH3HAqcjEQdC7DkZ3DHxrwgsk4pyMkHu0Ji/BQrWLJ89
	ppV+Ml3+JHebxBqTQ2Ur83bDZ2QbqIGwy993nH95Yc8gHdB+Y+INjUWGiYxRiSYx
	l49XJcel68aC+qabeizyQPfsOhaiONlGyF68K6j71eKRN6WsOycWdukc9m2CBN3Q
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2uf33ut-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 11:32:01 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO94LaJ909162;
	Thu, 24 Dec 2026 11:32:01 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jqs19qa8p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Thu, 24 Dec 2026 11:32:01 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (smtpav05.dal12v.mail.ibm.com [10.241.53.104])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BOBW08d32178812
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 24 Dec 2026 11:32:00 GMT
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3B33658065;
	Thu, 24 Dec 2026 11:32:00 +0000 (GMT)
Received: from smtpav05.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 9F36658056;
	Thu, 24 Dec 2026 11:31:58 +0000 (GMT)
Received: from [9.61.143.108] (unknown [9.61.143.108])
	by smtpav05.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Thu, 24 Dec 2026 11:31:58 +0000 (GMT)
Message-ID: <b2be5374-4bf8-48dc-8cdd-852e69057f56@linux.ibm.com>
Date: Thu, 24 Dec 2026 17:01:57 +0530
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
Subject: Re: [PATCH v3] blk-mq-sched: preserve nr_requests and async_depth
 across nr_hw_queues updates
To: muness@gmail.com, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Yu Kuai <yukuai3@huawei.com>,
        Ming Lei <ming.lei@redhat.com>
References: <20261223-preserve-nr-requests-v3-1-86881bbcd926@gmail.com>
Content-Language: en-US
From: Nilay Shroff <nilay@linux.ibm.com>
In-Reply-To: <20261223-preserve-nr-requests-v3-1-86881bbcd926@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NSBTYWx0ZWRfX+GvkEArmV8Iz
 ZmmDIY9TEmDzJ81DBOTwZvVE6b81k9wnhzPT3FywygYVwtfA5xVpREaVOiU3wdkbY49kW4Osd1g
 Q+kAxPXzBK1azTYPmL6Vhm04YY/uBC32bcOfN78n7IC+ECof8hlDLVavcYs111VI74qNfQxagEn
 6tdiRBy4kAlKAF+ALiwvdeMcAdZ2/HNRjzJCNqQiYhg6XXIIeB0UeScooxAyM59+5CkqDSqe9vM
 rYbydCt0kly/e8jJ28ApjNEsQbOsnhYGUbS3KyY+UJymrKIYKZQp1w0BrT/Ae1pYKy61xYNXz1s
 7KWsQVWdUBVlQVqfKf3ywY7hf1+X4k3lp3ObpSa+zFiikCKbcSUoCA/6xfAJkoM3ozm6/aRTQ1/
 GjzLFPwPMXTu86O6gDd10o5RpZNxDPq2AnGITD4ZVFn9AmOi5BOyIF1HGtfHcBWG64RUDVIJSVm
 7wjE+wamz6XtElDl49Q==
X-Proofpoint-ORIG-GUID: 1iQBHH57Iyn-aVlUm63VXcYH0X05El4F
X-Authority-Analysis: v=2.4 cv=e6qT2qp/ c=1 sm=1 tr=0 ts=6b2d02b1 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=tKRzz6kmyftVV64lfQkA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NSBTYWx0ZWRfXxc8Nh2SDnQQC
 lIBSDBLfFZbTeRvQoDfaI9iis7i9DA6QcG0iD3FO2sKD537UQndb7sIvkGoDWKOIAdfm9/vJq2A
 8vkwgYEh7bQ5tFmxESbX0/JMYC1p5KU=
X-Proofpoint-GUID: se94vcdzclpQEpCzm6gUnXGnxazKOHvH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 suspectscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240045

On 12/23/26 9:46 PM, Muness Castle via B4 Relay wrote:
> diff --git a/block/blk-mq.c b/block/blk-mq.c
> index b33d9ddae4b9..b9223bea8fbb 100644
> --- a/block/blk-mq.c
> +++ b/block/blk-mq.c
> @@ -5227,7 +5227,7 @@ static int blk_mq_elv_switch_none(struct request_queue *q,
>   		 * taken above later.
>   		 */
>   		ctx->type = q->elevator->type;
> -		elevator_set_none(q);
> +		ctx->async_depth = elevator_set_none(q);
>   	}
>   	return 0;
>   }

Nit: The comment above blk_mq_elv_switch_none() is now stale. It mentions
that the function stores the elevator name and type in ctx, but it now
stores async_depth as well. So you may want to update it.

Otherwise, this looks good to me.

Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>

