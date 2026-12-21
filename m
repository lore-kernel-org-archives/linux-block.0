Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815400;
	b=ReYikiHaK3PW9jD5dBIyPIEB0ByZ7ukdJOnQ+pW/rGvOPB57gYSEYIAVnW6yj6odcwgn
	 LmBmDrfUwjCPy5iPltHCAA7f+TVISqi4iHkhvtuVo21b7Lbovy4yqwy6YnxAopYniZH20
	 zR1kPX35objTFYHfIbhlMZVzIcwfalso/4Hr1iQYR7OcmoLarMDiky3dY9sQ++qDs64nL
	 5OxxLziXlXOnqQ8fH5KTKu/GbusQN8Z9wnoIx7NWAdI/BOX5A0DrVrtHvaZCDy44a//kE
	 cWIFl7wiAzXO8Abf7ZhT35xMyaYQEb97aau/L31NhMKkIwdo/FLiyN7Stx5fbKFmmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CDV56hmJ87x6PdwkLTtxvKbQMHw1TRSUOOoMOMUUoE4=;
	b=Y542k3K02H2ZRRHtLszUnQpNmksaI2KV9EMn5zy4pDxlAz2TKo7Q241t9rGWHIVf2GVR
	 tLzFiQll0CwjJWwUVxkvjnmBWf1L6OsLue/GNTe1SjmqaaRT9TT+3H1jRvczVMkJEy5zU
	 ivOw7yu0K8dQZ7jp9Y4u4b8U6YST4OpWQhIUx5DfsXTn5GjkvsXy+p9wBvk1bh8D2ds20
	 A0PRvb/jljneooLJZqTWZupbparvmtX1kb0WJITT2TcOid2zxcHAE2rqGTyAf4SgWsNT8
	 rbjj6N4RvBxo4+6E4n+CMU+0Umn/6MSYnA72c3T898vFZHN+FwkgYvIJjC35NHwTTdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ikqdw9Vf;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4B6606A31A;
	Mon, 21 Dec 2026 01:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF4B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ikqdw9Vf
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jt0Xw6dWmz1XM30r;
	Mon, 21 Dec 2026 01:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797815391; x=1800407392; bh=CDV56hmJ87x6PdwkLTtxvKbQ
	MHw1TRSUOOoMOMUUoE4=; b=ikqdw9VfmZVRZqokqmkujuNphQefJKMYRgAIGzpu
	B4u1C7Sbx4cqhTPVSqUzoLOlZunKaQnXXn+FRiY80iLCxHvJsQjvo018t8uxc1iQ
	XIoWxmxz0PgdBcVAgF+XtuKQqHJWpe/1/3ebW3/s7px1ppU2czcSXsV7dkkKW7Dc
	4f3hLFRQbNpo0fgT1EcXX5/9pPylYZAlR1Ybs5DzNXNRGPZOgFMQhBMhTsRfRyX6
	unDhzYHoB80lpqsqHYW5NxcHvypK2p06HyYYz8/i5FENge5jlpkUAIK++8BCwJgQ
	G5dZP8h8ba4QvaZqVDYIQG1r1Y4a2XG7CKyimRDx73XM6g==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id n7gylggXTbfG; Mon, 21 Dec 2026 01:09:51 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jt0Xt6yDfz1XM30h;
	Mon, 21 Dec 2026 01:09:50 +0000 (UTC)
Message-ID: <5aa19e3d-7f24-41e5-bc8b-2680e72cfc6f@acm.org>
Date: Sun, 20 Dec 2026 17:09:49 -0800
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
Subject: Re: [PATCH v2] block: handle a failed zone write in
 blk_update_request()
To: Miroslav Cimerman <mc@raidlab.org>, Jens Axboe <axboe@kernel.dk>
Cc: Damien Le Moal <dlemoal@kernel.org>, Hannes Reinecke <hare@suse.de>,
 "Martin K. Petersen" <mkp@kernel.org>, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261221001533.375825-1-mc@raidlab.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261221001533.375825-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/20/26 4:15 PM, Miroslav Cimerman wrote:
 > Subject: [PATCH v2] block: handle a failed zone write in 
blk_update_request()

Since v2 now calls blk_zone_write_plug_bio_endio() for all plugged zone
writes and from both blk_complete_request() and blk_update_request(),
please update the patch subject, e.g.:

   block: call blk_zone_write_plug_bio_endio() before bio_endio()

Otherwise this patch looks good to me.

Thanks,

Bart.
