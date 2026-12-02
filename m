Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219339;
	b=H/LjfEr8Xy0k3U9GAxeYa1GF3Jw9Uvw4DcB88e+XDojXR3doFOtfcPKehbwGS7w8y5Po
	 EGUquNggT3fXWtCeg+uWmTy+jskRBBzfuO83iwaE5jOfqUi3zYNLVt18A54nRvrWCRZ5d
	 65Qxyc24o0nqluARCQfX3UKrN45NOxqrWTSuqJH0wBAztAP/KloDU9PxPLM3+97Ce9z+4
	 1Yv/ZQ5darxo4HW3DkOi912wSFk++xXn2VHPFUOHZc0CYBM9CuNjWRjDPcdc2QDntywTR
	 PGfHJllQCuOlzxHrd2p2ZVvWQrIRaWj3RG7i5V90at3a/ZXlSnYyCLlqGfz6bwgRXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219339;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6l2qXxEazuZfUUokGhLLAIlqHujHMMchfTl4olHwvGo=;
	b=wl4JTPAXZoJnsktPz6f7DdCw3dyoh6ZWYK7gmhLuIIsKlApS/QKmCI6wMpcgaNoPxAE5
	 WkoDszDPjcPY5/Xmvyhw0toXgDW3DpU0uZZdlLUBSkFokmE9U4g5y8CFc3mI+MSOHJ9J7
	 GIuok5+Q+D6RGlc8zn3csZOzelSLaBNyPZDSVVOtXbyIh72OPghT85y95/b04euqdXKvJ
	 mVwF0WZhb/bEZtBscpzVnMWaNr+h6MubTRg9YnWvNtvNSt90ccXaWfBA3d0Z9a3oGOflc
	 QozcV8aeP9uO0MqTv+F9uSsCGqnqmyd4DjMBnMCJtzEgHGLpanlGXp15WrLOx9ZAIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpii9XIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7849606A322;
	Wed,  2 Dec 2026 13:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jpii9XIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 038D01F00896;
	Wed,  2 Dec 2026 13:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219339;
	bh=6l2qXxEazuZfUUokGhLLAIlqHujHMMchfTl4olHwvGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jpii9XISN5uFnqiIpKywXUD8WmAfzUmyQqvOlnSbbF8fiLybCK+8U0VWQzAgaWmWT
	 pYVYJq9YIz6a18Ur78WjZdeLS9wuUrhtInxezvyi/c6wC7PlYLK74FQGlB5CLA3qEJ
	 86I87Q52raoaexbILbnUdfslDdI7qi5JcDpY7D2sav8ft1+sqms+xuqiTCmWpWzR4D
	 IWk6VsaARrbZimJ7vmEMCMZbEzAGA3muEoSfUZbJiPdVZAO+fijwKH1WxhAQMzM8bt
	 86sdTTUzfeDavRDu+ISfFau1LsdeoG58aCD7HSm/UzJZdEVYPrmYWCElOeRebp2NUk
	 KGsaorqa5LlPg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	hch@lst.de,
	akpm@linux-foundation.org,
	senozhatsky@chromium.org,
	minchan@kernel.org,
	ngupta@vflare.org,
	linux-block@vger.kernel.org,
	axboe@kernel.dk,
	shenxiaogll@gmail.com,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y 0/3] zram: wait for backing reads before partial I/O uses the page
Date: Wed,  2 Dec 2026 08:48:20 -0500
Message-ID: <2026-12-01-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
References: <20261129-zram-sync-61c-v1-0-01e080d45ad1@certik.com>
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

> This series backports those two plus commit 1b1a4e4d6797 ("zram:
> read slot block idx under slot lock").

Queued 1/3 and 2/3 for 6.1, thanks. I left 3/3 out: 6.12 and 6.6 don't
have it either, and the fix doesn't need it.

-- 
Thanks,
Sasha
