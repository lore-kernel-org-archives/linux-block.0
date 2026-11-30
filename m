Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796001496;
	b=Q49zbWF4XjbjrfUaJn/+HF5N9qtzYXDeg3nbEfr1YVENIQWaRG3N+pDKBk2+Txt2mlEt
	 NoYX9ykNiTaRpqbsTHFovkTQAnx7E8r07a/09+shC9RCFv8FBu/yRs8PiM7Y+KX10j013
	 xF0Ss8m5gu+ANQIjspAcbZbCgze5rPA2zjeh7RgJLPPw36OyS67xsrAW4nVWs5walCdGz
	 FpSuSp8LkUirzfGQ/zrByrj2bspvUe8C9rHL+XHVyM1e9M+n+42RddCfRQHyez7X3epou
	 a/kXD5jZ5FsAP3UuVfF8ZnC0WpQGyj95ItABxGzofw6l9hJ+CbnHEzVDU73FheUXaNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:In-Reply-To:References:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
	b=trpmmgwI6/KVa6WOtd9mgAFl6k48D5rnf4/mdD64Dd/QCfZ3E1ewytPh91w3oiq03pgo
	 RF9DwcuoAK4u6hw2sZ+Uc+zAnJ3WolV49N3UcDBK3eb87/Nz4VFewVy2xKbf2jbaKGNI9
	 0c98vMp4iKzQCLe83HQvISA7GOPrqpQWcO/8pospch4CqzDSWuB2dDdoNVaKSVNwxs1mR
	 Uo8Fo9s3+2AwqWgGp6cUjNbQbYwrAOl3KGUqYt0RUMj5iaqVtLap4ta/20/uOI3zMdjoj
	 Qkz5mLFbsOJUmLEimGI1Z6hwSbofYkhiUBkloxKd4k0tHvl1XxkaHAWX+TWEwqzjw3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FwXYyQ2K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B64606A339
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 01:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B64606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=FwXYyQ2K
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-677bc4704cbso11318801d50.0
        for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 17:18:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796001495; cv=none;
        d=google.com; s=arc-20260327;
        b=Ae9KxnsO6Dzu/uhPFn73dr5DFMhVhBQf+1+hSnNWxr9gHwgICn+/lbmjlkJGafNUFu
         TxraOUsh7O8n5e12uEhrP2lu6MR2AUCzYZ9oHIKEV3ZlprKnNjSvXpic5AaOi6/9kRs9
         CE9k49pWiNSFMmUjWNvNeG8rt7ZjUtufT03jD01MdtsCQNUecjZg8QPS2mEExpmxXqtx
         Ievi4dNepQ8kmr7zYskczORw2Iw1j5jv5DNcaMvIj2jkHDIaWO/pjXRP8ZsmG/KJM67g
         ywu1kSamHNEA9rMTZHTmQJytAj7AlP+EeqBLZ4v7FsHGCGpZao1f/roRoweEtNFfYHG+
         jmvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
        fh=iOm6wGBCe0/eZKWGduzfvmk2CAazCvEiim18cCQGoa8=;
        b=paSihRYtO07l+iiBST9ihKuhyhAVJyidn7Wc94N77iSchWDW7HhcO+F/5Gq34TeISs
         IzHeS01FHsX+Nhf+QLBFB/k8+aL4rlpEb2Y71OYXqMN6P1yl0W1bn9Ua5U04rQj16orS
         io848Q3yPkGAJTPLWxg+nxunGpsjLpH3KYN5NGV/RgmBMUO3VaS/8R+Xj3benL8p0FL+
         IB6AjgXRUvZ7J8baahwJqQ/7GvYT4t518qJqR4A7YaQ9o4rPs36CqyWzGbdNSqrz+AjH
         tMbWKQEicN7Q6v3aCiij6avaPwsx2Qm/rZbFjwcGGTwsEz7Zqs7MNeQBcjSnhvX2DLth
         gGng==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796001495; x=1796606295; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
        b=FwXYyQ2KNU5Cl9rGpJ8d5rNxQUgXLI2fa2TI6rKelylAQ44tyMRajKwiNbPDAUjuFE
         6bdnFc4FDON5fXEvB5lemhXYohH3xyHLq4mg2IqgSQKZ+YDMH9DfJEmnJuGWmxogGNzj
         YagSrFM/O/bMX6j3mTAkwJG9ZLrNSGH8a8Wuw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001495; x=1796606295;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uTDTX78XljOxpYmwy6u7mXOR8DrjwkvbX5RK5bDSOmw=;
        b=K8ire0TLEipNcDVvZHnYsL2ZVt034KLijxI8tbEgPVQoet3SLLyRV7iO0fY/DYtcYd
         IFEBn8/1S2iCVwHvfvCHGUGKcK8PN/w0dOhkVS+fxoZyx+DbOJq2GQ5Aw6di63T9SHZv
         hNQNymUJ3AcQtuKK6qAadMY2tPYDo2Kh6bGMmKc7uUl7XMN4KSxRwf5i8AvdyyW1Pfmo
         QivGq5bufk7OPnXMWcR7E6D3ubJoP8EMSx13A3boQdaVn0qfMm6R2h6yAaSlToLAOA4B
         uQ7nIi4qPgykmHyBckmWQJvLM8dCVdJOygiF9y4zwj1zJHk93UE/3YFHLoin/bWZtYlY
         lTyQ==
