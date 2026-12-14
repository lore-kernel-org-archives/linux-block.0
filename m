Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267433;
	b=jdW7+hF4hL3QfoSF0aYTpeAEWUgPJY2kfK2/qXIFR2OWMLifC5hY7bUALbaLo3MJwHcx
	 /vgi7fR4lzQBXrMTbx3yPN1yqc8lPW1aTdgLUMKneJoJkkxTuObavfaM4p+NYFT3s15ho
	 WEZwKBK2NH3Db3wDEGT5MwJAtgJsEx2KDeBlKa397a4VRh0QIFeZkQZxxTQ79vm4FQk8N
	 yNLw1uXo/pNKfvMcJAKYkYT5rddR9rODmsTuP6YmyOdtjEVKg5YHr8OTe+OHH6ED8OGe/
	 A2U9KfoGRO6fUUNR4wcVmhgEtjAj8qWOS/oMSl2VwkVllbvCnu2Xmp1MAdDUfgTUKSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=IRDVgrSSqUDYKMiptIFoxGRpCUrvGWIQl5JN7EiqixA=;
	b=1Db8lshbdG8AjKPElcobZkX5Rg1jCmM+eesjlNcRkSxpQzjSV+QaK/ZusYMCtRjyIBcy
	 WJZkyIWErQMo8gt1hLO4NsR04DEwifVXmR1XqmXD3KbzVIhGlJqoxBCq4UM4YT55w7nu+
	 smKf2aUfJP59TN9FOTYR9JW6MFnAhg2ac2cM1vRhng5GfPfvYxc0B3KSymIgsnnbqfd4e
	 5R1L+K8a1PgrEJIXgQ+yS/iZPXlZTRQDibjMpj4se4f3ETe75x/plc/wD7DEOyPmIUcHo
	 FE+b7S3s9Xn28IyDiBAug5RsxPNwAjrGDyhwxnRniuYmHP2bryXKfdAvfP7MuUAS40g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=lvht2by2;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21828606A32D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 16:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21828606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=lvht2by2
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jp5vD47mYzlfvpq;
	Mon, 14 Dec 2026 16:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797267431; x=1799859432; bh=IRDVgrSSqUDYKMiptIFoxGRp
	CUrvGWIQl5JN7EiqixA=; b=lvht2by2l7IMAYqZ6MNpsZ82NgYtigRQFbqv2OCG
	EhUPrW8TOZ7RKgOWwabt8EYu2jj8kCX6eoytPcKUH17eWIVqcehoYsd3hSH0AioR
	WjHeKtRme4IpBMUV0VtNXlY54crm0IPB4TWg+8bgaNEyTF/rzLHaG1c/dsWqB3n8
	Kb8YDTFFBTgzHvVNysQXulK7VTbpORbmu9LlqfLtZaYLicadfvao2Fm//W0IL6th
	Fik+RiZwVdbp3/n/9Sr1eDLc9q1TNQrppz7RKVJd/tIGNM3JHC+LFBxxtEMN9QoG
	Y3UlJ4a1dgPM7Vto/KcjMUxJh7VxlK6sBWyT80noONlDmw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id W2YhLZl83llm; Mon, 14 Dec 2026 16:57:11 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jp5vB6RbvzlfvpW;
	Mon, 14 Dec 2026 16:57:10 +0000 (UTC)
Message-ID: <fc29b2e4-b515-4b4e-9dee-1c38e39f830d@acm.org>
Date: Mon, 14 Dec 2026 08:57:10 -0800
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
Subject: Re: [PATCH 2/2] block: allow injecting flush errors
To: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-block@vger.kernel.org
References: <20261214142111.405613-1-hch@lst.de>
 <20261214142111.405613-3-hch@lst.de>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261214142111.405613-3-hch@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 6:20 AM, Christoph Hellwig wrote:
>   	if (status != BLK_STS_OK) {
> -		blk_error_inject_fail(bio, status);
> +		blk_error_inject_fail(bio, bio_op(bio), status);


Will passing bio_op(bio) here cause "WRITE" to be logged instead of
"FLUSH" when a FLUSH rule combines delay_us with a status error?

> +	switch (op) {
> +	case REQ_OP_WRITE:
> +		if (bio->bi_opf & REQ_PREFLUSH) {
> +			op = REQ_OP_FLUSH;
> +			start = 0;
> +			end = (sector_t)-1;
> +		}
> +		break;
Should a bio_sectors(bio) == 0 test be added? Non-empty writes with
REQ_PREFLUSH are processed as REQ_OP_FLUSH with start = 0 and end = -1.
Does this contradict the comment above the switch statement and prevent 
op=WRITE rules from matching?

Thanks,

Bart.
