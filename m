Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542376;
	b=H6nN+bSwvPoVfZZlEJIqxJpDXGENIlQ9H5sU4KobOz65QrsHSP9bHPUYHdhDEIy5J1RH
	 zzISzy7sJk2rBXChXT25SmyZ4I6oWYL0ed4QiWcP4b0eeaccvGtM31NpzewwNSF6FH8Hs
	 pxejnZGb1s9xDRmt8d22lhzztjTj4JUJeE91Y7qWb5/18DcpVFuTaZB4KY80CUNodo1t1
	 2c6Qd/4alvjntZk7reDyDQFxI+qS8IzROEs/N6gO4INqrgVZbwzApDM82EQxMj7Z4VAXn
	 0K7Vurx0R6olVmsDKayNhkSRB/oLTMEx3/kQ3ixIBymfIT7CLO6zP2mAix8CjN0VAwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=J4EsBwCLqyUO3YCdmEhm3WH86oRIb5DxjF5+5pW3C1k=;
	b=VaZGWHvTRZHte2wB0gaMy7XmsVQUKMnlYPEG/90qGQQ39on3RgpcH6lygGTXn2ZdJA/N
	 MYzN0m5kG5jpLfAQef4PA0bxLfSGmaDDR2wEyEzCLX8L3zAuNwODR8bse4TWajk5q3ChA
	 L40j/+OUjYnsU8qA+G4gJtLBYdyHf6xKI91p0bb8NVVYq3KYIwqnepgmIYjbGV3UdCx6T
	 wg4duvV1IL9uqx0Q5KAAagcVod2ZuqjaJKZOqOaHTIZ2FXXn+LIQ9r5Z3YIqkG6sS4kyc
	 Sfgw69Aco40ZXXTu6APH5QC0jUitGlH28217Cjq/k6vEeqPMKrxlyygcK214CnjpsKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m7XkCxP7;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB986606A323
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 21:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB986606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=m7XkCxP7
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1079812c88.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 13:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542374; x=1798147174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J4EsBwCLqyUO3YCdmEhm3WH86oRIb5DxjF5+5pW3C1k=;
        b=m7XkCxP7GqFlI98DJ6EguC9ZUi3NubIygbP4lHsTw7kXWMZSDjUB/DIf5c22JoV8Te
         SQzqzZ0I+IZ33hZT8CVguQVXcikpWrv2ipUWfTlnbpB5iOzn9A59yk5LQz2mk1i6TQ1T
         mIudVSLolPdCz9Ob69oPeVTIJ3ynOLurRgHfNgnSEg8WTBFAtGnP4Td+XAK4Ue+Gnh34
         stIngsNN+jAwqoRTAabYtBPmJY+JAjRXEQoWaytWFkZrDzxc4uaQogxcj+CCG266OclD
         gQHx0cjNg7GljgeE1Kyj9f1PpexUYKW3ei5hHQI6Dwbzb0laIBWK+CzG3LZs7zuD2TQH
         7tBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542374; x=1798147174;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J4EsBwCLqyUO3YCdmEhm3WH86oRIb5DxjF5+5pW3C1k=;
        b=z72gHSi/mgWJUzEkI5A4CQIYM69aOKNfuG324uR+TG/bWlX3rMB1GP86O/QB/7XmXQ
         m1GBxI3TtH+YEDAGzjCOb0MCp8J+fvCCgn/0y19SO8fBtNMMvpIeIsVwR9yJBcHUThhe
         XtvvaL+dyowxAt4OEhut7azA6xJBkQqwsJlMF5X31nYxD3qjTcLvNFq+cFayc3WIDjCk
         CwAi5ZBquMaJgs3CMmgPzZXZX4shy+YC6ptP990s8M3fJ6uofglWjqJ6S/JM8oK+LsMh
         rcnsO93fWE+y1msmStHcj0m2qLXF6txL6O1d8z1QMYnxER03KBof+2mYGrLRc6fgSC7L
         umyA==
