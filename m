Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438026;
	b=BgI+ysDsGLTJtpk+8prYE4OcKbqhUYUk+sS/ZEEfvBFxM2hVzHCigv1H+8JzVQXxNMwW
	 u4BEWWWQ5FKfAYzEtUX1jsQdL/g7ttFEQfpz5wwQ8cQsavAEEefCHA5zowxVEEk/3gq5q
	 9TLwY88lTeP33mVNikLqHGL0Dc8MRI7f/o4IEx/39S4CVSzc253VYZmAZRCiyEOUx9Z5L
	 eBpJMD6420SYxNTMHOtgsmfj9GnNNgtLXer7e+QCf/NjC7dR5sFJmnKHLlA/pmOAcI/lR
	 wdtkPkeouJ/hQm2YMb+xEk9nBXiGz2SS9K+1nHgSzFXCquxOozZfL+jVaiSYJBuXfQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438026;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mk9cUK68yxe3wU6nAEYYB6VWTNEluwNhObhknIoJiLk=;
	b=I/sIyjUThk8vuGsgobzZS2twyNWeF2ijQq0G70BNut50U+vLmzg1cR58qUqQ2jEgamno
	 Vf4TE3xttLXoid6tifN+pSWFNNhEV9aDvjsqpoJWvq1wLBdBpWCTjhggBMm9fkQjxEclH
	 9M0rZImb78oFfKtVRIAkUpJ42JlsVP80xRKqz122aajlN8lyELcXIZvb/4kWcOAvoV8ge
	 b3+ElVK25d0L9inOzzI5EUIF6gr8tckq+whtQFRw4n6SZa7m70cHrz46Asuy+vHdenZ1L
	 huXGppJNBwUlgrVKjCjq94/s5HpHvm4TAXK3NIdkVhJcg93/7gu6DT7jFB0L1lbs95g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=S9SuGSjA;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91705606A322
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 16:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91705606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=S9SuGSjA
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jqJzs0Xqbzlfdfg;
	Wed, 16 Dec 2026 16:20:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797438023; x=1800030024; bh=Mk9cUK68yxe3wU6nAEYYB6VW
	TNEluwNhObhknIoJiLk=; b=S9SuGSjADE3ifYD++cGMen/HaKPJbvueSb430j1x
	z5t7lIB9y5vlB/8J9GMYFZpkGyiekhMFmgoIWekKjKNoipuLiJEketsVSBcBJg7L
	r76yAEDz1tTZ78BgibeW4YKkvQhCzibYqA6/y860Z1hYZBKYrm+yABsmcRFXA7DZ
	WU3B0cgGF9kJwIUrjsComHCpSv+HY6Z+atAN81QxK2jIPgg/cBp2xWvZyGIv5yUD
	a1nIXBVmH/SV/Unl7yzwECvq+mpE/TXp+UqVeUAZCxdp7fbVyks9t4T/mWpwAakm
	rSAym1EQwL+Cw+3LRWq0zp7Im8DwmWrGUm6GuA12Wt3gbQ==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id ztvhyfRM-EYk; Wed, 16 Dec 2026 16:20:23 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:c127:2473:ac51:eacf] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jqJzq2SD9zlfh91;
	Wed, 16 Dec 2026 16:20:23 +0000 (UTC)
Message-ID: <99cde2da-0e54-4c45-bfc1-0e86a7f6ecdb@acm.org>
Date: Wed, 16 Dec 2026 08:20:20 -0800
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
References: <20261216130050.826558-1-hch@lst.de>
 <20261216130050.826558-2-hch@lst.de>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261216130050.826558-2-hch@lst.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 5:00 AM, Christoph Hellwig wrote:
> Zone management operations carry no data, so the sector range of their
> bio is empty and never overlaps the range of an injection rule. Errors
> can therefore not be injected for them at all.
> 
> Match these operations on the single sector they act on, and let
> REQ_OP_ZONE_RESET_ALL match any range as it acts on the whole device.
> Unlike an empty write they are identified by their operation, so no rule
> for another operation starts matching.
It seems like my comments on v1 have not yet been addressed and still
apply? See also 
https://lore.kernel.org/linux-block/8616f200-351f-424e-8512-2ac3d7912387@acm.org/

BTW, the cover letter of this series says "v2" while this is actually
the third version of this series.

Thanks,

Bart.
