Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796866415;
	b=AftdvIK6kogXUj2YfGTq2qdY8Q9fHyHi0UYMo2xSDL0z9HpBcPF4LpmdxGVhZJ2dSd2I
	 Ne8RxvKR9VgIxgEGICq784NKaD8Z29LRKAWEpULD2OJproxCDBJatbGK/cvR4aEHphRD4
	 cJ5BUH8CQwgxrJWaN3fh9QPz1kMVnmYanIl/JasL0elvcRCarUzqYlJwJw0JF3stng48X
	 vYOAeTuC6VEo7Njy19y6clGEcCx5D94Kzc3Y8JiW8AZ9z47sf2O5XM6bqDDix5ZbWs9yO
	 mHuNARjQwvvdNjY+g61TuIZRUzbZPLZUlRVf3FaJxGKk4ppcjf+tOTx6rvr6kCM+mUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796866415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
	b=qZAoR1m3vqn7y5Fp2/jiqImPN5vdDCNGla2yf+sx/rBvi33OeAVuCGf+0rK7d1bvfs+K
	 MqHw0ccpLD1d5pGITRa8TPo5wy37cHoEq2YvfUsHBeq7luaFE9PSK8Q6N0cHhjfz1GyF7
	 RViCTBKXwABGv3wrdW/XHRy1RgMt3vdBhE3EyoA0xD0Ujl74shEHsrGDU95tth7utCz7i
	 6NFGlMoPZGXNWcP4pxp67BAc08sAGo+KTqoU4BNN5O7ROiUe3OE0IP5m0rl6mqp93UOz6
	 KG+XJycUF7sY8Q83EaGDsn5i3uegJDMFjd/q+0XD3KSMFE5xDzg1jo9YTk3RULcCerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IiCV3PH4;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A001606A31D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 01:33:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A001606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=IiCV3PH4
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce174c97d2cso49397a12.1
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 17:33:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796866414; x=1797471214; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
        b=IiCV3PH4OluQ73w1ktUofB1sieSnqm0NA+3YL9y3VE7/gJxFxi+fIYl1ZqrL0VIHhl
         onxyg3CiA6UJMH1/RtD3WnLQSTNXhaKwEJ1KFLa1t9GTpuSDtH3IphZIvSfXtm/ERTvx
         aU80cdaYPL6hcaD21QZVaPFGYheaUneEN6nJI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796866414; x=1797471214;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tWGJ2nVdD5isjAht4uCJtuD5KK0bj04PUiZ9mPMF/rw=;
        b=M/WgtkxtCfL/OrOTFvOuuIr09Yt6aGfz2vAumorzx24Hxjy01TBrPTt9ZRaKK6xlOG
         ouGYKLpDKKptr1Ew+MK0U0ntFY5AdthET66Bw5o4pFZK4VX5A6P+QBs5JUKALuIxveSD
         gjH7z5OgZW2wD2R8zYf+BBDWQVRVHLr1Whix0v3YlWhz90+0vnaoRwnkEU1jeNKvaXeY
         NfR5cHfkVqijmvgnfyRIzccRCzFCBmJr+KdBfFqW3ap9Wre0BaRr9ksngQdtsCFHhSQG
         suHs/Sc6I4k/zEE812dK4kaUf5z5Rl/OgXKVj4eskPWyiPy9T10IVCc5q56JfGSiJBfF
         91BQ==
X-Forwarded-Encrypted: i=1; AL+hErH2mo+lJatIAJ4Ehs7edIMfbdwIm1UIO8261bKq543iQKgMk2Fv9NcqKj3b9DQ0aESJnO8xebOw0C/ICg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9hfmqFkop9pI1ML1bfL4HKoGU6AK8Kt3lu4S1uC/wv40XAcEJB
	spd6Sb+IAUnhM/ZYX03VCjI0au2X9VV70CBtYhhfoaPOkbcfT0pROd9Fw0ocde/2wQ==