X-Forwarded-Encrypted: i=1; AL+hErFgjXOTypAVea/HulM8Nf25CzUNG1nfOWPXPnR6z5rE+6IU58Nfa9mPy/KF4lsTD7r0E3sYhJbl6epFew==@vger.kernel.org
X-Gm-Message-State: APuU4Z9X2NvK53Vb8m4yGm3Zpb2v4LCe61NfvJzBBtXbNP6xtLs2AT/t
	h6dS7iOdhymBCvJ/OfJFQDFiHzYgHAWd5IH3Y+7//jOt5bT4WltXaE0jGRB2jAjfSFZqcVNQLL9
	GX/WKpTV6rtH4UulyFQffay3HLh+x/ZZeuD1WTRPgsmzCe7bBWIur/wU=
X-Gm-Gg: AZFdTZcr1w+WBCK8DV3JizLuigu4k73E2YnvnwSjzY93B+SnBDYYYkZ4FcT+peWeJ5U
	rDsjz0iAy6SNRoJTDtnxasx+lJ+/Ubs3I1dwtPUunp8RW9m3Cy//8XmY8kziGbjs8xFRywDcl4q
	u7BY/a+P88ZHH7n5W1ubPAIVq5ULdLC6i5jwt0sZTtRJIaOhuVguyR/FFPrw4Lpjws+tVwEfIMF
	AENmKRIQU5Ru6tunAp7Q84F61qpyzKk0dG6L0NFpMROCfomt+I7nNgOhdLIk1qSuVJlwFdZDGWc
	1XAotsp36blMzhxA8ZN6tr5zqxCZx/o+++8jIKugXtfzyXewLxBbsmt6Co4Lgdl39KkIamM7ID8
	hY3t0hKVP5LohVvVYzqdxEZPlUwhVf/PyTrjwd1rJC1AHu/4upFw2jAztDbF7PzMHueGT1GhATg
	B8hOn1sk2LzUxxaYzK+7fo3ywoIS8bsPfSj6uh8uDwqYrEb18SysRFcXtr/oaY/7+qSGO4HaUlP
	T635+YsYrLutgNZUwmDEgr1PbOlMxWv5GehGF365iTAp0d0w0sEuN22/g==
X-Received: by 2002:a05:690e:1407:b0:67d:a95e:27d2 with SMTP id
 956f58d0204a3-67df4443581mr13269568d50.84.1796001495263; Sun, 29 Nov 2026
 17:18:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 29 Nov 2026 19:18:13 -0600
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2026-11-28-1-daily-reply-0014@kernel.org>
References: <20261127-blk-612b-v1-1-07924ada0464@certik.com> <2026-11-28-1-daily-reply-0014@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sun, 29 Nov 2026 19:18:13 -0600
X-Gm-Features: Aa3M54r7hjyHUIWvAMCFtA1KUBzmNi49EzB0Yvi9MW3LD_hnHeF28OvKPalbwuM
Message-ID: <CAFaZ9eoouSfM==HaLD9UM_EXc9KMRRfun8h6Q-+JUEHFqWP90g@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] block: Remove queue freezing from several sysfs
 store callbacks
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>, 
	Nilay Shroff <nilay@linux.ibm.com>, Christoph Hellwig <hch@lst.de>, Ming Lei <ming.lei@redhat.com>, 
	linux-block@vger.kernel.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 29, 2026 at 06:59 PM, Sasha Levin wrote:
> Could you rebase onto the current 6.12 stable queue and resend?

Done, v2 is rebased onto the queued sysfs_emit() conversion:
https://lore.kernel.org/r/20261130-blk-612v2-v2-1-135ec32566d4@certik.com

Thanks,
Dickson


On Sun, 29 Nov 2026 13:59:41 -0500, Sasha Levin <sashal@kernel.org> wrote:
> > commit 935a20d1bebf6236076785fac3ff81e3931834e9 upstream.
>
> This doesn't apply to the current 6.12 queue: the
> queue_io_timeout_show() hunk conflicts with the queued 0ac65dbc5d50
> ("block: Replace sprintf() with sysfs_emit()").
>
> Could you rebase onto the current 6.12 stable queue and resend?
>
> --
> Thanks,
> Sasha
