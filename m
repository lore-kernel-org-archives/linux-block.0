Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797566653;
	b=pUtz4qU1s2jASkp1OUYPHcCkoJVyNVGBPH45JVaRBzodCeXWUm1QsC4zDs9AB8HdJZcQ
	 PpZD/z1lOexHL6lclT8CnK3MCUytutPNqhl7Swpp6NxcTGkyWMddujJbOm+jIxvPQ8BgW
	 fhM4laSpQwR4mZYynHnRWPHGz+YmCIvW/u5pz6AUZ+X9CWGOx9HX9jtXR5vVcIXMmfSP5
	 JIdHRWupIjtOMz4s2v1BBkfDaYtfhTnTi5qjn4/PUqLvjfHuZpzbl4m5BMAZS0kdedI0C
	 RHQK1m55U0RhA2JI3HSNKqewbuD9cBDAHPIZmvz2WKQZGg0g1U9869BtBbINLBYNHSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797566653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rkpyQKxPN2XFfwQTpHq7MvIH9rq9psOntIpv5TsAH6U=;
	b=KLxJTFgss4A+0OFkt1UXF4TPD1b+9OTltjBuAdd/AHBJqhLFHhUgEsPVzDy1KE+v/SZw
	 g6hBTf+csFZVlg5MWN4hVUeiWJcZoUDaBD6/AYS2jJtPaPj+V/WElTVe55cPvuDlUGa4n
	 smbFHgVCIgvn5OE0Tg5aP3Yu8GxOkmxR4BWNNUpnCaRTqBE1vtFmaPa8LcgP0Yqt8Hj2J
	 bGpyjnFOivHPEqRsDdLNLDek0SMpaxumxUdxNxRY191o2jP+YjD6+awajWPFeNmy22VPf
	 nX8aTqpANSSQdKoiIlfNd2P0TkEO5MAT0fvJXBrfXVJKq4PP3hUreAsdHdgsKVpwcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GpDNA17K;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC892606A31D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 04:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC892606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GpDNA17K
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-389abda70cbso2126435eec.0
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 20:04:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797566651; x=1798171451; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rkpyQKxPN2XFfwQTpHq7MvIH9rq9psOntIpv5TsAH6U=;
        b=GpDNA17KLxlJyx+qlfnsCsToUwOkZyJ9bvz24po/x2cTAlbC1B5llse5krXvqNQFGJ
         v7wGj7Ye8IFRMbZ5Xl0k4AJu6NLGjiWGbeM0sNj43nQ+ljcE1Z0hoblJSqZKVQjZDN/g
         asWQ0PeX7gSPgjk47Lrp1q9gEYqS5s/0Hp7EL9+6OKHdrThkqP2aJPSyV+HTYLIv6iO2
         b/w+TUlek22XFmkDPN8VR2Me6ftemyWWLa/iDBkvFsJSB73HfOoisZ9u2yV3KPffHSrL
         2jO9pPEwMRjrCBaeeBOxTQicBInyvQrIi7PmLzthr5DJXnFiVsdwPu9aIaZDF8z6Zez5
         8NlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797566651; x=1798171451;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkpyQKxPN2XFfwQTpHq7MvIH9rq9psOntIpv5TsAH6U=;
        b=KCe6jp6xcEF3EbOFNIrrjZB3qgK99C5OYfKAuyuSP9QSWVgaFlCANjjMAWNTI5xK4+
         nBNVHg4y2ne1rip00q2qvplXirOeEolajtUe5ZP9GWsO7Pc3ad1BszkOevB2sheWlRjZ
         yV2qUmz/Emx45nIr/Sxrj9sb/0hsS2/ah+/vMkP94Jyy+BShHA2RKmwAa9TVzjFsvlmI
         ygoRMCWFKC9j9RJhRxFL3WFYsrPA5l7L8gvc5M+Mvigl9bPcz6oCr4ijaUqG2cgQTOH/
         Fi1ZykaKETYM9p3dHWkP1FZFQXutCjxpp+sQn8VdnJ5dWAj6H0e/OZibFQsucMFE2Fce
         gRng==
X-Forwarded-Encrypted: i=1; AL+hErHj5kyDqGig55zSxVJDSMlOkjMZ+nCXKqNrGCU5X4P2dqfesYJ7s+AehOuzkoPdc2HxGj62XvxFDx/kug==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1iVnHwQVHbWb7NwTD0upxAQdO2laqM5guh0LaOQ4IB4mz0YGF
	5Lp0x7TzCk4swmTLWjMJFzCYuyiOWCkdwGZV6Qmlc/oF9h4HngqAhoTG9a9vFDUMVziWrSSDdVl
	cT8CbCvI=
X-Gm-Gg: AZFdTZcppoH5bv8+AxKKzElqgnm6UCkco9cqiDJQ8IkHn+nQE9t/QggyhEYvfgCh7MW
	6UATofAm+4CoKNdgjBmZt5xyfzmX0lm/HXr6XvD5MYCCdwvAv8w/GdlKOpFSvU5fDXlta0vLSk3
	koCJiqdcO/6QBe/0GxjF1i06k5pYqGvz20H1MKn+1aW1lwqf8JpgqFrnme+1izQBCmxXsAFnP/w
	pKrLia39rb/lD3fPxGyKkDCIUQGoJkpXbKQGHG06HYS2m2LOz+QlKIIfVR9xIX4k/b+3bwHYEBe
	oiDOXxWBDqJusrhmyoR8VE17+OyppDJlIM9ntRagxdPH/6SxfJ/NLEG+WBrwQmanJAmo6wUCybc
	Op2xsRQzZhQmowejR2PN0d4Y3ZG77yT2JIKiD/n2LeZH9ikqEx7M09CZiZqp7Ye11s7KsFUZAd7
	I32I0BNvDOF8uESV5Be/3k06m8SGd4YXzYWhs+ZjIRtn7/UVl6eex5Zy4sq3LIIgQfkWc8dglW9
	gUn1OJn/R2mTsSMtUnBXz0LEAkx6Ttq16qamXdo7Zq8tr66KE42FP6jJ2CpV+0q17j/H0jHyQFf
	7ktR2lAvyeK3/NTgm7ezCD/MFCeXKi8jr1/Tvf1IwrcWojStiWDTYZXG7ZPfrMxkMUoKLPBrcpG
	6R4xKb0MzeWvDuIjtDtuH1mRwxv/ZR0YApZ6K3lV88QRy7LH8mjD95L3MQyxD4Rbx94Gw8Q==
X-Received: by 2002:a05:7300:5350:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38a84dffbf3mr1092496eec.32.1797566651225;
        Thu, 17 Dec 2026 20:04:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm27723176eec.8.2026.12.17.20.04.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:04:10 -0800 (PST)
Message-ID: <e3062e94-13cd-4b2a-870c-5f6da7a2d741@kernel.dk>
Date: Thu, 17 Dec 2026 21:04:09 -0700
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
Subject: Re: [PATCH v3] blk-flush: fix a possible deadlock in the nvme timeout
 path
To: yebin <yebin@huaweicloud.com>, linux-block@vger.kernel.org
Cc: ming.lei@redhat.com, bvanassche@acm.org
References: <20261116132943.419435-1-yebin@huaweicloud.com>
 <6B248626.4080303@huaweicloud.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <6B248626.4080303@huaweicloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 6:02 PM, yebin wrote:
> Hi Jens,
> 
> Friendly ping on this patch. It has been reviewed and is ready for
> picking up when you have a chance.

What reviews, I don't see any? I do see Bart having some questions
and comments, but no response to those.

-- 
Jens Axboe

