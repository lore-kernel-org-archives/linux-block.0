Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551559;
	b=fvDzla2h4o1DTX9oSg0mHYDcQ1XhGodLlrXtKm3TKAiNAkhtzRdeLfbTuk19BVb5pO0d
	 TPbpEEB4fxXrqbanR7bTcVawEk7qzKcw1jPWgrsOQE9wGYF6ZxY7NQ9EPTzTMVGcvH1k3
	 Nd4DiM/rCHVHuqR6OEkNnTr3332cdNLO5xoisLLnRqeJq9JpZSNtvERTVbXg6qh/Pc0lr
	 vXp1qM5lHLwkJeLuVlZv9FM6s6D6cA6TBZO0dsrdgLXIYyHTD2irNhnFEtP4bZd5/HB5x
	 I1/GMMb/uB7hHdZ32JjRyONkEWluUUK097JY9rM0f9ke0Rm9kij8G2s/IN2YFKTVm5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
	b=x6ieZb0EE5CsEmrt78HtbKc2msexl2uCP/MRBu/zwRLjrVOtmNNCaASV//+LtT43jB0Y
	 yu0tqnymWck733ZBPP3UQ5Vaf3wUnFsNsxnKOnUDrFab0YGaEFAux06S82tw9DtVCcgil
	 gMhMuEMo8U2ulNH0t4leRY6YDHGj5J15CwMjC3W8eTjrehKMbjvOZ2wovpf/S5vLxuw5y
	 dt6GFPxwGQl19ROd4ptaV+RypJtFH+SgEcWR5jmEUJK/qVqmg3LY/LkxK1ePWPicuhTWr
	 59e+BdeS8p2aJhY+vOi75ZRFseqieHKJU98mrvUrZh+BFbGJ0EhSgv8gwAQ/q3nRaHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fRAqEZKb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5F58606A69B
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 13:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5F58606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fRAqEZKb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38a3a7cb097so11727097eec.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 05:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551558; x=1799156358; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
        b=fRAqEZKbTPi0xWsbJfGpFjXRKu2BajJDXCmu0TLlLC5JnWblhacvV/oekz9NsAT8T9
         Sjh+1EPWGf7ZE+/s8OSR1YkSX+rIF+CJypSPoZpyhokaWJodyKmUAuSAhOvQrShoNlUy
         wn0vriVBsXrAtXUqBAWOl218ewqIb7VmGHPgWKN3l7HSzyh6PAyiOxU3sJOPWFmxI71z
         sVE7hD7bQyDy/0y3lnYc5Ni6CDC/jid1/AM5qfR1jxxSintjfNXV1aEnGxnDG7390u7t
         gXgdLWr/9UAgc3HPofJhZHFadChqaHYHxv8Ck0eMpCkllgzMfWH2J/1LN4V5rTOoiYYx
         +LEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551558; x=1799156358;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EJVmuOZoa5La2TR1a+VhvsLlG5aKLWQuiUxYuHkXIss=;
        b=MiIY1F6B/cmQkihA5ZH9T4cNBSoRucMuhxtGCZNRNQHiIr0BJYrp4KOA69zbS8BxMF
         xRR53pz74C75Tyy4EV3m3yJanLtJ97AyCaZQSJHE4MInBWJFVxDvFWmjq+LHaY5syfwb
         lxTgaRmSs9sGszitaPqDDJpvSb2eEv62T9YC/V235Id03b3eFq1KG3/xCUkfTkD054H6
         tGdTu+wPVrfKiPgcE4E8n23FqFq6A3GcQCQRmASQLwbrUzj5cxjiE7Ym56Rcu/Zr9pQt
         ZMdS5gr5u0FTRDJRhLb1kLBB40+hNY/p5CyB/x0+oB8CECQwyc6kBx4bfx0jXc2CqJLU
         HgAg==
