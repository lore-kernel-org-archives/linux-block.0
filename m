Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509123;
	b=xqR6qnnGsAywM6EJAZ605Sy5nVuma1J/W8lp7MijX6pgfXEzVXhWnbu8E4avAa83V1Iz
	 Tk9lPO6HTZoQAYf3eU6tTVDiL8/Qal26t5+Vc2jaGv7lDsxG74DT02om+L+Jwg+CPeuju
	 BB4M+RhX6SfOsji7irxhHdHbCksNo5CTIGQDhR07e1iEpn48BtU3dKIhwyy2Qt0j32TjE
	 //Zh929Zqr++mKPzdk0SVALQ713x3fMLqREjgM81aMbiJpLCE1ZAD3kNn8WEOT8ddsYHQ
	 XL7OJpActCuLQYlOLMzyMcZm5stY6epYFFbS5dW6H+B9uQ8JOX5vufyXu/RKNoP4cZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=8YJ/+4E4kNyd2O02f9UFniN+YuylhmEXMKmdTONNexY=;
	b=ygcrgtTvyIOj6c8J8dFjEeo1MNVbayieVn6SsamuRYlFsmMm/lMharHgwZT/Q9gA18hX
	 Zr3IbeNefH/0Qftk8k9IMRHJUOXE+yBw+72iQozLnoQh8aVkdAGCrlPN+ALo/wtZbtOtO
	 HX0E2jEJtXV7A/al6GZx8/GMujHSD5jlk8eEbrHgdwCCIT5o1gKlQ3t2DUOjfUf8rvDZr
	 /tyLb0M4XG6vyvxwUjE+OL5TFVX8erLfCatzE9eb52qF2Nxts9o7clzLUhqhTYbgeCBjF
	 bJXrcXwLACbfdYHDL8yl62xZdjc+F2KGLiKjGiuXBUvSvXKCvlsRaAO9UcHb0m1wOlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=A37UGydb;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D79A1606A68E
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 01:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D79A1606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=A37UGydb
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38af265f23cso12847758eec.1
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 17:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798509122; x=1799113922; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8YJ/+4E4kNyd2O02f9UFniN+YuylhmEXMKmdTONNexY=;
        b=A37UGydb/RitFcqwjCejGOQQfcZE9idO8WOiBzkE/FHxy8K+biKfYq433xH3htXaxa
         YVnC5edsu02nYLI/vChxWtz8e4VTSTViK7KW/0oK00+M/ID7ympL8NXkJB4SQWoB/a0o
         FXzkTnoJGgbV/rQAkMj1zAV/AQpH8GUqBFfsU+we3YMS69MzZC9box3N80SjNynkruem
         pf/Ygj0BJ//hEIUxiZjU0TAmGP0WyZAubdhTVQWlQJ0Am+Jp0vBL5R5GHxtva1mIlciR
         uD+WvSpyiqdH/mxEXI65V6Chge8SE4RmnX4SXUmT/uxrNZKrSZZ34y0LUY38GdHlNx7t
         8xWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509122; x=1799113922;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YJ/+4E4kNyd2O02f9UFniN+YuylhmEXMKmdTONNexY=;
        b=KAPmHx36bkq9cVUzxYAgBjph5Jc1BfAkVJywg++2E5/1Z/9LGGKW3SbkOeslJRqaKv
         yPDMHGuJ9SOt481ZLLF3H9rF8Kym+0usxsh1oT5bl4I8iEzIZcmTQPJmal9PulPJzGTf
         UN7zcS60TJErgs0tG6zRVp3gsjJD9kWWVVu1hoNJV5vs/T2pk2xRY4JF5PKCZLQ+EQIN
         0uofR1v7KEp5/ZVSBvmzaRwAmKIbfi6Kr+rMwzOXrKPReXbuCueUWmMlKQwRS9d5h6/Q
         ybQGKv9SiJXklLAiZ9E2DHFVNcOBWmyy17fT+mzQSi8AFwGc9ErHxVMB2iEgLdLHLgYK
         PTNQ==
