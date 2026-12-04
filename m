Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796406397;
	b=uSbdX/BoCWT65DV5TLI3s4wzCazQxDy+SsprESgk+ufNmKdwvzly5bx2eeOeqrzl0Zpy
	 7MqRtHOrtqKkRFrDDB0yhrh3wvv5SbSf9nx2i7CyhaxpLmQIPELPS+JJ3B/UWvRE1wvL7
	 zOzuwkzH0EGBBd15y5DbfpsiBh+9mazin/DAueFvTbpGO7sEYyS+F2NXvT5RR47YnLLTG
	 xG+Mo4P4rTtFiIrA33V23fEbB3F7rxrUIUYhsXuRkJXqTWOlK9zzOfJlb2aC2E9bBmaC/
	 ZPVORwEN54pa6NHuUEBF58mQR+9qiofBppvJDPjvzaKcBVKCVHMG9SYp9KpErFuORXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796406397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GjeVPOUeZtxeEViPXICazjV5cwx1/WGzfhQNjDmSXvM=;
	b=Z6jNNUiib4QuLlCgEAjXb1kH1GTCGmskF2giPtTdi5DeJgnTt/EjjtUEfls96THNOGIO
	 gdlF5z4OY7bLLHI2zNDoFLdDztom+19Zt/3rJ02VfTDt9TnsJ91kGcSlPoLskTViRKoDv
	 0O67VYHFRzZrqNyZCcbS+K78I+XzS+5+8x+Ol0w4QOfzOpAamnqtnXkeDi2iFBAlFufwA
	 c++Dh0rDr69CBsNhYo//AIERElRf6DXd+oV/q0Y+5iIAHxjR8dA3VLaX8GNbw+oi2NbDT
	 mc2qIVgPLfhBXVHdU2oi5cH7+jsxTGxKXHIJxJxqbVtFlTilj2cfQtR7NqFobQlIcxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KTv6kBqG;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C584606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 17:46:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C584606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=KTv6kBqG
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jgzSr44Qqzlfvq7;
	Fri,  4 Dec 2026 17:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796406395; x=1798998396; bh=GjeVPOUeZtxeEViPXICazjV5
	cwx1/WGzfhQNjDmSXvM=; b=KTv6kBqGyy+4pYLs2Mk/qDFrpmI+vFXbGMjPrThx
	dT2xsmCfLRxkqQRa4IBvOevwyPeJ1qctvtfzEYXq8oBBnsBCU7AMUw3x2xar6OQr
	+kacpLbarTRWbnOlpaTFSCy7XQNpUlmGrM6GXQ+iClh4rCs1vqogSWY8bcj3t80W
	oa5JkxPZKuUAP/J+BP6TYCEgvLDFMG+3nRP+SFdPavBcyeCDAaAxQ+vLSnNXsOA+
	ZzqtkWLjvhjrmismy2U2ptzceoskXrZidIWZQ6ULPYDoq2DrODGVgynqJFhBjorA
	JbsRZnJNKSKU3WYvUzMJzUoX/J4WlzF3986/TwmTIacJLg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id yKDjN6JUY6eg; Fri,  4 Dec 2026 17:46:35 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jgzSp6Z3Xzlfvq4;
	Fri,  4 Dec 2026 17:46:34 +0000 (UTC)
Message-ID: <6be8ab39-2b58-4fb3-8a47-8530f0867a45@acm.org>
Date: Fri, 4 Dec 2026 09:46:34 -0800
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
Subject: Re: [PATCH 30/52] blk-zoned: Annotate struct blk_zone_wplug members
 with __guarded_by()
To: Damien Le Moal <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@infradead.org>,
 Nathan Chancellor <nathan@kernel.org>
References: <cover.1796261587.git.bvanassche@acm.org>
 <e000f48dd1e486d8a5d1176087cf7c8780c550ba.1796261587.git.bvanassche@acm.org>
 <3a07bc8f-5eae-4253-b2a4-7edece984b8d@kernel.org>
 <01c5ce64-3dc8-4b7f-b3f8-df55107d9545@acm.org>
 <46091c59-5f4f-4821-8b71-170a340036cc@kernel.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <46091c59-5f4f-4821-8b71-170a340036cc@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 12:01 AM, Damien Le Moal wrote:
> https://lore.kernel.org/linux-block/20261126-feat-blk-zoned-rcu-barrier-v4-2-a4ab1d2162e0@linux.dev/
> 
> But it looks like Jens has not picked up this series yet.

Hi Damien,

I will wait with reposting my blk-zoned patches until the patch 
mentioned above has been merged.

> Yes, please feel free to send the correction patch. But please split this giant
> series into manageable pieces. E.g. one series for block scheulers, one for
> zones, one for each block driver, and one for the core. That will be a lot
> easier to review and add fixes as needed.
I will split this series into smaller series (10-20 patches each) and I
will post a patch that ensures that zwplug->lock is not held by any
disk_free_zone_wplug() caller.

Thanks,

Bart.