X-Forwarded-Encrypted: i=1; AL+hErGX6Py1suptzyHmYH+OTtpVoN4rsa3vpeqcKImHkqVA0U3TUjCMlVJ30rTHfDPY5mZ7IKkwQUkp8hsaXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtJvgJuYzYBDgWq3qpy2TLAfyZK9GraTLZUwPuhiWyWSN1yJg0
	vesKWT7OsNbt0FDkJqH/haPYbUGjlDYAcBjqV4g3kagzeY6F8+mctgRmbpZtBNRH/zM=
X-Gm-Gg: AZFdTZdZW8nbMsimof0S+npU/Ybb5n1CqNs4dZDz7Fvt4T1H6wwleL4HYwLjpoLL54F
	SWleOBN/b9wuXStgtcqTfBNLI/kYQ+4ItvVBqUmIPqXI2bfEzxllqwrx1gyJUXwhPM0REaK6de/
	WR3NwmDAWilUtUboSXL02gVVBtzqxTMNtQm/UABeVQXvdVXKL5UhdUf3VwEL4LYW6ubnri0DB1g
	zeyOq8K+NB3fLnN88sJgxm46/hPx/kDPzNqUhQ8BTmLAOI/lZTsCHr1rvkzgL8y4wCJhGBo+n+C
	tkd0vO0w4zraQ1rljTXqg9h2vnjHFdC4Ky+0lugsoG0MEd8A0s4sMJQW33pkDWBXzbO1f8LF4BZ
	1a6ESwYQxcupXAF+ECY9vMg1GpLOhueIIaZJFDnsW20yvqv3irzpmw+eGqCUIE6FxSAprK6qEFs
	Us94JZJ3QrhUsWcfkHyQOA+2uGewzOlfMX/FAml83Rkw6BNBmlLFYVbT4HHI/+8O9MlGt2jwxxe
	Y8kZLv/0uwCTMPPU8LzwxDSX5oFBd6hB69VgBi3GiPWhupIm3KDIWX4jJf6nHksjqlfMIEUADz1
	UD2x7UEzZ9kc58XdoPX0Ns9kbx2RvoksuAcHNfzpFQN04KiJzsL4/O6/JI8PycDEEiu/hknwQVH
	ppMpY9iNCQOCTWd0wo/ExvHmaNkzwnH7xE1FdzjUA/VyovZA81MhVa7euVNfdLGgf67/HacpSqZ
	6dLqb0VClkzOTCxgQDHQ==
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr32392486eec.14.1798551557581;
        Tue, 29 Dec 2026 05:39:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm60608043eec.25.2026.12.29.05.39.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: David Dreschner <kernel-2026@dreschner.net>
Cc: jack@suse.cz, dlemoal@kernel.org, cassel@kernel.org, 
 linux-block@vger.kernel.org, linux-ide@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224094135.3646592-1-kernel-2026@dreschner.net>
References: <20261224094135.3646592-1-kernel-2026@dreschner.net>
Subject: Re: [PATCH] blk-mq: release driver tags of requests that were not
 dispatched
Message-Id: <179855155692.250368.12333897620368761691.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:16 -0700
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

On Thu, 24 Dec 2026 10:41:35 +0100, David Dreschner wrote:
> Since commit 613471549f36 ("block: Do not pull requests from the scheduler
> when we cannot dispatch them"), __blk_mq_do_dispatch_sched() allocates the
> driver tags for a whole batch. If the driver refuses the first request,
> blk_mq_dispatch_rq_list() releases only its tag. The others go to
> hctx->dispatch with their tags.
> 
> If another queue that shares the tags becomes active now, hctx_may_queue()
> allows fewer tags. If the other requests already hold that many, the
> refused request gets none, and they wait behind it. The queue stalls until
> another queue is marked as idle.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-mq: release driver tags of requests that were not dispatched
      commit: b34a79b9d608b825670f608467e2ec06ce7d7303

Best regards,
-- 
Jens Axboe



