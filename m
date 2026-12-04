Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796371341;
	b=Q3Dh4SlQjmnHVAc5Oot7C0YmVKnwgjxhdXtGpXMQ56wq/a4r8/qb2ablVmIBNaulzi0i
	 J/wk4Q9jmdu0GZIu+ixaeeOVhBSeN/vjnwMskhxXvzXccI18fLAot9br8/mFVFGhVgdAC
	 lKcmkwSsS+O+GZbhJ0xpmyXBdFNTCKahltpj9AO13feu5ejdznkVhx7LvkX27R5mNXfUK
	 ivQDN6lBhEzDWJN7eqmHRBuUG5KOMwnqkWwQd8R73Bhe4OgrQVaYeKCek3oqwTzQEiV7T
	 4W0GpdBgOzoV2CZJgRdCwcr0UubZEZDlRoqYhehxPHVUizZjJ1aNLlifbZZJrcwr3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796371341;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=80cPg+JiL5SvZh8Mz3YJhnLkBTvbLfrt82KO0wZ8Xhk=;
	b=mgiEapFDD5idJ3plE+5X+jj9JoiWOaIDwl/djfUGzAMSWfvBDw6NWuhnUEzjTvxK7d7F
	 4nvXjpM1OIETTkKZg9il9QLDp66RBZzBC25Dia2cPH3in6VQlsXLg76ajecPWNAQ3PAhJ
	 dZW05shEeKT3g9IY+3Ghjdi6Xc4vJ5SeJFrwezoM492X4ystFHmNNGut5qTgz6kfW38MN
	 7lqWH74Ml56G42yw+47BHyy4P4wpyeSeRbKXilANhMLZyLhZZSJd0EZLoUClhSxePhZ8a
	 bzzcmW+hPnk4/FUr7bIciqKchjKo3K3By6hR11/GCFH8Niws0m7LolP6SJ9bGID/gIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h574EyHt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED82606A322
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 08:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h574EyHt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF90A1F000C2;
	Fri,  4 Dec 2026 08:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796371341;
	bh=80cPg+JiL5SvZh8Mz3YJhnLkBTvbLfrt82KO0wZ8Xhk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=h574EyHtSNdhhLNL2bkZcyhQ3GhiOjoXP0SaAUr/xoy3IDPUrylxUfPx1QTxeJxpw
	 bvnrNngMgYK28S8uHvCTJB+HUP/CoZUbp/46gxqHMBM0Pk/QmW+MKeEegoaxq3kk1U
	 3s5JmnECUddi1929Uzg0dXiZVTKwEchnn4ZyxZV1C81KqFGzg9UWT5kMO2r07XTL5f
	 tmjV7XPtfF3qGDtrYNQ7GmIbOaR/4AC7qrRnCLAPXBbfUMyTqQhqiw0ZhXfvDWEceC
	 lcFP2boQ4/FYsZV8PhsN72kkMX8HR18nqOVUKIjo1Mdb7LIZKr/QXr0uQiI3f1dUSF
	 +Rk7S63jEK5vA==
Message-ID: <d2cdd1da-07c7-473b-a4da-20d773d62cd8@kernel.org>
Date: Fri, 4 Dec 2026 17:02:19 +0900
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] blktrace: zero out blk_io_trace2 pad
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>,
 "axboe@kernel.dk" <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
 Chaitanya Kulkarni <chaitanyak@nvidia.com>
References: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261204075018.2176638-1-johannes.thumshirn@wdc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/4/26 16:50, Johannes Thumshirn wrote:
> In record_blktrace_event2() zero out struct blk_io_trace2::pad, so any
> uninitialized data in it cannot be relayed to user-space.
> 
> Fixes: c44347d60626 ("blktrace: add definitions for struct blk_io_trace2")
> Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
