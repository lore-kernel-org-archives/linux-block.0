Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797010778;
	b=UU7ZIlxLN+iOTco3mQZg9gaRfhpbeyc+LiCCCjhDnGBblDP6VM2UC93wkGrWph+2tpFE
	 yzOL2W3cMaFqgI+G1cRI0dgbeM/8MQgBVwsYL51MKgiNoU9hGvotkxKComDQUGyjRLOaw
	 7i85fa4Us7ACxTrtmyg0Zxv/sUO7UI1pRczkCxHeIsOMvhjFJLlto9x3uCOxKroMHZp0M
	 +LU4cTfDAv07BfC/q2j3EfVG2tAqa4irb+ndI6F9IDZa1c3jQsfy7VlJEm7LwUTt006/6
	 la6+QFHGocZxmaTSCDY/y0DkChDujnJ7PXP8KWts6QZZG2xLKTeb1NAFaV72oQwQ1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797010778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=An2jpLze+uSbiDpJ4FMvpQbZONUprYdCyEKwr+MZGZ4=;
	b=ErJL4/mbVcJ0Tl5h55CCzrxCs4MIsFexTS/T9q1WmYG4o4D2Ck/LorXQtEe7lTJkhEt3
	 wDBc8IWDXcp7nJOIQ6WvEbDb9XJiyCvv8lPnFasjUeQwVgHi0rPHJAMwVeAHrLmVaT8WT
	 c38fY5i+0HGTs/vNndrvBQwKbK1c4Cknb+1vrGyhKlFz6e/bfDzqYszRW8no79DQ+A502
	 pkKK/siurQ+aG9ekiMytHUbTs4zilwZmKRX+HRRM6GklGaxv89SVXoze/Yd7qMdUbgCRj
	 OTpd6BuVPLfQNEeezAM3E/wSgWUvDqePHO63WHYTeXWHx8k5cFhJKK/wGs0KoJkYTUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=IO9he+I2;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3C35606A31A
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 17:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3C35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=IO9he+I2
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jmGzX6qDtzlfhPS;
	Fri, 11 Dec 2026 17:39:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797010775; x=1799602776; bh=An2jpLze+uSbiDpJ4FMvpQbZ
	ONUprYdCyEKwr+MZGZ4=; b=IO9he+I2HNvdvTgPwtfNYredgGxvTsxi13jC+gd3
	Snc8UxnIutR7PKQyJ/MdweAh0bkOygJ5Ng6u8Oz3rJt72Kw2cIdxpH23A0DX+pvy
	EZ9aK5arnqK5gqDtsqH+myii2tcm7TnBfG4rsKL+6oBymSC8vxajJ9cWoNrmkOIr
	EDgb4UX/7w6h/ExNIJXiyXsbMAGt9lM6vWdMBQk0oPnobo/wZ35w2xhzSdwP3EZM
	Gpqe3RJLAXUCeGOuCPOX5PMk8Hhl3/vnwmSZDw+xMRMHzPsn6HnYQ35eQMAXseAP
	3Qv8O9XEKRQwxdCl/6lDiUZIxApha0mhZ6BRSlZlNUI+qA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id VN9i2gmywSnD; Fri, 11 Dec 2026 17:39:35 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:84ef:7533:5981:7d5] (unknown [104.135.182.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jmGzW00bgzlfcrq;
	Fri, 11 Dec 2026 17:39:34 +0000 (UTC)
Message-ID: <a8e2f708-77e6-4d0f-b75f-b8ec56ebd3ca@acm.org>
Date: Fri, 11 Dec 2026 09:39:33 -0800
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
Subject: Re: [PATCH v4] loop: retry short writes
To: Ville Baillie <ville@vmb-tech.com>, "axboe@kernel.dk" <axboe@kernel.dk>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>,
 "hch@infradead.org" <hch@infradead.org>,
 "christian@brauner.io" <christian@brauner.io>
References: <20261209092903.806836-1-ville@vmb-tech.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261209092903.806836-1-ville@vmb-tech.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 1:29 AM, Ville Baillie wrote:
> When writing to its backing file, the loop driver does not correctly
> handle short writes. If the backing file writes fewer bytes than
> requested, loop can incorrectly complete the entire block request
> successfully, resulting in silent data loss.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
