Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224320;
	b=oGT7oWnGhav5QFpqslbcty69DT/9tTkk9pg3/mq6baSFVIrVT8HUqnjt1s8pttv9DJ2v
	 d4JEzitMFrgYkLhiWhNmivc9QVOCZCvnoXuKtR0g8EUcZhe+0RUqOWz4fQ02eyQWhCkxe
	 eoHUdnp074wI4mcJsad5BzQquQEKVFt9jeqpBpOCihI0LaygG38wfKp6wMbKzshG7/u+U
	 SnRVFBwnLii5GtsyE4awVgOBANAl4S7acR0410KzGRG9NDAViVHCLAsGHMc3E2Ti0QHhP
	 xm/O3g5VbrI4UcaGQxf7GcYEn7grjutMNIblQzzjVx5DPaa5s5hNbEB48vwYRu0q7HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224320;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=DPN1boWU2wR9Jglc9V/RP+xQE+am0wQpTGOGzZlkbdM=;
	b=KsPtgQR0X2iO+bPzSl6bfpWdCINYK6IXj/5rUEOkbFL5OVgrF2iWDueKLbKlx+0lt73T
	 XO+d8VcFJQ2nqHij82/qiSviZ1zKF8S0BPIswpyU054P2fWQwhAvZntL5HrE6OGwWyYXW
	 KQJWxeohZw4zoewscCiVQ6H+QGZUCrVXeNMPUJel5Yh7ahGLyy9RBJYRiyxYS+sKdc1es
	 ygKepfNcZgTBILDTVlqBCqA3wPmta+FJ/WH0ss4O3TDPhtit4zl0YrrW0ReVYKdekiAwU
	 3JnzRMbyX/Q87diKYfNLaV6TvdFUu2hbyjaZY1O31sOExBCt0NqiBrwC5GMis9O02ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=plV7wYp0;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EADDC606A322
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 15:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EADDC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=plV7wYp0
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfh7M3R3rzlfvpw;
	Wed,  2 Dec 2026 15:11:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796224318; x=1798816319; bh=DPN1boWU2wR9Jglc9V/RP+xQ
	E+am0wQpTGOGzZlkbdM=; b=plV7wYp0bMq9DeL37o7NwGilTQ2VAOm94wPLJH3I
	sub3vViYYjT3Ibdh9YOzvvX5dn963M+4fMOJ0DOmtsqnVdVrt0tVAJA0zyC52zH+
	kAcohPCg7WPzoiPPJ2iXxL7wfk5Gtlfao2rQsAxCETT4DoWW9O2l9uCI04GBAneH
	hCgtNMdWxNW142PcLaAeUBYYGrixxfTQFVLlOLIsM+NRVqQtIGx01qiHbBpw96iS
	FARQTxMk9fEusXtot0OzXzhleVaTOzODXFai2yBpvxib7CDfEMk6d994gWRwu0Zj
	5sOQ07ftJc8QnLLJ/gUOUT1EVFM422RFTalUbwVrBq4Imw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id jKM0rDyaaAQY; Wed,  2 Dec 2026 15:11:58 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfh7K74kpzlfvpq;
	Wed,  2 Dec 2026 15:11:57 +0000 (UTC)
Message-ID: <953c6ec5-c0fa-462a-bc29-dcbb35107e9a@acm.org>
Date: Wed, 2 Dec 2026 07:11:56 -0800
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
Subject: Re: [PATCH v2 0/3] mtip32xx: fix surprise removal handling
To: Christoph Hellwig <hch@infradead.org>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
References: <cover.1796147092.git.bvanassche@acm.org>
 <aw-6RN0LtEHuZtIb@infradead.org>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <aw-6RN0LtEHuZtIb@infradead.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 10:27 PM, Christoph Hellwig wrote:
> On Tue, Dec 01, 2026 at 09:56:08AM -0800, Bart Van Assche wrote:
>> Compile-tested only (x86_64, LLVM=1 W=1 with CONFIG_WERROR=y).
> 
> Does anyone actually still have this hardware and cares about it?
> The driver is pretty bad, and times of all the LLM fixes it would
> be great to kill it.  Users could still use the hardware in AHCI
> mode (with a potentially big performance degradation).

+1 for removing the mtip32xx driver. I tried to ask an LLM to identify
and fix all bugs in this driver and it came up with a series of more
than hundred patches. I think this confirms what Christoph wrote,
namely that the quality of the mtip32xx driver is low.

Thanks,

Bart.