X-Forwarded-Encrypted: i=1; AL+hErFhVjc1wIz8bIfzje+Vug4tF/Jykb81IUlOHFjjq1AbLKLSM3a8YLutSIqfuOf/K/fXb9u4RkXUS7WFrw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFUSPr4Uu7+mWXTn6ZFPXmOu0N6brY+lJTYo3WBNt8ZmiMFyTdf
	m/yP0oFoVz8IFx005Qeu/EoTYOXrMfILC911Su1SwXeCK7IQvOV0S1o3JZ8shzJRXNnMp+XnBn5
	0bVATF8s=
X-Gm-Gg: AZFdTZcJ/ITkt6+43aSGuBFr0mR02902XaEksLmOtpEXKHfW+v4vzWbT6+3a1QzCHxg
	iGHFVPTDXCljdVsAJUpLaTtIf5eulwAE0nvxsOa8coSvHBnal5Q91N55lIZZhSklTNUUjOSzUKi
	jeqDkUT+wj7OgcE60fxOe8gnBYX4YTbrDBq8GFmSJ2T14xxVmjj4i8mk3KgIoxXAdSvSsVijfgk
	HMr+hi+UYpc5E+28o7ch0/9urE15fJvYD+/pM5TZSwPhES5mMnhDiuBT819wtOl9mAt2LJD3mDp
	OfET0OzSrlyMfdXZRz4ud17ro+ulFxNmrqbhNYfvsFC49zfZQ/u02BdUbssRZB4irX0y0KJkR6R
	NPHApv9sc1e+FT2lWvtK0k8+9eYMEPDkWyYWxG/hd3g5IOxA+Hy8+tvtwFVAgs3vDtvEIJm/8S0
	BMKxhzqVablmz3F8Ua9OkuprzBBQJVsqS5cg8QNyuEvyoBF6Q+IcmRSYw2nDvwk5WeopB0Wq1Wj
	Qk0y3Fm575y0Jn+NMlpXg7wqXHdJFNhZyK3J9g3JOul+jC3x7Ncc7KL6AQ5GeCC2pOIqgU/nTA2
	kQgKVZuq73dgj01EDcV7iaEQkLCiWOdYe5WknJlGyBU6Hxzvs6Zfqr3igdA6skeFNeUXRyXCmwP
	L+t3Frt95oSgvqOeYVJM79a8o52Y5pExSFYOAwAuRDCzroJQUwjZlLCmH4NYH9l4wjmSaUQ==
X-Received: by 2002:a05:7023:d213:20b0:1b5:d0f7:1ab3 with SMTP id a92af1059eb24-1bacae92c83mr4236910c88.1.1797542373859;
        Thu, 17 Dec 2026 13:19:33 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm20569814c88.11.2026.12.17.13.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:19:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: hch@lst.de, yukuai@kernel.org, linux-block@vger.kernel.org, 
 Josef Bacik <josef@bacik.io>, Tao Cui <cui.tao@linux.dev>
Cc: nbd@other.debian.org, linux-kernel@vger.kernel.org, mchristi@redhat.com, 
 Tao Cui <cuitao@kylinos.cn>
In-Reply-To: <20260817141027.48423-1-cui.tao@linux.dev>
References: <20260817141027.48423-1-cui.tao@linux.dev>
Subject: Re: [PATCH] nbd: clamp the timeout before converting it to jiffies
Message-Id: <179754237281.554638.17535160171909449749.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:19:32 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Mon, 17 Aug 2026 22:10:27 +0800, Tao Cui wrote:
> nbd_set_cmd_timeout() stores timeout * HZ into tag_set.timeout, an
> unsigned int, and passes the same product to blk_queue_rq_timeout()
> without any range check.  A large timeout (2^32 seconds, say)
> truncates to 0 instead of being a very long timeout.
> 
> Clamp the timeout to UINT_MAX / HZ seconds first.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] nbd: clamp the timeout before converting it to jiffies
      commit: 7a459592605d4150eb08cc23a7322d47aa59bd60

Best regards,
-- 
Jens Axboe



