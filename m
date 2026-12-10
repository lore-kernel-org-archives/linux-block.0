Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796936692;
	b=jgUv4olXrdbD6xFkqPCnzwzVX4cU5xAzQjXNdMHDGx9I1H6qWwGTd4dCGe3Vu23ki4BQ
	 Zllyp5TCocAD8rzIyN8FpxpuorIxIAhPlvItF5BA5zFUWsCet7B73ttUw6Oi3lN8+mEXl
	 T4AGXA28Zunn5HfCj3Zy9ACF5/kbA0rgHkmgF42cFBmWn1bifa0lAcXpOjEp14Von+jLp
	 Ba7iLWdA3FeC941v4X2rOy494OXWr0T6ZkRXYbZeHK1u0lYow59Txy3LkrKrHtrhARR2p
	 D4Dg8NrGotpzfRCiZg5QhzKpe+AjKMaWeBfGGZHoLNiSZwATvTuZ6cZe+b1UC/Hljag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796936692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=TKxjW94DeOjjKbLmuG/PoKBjqhMCOJ8Ggb3GTBJ8Ges=;
	b=Z/tuTl4mswIb7AobnsSibtriraYeK9y8ZKCG2/13/hQbflL/NIy3DaUWbbvvFhfTtqj/
	 1/qTE8HA0aF7nVnN3UTcjUIcpsFyCMhVeRyxxzdMy00a5XKA+V7XIcBwcnmXey6C/CcTv
	 +vut+gqvHoVvBUEjqZI/X4hZWAoAezQ7i+BHYTifpmnLBUJMyTG0C2Ytvv41KWCPJh4b4
	 hr2aYXwsXlDC8Q5z3/1FhtVF8K6PZk7Inm0N0Mhc3WJMdcfgQRaJuatuavhaRnFcSW1B+
	 S92J8X8I5ozibiieQfjb56GOBldycXQFLsW1Z6pO/hedw5Py/+RF4IqValKBQRFWXNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YsLRRk8F;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FA7606A68D
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 21:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FA7606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YsLRRk8F
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3874cf7625cso200354eec.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 13:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796936688; x=1797541488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKxjW94DeOjjKbLmuG/PoKBjqhMCOJ8Ggb3GTBJ8Ges=;
        b=YsLRRk8FmvAjyfAp4wKH8wFHMekEYv4K64mKBzsn6ClkGqr14W63uZCwNI2+BG3kr4
         zaEjVuSIvaclk2uY7po8G5aBBFsRsCZ1/5bnK+31s9479ZAj8vk5XKUTyZCBn0ro6fI2
         bwjuzbcWuhXSXr8FWo8+bQYJlsjuwWPogbzOH4D3v53XwD2mX9B/uwAf3GHjNsopcI5L
         35DLb8TuxDVAlOUDEZaZFakLC14oyPEd2xAQrN1ChancZVvz3ScyBGAIYPFkEHRPtX6+
         DrMINhO+ip9q1rlH/+j2zYwpvEncmS61TpTvr2kO4A3PzL5zkOAD3eE+IG0Fr0kUku8o
         7AWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796936688; x=1797541488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TKxjW94DeOjjKbLmuG/PoKBjqhMCOJ8Ggb3GTBJ8Ges=;
        b=umfoVDAMJzHKfNtDnL6+aqpRryoEjs996ky/23sqGil+lFPXUXayuB1t4LNIQB2zxz
         xX0lAOLb+Dl2gJsoqDc9DpIvmU0WGpTaC73qlrknc/m6O1kd965dmH889/VruvWO6bK9
         rnljMoACAlMOlIMJ/KwIJ5goYlJ7/uwKftl58qxXeC44B+DkVPudnSEZTNbjPjhsQ3NX
         KfiYqyO09Y3tmt0L9x76jTsaIYwbimD+K/8LHRTjhTfzC3VYTxyiCos/4nnw289gFIri
         ko0OcbKaKA0wcJq6khNEbyVhUdlyXurgBdfM60UFUR2hnX7tLYIda+mURztkWJUrrN6u
         0t9A==
X-Gm-Message-State: AB4q+uH2cVrkbtBndQANeDfjQY0paqJqBsPnKzmuAzR7BhT/tfGmzrbZ
	c6dtCBYdcx7/T8a0W11Qik9yglWhL6wFivu2gAdDp8erqHuT7006/VSTub8bZ6WBZfeQ5VuvjRu
	Grbcq3EA=
