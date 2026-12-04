Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386366;
	b=W2BBMwyW4zHwzK/gBrPAV7ZTtCN8RgyVD1bwXWA4TXj4rqpcxqaZYadlN5ayGsjTNuGi
	 YgRttdJmGZCZYlnALjFyuqLh+br7wM6GhI0cMJk6oHJU51YB94aQucrlP7XGQwk5WmHAY
	 fzWAtms2u/1Pd/WWEenft/rKAAoUtDX1kVtwsG2bN8vyU5n7/Pu7snmuowLWBIaHXY+/f
	 8/DlAeVHc43WAa5POqzdd2YzfOEoxzw6o4C2zby62OJChd+FM9RMwosy6mHhQS+Z9DU7U
	 seSuURZDx4IXxvf8d3oz65TTfJzKAZCbMSAmEs0pbnma9qMrfK+xi1+gZL6j9N+XayA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
	b=fbsbFt0ecGKL3hHbgQPRCya6Ai4beep24DUg50ylFcNYHeQHYtpBY5dcfHHaALiPKaTB
	 kzgGXIsS0WvNrlcfrmLrA9y9qkKoR60MzlCpocW17yMx5+cpEva++AMA5am9afc2TCI34
	 W8X9voUlOhzLRgf1P+1BXkO5L7r13jLjenAT4IcW56DMU3e9CE+Em+RqHR7/qZtvgiXYu
	 GwAu+Zb/HA6B6+wgZKpX4pJiJYGvzTF997ikmhB6QnPOSOSaUI5RO79Y5CUrm3YK53oJX
	 ok48gC1ANfaQeEqnqaLLBGCH3i3GEr5/YNb9zpw9ji0Tu4be5KkYrCrUK5Lk1caHOkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.130
