Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625991;
	b=aEOzQDh2rDroc8UIKVR5Xfe6Hfs/2ImlMRNwLJr85aq1B8GCmfU2LTgShNTjZZnVfSCL
	 06jT8nCd68LlZ6BR9NVdkrxL+V5WpYxNSJxDg4U7nPrNfx8DHDOseM3XQGc1dtrK3Ao9/
	 0Xh4XNVSawmcfSOrHq3G4HoyRGU9FlKt4HORvEF4MwPJRpLCC8u7X4pisgj1oT+Kc7l8b
	 bzzw7MNM1I9cqDsynuacoumh2mEuvUCNJKudsxgCrDyMkFcN0TX1jQPHSyIHTDmJy4ivI
	 0BX5ByUbQHaVUQgOCatpUrOPVm9scywXamS885DFVi9vlEwl9prk9kdz35lzYGJeTOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625991;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fobTb2qEwGZJm9LGY5MsPQgIJwd19dfxIl3qW0kVuBU=;
	b=ma/Fjrt7XT6RTFsGRc5NKDlGC6IlPfkT/tR/28ylJSa3qbEh0L1YnpniI6oMUOQnLRLD
	 r4TzPHtp3Hq41XF9ownk7sLzlgxDacHHXMGUexyWbXY7W9BzAlh31YjGBZttHqAx/WAC+
	 yTi3WZCUDUgABKQuPCSfO2EYI0zPgTlup85ABHK3REcDKyQxDuywD+yTmsCodOPHDrJ56
	 ibM2l0n9qzMpreEvQT4J4G2hqXnsJNEdaCn6sPH7G95Ka3Hphcwmxk3RV1vDxLc85ciGJ
	 mjzFwddxWxbQa6XNXdWRHdVV1Sfnqr0RQJgzuLVyroenvUrEcd9Js/g8OLPfF1jYv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0GkbiCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0637D606A31F;
	Wed, 30 Dec 2026 10:19:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0GkbiCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA7151F000D9;
	Wed, 30 Dec 2026 10:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625990;
	bh=fobTb2qEwGZJm9LGY5MsPQgIJwd19dfxIl3qW0kVuBU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=K0GkbiCZ2eG1WPbuN5wxkDbyMd48fvjyYN/EihLkNfvkxkHBvRRF36l6/IP/1LrEs
	 5wcSbMqEnnO2/8ww2yMvmp4y21Za1mBSzmqo1hxOnWxOcPSCTXniPNLLawNeavONBW
	 52iKlBKsocE58hdULzIPWqUtELEz8E/zHtmHCfFvbnb3BIdYgNDUgCHaDOMqQjB0GZ
	 gPoT5o+IC0FYmGBRjDVTATKjrO9jNiz+f2IQsK9QMaBWUUc4zZcBlelDiLlHuPviqE
	 dj9aBC15PGRiskuEfWVaAcHSRySQ5aClOM7uskcP+FCPvPvdDSmZnyCFXYRGpDmmbX
	 IJoT5psrZ/iig==
Message-ID: <3d463337-876d-4c9f-97fb-eb41c1b2ff42@kernel.org>
Date: Wed, 30 Dec 2026 19:19:48 +0900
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
Subject: Re: [PATCH] null_blk: Reject max_sectors smaller than a page or
 logical block
To: zengwenzheng@ncti-gba.cn, axboe@kernel.dk, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, 8209240404@csu.edu.cn, hch@lst.de
References: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261230-nullblk-limits-v1-1-b3a1166ed910@ncti-gba.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/30/26 18:41, zengwenzheng via B4 Relay wrote:
> From: zengwenzheng <zengwenzheng@ncti-gba.cn>
> 
> Powering on a null_blk device with max_sectors set to 1 via configfs
> triggers a warning in blk_validate_limits(). The old
> blk_queue_max_hw_sectors() setter raised small limits to one page.
> Since null_blk started passing queue limits to blk_mq_alloc_disk(),
> the block layer sees the user-supplied value directly.
> 
> A limit large enough for a page can still be too small for a logical
> block. For example, on a system with 4 KiB pages, an 8 KiB block size
> and a limit of 8 sectors trigger a second warning in the same function.
> 
> Reject both cases in null_validate_conf() before allocating the disk.
> Keep returning -EINVAL on activation and leave zero to select the
> block layer default.
> 
> Developed with assistance from OpenAI Codex.

Irrelevant. Drop this please.

> 
> Fixes: e440626b1caf ("null_blk: pass queue_limits to blk_mq_alloc_disk")
> Reported-by: Kong lingchen <8209240404@csu.edu.cn>
> Closes: https://lore.kernel.org/r/3b84ea5e.112cc.1a2b631fd07.Coremail.8209240404@csu.edu.cn/
> Signed-off-by: zengwenzheng <zengwenzheng@ncti-gba.cn>

With the nit addressed,

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