X-Gm-Gg: AZFdTZeacx9gg7ye+Rfv/1/bp680oUVcv15E6wDU8hYdPtsOCRFC7hHcWaA9gbRaOkW
	4BuIh0atzLG8VO9RrwjinNvJFWfZN8URHIeG0c6KPCdYs7tGhWAMK5rZeAljk/k74gkX/vG0KZg
	KA3r981fEE9tm+K4kT45aDM2V1JPsMOiu+IiMeD7u6skb8yyKHey6/qTyHgb8mbEhSs2XGxJXN9
	cykHEurva00C8cVCP95Fq01LZS00zkKCfXZyYz+kKAJBjQO51cl6ZiTSXRaPKVo2i9+KN3yDPxJ
	wlDKqb1DWxzY9rKdVjXCMzeNaZB79BhTJWSu2ZWKn3OYRxZ8QOKMqUTEOhtjC6cpFR1J8DlunfK
	nKLZ3DFDcr37Y4BjbMdc6oSw2z/u4uUpwWKx1SufU9o8Q0Wf9jmtk58Ue7R39w9GuCelp9DBJ46
	Ww/Tg6KsuYWfi66/u/DwxFGHQ6E9ezhoQuJsklDbfwojCW/dIlZ0sCXkXlY7uQHfu5ecsroYSO3
	CxYecZYrlwEzuIXPO2v0FtgpMLJcQZo/i6LItaKf3IjXGRc0+ZiBtdS0Y7F7xsHXC1Qs89QrMhe
	mz8J0p2a3JKPv44Lof28hvpTpkoNX6IywTZPdK5xXr8nh4tmX7q5urw+sVWnJxUodTddUg==
X-Received: by 2002:a05:6a20:b72f:b0:41d:5428:4e45 with SMTP id adf61e73a8af0-41d54285f45mr1928814637.28.1796866413947;
        Wed, 09 Dec 2026 17:33:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746ed31fsm2280957a12.10.2026.12.09.17.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 17:33:33 -0800 (PST)
Date: Thu, 10 Dec 2026 10:33:28 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Nhat Pham <nphamcs@gmail.com>, Barry Song <baohua@kernel.org>, 
	Brian Geffon <bgeffon@google.com>, Minchan Kim <minchan@kernel.org>, 
	Richard Chang <richardycc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Xueyuan Chen <xueyuan.chen21@gmail.com>, 
	Xueyuan Chen <xueyuan.chen@vivo.com>, Nanzhe Zhao <nzzhao@126.com>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org
Subject: Re: [RFC PATCH v3 0/5] zsmalloc: replace shrinker with deferred
 compaction
Message-ID: <axoA8280qlc5-gcN@google.com>
References: <20261207115852.49249-1-senozhatsky@chromium.org>
 <axiIkDkzZaxRyK8-@google.com>
 <axi2jKUf0NQkPjeR@google.com>
 <CAO9r8zMfEDMMN+20KYOnP+bMq4=W0pQn_BPGMg_Kh6O=3ffgvw@mail.gmail.com>
 <axjegZk9ga61L2n3@google.com>
 <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zPWa6_V54YwrpkJpz8KbO5h8FnNPRfj8QuqLQANc+cC-g@mail.gmail.com>

On (26/12/09 10:19), Yosry Ahmed wrote:
[..]
> > Sure, I understood what you meant.  I need to think about it.
> > Primarily the concern is that maybe a completely different
> > sysfs path will require some SElinux, etc. policies changes,
> > but I know nothing about that.
> >
> > I am not opposed to the idea.  We traditionally had everything as
> > zram knobs, but maybe we can fork out zsmalloc-specific ones.
> 
> My main concerns are duplicating the knobs between zswap and zram, and
> if we somehow allow another backend in zswap again (very unlikely), a
> zsmalloc-specific knob could be problematic.

Sure, there are some benefits.  It's not off the table yet.

> What if we start off putting it under zsmalloc's debugfs directory?
> Then we can promote it to sysfs once we hash this out. WDYT?

I think many embedded setups don't enable debugfs as such, so it
likely is worse than new sysfs path.