Received: from mail-oo2-f2.google.com (mail-oo2-f2.google.com [74.125.231.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D25606A33D
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 12:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D25606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX
Received: by mail-oo2-f2.google.com with SMTP id 46e09a7af769-862a5ac28e9so399226a34.1
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 04:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796386365; cv=none;
        d=google.com; s=arc-20260327;
        b=NiX73A6Oas7IvQWRoip8b81AQuCYuDQtc0wauY/Y5iR7PjiwOJbgiB0I0SULRZ7CFb
         sTkqiirko2rRkLgGEfbobNS9TNDYTBWmjDS35mspyKu7fPiFBCyhIAKqRUOEKpGLemJe
         IU7n7TwuWSrAuByyaA0wD9ewiH9i60a3WiVhXeBOh41wG0B0o5YSBxAX3SQC4dELxq7Y
         v2aiZXRs0yLqatEah3n1Czl0JHadahOCv+PG+ucyr4vzfkkeIdTZjF0B1eO38x1v1Rco
         Z9qr7ISRaqdv59uwGFUG7EoKlj0EL/SRPqFjaDyUA4qO53K5L3xWVyMFYVqvhb0HsLSH
         x8FA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        fh=c/Nfki0ude8lwpbdkZ54z+P9jruZXIWJRkkvOGHX/Ck=;
        b=pBIT1kpupbxOx1e7nxwG7xgNDdd1RHxqa4qmbYlnmBKKluQ2GIYvgGpK9XN+FSMz6f
         Yy8DwrsBHNIsTsxffMTGuwKeY6rNeuqPh0n8VV3qO6bp68wefdbu0eGhs1qaXZ5apHFk
         wWJhTsdx+vWDkKf6JOZw9PLEoP4v7fM/y7mXI2apE+C/3K+5qmjAGpfXdTMyPXtY6Fs/
         traZyIb59F68wZI4EGf6P09GBnPkp8/Xq/K4raiLhq2mfcwFS/jvFOospxc/Xf3FFfJx
         2wP8YyJx5VE8NJLeov1bSi7oMYnHCVhygKl6hAsqhak6io9A7F6DfbMIap7Dt0YiUX2y
         XpFQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796386365; x=1796991165; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=f3egL7HX7D7Y/bxXi3rAaZPdfUzvE8rzrO8opwWTQOVQzuX4O0dGMaWPWtMjWEDol7
         LzSI8iPB4nnXLyXCL1gXR5FvYgfTxDjWdjeKz26GeLPDyFy9R9YUB0M3YWRxaTFyInt+
         w7mFxR+9uSowtqzuamP4cWZrL/wyPGgRRO3cQ41UfOfY04rRORgmWIBqjWKa7wqtX22A
         Zd1vOtvMe525+Tr3fIidd1tgsmIFymlt3d6lVe9jkoSU6rq+hroyc2VGy8rWhFeFzpMb
         VVy0LRHX0rXEExHn1YOhManzGSxzK01+WmnbIzPlXJmQepZKavYxv7QO7gSC0lMUz5h7
         TLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386365; x=1796991165;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=UMuqjOChObrp/thPVzCLb80OTbQ6OJ4j1h/9MySgag+JLJ+jK66RWrP6giB3qvcVLx
         ubIovQSbqmAepsFGDGVMgAuPW1JTa/OjmISJWQNfebSd4SmVfmGeh/bzzbuupHAGsTNm
         f81T1xRJJEYCWWx2SDemKk0/Bgi+7kUXeGGwAoz99hxn1VcNhmx+q8XKvjHCz11/ReU/
         4aLTQXeC+Vn/JkFmoouUgl5ghqZplowFbrTa7pX+abgyxmer8DzE030s0miZ9RcmRGBZ
         fb3J3uDAtudqJ81M2Auv5K32YQIq57cGQCDA+c4gpr/Xu2TUUVBVF6ZpkuLknITGMPYH
         h7Ww==
X-Forwarded-Encrypted: i=1; AL+hErHmq7EDtUM1sAM/ksWNyA/wP9TCAnFbfxuTZqIb5N5fXySBqJ/f4VcQUVHt50IT6qDl0Wsm05sq5y1oEA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WUtTlaLWSiCDjESfOQDMVlfQsz7mF9RFwnq31YDvIi6WxSJgV
	VAnjfAo3BvLR1bEt4KDb3z+JQ1Xsg5CDAmuxiuMV/SHXm+j8fTBzBjwh864lkxAEf2+mB2Vldqq
	Zgh40B9nEmF57v2cNWSHnto/c4JxVWYc=
X-Gm-Gg: AZFdTZeuxGJInPU4vKUoC3S5KNnLQ6gK8Bd28fHkKdlbiZuvVfgUVwDqE5RTGmnlh+w
	KZnlWYcfCCfL1krpvZbdE7YsCMxx8GI+rJihmqLmiuR/qdL7Gwlr/YomaSX8TAZ2NB0pBU9+kPY
	Z5hDQAt2htB11nUFkYiKDRBt45Cv1vJIITsprT2T3/OjCYxqMcYo9msNimuuOG4vL/g0RCLlx7U
	16nTuhE5Ww9Tx49W2mjmNFf71joOsPI8QfATZtA9TAZ0tfESwUiqulzCHmuwbR6+2GLN47ek9Mq
	35rRRPuskMZ6G2jwGgi+DplKgHus3JXmuSuh9TFbcR/izKXX4W2BUsCrFFCY3nRwXkDyUklevdd
	5wvCsecCeO8ZfAwBA8DsPq1f9FBotFFLwLpmhX0wGypcDrblGZNU/iltKB4dOUfLCWCVS1H2Yjl
	ENFnIC3nMROvEkMMtyB/PZ8aFvV+33V3kddEMjpA6385NGO/jazdxn
X-Received: by 2002:a05:6820:617:b0:71b:44d:4fc6 with SMTP id
 006d021491bc7-71bf206faa9mr1511820eaf.14.1796386365297; Fri, 04 Dec 2026
 04:12:45 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120153939.81178-1-dennylin0707@gmail.com>
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 04:12:34 -0800
X-Gm-Features: Aa3M54oaoVrSbR41ilh7iNRHX25SJpk1IMk9bouVPI4X0pZIST_AtcEl1c2rs8k
Message-ID: <CAGEkeHdbSPH1aUPKgMUVjZc1t5_NkyQjysW5XSnJJ0BKkhBkdA@mail.gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
To: axboe@kernel.dk
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, josef@toxicpanda.com, 
	bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 7:39 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.

Jens, gentle ping. This has Bart's Reviewed-by, and it still applies
cleanly to block for-next. Could this be picked up?

Thanks,
Hungyu
