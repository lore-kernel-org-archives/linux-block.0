Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231018;
	b=2YP/hxcslu1wsSKioyRizwwuMlywyto+vEL6Y4W6HNs66r8l0bJ6CSsaqky0ASH2BNg6
	 fksnY9ziBvYKS8OKPTM7YqVhtbFpmDeIaKQv15BOheDc+p5VelHqUSli171zurdicoRZk
	 J5amiVK2/neB+CTZ2WBvv7Hf1smT0y2mOkdQeIgZmoV/e9sGqmj/EDrX6ldq9yDxQAmQ7
	 vsdym2PnL9sjfs7VNR42zR9peORKb7zSd/fiwgoC/eTYmcus99nRdZh/DaQa5SJV6Kj98
	 kujtBm9UUolp9RKsK2rjkIegk8GZYyg3DBqq9tEt76Gz0G2blHjjWm2gyc+nLNxv41A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231018;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=M295/1dwdRFI2Gu2RuSYRZHiRNbG81XMCqPIdMnWPE8=;
	b=beTuPYaT0v3DyP6+BXKtDvT4dXmnag80EdGC2oh1k0uWhtMmiej7DQXyXpo75/Wa4gyu
	 hFDWlGXlm/hYT6AcL/qr5c19QdBPLqrUMoz0Ob7pm8mgdeJBF5h0GG6b1/vSQEWlRcseI
	 +0yCJ1OJydvVUmMlMXY3cAKu+3jjV+qvuo4Q8xaUXNK2VQ5xLv/3Ge3+CfjSWS9x33IAv
	 djkURhHRfnnh5mpslhIdHwOh3ksM1wbrk3EFoWIbK+/LzdXh8KsGL3L5eICfTXdGF2n8U
	 kdpRgMnKocsa8WoVnvjBU+Zj03C/fcZt86UJcSfPQRp2N7NlsZUSmfHhu3Oxar6780g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LB00RbXx;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABFF606A31A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 17:03:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=LB00RbXx
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so3378411eec.0
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 09:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796231016; x=1796835816; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M295/1dwdRFI2Gu2RuSYRZHiRNbG81XMCqPIdMnWPE8=;
        b=LB00RbXxwUESG8E1RHuhSdJsMoyk2Q/EutZD7jhuAbRw4wWJVFlQRgMp5X3ROzfslZ
         gWT1hyzjjolL1Zoo+dDjzKk1Wnag846sDN8MerQpS5d6zaD18PLvXU4bUOa3PEZoGhkU
         EM1J5B+el1MA5xIufuPwR/23vuiT1y8T8jLFTeCsPvi/SrNkjEJ3kvxEGZgHwBxCtKkP
         Yngyp8BQF3brFnfgweEqWUHvZRBHWWidgk19hrbo2SFhxknQlLiez4dpF3cYeOC1rOC/
         78OwaDNiE/nZ5sIwMGidcSE/V3Z2qFYtL1F9kEgjiMYzakRyNtYxRRsgE69r8xv6kf89
         4HOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796231016; x=1796835816;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M295/1dwdRFI2Gu2RuSYRZHiRNbG81XMCqPIdMnWPE8=;
        b=TAcvlTpdNLL7A435Q1tHxpjP5k2Lk+JEbqvq8qXzjL6HIupnPPDOGGr0Sly3awNLf9
         gP1M8hl6kuMJmve+nBckYVCQohlCJV8EIgrze5DVnCgluWK9AzCXYLNw8bdofcFI5ap0
         qhtYrzWT0o3cRfkiJQfujwmwdCPyMa8EPYYPmvppJ35uWu69Du51/13PmTYqOqXiFrys
         6MexhlQbbsP1PgEs9qk+xMBwnzzI1nGWsgXr+QVskorMZTXpjMNpR2yPX+7hOi93GOFs
         saDTDI+DG4gWB5eRTbw0SBniA+qYjCARtVDlDUC/e8KhvB8uqCGksE9dwdn1afDRA3SM
         Hj8w==
