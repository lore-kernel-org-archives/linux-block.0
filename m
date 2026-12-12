Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105739;
	b=qWpTEmPRN5aNub3CLxaaFFKky1d3diXU/nfqiFhxsyvVyrKhmyg/4XEjJULwt7skbwQz
	 eixJJUYj/W+skQAyme6pA5MYKabHtlpxWnMEd8YnfIFCeoUyMiAX6s8PhgzbhlyBhy9/W
	 72IpROKdag9q/kEBidk5OG9Vm7EPI4m7c/lfPuJ7XmLMIoVkyiQuHVGPLOapPQhyrBEQL
	 RpuLBxkvYljVMb2YIdda/pUBG6+EYgnJh4RbdPuu53fltbmaHEORZkCuMttLuQUO61iS2
	 EB5kPz+niTu7gBLhArsP1wC0D28fYN+OBn96Bsr+74sMC5+oQvfSanzKs/DxTx3vPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105739;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vlu94KWleD1o/D/Jkm7MeoITferwjZQLpQIDrdAGJR8=;
	b=GEiS2HK0blScJnf55HThRlBm9+f5rZhk926kIOaD+egP/+tXNd1c0BrsWxC3yaFrrICk
	 dzk2Dty/GKL9Fq2tNaXHRofb5U/5a8dhRjKWqY6bz0iWRwshv1uLguJ7SCb1UDCezSjim
	 uMTjdUdV9R0LdbAO2d+22L8t8Hpha5AeP1R8idzIaR6JgZzVFJ+4pgPFsG5n/+y7QI/Vf
	 NV0iOwNJt6KVucucPmsCNlnOkzAabdg2sVMXwOvy4q1tZGewgZJ77nUrNoggJY+uQ3hXL
	 AN1sX/KeU45ziXt2AJ32zDvJZ8IK346iumxHidwEYpUtViOmo7X8LVRdQx/UP3ORKuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KY4AMOLJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83BE0606A32C;
	Sat, 12 Dec 2026 20:02:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KY4AMOLJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DA6B1F01562;
	Sat, 12 Dec 2026 20:02:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105739;
	bh=Vlu94KWleD1o/D/Jkm7MeoITferwjZQLpQIDrdAGJR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KY4AMOLJJQ0xWyym3nXzb8xMErnnaeXRT6MtiVz4+uJqE3Wj6ibYtGd6TicksQvLb
	 89TH5ojLc2sWTt40ot4LNEMZo1ii07MQ0E3HU9MwjUeJYxwBjXYt4T11AMSzct6yMJ
	 Oj+D8blhG6HYFlqDOvMf16Umsb4cWVYoGdtt8UsLJRjnN9g1b6C/BNngrK/zKE4auV
	 BsOKmaK7YDjgroupymJywU3eCrdyEqZg88vGdXLbfQGUSnHHq0JoTkkwY9lCPscSw5
	 o7Y2nW9BFR3G6kyvyFnUQJYk1asj2YAi9HTo5TQ8EHxYE93X7uGsoaRxb8dwvBi3+r
	 JQbfTjCvlpoRg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ming Lei <ming.lei@redhat.com>,
	Jens Axboe <axboe@kernel.dk>,
	Josef Bacik <josef@toxicpanda.com>,
	linux-block@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y 0/2] Two blk-mq fixes for 6.12.y
Date: Sat, 12 Dec 2026 15:01:52 -0500
Message-ID: <2026-12-12-1-daily-reply-0008@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
References: <20261212-blkmq-612-v1-0-331bc7ad0c1b@certik.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> These backport the fix for CVE-2026-139120 with its upstream ordering
> prerequisite.

Queued the series for 6.12, thanks.

-- 
Thanks,
Sasha
