Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182767;
	b=tQE3YUIrAPfqzyEsR8QoBkuZfEftTfhO04sTeF/bIwupavTzu1F+dv9alSWjOsIv+awo
	 bgWw6zZxIHHFXTo5y9B3ayoFiU6JQK+4F2DdHQs0Z0EbwlI2t7vXwV/d0BOz3n3Ueae3I
	 D4I1uk0ghON7Fj4S7jAV4oREQo5DenbBRID+b/o3W6wp1WuebYfFes/NQmGh5A596IcA2
	 zg5tvQwfhTgo9rDnbcbNV510i9zmG7qsxy3pxJlxhyPURLea7R/uiOPFeE2EjSaDkjYet
	 wfj5F6A4p6Wue+ydQx++Ev6f0RykPHKck5dHlUuvzi/UbNJTjWgrDZQBtKDLwaBf8rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HUcR39CeHlzoEqwJkJmiVIxIG2bkI6/Zl/GiG1TuvwQ=;
	b=Y686ywP4WRhDtNWJ/ONFA0/O3SX4Vs5FY74mP0c4D4MULG6Lux+pE/LEebg92fCTGAvj
	 pgWbPd8NPF3b6JvRkPJHP0Vb4A9+zhOyA8tBosnDDfhZgxbPVqEK/DSqBLZiMxEB1pYJS
	 kM3gaF/6nUuSpDX1PeCohJsLq4pxskdfgpSdZkDy5j0sigJn3H0iy/q9BIfYcrkIWxBOv
	 Ud49bIIIXCtv7jKrgsjQz/oVuHlxJXvN0aRAH9rhO5ypyDQWexqwBfFLuE9QJO9Bj4nNJ
	 k69x6AckyCZ8TGRoZ/EHolYl41YKpVBhOA9vtEOj+VKtZPxJ99TTSCViQaphmA/Jt3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lD/o/6A5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E723606A32C;
	Sun, 13 Dec 2026 17:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lD/o/6A5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98A21F00936;
	Sun, 13 Dec 2026 17:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182767;
	bh=HUcR39CeHlzoEqwJkJmiVIxIG2bkI6/Zl/GiG1TuvwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lD/o/6A5YlgadAhKqFMHBWWF0fU7L39E+I55teJS0pQqamI3SQdXfGoXlNqkxV5hA
	 6Yd9tg3yxJ/4H3DUCP+CDAC9+lkmeZiCUf/6OSvrX5Jlw44Y0xmJoDh0c+7uMyTiES
	 dkiqf9KtPjkVc+mUzE8jBaL4Bvy8KS2A13tlqJAzsvVNO5FZKn2kxmi3yCk2mBmPeI
	 2zJoPPnsOjc5hTaRd7jXJWEwPCryLxfTNis6deWXz8jzl0+GC6Le+NTv6xi72QTXcl
	 8VREIVpboYj5/z0LcLJ/r4ZPjo00nzuOJWsWbAlVLlkw6O69u3Nidot2vlaPll5yx8
	 xfoo9S/CMJGug==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	kbusch@kernel.org,
	axboe@kernel.dk,
	linux-block@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y v2] blk-mq: set RQF_USE_SCHED when the operation is known
Date: Sun, 13 Dec 2026 12:25:45 -0500
Message-ID: <2026-12-13-1-daily-reply-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213-blkrqf2-612-v2-1-77bef79cb63d@certik.com>
References: <20261213-blkrqf2-612-v2-1-77bef79cb63d@certik.com>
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

> [ adapted to 6.12.y: keep inline depth; stamp after RQF_USE_SCHED ]

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