X-Gm-Gg: AZFdTZdfigGBW/ofhRJG/gGnGOro08TrozzogqmmmDXyirdK5aEDBGB/om+v8hILRVK
	UQk9UjZy3NBU1GrYHld3Gkr84VvHXoGFPcvQ4XdueSAxU4//RC9r2mhWTeLkloxyq/mCkQ5Hlpe
	VtIVeAS5tHM0+86yUAng8PuqenfuMvpzr0AxNixgFxjH79ZO1QVkPgldKlo5E69i52ecgwSPzkL
	Gji7+xP0TrMYj/Iu4/4HSurhYDb3lBJ87I4BsuGY3oAtZMTxbYNhwMrdhK6RL/uLo42aU3wc+Vp
	+addntoRb6uoj3NMVeWy/o41oCJL3OfEVtag5QMsHUGevlkN0VKnJ5ai/FzxsTAQRGYBMjyd7Bq
	jzAZLW39/4OpuPlOWj6ZhMpIwD1Q4T06q/mLFU/5PW/KQbsBweNXWIOJtbw6QujbAcGiooaMihn
	6FWKkuynmdFC1Oa5YuJU0Hl/CPnIgldCHR94Rb5AA4BjoZGoEbjMQ3no/VNT+yXnBis90q79Pqg
	gy19Jgq3F6SBgO0kIk3vvkAeHJTBHkvaIzDGukfk96zgT2EmCLi7IelrfaZHQ8mFnYs57CFb1o0
	C22ESgmU4fX/565L+nUk4EoLKzRgOeGe1JRNTFkfpO0YNE+guB6cpC/r0Dx3ixlI5YZ1zN16gdw
	Le0aEU76N36ssRbAg1cSJOQme0tm8xtg/UtOdRHDbXN1fxhGV
X-Received: by 2002:a05:7300:4312:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389e34ca821mr403237eec.5.1796936688045;
        Thu, 10 Dec 2026 13:04:48 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e471c692sm133917eec.28.2026.12.10.13.04.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 13:04:47 -0800 (PST)
Message-ID: <d9f60fa3-0958-4ff4-943c-c28565520fe0@kernel.dk>
Date: Thu, 10 Dec 2026 14:04:47 -0700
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
Subject: Re: [PATCH] null_blk: unlock cache pages when flushing a batch fails
To: Andreas Hindborg <a.hindborg@kernel.org>, Shaohua Li <shli@fb.com>,
 Kyungchan Koh <kkc6196@fb.com>
Cc: linux-block@vger.kernel.org
References: <20261210-null_blk-cache-flush-unlock-v1-1-effbde2fd7ed@kernel.org>
 <87ecboq3tw.fsf@t14s.mail-host-address-is-not-set>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <87ecboq3tw.fsf@t14s.mail-host-address-is-not-set>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 1:27 PM, Andreas Hindborg wrote:
> Andreas Hindborg <a.hindborg@kernel.org> writes:
> 
>> null_make_cache_space() locks a batch of cache pages with
>> NULLB_PAGE_LOCK and then flushes them one by one with
>> null_flush_cache_page(), which unlocks the page it is passed. If
>> null_flush_cache_page() fails because the page in the data store cannot
>> be allocated, null_make_cache_space() returns without unlocking the
>> remaining pages of the batch.
>>
>> Nothing unlocks these pages later. null_make_cache_space() skips locked
>> pages, as it expects another thread to be flushing them, so the pages
>> stay in the cache. The next flush request then loops forever in
>> null_make_cache_space(), waiting for the cache to become empty. If the
>> device is removed instead, the pages are leaked, as null_free_page()
>> does not free a locked page.
>>
>> Unlock the remaining pages of the batch when flushing a page fails. Free
>> the pages that were removed from the cache while they were locked, like
>> null_flush_cache_page() does.
>>
>> Fixes: deb78b419dfd ("nullb: emulate cache")
>> Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> 
> This patch applies with to axboe/linux.git for-7.5/block with a minor conflict and
> is still relevant.
> 
> Resolve conflict like so:

Please just send a v2.

-- 
Jens Axboe

