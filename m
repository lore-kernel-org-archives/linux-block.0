Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444181;
	b=konNe0HNzHP/qp8v0kTeibDP90XpdoWou4RTMD0Z85zxCFkh10wqz6NrBGZ2tE9gAnQT
	 HMB7LyE8CyJoYGA+n5BrApNsS/GqJ9ivtwlFpUPeQxTb5zuR+buaC8lxwtTLP8ontZuiB
	 b9ICunwM7vvkOMWf1DZjqnxEWhEvNIk8ee2eY326STxmq9MLCetGkuuxjAuTxVjozUr2x
	 CSL93qipgHhdBpApYNeJqbBDN/jLV86mvxtBeOwTCG/dRQnyczF0hPfcqzj3mnoI6HiNI
	 vDn8qbWRR5FJqol1irhrq71vwlT2GK6ktBqNwJf9LB76H0dJ0jNLm5kiTHr3MfXaF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=5CF90Gu2wirPppcteMAexlN44eI04A1pnBtBU8Ma0Jw=;
	b=3zS0n17PAngbBUFNR8ABDYUrt0QQpip9OTlWBrKxyP1pBHPm6/kgJf0ClXg8Mgz74Gh5
	 jnw68Uux1K/YVuGybMSE/wFRwSMVfHLYBbkR6t9NOd7gDqsqU6DWDq6qzDlMJO423pDZ0
	 jaIn/vcpPV5Gs+bgAyc9UeZJRB0T/l9KJCu8Gcyxj6/JV874cJKNTS6fYV5Z2kDGSWkeC
	 2S+e5ind2/S4u55xHXRM31kZOlkBlSki6MHxgjsSg+HQ2Ur9XOaXb9y5YzzrfoQka8kuw
	 RFJUt3C95epcmg6GbGhpxp6mjUCMG1GE5ESByqjWOubQdw78wt8ZWMAlIUnvFgEc1BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yoTa2RZG;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71786606A324
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 18:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71786606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yoTa2RZG
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-483c607ccb4so1255422fac.0
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 10:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797444180; x=1798048980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5CF90Gu2wirPppcteMAexlN44eI04A1pnBtBU8Ma0Jw=;
        b=yoTa2RZGZAZJctULLXng33+mcByQKNv8xUFpi1Co4uxp8tsLdtCUKKtyDBcT6Y1pgW
         T3E8VJp71rrriWUOgh1TlnpIq3DzEHnld5SsF4fLrSmDWKrAF1VhNjBK3HKrNkm9Z+Y1
         A/ufDIw1BJeP8ORfhiSmk90xhWro+OV6iZszvhUF4IhV9J6/uw08ffiYQMdJXFFUXVSf
         w6NCBP+z0jUbr8zqeqBrrMvy62jg0M9eBntONiMjVT5R+fZIiN20MErr6p2YMblkdCn6
         rk9sHpivRJfR4F91bIcbUts+n+5qyJl4BuhcawVAp+JMbaR0GZpq4jLa8SBLnVh2qlpR
         E/kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444180; x=1798048980;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5CF90Gu2wirPppcteMAexlN44eI04A1pnBtBU8Ma0Jw=;
        b=AeY8fMeuJ7btSLcadSW/o9XcvVPhORNYJMa/6LihCSl4fzBiDUhUJxl1I531dJbcwT
         31d6c50toH/cn4gO6SwnVQSAu0Z7IK+iy8lGJ25rxlv1BxUMcOji0g0UnclChdCOgbKE
         x8enMpWMuFsfUAy3oWxybMbMjbNnpT3TubPfiINszyCjU6Ww0yrT1tLYi1ob/o6YQDpY
         XsfwH0PzvpSpg52nDO7WogIwMHoOpx1pBbZdo4ZeQLU3Nv90hzaYDikqNuD6jXvo9hJE
         2JXLuDLRNfOq8f87kGrdVng97x0+46boMARRPXAQcM8eJFb41XKQtRzMAXql/CqGaktM
         mIeg==
X-Forwarded-Encrypted: i=1; AL+hErHSwDja5en/aC9HCmPxIb7nr/RVwuQYZ+QJg4YN6tnSufH+RBfp9kcXQpHakZG80w7qWFZ/ND/udBga5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGjm/tPUvUn9TwGZw90MYR6zjnxY70xskklPncHy/BKNAJGtSKu
	2CRHm/pOClhzo+tzrwdNB5z30fgbNVVcCeCGYucVfuHr3r4WGLaKnnZi2tGxsg0hUt8=
