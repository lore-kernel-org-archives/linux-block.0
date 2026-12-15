Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358179;
	b=gOyIY1VWED/azIqu4eOYw1fgMFM+tiL9YtT06ns4lzfA95zLCCKmReKJJUwqjjAA5iBo
	 SwtzOZ1UTrMOixhqHIJvLxmh4W1l0EGhgYlubkJaq+0MJimkrk/GYyNR9cK8MKDq9/1xF
	 YU0uaFZhfK9hwYlA+mxLrgHsd0jPDOIEHEoylI2TImSMWMvIrD4in6sbLceYDpy4/bfqV
	 a2xUEZM/1HXHzs/0r1nh26SIhwsWmXgQrmEhBkgY4H4Z1i8LrXVAuGuSoJL54zgMzyu5B
	 V/FCsUVRC8vZaHVZ2O0hIMv36iPabsMk1dZSFtlqZZjiMhpMLRt5o6QyxEIkO0pMVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iijPgKzU+ysXSYp+1VcaD4TkZoUymk78ll5VyPHuEvU=;
	b=4Xcnfd/8d0KFNRNR98Sj+KkHWQDzKY+a6OF1+vaUa9zW9SnGjhe7Y7lU/OsFzjRAYVLR
	 POwMbnqXvIGvLsN3wk5grSXBBgIK5NK6GHi7JkPF5ERkSqNPFsBwffNAPdH54itryNBDf
	 /nu4TNsPKIMo0TdBEANZ7P9Mu5BQWU2jxismolVx3Bz3H+53acLog3DdEOWJ6UJItUv/u
	 Q8sZme20I7H/0i57J7+7+wEK3X6y6ovTHcH7ICN160hBCC5/cVlgDnhkD7UCf7IsO5XWF
	 r40DKgD6cV+zuKNmHJTNapL9pwzPAOX5GpTtwm5zhbTlnQU8eoEdrmg6Wcn5BJ8r+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=wTtKd4Sn;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E5D606A31F;
	Tue, 15 Dec 2026 18:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=wTtKd4Sn
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jplSK6Y21z1XMYJp;
	Tue, 15 Dec 2026 18:09:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797358176; x=1799950177; bh=iijPgKzU+ysXSYp+1VcaD4Tk
	ZoUymk78ll5VyPHuEvU=; b=wTtKd4SnJYsFTZk68/9wh0A1BS1QU9Hd81RHA0Ae
	CgZvSQbbjjzb+8fBAf4dMDhKjZl1azYZh+LiPbWdA5JO/CiNQVJncGvPkZxiZnum
	59KMQX3Q6LFs6EVHhqtZgUH3gsmcMKGv2dRcScj71CQD0BMh0tPUeKYkYrXOYreR
	KTikQOPyjSR685yBWgG7JvVI8zaqTf/40WVhN30ErougFIs5XMkVawlHu+OqLRO4
	vjOKSAHBys/37Ew3/t74/nPyE3Fn5zt2SDT7HfpPB8ByOoCSjGWAdZLm9fJa6FRE
	2hgIEX981l7QZhfW1RoYzU03tWkotgz8x4dOt/pEidfQTg==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id XQB8JMUa3Dfc; Tue, 15 Dec 2026 18:09:36 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:e96a:9afb:b8db:9c4a] (unknown [104.135.182.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jplSJ2V3rz1XM6JF;
	Tue, 15 Dec 2026 18:09:36 +0000 (UTC)
Message-ID: <42d03a12-1d75-44df-8a02-1e8554d819c6@acm.org>
Date: Tue, 15 Dec 2026 10:09:35 -0800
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
Subject: Re: [PATCH] block: partitions: avoid overflow in the end-of-disk
 check
To: shao.mingyin@zte.com.cn, axboe@kernel.dk, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
References: <20261215184644721-Buy_p__uAu63yawS9PKP@zte.com.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261215184644721-Buy_p__uAu63yawS9PKP@zte.com.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/15/26 2:46 AM, shao.mingyin@zte.com.cn wrote:
> diff --git a/block/partitions/core.c b/block/partitions/core.c
> index b5c59b79ca7c..ab9aa8da3b03 100644
> --- a/block/partitions/core.c
> +++ b/block/partitions/core.c
> @@ -547,7 +547,7 @@ static bool blk_add_partition(struct gendisk *disk,
>   		return true;
>   	}
>   
> -	if (from + size > get_capacity(disk)) {
> +	if (size > get_capacity(disk) - from) {
>   		printk(KERN_WARNING
>   		       "%s: p%d size %llu extends beyond EOD, ",
>   		       disk->disk_name, p, (unsigned long long) size);

Since this code is modified, how about caching the get_capacity(disk)
result instead of calling get_capacity(disk) twice? Caching the
get_capacity(disk) result will add protection for concurrent disk
capacity changes.

Thanks,

Bart.
