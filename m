Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227402;
	b=MIJXmSjST+ZMMo0uDyhXL9dgdKPCINU/PcSWbS9dczXmYf+52YoJd06sOQBCDBDqJnNT
	 dt0vbYOFDNX2Qmq4wMfZyQkdTI9aCXsFDHUm10A/F1ou/ztd45LQewZWhrT4BAhE5rOam
	 Wn10+I9FESsJrCjlVJUFWwvg4b9bnsEwp6ad/qrSl6cdxbBz2WeRc2S4j8nQImgaCDCx0
	 qo0rAR6/WbsT0flAMpscROUxY8JA3miGf1AY+J6ajXWRypbbp2dbakLJykisHOzgn+WTj
	 Z/pmpcM8bvE6h4Z+EXa3/JPaY8Hf1nWjgeE9Xt+nJUAsJaTNE4/krlCXF1ds/xppoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zHyKuBblICSnoFhUGTwmKXHugoK0rE2ZQAGMVLrWP7g=;
	b=Nje63+f/kbZZXg6JL8/Mq0coOFVClgzZLFxlMMXf23fn8Xb/gZTbzCUu4/heUAoM0qDA
	 lx0N5xyaWm3Zd87LZ4gewbjwRbpbyU56no0erZEV6A5EAOgVcd/KMdN6KOv63p2lc3+zM
	 KsypY0p7W8hijUjku++GhmUR0PTruSvOR+A2YEplfZISglmTCloGkGcz60l/ZU21KocKv
	 Uwu/Q8eKhP8vmUdqVH9SrOzhu9BmeldKqm+YfU6uAEE8T/ucQZKI8LjLIuypG6+YE05zx
	 cz4HR4Kf28l4hQMP19NRs+uvK9Kl+yRnKa8YO4Uyn+CQcyFyjDnkhloh1dohLjO4GQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ICfBNFWl;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09878606A32C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 16:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09878606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ICfBNFWl
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a594d313a3so8534828b3a.1
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 08:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796227400; x=1796832200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zHyKuBblICSnoFhUGTwmKXHugoK0rE2ZQAGMVLrWP7g=;
        b=ICfBNFWlhv3APQmswR/bnth9207JrqxMtBRSs+hZwRCwaveeDnZevunskoUnUJhREV
         JVv/V8QUKINRaZaw8UW7XiFArOKw3YeiyHnuuHqJhavQK9SVX03UJr86KmhbnDEQKtP8
         kp7dScRgplJiHmkPUTzxzqtU4HxM0zbIzUrkvyZbeLXHOrWhkVOFsj+QYHt67KJMq6Ap
         Ux12oWUMJfyCGTJGCKlsQPcFjAtJ0ZsfUkydkMpoEBu/pEf8dXTAYllwuxZSMWX7PF2r
         2wh07mWHDp/j93GCSEiWmnXNCEb+4NEnbspecyhljm1sGeDEjjhdO4WBMa+8We9v1/EV
         G5lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227400; x=1796832200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zHyKuBblICSnoFhUGTwmKXHugoK0rE2ZQAGMVLrWP7g=;
        b=yHu8IZmp8NbbPXAnSGOd8SCaDHix0I/imQMOTFblPsN2T/LcI5yWYIEYzwPL8zJyzq
         a/GSMs5RGRoQ7u4nHqUXpHv994RTGpIXZgLxwAdnzYPIjRUP+8gJj3/mS5rp8H4lOZ3f
         NzZDwaPx2UWkfiMEynuOuv7hbYT1NPB+rWhTJ9PRIHFvli4ieORfX5+aztyHPPbbCSaW
         jl94DacYi/5bHZggg3d8MoxbU1C2wU2KJjYjVaoS3icE8i+PVrqJGBoDA7CC1PeUJO13
         hDuMkNdgQQwlVUq9TnCBh9QfbaO+FLUfrBf8MBxAHNMAump2MtHHkaPKAcDtSSbS2xmh
         SSbQ==
X-Gm-Message-State: APuU4Z/02EM+3ca+WL+XGMkIKB/Z0fZHgbBAYhaa0CcV7BIKP5NmZikI
	cr8olruM9Bx+Gh2W1s+l7QFAVrcLPqjYiFtES3EUAQa3OzYzd+zD8hRP9zDmXdZJcyOtLNK29rO
	uc+vh/84=
X-Gm-Gg: AZFdTZdzOItcSlmGrYdYd2M2wv0JgLbuJW62x1xiMnfjJQmBwnWs3G0arEch0xVVa4v
	zLUKn/e/fnECj+lMINVoyz5SIIOBlOq90pCq6zgsik5LkkwlNAGhKPsnd8oZ3kVJkIuI23yINkO
	BjhXgeb+rr539mvzSuA1fjnL/1Gr8dkwW+uJ9zqhvm1gqmMYJbgtyRsify69BW3i4PNScJspHT3
	QkkRWzomOj3X+gD+CPsMdt09V4jBA3LR5lSNjFAD6jCSRSz+KWIB2aDk6/HwDFAcahG/85SBMzP
	boTFfEBk1nGQdOvMZ7MfmH9iqZ+7c98jqXD+yL920s/IF3MHNzTXp5ye60eYqKn+d59+/YLAtRT
	xCbIGKUDA+w/nGxwgZSGvRCAzcojOJFnmf38Jp5VHDK7kVi+WqCeszCedSyo5UtW7VUjN9wGEwY
	nrmstQQM40a5pJ6vfy3G53hdoucPovbAj99K9CsLEVxXpixmQ1MJxSlPx7rzaqCotXzEmYiAQ+2
	e4mKQDSDvCi0xPGzoj1yKYkI9vYq6CG3pQNIkrRYYth//3AOR1m65HArsPuuqMdmxqICuXkQ6AY
	Y7HQRNRY3VH7/Aq2SKdGYDby40qBceQBntdR2DOoPSRc8Wt++ita+jRt7Fdq9MIrKC9hhCUsR5b
	+V9ug6wJQ5Ev5hn7zPWdEuCrclHCbTEzX+ff9O79+9A/Bdb4=
X-Received: by 2002:a05:6a00:1acd:b0:8a0:58c3:8ceb with SMTP id d2e1a72fcca58-8c87d21cbe7mr38576450b3a.45.1796227399900;
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1e2f3sm21801830b3a.54.2026.12.02.08.03.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:03:19 -0800 (PST)
Message-ID: <9dd8d23b-0780-4b94-a98f-abac06dab679@kernel.dk>
Date: Wed, 2 Dec 2026 09:03:18 -0700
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
To: Christoph Hellwig <hch@infradead.org>,
 Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org
References: <cover.1796147092.git.bvanassche@acm.org>
 <aw-6RN0LtEHuZtIb@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <aw-6RN0LtEHuZtIb@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 11:27 PM, Christoph Hellwig wrote:
> On Tue, Dec 01, 2026 at 09:56:08AM -0800, Bart Van Assche wrote:
>> Compile-tested only (x86_64, LLVM=1 W=1 with CONFIG_WERROR=y).
> 
> Does anyone actually still have this hardware and cares about it?
> The driver is pretty bad, and times of all the LLM fixes it would
> be great to kill it.  Users could still use the hardware in AHCI
> mode (with a potentially big performance degradation).

Agree it's a pretty shit driver. I have probably 8 of these cards!
Since it's a root only kind of thing, I'm not too worried about it.

-- 
Jens Axboe

