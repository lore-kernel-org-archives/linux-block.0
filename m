Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998910;
	b=fkvlAmVq3fat0FQohyuqpmCa8jGIumheOXe/zU5ud+CExXTc+WmKPKA4DS4lcgKzwg29
	 30viLtV+fJlB/+flqDBj/LzKBD5fVB/248+dWgr2OUdzt/BZjizDnnwm6+wQH4N4iXqd9
	 KoM8pP/2rB9rieb9BSFdO145y352O6v5rWtooEeuCssyJffM3Wbl4dg6qmXMLo/vOA359
	 0NSjW5cUSWXQsyDQh77WpZQdw2v4ZuwEIDsWYNCydHqmxjG/E0Bk2GucX5Bj1ijO4NqBw
	 PR/BZrmg4JW3Mvt0+hR5hhE5PqRiR1AgHyAOwk6ighW38xhZYFfbcvMUAxIKTrW56Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
	b=e8Pk7ex0cyJQAl5t2Va+XYNiwMD2j9SCMUlS9j8zwN5Ch+ElEmSrbm904XI/QQVm0zPR
	 cwl/VgF+Bm4qB+cLqp5mCG9VaTgCx6FkXLgAp4QcuEGDLxQs4J97WyK84uP18v5Q1MpNT
	 oB94dO/3ehjmrtayttqmMVdPaEfa967o7RXCIE7G8fVkVuLv0Ta5ucUju6NEGFDKGNKGK
	 1QpeIDdYHIM/qZhNh2UboLpbdt9brMMA06J+X0bFIXNHoFtrncA9H48dQ9zYjrIuIp8zP
	 N5O61ap02Yl4N5OKihufgmOYdDySDNDarBpq4MKdMV1p7MeKjXj3bst1fC2qXuTW0Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CA2606A336
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CA2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g12viice
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38af265f23cso2726383eec.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 20:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998909; x=1798603709; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=g12viicek645aeEZ9AmcTCuRqAnUCLFzqNa3dbGRJPKk9K8ILdB3qmDzv0id55MTjB
         2dhq/XNrQl0rgHvUmBid9kpWhp+x62aAQPggjcMeZLB3/vUJQsEDCqIysT/o5jNx0j/j
         zfWgJgq7fc+Y2BYZwZ9ViEq6qeGnhi0sJczMSN1ZfxU2rk14MIdCanEdsYTC+xhRRKla
         0l68a8vMCKlGsAIbgGtAvMIXGookoUAA9clt/hWOh9R29aH/lyRXWs40ogdRlC8ZbQnS
         bJkG+dlTSjQzM7PkrilGnSCfd97yvrjuirLLuIG01mO/zWQHcawkKgGB6/y84AL06/tp
         4nYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998909; x=1798603709;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lu1BbEWrmWQMz+OqIjiIS1es4EXHuxRo0wDHOmS3zOQ=;
        b=C35+xY7k29uZGhejvFpTHO1PmdYhrI/dowlleLWp8+Q3V3EHE/DSNu6EAY4OrciRrs
         VaKHsNLZ7jW5zqAEIbccJYylSS1JTqJasOpX0hRpE59BbEzHCy6iYh3LBNBNDRyqgD3/
         bI15LgB+Gjhy5IvEma9TLIn6nHSI3654uHbYHZNy7aM7fAy/BxJIOAFlDyxcqkpgQ0Uy
         BCPwali1Poz4BhL1+DHKCBHfebQcQ7JVb8RpOTptQLxMFc/gMOCEXiqCp40z6s3cBsXn
         KRTekUhlNVJcCQifevaRBTLe8DjEu4mP/4KpypBwn8JpPO9s7+wWoA70jnYDn4lXKf3y
         WPNw==
X-Forwarded-Encrypted: i=1; AL+hErFSzIJK2G2V5N+xa5nyi5BjMc2S3AGr0zvHq4mULsA05o38lEtA67aH9YmrK5Ke8SKifkD0ozet6Wj9eA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEZVcQU4CwcUiY/WCuSoBm4+P6dLMncHhFU6bNR3hBhAQrKVq/m
	jHNLKzaYj4S25KLi77aEVVs+r75/pJdkEbthZmzf86gKQ1tD75vJvNqyzwwKcV3lDX4EfiQgkyP
	gi9p7NtE=
X-Gm-Gg: AZFdTZdZoDm4dJUf7QxUj3329EIZhR2/DUdBXNl2V8mMlz+06TnZObJnq7c1JjLNFuo
	MFPwuKTDgfHIXaX7mZTgNoua6m+TIDpm8UCOERQrwN7mfDlhlns2jSYVkXreza1/44OHT4T2MTK
	9WhShjPR6npCkpT9R2TnyCMw8anHhVrQ2Do552/QFdx/jfhyziG8TsGGoSs9WJRhehLsCIQekc7
	cUDMfDOiip/TWmDRHCo2p9y/3/u8VXgIZo4/4tvda9mGcMA9zDiLJiE+55WVXn23gUwwRLl9OnB
	N6lYmuAd/ssacTCMEpQsqCtdQfO3nvHJMiZ0fc7Tf/DDlDcmgLNntJxWUVbPAZAO6RBJ8eKBmml
	uzlo6kLN6qg08ornUrwRoDAC5atyc37QM+eJ1peJ2cvCTm6lYXX5avYLx69Ww/t84KuyMB1TwHG
	EEkUuMyUxFtn12FvyBZvf6S+U8Fe5Dx/PJOCTw2qSCHhjZB2oHuB0+7C3PyV5fdr7j1hdNdfZQn
	pbFlfMVuNSSuiPNmrvr2oNigvp+KKTrDGNj8qrZLWidKUhWnf8JyimpzDxC5qfdwz0wT42FvBAY
	jgUq6CCO5JnIAOOCOZ+a8PCOCxiy04ai6TIEfWv72YLPf/yd6JLKVp0imEfwbtXgbAzkMZEQ3mx
	RYNv+RvLgrruIkckpByp6N9i0V7e5vvtof0Nrx71UiNtlhREXn6nSCoXInmzcaKrqGdqAz6UA
X-Received: by 2002:a05:701a:698b:10b0:1b6:2693:9d1d with SMTP id a92af1059eb24-1c9b96c9121mr3527347c88.29.1797998908658;
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm36563742c88.12.2026.12.22.20.08.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 20:08:28 -0800 (PST)
Message-ID: <78ce2480-ec66-44eb-8aa7-2d7a994a74f8@kernel.dk>
Date: Tue, 22 Dec 2026 21:08:27 -0700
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
Subject: Re: [PATCH] block, bfq: fix null pointer dereference in
 bfq_end_wr_async()
To: zzallirog@gmail.com, Yu Kuai <yukuai@fygo.io>
Cc: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>,
 Zheng Qixing <zhengqixing@huawei.com>, linux-block@vger.kernel.org,
 cgroups@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223-bfq-end-wr-null-v1-1-76c67c491baf@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 7:59 PM, zzallirog via B4 Relay wrote:
> Found with the help of an AI coding assistant (Claude).

No need to put that in there, if you want to put it in there put it
after the '---' at least. Not relevant for a commit message.

> Fixes: 5e9220389920 ("blk-cgroup: skip dying blkg in blkcg_activate_policy()")
> Cc: stable@vger.kernel.org
> Signed-off-by: zzallirog <zzallirog@gmail.com>

Haven't looked at the patch yet, but with this kind of SOB it can't be
applied anyway. Needs to be a real identify.

-- 
Jens Axboe