X-Gm-Message-State: APuU4Z9+kZERx4M2plW/l8c3JwgV5lM9xj3FWyRx7uVRAYMPw1L+/Q2k
	YIP9m3yoUrU1bWhneZVsA/Mdc0yzZTrvSsn0mFGPFNtPKsIglWPxJA15QPjOHWiCGfA=
X-Gm-Gg: AZFdTZd4j1lJ1sMeGqNSgwQMSjYUzz/oXOabBbqPIsLPsBSTx7mQmM50B0/u2xE8wd1
	S9sdzBeIsi7lJ/X13Nrsz2eV9Lq9/CjBoZA6iJpCpA7NFy2ne4lHWDggCTkCOpz2ihSYb+yMo+z
	v5py6NJbvhcF8bbP7/sV0U5ULYp9OgdGfljGV7Vk7dS+KtvpJaRevPb0Ofe5ZEX3JeCVW01AqIJ
	Fp0T5LVlx2gKRO8FEX4Gt8BWpZh+j6GVZMSmKw0uuRgwZO5Bq8Yd727Fw2iCKN+JwU+dAgunTEh
	T8hFkinkMw5B8rx/gHHD29AHGFrxx9BhkiA5CSjGveZNI9VYWdgohnl3zJFijyX8MWoYwMzNvmY
	F0//8gMvlubrmdUiVCyD0LVlEnHvGr0s+eb1u0aMSt7xfWpgWmdBrRJi+qZFBazUXfuF233VB1j
	Rc/jofljHrImsYN8UYH3Wi3MdxEyjR40NBVqxWyoc/jYojv1hgopuh7JTdAxCbbfOr7PvlqTmAW
	PDPcNzXa2KkGQ02ZT2OvtymplE1FTK9/mJ8KN5mCA0y3bPKSM84IwUR7hn1we0lOa04x3Ptfb+J
	l8h6U83/4NO4IBz4Nqz7oP+tLNTj50FR1f9JWQqcfYoe7MshTVZwrZlccCQXvPddgA81Ez3wy1D
	8uwHwQLJzyIIWGJV6VDCwOQcjq6DvG5pETv4zTJqbM6OQfsKQ
X-Received: by 2002:a05:7301:4606:b0:380:d1bd:ed2c with SMTP id 5a478bee46e88-3856f54aecbmr41278312eec.27.1796231015653;
        Wed, 02 Dec 2026 09:03:35 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm33488833eec.22.2026.12.02.09.03.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:03:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>, 
 syzbot+01c4f5314d8c18f22177@syzkaller.appspotmail.com, 
 stable@vger.kernel.org, Andrew Morton <akpm@linux-foundation.org>, 
 "Martin K. Petersen" <mkp@kernel.org>, Ming Lei <ming.lei@redhat.com>, 
 Hannes Reinecke <hare@suse.de>, "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
References: <d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org>
Subject: Re: [PATCH] sbitmap: Clear alloc_hint and ws pointers after
 freeing
Message-Id: <179623101459.89333.8272521147064381902.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:03:34 -0700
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


On Sun, 29 Nov 2026 16:41:36 -0800, Bart Van Assche wrote:
> Clear sb->alloc_hint after calling free_percpu() in both
> sbitmap_init_node() and sbitmap_free(), initialize sb->map and
> sb->alloc_hint to NULL up front in sbitmap_init_node(), and clear
> sbq->ws after calling kfree() in sbitmap_queue_free().
> 
> In sbitmap_init_node(), when kvzalloc_node() fails to allocate sb->map
> after init_alloc_hint() succeeds, the error path calls
> free_percpu(sb->alloc_hint) without resetting sb->alloc_hint to NULL.
> Similarly, sbitmap_free() clears sb->map but leaves sb->alloc_hint
> pointing to freed per-CPU memory, and sbitmap_queue_free() leaves
> sbq->ws dangling.
> 
> [...]

Applied, thanks!

[1/1] sbitmap: Clear alloc_hint and ws pointers after freeing
      commit: ddca9a36858827c444debd532a911d722355ff52

Best regards,
-- 
Jens Axboe



