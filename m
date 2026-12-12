Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105753;
	b=YX+D7t9U7XVn8ciUsGCCH7Sr561Ar0Sf/DD/fF2mQJM5dnRBmgO2wEbn4144jREoHz3e
	 xgdhlprPay5X36r61BSh+5J/v2lpmHOUUx28xzwR2nYT+oMPj63KMXic2tjn99Iyr6k7K
	 sY0uFGZ35mqSyF+pIC8cdHh0aa8v19PP6vyDuKAD1sGBvTcB7ckuJc1p/6oovXTojx4Ma
	 9EFNm8o0cXSjK+LecFrCp6BvZvjONkylPVDirqYvE0Q1TI3KjskVB9tfRQ8bIDKAwKyID
	 FJRbwjUv8Swc5etAvfiRdLKAacqGgwIbbsT244QQuT89ipeptW5kCLq0HKVPuSTgE6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5eIkykiXWMEoXyk2qvJmu/3rLoBSbjK4edQdmJYy8bk=;
	b=hBpYAivuZJCDqk/LMz8HjCa1FQh9JhG6HlKdN33siV0YuwlLyC5aQeHos+wGQ5zdy0XC
	 lt7SHR6yvBf1ulzgljrzvg9l9V54CXISnrhzZO7WKmY4IltEwPxLxGQ8gBGZ3642xV440
	 8psZHJZDuf1Q3CIcjG97P6Zp3xS0sBJx2doeng9haRMJGda/oENvZfrtuNB+LrqWIJh+R
	 FpAKpZ6b6alE1gaDEbvizpijXasjYEu5E8HEUEp6e7vsWQ3q22p5saTyTNzryJVNPxzCh
	 YUfntSYxl5HG8i39nEJrU7dB8RC6BllCEbjX8w5Pz6ypwEGUpSBKoT33tZ5/XQtZS0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFfdx9Fi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2C5606A32E;
	Sat, 12 Dec 2026 20:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LFfdx9Fi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F1F71F01562;
	Sat, 12 Dec 2026 20:02:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105753;
	bh=5eIkykiXWMEoXyk2qvJmu/3rLoBSbjK4edQdmJYy8bk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LFfdx9Fi+PiA6DNlUZVVkvXhq3CKa5hgmNefLyuWzoTKDI0emapKm+LjHxJpKD4J/
	 H8v+Cq34vaWfTdntkw2ofAQqhIN5Q+mydx++RrmO1Z5NQEFil1hBBmxjZAYX+l0b9M
	 Qwp8h3pSDLxowxK5XgGK3DslvglBeL8q/nrk2yPlj09Ok2OM/x3HF1DZMTSFBF0Vq+
	 FIBWJdg9Tn/bqOKnivdLzazTmeJLQLPgst4vBx51g+XqLglgW9fGCXneQGuoovxqOS
	 uBU54m7JnbBBRGLkV9jX+8xQGfEY/zPZv8fkFQ7giCjPSHJ8utNkrxydycmIkHP9R1
	 n0i8rWvNtcOIw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y] blk-mq: set RQF_USE_SCHED when the operation is known
Date: Sat, 12 Dec 2026 15:02:05 -0500
Message-ID: <2026-12-12-1-daily-reply-0021@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212-blkrqf-612-v1-1-33b91ae6fa4f@certik.com>
References: <20261212-blkrqf-612-v1-1-33b91ae6fa4f@certik.com>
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

> [ adapted to 6.12.y: keep inline depth handling and cached timestamps ]

This changes request timestamping on 6.12. blk_mq_rq_late_init() calls
blk_mq_rq_time_init() before RQF_USE_SCHED is set, and on 6.12
blk_mq_rq_time_init() only stamps start_time_ns when
blk_mq_need_time_stamp() is true, which reads RQF_USE_SCHED. 6.12 doesn't
have 148e6968f678 ("block: set issue time stamp based on queue state")
and 746fc7e9d459 ("block: move issue side time stamping to blk_account_io_start()"),
which moved the stamping in 6.13.

So on a queue with an I/O scheduler and iostats=0, start_time_ns stays 0
where 6.12 stamps it today. Kyber then records the whole uptime as
latency and never throttles, and iocost skips its completion accounting.

Could you send a v2 that calls blk_mq_rq_time_init() at the end of
blk_mq_rq_late_init(), after the RQF_USE_SCHED block, on both paths?

-- 
Thanks,
Sasha
