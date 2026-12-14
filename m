Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266745;
	b=x09eLpiEAz5B35HJrsjCsl5J0lahQeSk8TZ+/OEq8FKzp1q6NMemMK8IQnnR+WZCI56O
	 OMmLjUwqu33CSObK86mSp4CrAGWIGm4h3+0sprKczahvSzLxR9j7TSw2vz18qpkAM/7Da
	 zHXXlZ/vTPIyNcDCJrG+xui+k55waWjvUEmPImvPOPgr4iEbVd2D9ZilwzTgQtEUnpYss
	 4/c8315cD5m4sJ6ooX/JCs7IC5xmsyaGGwRKQszobvZlTlbfkyJ9mQlNDUU2QdFfJqqWb
	 MvFXN1d6zhcZ1RLOlol6Ra6qL6uwt5dbhZC2jI49Y2zA1OdX/6gE/BHTq8NxBr6vIsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sxofIhY5knTBO2zoAUS+lkP/V1JB5t2mxM5f1hOB41g=;
	b=0MDfU7ArPsJ4ziHmI2iIfzkRlYj7+nD/L37+YgTBfuXLFg+j7TFNlcFrhc7jJrlDehHb
	 u6qgBcWQmySP+yC0T/oWuJneVdsQwTSRPdbmCUDSvjxVZ9CCmKqNOFKX5DXp/pckY1t3J
	 a+fqOXgVIEfWH6g+YPRj2UL5KxboYFBWDvIFzEaiVFSIJCqmXNXSQVjSjuK/gOw8LaNdp
	 VF0TAZddg1Y1mf4E9wuu/ys8MMFwSuGkhjlfgKCg+Sd9QYBouzIpNvjC3f3flu94JfisV
	 zjdyE3pIArGkxAH5prH2vjwBHzFVStfccC+wjjS7S4evkB3o5i42OBdlp3gdZShh7JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=VXgu2RrK;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F495606A680
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 16:45:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F495606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=VXgu2RrK
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jp5f01Vvbz1XM0nl;
	Mon, 14 Dec 2026 16:45:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797266742; x=1799858743; bh=sxofIhY5knTBO2zoAUS+lkP/
	V1JB5t2mxM5f1hOB41g=; b=VXgu2RrKIpz1ItX84gP/4w61f0yEWBFjj0GapBF4
	+rH8MZwO/20j0q72g/VFqmEWikBW2TiO7+wetvCB5At0fvDUePq0sopK1E07jKhe
	kkH1ZNYOvo7hDNLM/k0XBMbiAZAaOPxdQToVQXvfHBjw7bzRS0/LckjIh1AXNDcZ
	nbmz/DtEXMJ9WeTOPlSQuLy4qGCYsh+RgvxEHNcRS3E5M4qkZpbr9bfijSULiKJA
	y74MlwCiNWvv1p2IbU+tbS78fSCHhtFR+qVWmDED76VGOlid4f1UTnldH7MYjr26
	6iaEXBT6wkveOjymVCZFCrhJtjbcYLstQo1ezWrAdctTqQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id Oq5Ze6lrug1h; Mon, 14 Dec 2026 16:45:42 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jp5dy1KM0z1XM30n;
	Mon, 14 Dec 2026 16:45:42 +0000 (UTC)
Message-ID: <8616f200-351f-424e-8512-2ac3d7912387@acm.org>
Date: Mon, 14 Dec 2026 08:45:41 -0800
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
Subject: Re: [PATCH 1/2] block: allow injecting errors for zone management
 operations
To: Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>
Cc: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 linux-block@vger.kernel.org
References: <20261214142111.405613-1-hch@lst.de>
 <20261214142111.405613-2-hch@lst.de>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261214142111.405613-2-hch@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/14/26 6:20 AM, Christoph Hellwig wrote:
> Zone management operations carry no data, so the sector range of their
> bio is empty and never overlaps the range of an injection rule. Errors
> can therefore not be injected for them at all.

Hmm ... with the existing check

	if (bio->bi_iter.bi_sector > inj->end ||
	    bio_end_sector(bio) <= inj->start)
		continue;

a 0-sized bio actually does match whenever inj->start < bi_sector <=
inj->end (for example, a whole-device rule with start=0 on zones other
than zone 0).  It only fails to match when bi_sector <= inj->start,
which breaks zone 0, REQ_OP_ZONE_RESET_ALL (bi_sector == 0), and any
rule whose start equals the target zone's start sector.

> +	switch (bio_op(bio)) {
> +	case REQ_OP_ZONE_RESET_ALL:
> +		start = 0;
> +		end = (sector_t)-1;
> +		break;
> +	case REQ_OP_ZONE_RESET:
> +	case REQ_OP_ZONE_OPEN:
> +	case REQ_OP_ZONE_CLOSE:
> +	case REQ_OP_ZONE_FINISH:
> +		end = start + 1;
> +		break;
> +	default:
> +		break;
> +	}
Why end = start + 1 instead of end = start + 
bdev_zone_sectors(bio->bi_bdev)? A zone management operation acts on the 
whole zone, so using
bdev_zone_sectors() would let rules targeting any sector range within
that zone match, rather than only rules that include the zone's start
sector.

Thanks,

Bart.