X-Forwarded-Encrypted: i=1; AL+hErGpyV6aEHt5isocZU9to5Zo6eKgfnKrC2xkPIQOHvZXsHXJMzU373tJhWJ4IS/GuqfPuGP5VrbnTGy49A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEklyx4tfSLk79jTJST5OrOn18/OxJWlOGJoex3NYbhVIFVrK6V
	Hc3W45o7aZtS8bjAbIVQGn/k/COFzoVmoxalOGzXvQ09gdSyeYekXUsBkRaJ/9dHtOM=
X-Gm-Gg: AZFdTZf/ZiLLzNhrccTFDGkzw5oYh9qcj7iTc9XUZMG4kPTqT1IPiet6Pl1+znL4gIY
	UripYFggzQ5a79giJt7fR6DgmVvqHUjGmv3fbM+GzM51NZ2RXHRZBrmzZ6K0EuDXoKjfBwSQ6yp
	yk2VfGyYq/h6L7PI8YlkqIyqKDcBRQWzPL13jBBc4ME0UNKKhMhFNZA1CSMUEa+ocI1OCb03zIa
	0mOPTHFYpQ+ffyGVUaohtc9KiLEb/v8L/8tN1u56ET+iKZ9I4dq3VbBDw+bNM7hTY13wivlbZKM
	rNNsHvo0GaF6FqoHwm3ngj6YZawWWWh/7qww37R7h01/5M2xtrBTdNdpxpV0LMPe8T9r5uhk/4l
	WHuJtxcSpQvQA5bxmuwyzOgA1mzdVSpF/lNaInrVBw0qLhdQwwQU5r8L+VDLN/4VG4sH9aTT5hL
	w/JZTWDYF9p2X4/6Zg4J1Z1APPmNlFq6LLT5MeMW/HiNcwGphoLQqNpEqkc/e5NTZzq9F4QOEIe
	+FpIJFyqmp6seHZzqA4pw1B1QZoCFn0KL5doAjB7Tir1T/iNePB3RfqYtcSlsSXMMx/rtwhpVK7
	DOoUAlqIHKGykNIXbwgyJujp4jDYOShiCAA5vLKOPkRvb5RFAzugPegVaIKL711C9/hWSeWeA2S
	E6gI4sjPn9Nu5L5u4X1RmnXmL3XhOn1AcHz7Vn6j8R4qSf3urmPN8H2zW21znZHNG+qkcLjfq
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-38b277ec329mr32230830eec.22.1798509121848;
        Mon, 28 Dec 2026 17:52:01 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm16163388eec.5.2026.12.28.17.52.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 17:52:01 -0800 (PST)
Message-ID: <1926439d-a7ba-4104-8821-5dccc79ecfee@kernel.dk>
Date: Mon, 28 Dec 2026 18:52:00 -0700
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
Subject: Re: [PATCH 1/4] zloop: fix the emulation of a volatile write cache
To: Damien Le Moal <dlemoal@kernel.org>, Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, linux-block@vger.kernel.org
References: <20261228105350.45173-1-namsingh419@gmail.com>
 <20261228105350.45173-2-namsingh419@gmail.com>
 <41d9a600-9872-4210-bbe8-48e987517cbd@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <41d9a600-9872-4210-bbe8-48e987517cbd@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/28/26 6:34 PM, Damien Le Moal wrote:
>> The bug was found, and the fix written and tested, with the help of an AI
>> coding assistant (Claude Code).
> 
> You own the change, so it is irrelevant how you found the issues. Not sure if
> Jens likes mentions like this, but I don't and so suggest you drop this.

I've told people before to drop this silliness, nobody cares what LLM
you used or that you used one in the first place. So yes, agree.

-- 
Jens Axboe
