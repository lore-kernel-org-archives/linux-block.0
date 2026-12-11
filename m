Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013733;
	b=qEqHUgHiAs+QUSiAxzbLygHKhPns5MQdAtZRGBxFbAIfdRm7z8z6lnJu+1f22m3Gw9VT
	 LCZJ6Ik7eseLVoea3flqWwYhA0lvpsullVK82kivq6AStbCsN1/dlAJaFJTVWy7naEWft
	 ezSe4ykVWxpyYuqYpZZuHHooDibChg4Fuvb/xW6TvHhu8efHS5a45YTs4Zxv3wGtkyFQv
	 cRX2HDPstFTaeKbWCwFtaZBQ37H0squlKu9iRxqpArg/7BgSmrBOY3BnIqv02to6tU+MJ
	 abWBVg83sb6lMIEFaaY38EBNSzW1lcNRTYWjIinos5Is6WNZmhMiVJ+VFWrv0LEkKnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0i46gWzKiUVRSUltJz7adz5HzCeQ9n9QqixyS4VsD8o=;
	b=W6ra0fh8FIr6Kag6owX1UnlLrEaDRyFxirlh5mDUUKImWxh6tJ+BsODn+8L8YT9mGqmm
	 wNACUZt8jImvYAxmWVllbyZwnbVLTMW0bIpQvRBEOCFHwYnUq4ZAZ1lR9N5nMu1Byza+O
	 Kxwjb8OoR3G4L7pT6gUEfrxYlEQX4qmzCQz/WV/E9t0Zjk0ROxGFt4aJ1BXoUgGjgl8JK
	 q3XnITqyxHrt67DyKgqre385s5rcMkf9SC9C0fHDftY4BSmiJ/chFq2GMacMD8eOrbkky
	 ObToZ3JYhoCtWWMV80A4T8U24LmRRjxjgJIhIBtGUtfJzwKVL0kc+zD4nc0dGDdrkTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UMXqVGn5;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D77606A31D
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 18:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UMXqVGn5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so784609a91.3
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 10:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797013731; x=1797618531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0i46gWzKiUVRSUltJz7adz5HzCeQ9n9QqixyS4VsD8o=;
        b=UMXqVGn55rgX1oYBHUPXZ2A8fk5CxSuAtBwng3NvSDhcSn2V53eAFCqj6aWTpKlFWN
         lV74/vNiK5oq2x/MVOIcurqvkmW5xdGjLsdZXzRzIFtSLPx/E4nSGfAON8wIHyNMmrb1
         05JkeLyfQVyfU5yIIDmPxTHLSGK3kagLQMusRDCXhwr5YlppLu7Lj8ajFyVc64cVzeS/
         35/Rfc4mRJQoAw/YZW1GEIwLjVz3YwecmHJ+deOblPmUOqU7LUyZe+lCaSEaedFUEmBN
         rgILpBqfrrGlrVU2KtKqjYPbxmGiVT7gXOTAF2PaAm/oMsT3qmTcT6p6uUqH6NEiQwwD
         tdOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013731; x=1797618531;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0i46gWzKiUVRSUltJz7adz5HzCeQ9n9QqixyS4VsD8o=;
        b=JqjwBqpUI+YiCooCAHHPIOLd28gMAZWrWFeXFNfrYmtq/S2K1tWBrdTflQYHVq5heD
         zLuXiAH8n4o1R6gV6obIPPIf2eDAK6tNuZyJb+Nxc01GUyNEXz+t+bujR0mOZMNmncIr
         ss6dktTh04qRCLeG76JiBMkWp8zyZSXp9LCnDvFg4U1iPvQcczWGpSfP4jxEvEdHl0R4
         GXfTn7ClksPTPiZXJ3rL1foOf6AR4SIgGt0ZgKy7aAMUgJcFLq/pw+iRsnzPggjy2Mqm
         c9b0NGQMPHh7W/ELIlHS/UwqobuvzN5QWHA2j4kif0Gt8AUgyslYylLKrcYjG+4jYCdh
         Zqog==
X-Forwarded-Encrypted: i=1; AL+hErEWmJ6Li4PIrLCJiXmtPgwXPe2YmprWJ+7JCO0R2ArkYb95VW/GRRde96EtUEQYQKJ3OgT77rnncg2Jrg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFMEsxKgLuHUq95SE2WUIDZxnV2nBqz2Gva17IlBg0Px3/P8sI2
	Hy2ED1xgAwoeFHr8yL3lJqKaZrVX5PaDmrspHi58qBCX245MVAcy3gcUemS7EreXlqI=
X-Gm-Gg: AZFdTZdu0UIbqpVl7hweoPrvxhvnXZWveKBKnkxJAjepI75DanMH6T9qrumy9x/d/Z7
	Q2w2aDfUHkqfD+6M57EMhHe1hUB7/IVbe55ZO7WAO3mKHYuZLR26cFkU0x/nUKR5bdGfMsxBA1t
	aeQJ4TMilh2sPWkpTRLXMTk8gPQEbfSo8wacNfv7A2ZjomPvwmYoTgreRczo6qMyUQocxcflQKb
	NmjgCDpqNC4iEGmp81Y/U6R5ppPdy2uFJf1qMW9O9fdwKDbE45/c7Ix8USP/JN+HCucRLsDiGyZ
	uaw+slaFaBgMjpDicgzEpM1L7vJoVxH6RHHfgmDMdZbND0RTNoUBfxwM4XHwjEiet9B9nlCI+ci
	79aBktbk2of7ZuxFPMPR6vD1TFbSDjOfHvhKUScOI1Ji3j0wiJpGN8WD/stwdNej14o6boZusGg
	XHTn8UXfAx6xHSQjN0HxNwS5mGFGwvj1pUDlCg2s1YtFuBcSp4ZJm2UmSvcgXKCkPUYtglfPg6l
	U/PMEA13p4+qB26IzkK32pM7B7SjsgEiEGRztrZ9rruELiPIT2eeic9g17q9HuzmI3Bz/7z8yXg
	vZ9yIaT6ABUC9D4iczOIpqkSMztDfxsE1HXid7i4dMrcQkvsYPwo43Sc1O7r139fvtdyoLPRbf2
	ty7kPuQNirnRh+s+NkFPcAUiy9lH3Y0xnXtMLid9eFReGtrbu
X-Received: by 2002:a17:90b:6ce:b0:3b4:c66d:2633 with SMTP id 98e67ed59e1d1-3b8ba81bba3mr3101481a91.62.1797013731499;
        Fri, 11 Dec 2026 10:28:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm2998167a91.0.2026.12.11.10.28.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:28:51 -0800 (PST)
Message-ID: <1a109b2a-e5d0-45a2-bb9c-d8afde33b9c5@kernel.dk>
Date: Fri, 11 Dec 2026 11:28:50 -0700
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
Subject: Re: [PATCH v2] block: release freeze lockdep maps before the freeze
 state can change
To: Brahmajit Das <listout@listout.xyz>
Cc: bvanassche@acm.org, ming.lei@redhat.com, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 syzbot+0c1cc7a4dd90af186bc8@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <1f56fb2e-345f-4cc6-beaa-c78eeebfbb93@acm.org>
 <20261211082547.447493-1-listout@listout.xyz>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261211082547.447493-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Not sure what this is against as your patch doesn't say, but in any
case, it doesn't apply to for-7.5/block.

-- 
Jens Axboe
