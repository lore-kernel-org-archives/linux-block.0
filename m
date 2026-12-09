Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786534;
	b=oWE6onbAzwV+1zyycrRytjOmp9Uzse58V7SBlhSSURyi4ZFTlnM1Llth3ghAlCizAzqi
	 7WGD8w00ZpcqNHfAJXvcc1It9Amla+/KruVIrE9iPmpT/aVklDXGfkcRQiftkfEKU0uJd
	 9BMUpqIOkue3KE+MP/dzBN2eXeX9cK7Syhgj//NNxf+MYdTcor7Sp6unOBvYAHNvOHQ2j
	 Ern0fG5c/gQ85ZzPVNOZTCM4LwnycjYXD4joEVdtNwrr4VMLSzIL9mBi0/7eF1w3Sux47
	 YBDZ5/kqjQxrdgB4b0bYYv2lqjQcYGR/3u1+qIT6+ggKqaQybgwZHrr8VnjwSiMOuXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Eu4xT4SStuzI8TD48qDGH1QySy8SvnSUQZgUXQ4h4iI=;
	b=ngOIDqTFgKtMslxPk70UVFr6uGE8GefEh4xe52s6tSdu47lxJzj4HgAYmMHZBp7Kfppg
	 1/NW1Ih+jyE2MEFn6RKsfChOvvl8QP5jvAY2/yambkCcW8l610+5+wFPaYekH6NS70pRw
	 iqm4roZYFegFfae0fD3UYPJ0HwLUmo4nML3UXJGU/AQQloN/nF89BNhLr8C8BXHUMdjC1
	 3IeX3OAjH/RYlaEx3kAoRA+aic4URsYF0wF3ek4K5hCA+/7xM9h23XMc6seg3C7psF17t
	 H9iQzuQ5BnskHKSGkE4MFz5K/4DCSBfBNYCeqejcfaW+DyeHEnw/++foufP0oj7/Mqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xwvu9WoZ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98977606A689
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98977606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xwvu9WoZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so493521eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786534; x=1797391334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eu4xT4SStuzI8TD48qDGH1QySy8SvnSUQZgUXQ4h4iI=;
        b=Xwvu9WoZMHAoEoqULR32E9n5mKk7E2ahgyJRhFkjA10yGuF2L9qdDY1VjyjjC7pgpc
         WvE0zW8eVYqTsbCpI9AZcp/E6r4FAEkUr0UmPU7qbq6V1KuvBSNR2k48wTPgd8w9ldjA
         BXP6JKu18e8NjwMBJ5prdSeH1Jvky02fY5O2hSc0qgr8DSorwLZl8dwoJtMv9L0aH1X7
         AVbeJFNfRkT380Y0PNK+DdSip0oVJrVrJphr+CIHBR9hGgYQyoJM1RELGhgyvO25RND2
         b4H7bpcxeZYb+RLegr9IdZ0fj4J9a8/wNT81u6J+m+Hd/WMfy6RnCLY6/5IS50xNFHFn
         T8hQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786534; x=1797391334;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eu4xT4SStuzI8TD48qDGH1QySy8SvnSUQZgUXQ4h4iI=;
        b=eD2Gw55EqQLjmjoLWzhsQcJX4/OuYRJ9HoOIMkZjGF5b9uC0HzsMWNW567crZKw1Vf
         xdpRvoncJYSWOyvWxPUdvddRpMP6zCWUUto9Ic9EehZoRGLEamSLdn7EQsa20n91R9bH
         MxC5q1vqC1eLKSKjhNGjnISv/3EOBlrr6wSdsygLqpSLBT0Fb+3fbdY0T8PY8ghHfbOt
         zuncLkTJPddzvsyGOi6bdmsDEcT+CELa3X5yvQk0oC+XrfbqbPYcS+5rtCuJhFhBMSFP
         vFxaFWP5tBnP6Q7urLQWYGPKnt+hJDlNMxRS608EBD/w343SGjOa7HQoCfLW53je5Akn
         579w==
X-Forwarded-Encrypted: i=1; AL+hErHsemJtkz6SuKghk2QCc69N0zB3d6X/AU04tf4FZVJVMGXKhzEaDQPcQPt0yHd04o3/eWoMF4ZsF17ddg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEBi/3RtncgkQb1sbh1Wcn6W1NexKIBwvnf2FcmPEtww9ia84U4
	Z7eK8BJIZs/wCOmsxVHsiYRnkXfqEgNLxuSk96SquZkKn0x8/G6FNWHwkLAGr9eYkEPvmN7eGnw
	Pym1D/eI=
X-Gm-Gg: AZFdTZeFAG+EyDlMVp445Qlh2qkCMKa5aUAy/GrdhjHIrvvPxvcLsxlkAnoqYKiErW7
	+HJqMzWK+1qhw1mk7CyTjuKSNbUvEEcj4Etss9LIFau5dfbH/s3swpKQif0ZTd7PDLH/5H9XZ+v
	r6ffJoknAJJL72KphUOyisPzqSk8I2lThvCa0+CCQZWGtQmxCqR28DqjhHOm1KoY8cmapQfYbgW
	QYKeGgo3kwjQ4Crgp44VM2S1n0u35dJ1/rOP0Sx+nTdiSw3uUgH7wahKoQMJONyX/g2hCzfELyI
	99hNm200P5DPlXNrHAYYXlUiZ/yzVpy4yEz7eByjxIAwicjvLMSBrKH/F+PmlMNa3k/GqraNZqC
	7bhvMUsSUmkGVtbNrFsOmoNzvQU+HBciOHRChJOeBA1o1/Um7sOdGrY6/+JX+Dd2Q0pTVJ0yhog
	EuRFwTxHM42STzAShSQs9yWPwPYhJc17QSupTLJxHJqBLYxvAdNDnMv+bO8Bd8NqO/KPSRv+E0E
	fgPlLjG97Ewhv0EYk65F1pcQofNUz8DnKdC3GhuDT3ACg35btGUC1WM5JUoc1hz0q8+bfv555qR
	zs/Ntrhn5djBTHO9VQJUA8X8+4PCo/2Mnz5ynl9VyVmE2upOlh02wje/6XAmUzeVdNjBrAtkB5p
	gcTLaEnRxHssNh6mQNzQcH+X8U1r9BAWh1miIYKR3i9iBiARt
X-Received: by 2002:a05:693c:8202:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-389bc393a52mr1467591eec.29.1796786533693;
        Tue, 08 Dec 2026 19:22:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Fengnan Chang <changfengnan@bytedance.com>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-block@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261202080930.1338801-1-changfengnan@bytedance.com>
References: <20261202080930.1338801-1-changfengnan@bytedance.com>
Subject: Re: [PATCH v2] blk-crypto: clear REQ_POLLED on software-encrypted
 write bios
Message-Id: <179678653257.15559.9999007463362188088.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:12 -0700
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


On Wed, 02 Dec 2026 08:09:30 +0000, Fengnan Chang wrote:
> blk-crypto-fallback encrypts a write into new bios and completes the
> source bio from their endio callback. The submitter only polls the
> source bio, which is never queued to hardware and never gets a cookie.
> If the encrypted bios inherit REQ_POLLED and land on a poll queue,
> nothing polls them, and the write stalls until the request times out.
> 
> Let the encrypted bios use interrupt completion. Reads are not
> affected: the source bio itself is submitted and decrypted after it
> completes.
> 
> [...]

Applied, thanks!

[1/1] blk-crypto: clear REQ_POLLED on software-encrypted write bios
      commit: c392ee1c468c45a80af84a8a5c5f8e832b3fe9e1

Best regards,
-- 
Jens Axboe