X-Gm-Gg: AZFdTZdoMOHQNcJsz3ZwuzfH+5AcC3KrZ7FXEcklkpOUlsp2cYouIrVEWJTSOIzPGD9
	hqCoRCQknyF99IzeCiQjJOFCngeGlNAgGwuKVM6wJaeVlhsDyd7sM44vBce5nttoLZ+qfbZxRzR
	qqWA/Qn047E+ZkOngQx5PvaeKz9BjY+5OOhCyKfjr/8ngsltA0lpVDCnluxCdOzy4ApwNVRXiPd
	pWa9h5bELsHMiVZ/my7W4Lz23hjJdXx8qh6X9dy7VYUsAVREYNMs3vY1FFDxxrcqf8uC6ujnHd6
	ogzqCBXZPExqrjg/SAkgWP62O7pMNoG55dikPnbSpTsom8S5CkbNt6UTpPIfen9t0EjJq2wqyB9
	IbJRJXsMjtjL+AKMn8LcY5NP9VrfKUDk29NyDL6BwdNuTX1WPIWM+SR7h0JiySE0Du8kE+qHiJN
	6LZZVeEqZ5PkDXGSu/D2wf2YOauCYpTyPRjFD5701FICQqeFI5G9tCiBiZdLngOk2ptKA9xsfxX
	CgS63PbgcNzmp0Q5EgNqbj7KR/K3WQmLKWrVU89kEfPiTHExXZY6v24Uc+wv9BLvUknWAygLTSU
	iDn4F2on0UypPNZ9R5/J6rPzzYaA+WTNIwSUWHn0eLgRdl5J+lR/chhAO+MCd2aMIExpLyjBBfq
	MByqiPUFPMCPyWTCDl3YWIaFwVVElyNa8zDgTq2gJl1iWI9j1VgRmbm3Zys3hWr9Jtxbv
X-Received: by 2002:a05:6871:487:b0:493:7742:f0f7 with SMTP id 586e51a60fabf-50921979985mr3118560fac.11.1797444180101;
        Wed, 16 Dec 2026 10:03:00 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm1099454fac.17.2026.12.16.10.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:02:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Yu Kuai <yukuai@kernel.org>
Cc: Yu Kuai <yukuai@fygo.io>, linux-block@vger.kernel.org, 
 Christoph Hellwig <hch@lst.de>, Nilay Shroff <nilay@linux.ibm.com>, 
 Tao Cui <cui.tao@linux.dev>, 
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Coly Li <colyli@fygo.io>, 
 Kent Overstreet <kent.overstreet@linux.dev>, 
 Alasdair Kergon <agk@redhat.com>, Mike Snitzer <snitzer@kernel.org>, 
 Mikulas Patocka <mpatocka@redhat.com>, 
 Benjamin Marzinski <bmarzins@redhat.com>, Song Liu <song@kernel.org>, 
 Andreas Gruenbacher <agruenba@redhat.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, Jan Kara <jack@suse.cz>, 
 Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
 Kairui Song <kasong@tencent.com>
In-Reply-To: <20261216031855.937946-1-yukuai@kernel.org>
References: <20261216031855.937946-1-yukuai@kernel.org>
Subject: Re: [PATCH v6 0/3] blk-cgroup: store blkcg in bio before
 blkcg_mutex conversion
Message-Id: <179744417742.354871.2554701747343310528.b4-ty@b4>
Date: Wed, 16 Dec 2026 11:02:57 -0700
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

On Wed, 16 Dec 2026 11:18:52 +0800, Yu Kuai wrote:
> This series prepares blk-cgroup for the blkcg_mutex conversion in [1].
> Bios currently store queue-local blkg references, tying their cgroup
> association to a request_queue and requiring it to be rebuilt on remap.
> Replacing the pointer also requires a way to find a dying blkg while
> the bio still holds a reference.
> 
> Wait for old blkgs to finish policy cleanup before rebinding a disk,
> then replace the per-blkcg radix tree with a queue-owned rhashtable
> that retains referenced, dying entries. Bios can then hold a
> queue-independent blkcg reference and acquire a queue-local blkg when
> accounting or a policy needs it. Non-root io.stat accounting remains
> independent of policy activation.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/3] blk-cgroup: wait for old blkgs to leave queue before disk rebind
      commit: 534982cd0d96858b3f694c3a690150d571c69786

Best regards,
-- 
Jens Axboe



