Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798552518;
	b=cssI1TlCAKwG9dZxCwCd64n+YByEdxfZgz8JY+V3ow2FkgsP1LTnothXrXL2bQTi/GJq
	 GUB0W3oOfWhXgJTyztyl1I9nhYNScwYJW9Ktut61MccCi5UJnK9jy1UDOXPRNwOwdzqq/
	 OjM7fmKPqk+MWVPOfTT8DBUXuvfuBfa5QUnPv7jmwKKpqHTYLLPyB5YP6SRoUyFwC6Ux1
	 V9GXF9pHbJsLn4rnr0uuS0yvmmus/KkgqNoxYxhp5/GItL8zIQ9FwMdXVMy1UJ8OQMkpC
	 3Kh9NxSswLPLbbKzKbExUxM7fyT5QAcBb6YTaNoplakorbMvenrAdeX/Nx58Xd7KglQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=oEF+ITNECdP6oxxlTM55WTMHDR4ilaUxae01Zv2LTwo=;
	b=CkoVVNCuBGQggi6rXW3c0nlmOCRuXpfFwo3eosAVv4ILEB3HN0Q1KNdB+seIc/UT5VN/
	 5I0s/85HW09+HXRqHldM4UBPfHFaj7OhIfNKYGgh4ZdtNcutsMfIMrK8PU9FaoN7Ur0QH
	 axiJJJokFDefX97R7qLizNqW93l2WvRY7omEKQ4VtvqLyv/Hg1cOQLL98FLkpzLmEJXtK
	 75UxiatRzTIPylMKKfsoQz4pTyG/hhRM+5uto7ut6ZB3G2TjsT/nHbaVSHptud4zhMmBU
	 eaag0/PXaHa47XCle0Jn9EGmNmNLJuoYSweEfxH3+WV8u1IsAxe1bnZfhP2dmyvvabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JlCzlCdk;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1217606A687
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 13:55:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1217606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JlCzlCdk
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so10373616eec.0
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 05:55:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798552517; x=1799157317; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oEF+ITNECdP6oxxlTM55WTMHDR4ilaUxae01Zv2LTwo=;
        b=JlCzlCdkCZ06llQUMS83ZnBIViOEzMjbU0TqvcjSvvmTSMNa9HgDbFK5ckUsDztgFm
         kDKliVXynfuKhKsC0puB3vP3gGjX/yYnKYyBiMzyJUhl//bpiG9VukzRQJC5wwOYb3cI
         9+Vwyl2DFJqlAdVMiGo400tDkkq3mWB1P+eOSWpg8YJfZMTpmAUl9dBOyhdXIMAycpMl
         ZfkKve4eZ18pveQfd67+Jl+MsZ0zdf60RwyQMTRdhZ8xNMtjjs7pRPN8v9jHCauwo7Jn
         f4ynBn7+29zMmoFTFDVFVMhI4/+ip8o0CE9VT/W6c6tS6QWGGQdH9GvaHM80fLNixV06
         mzIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552517; x=1799157317;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oEF+ITNECdP6oxxlTM55WTMHDR4ilaUxae01Zv2LTwo=;
        b=qt6EC9URQRmWgyLvYgZGokVNjV99fq95/jd5aWFPhNcy/8y0APfTvbVJkzVDdK3NLP
         bwc6Ds7uOnDwA1gmoxBBNJWwxk5zm8PDZEqlkh5KjAN82ovePgII2Wl+pBfZs6zkqZMp
         dwq3s7THvMgQBwZoIVw812M0QROf7zgrysOuBEtmBMpj7pRnIA8f6j6lII83OE259vOj
         bA0s4szIhbsF6c471H9QRos8AwqqFxSFjrZDAC3H2O3hYnUMDnu2LB6J1jPSxKQuzeXn
         rGC/mRMJJqRWdJlsWl4zizAvDoVLx1OVGHJk7+VivJueTL+7Ah7yi2b5KAXliVfH/KuR
         f0Zg==
X-Gm-Message-State: AB4q+uHVCQ/KLLcXHPt1U/kGCDdgakgSknOKJgiAiWqfrwgCnxn2yGgO
	evZ6ZV0naew5cgPFExlBEGEyIotIi9/ND2pQxLt+93sDOeR1bAuqFE6UN8nP7Ae6HFw=
X-Gm-Gg: AZFdTZdVbQ2AsFsSM9EyMem4xhjFm5N695r1fVCEMaAr6b37xpuJnmJ5WmxyA93LRV3
	uVCvSb4ssYGx7SdQU7VGgCa65QRIGjbzSyFs7wmtbh4zixhnbNsDCw+f/hZQePwkM4Tg8cdMG6r
	2SVk7LxKo3X5vYol11rvirwIgK2vvyojAyTp0xKuHn0EdZR9PEb5HZhDkns0Y1lXA4pAQjiBvbL
	mOPkPwVWK6hLFQQzbS9RmMHrFKuJRkBtDkwD+t9XH9Tt4nuXXNIKhjTYuzpu5MSJyYS+RybBmsh
	3HeagdS1zh92e88zqG+5+1fsxLtGag/Yn6wdawpz1KoJd0iC9OgzpcPFlFw2G95xUSwBzXzH7xB
	1CDpVM1SdZ1PFwNU6j9dcVskKYxNLevPsDAJesJ+tbLRfJfgO+dNlgS3jVb0bNbOAHbl30ZYOAg
	vFWH9wkwRKy2mo34wbKhVaSQ0p4cs8bH6+6K0K/7VbNXQSFdKIfBDyJVKkn7+wUvzpHi8pudT0U
	FHzpeA6n84m3GI1nlIkY4l22XLbkdwOQId3+61qLJkA0LTzqIdBhnXYXLKGR7x/30Q9Nx9XFPfq
	nesU8dykvE17exXJQZ18wf2putisxH8C+S/P/O9duGNr0l+4gvzZikId65MhjVHe+waXB65ii1/
	ypaAVQlfVxm+l3TJvHJQkc7CoA+9+HhOY//7PFti877hHTBJfwqOTExbOtCqevYnT8s9936Ef
X-Received: by 2002:a05:7300:214b:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38b2790fdcemr35972218eec.16.1798552516748;
        Tue, 29 Dec 2026 05:55:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm117339370eec.24.2026.12.29.05.55.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:55:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Sasha Levin <sashal@kernel.org>
Cc: linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261227140054.3384824-1-sashal@kernel.org>
References: <20261227140054.3384824-1-sashal@kernel.org>
Subject: Re: [PATCH] null_blk: don't sleep in ->poll
Message-Id: <179855251592.254584.15675315826199400325.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:55:15 -0700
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

On Sun, 27 Dec 2026 09:00:54 -0500, Sasha Levin wrote:
> A polled write to a memory backed null_blk device can sleep in an RCU
> read-side critical section:
> 
>   BUG: sleeping function called from invalid context at include/linux/sched/mm.h:295
>   RCU nest depth: 1, expected: 0
>   Call Trace:
>    __kmalloc_cache_noprof+0x95/0x4d0
>    null_insert_page+0xe9/0x450 [null_blk]
>    null_handle_memory_backed+0x4d1/0xb50 [null_blk]
>    null_poll+0x417/0x7f0 [null_blk]
>    blk_mq_poll+0x20b/0x330
>    bio_poll+0x1fe/0x380
>    iocb_bio_iopoll+0xbb/0x130
>    io_do_iopoll+0x1aa/0xa40
> 
> [...]

Applied to block-7.5, thanks!

[1/1] null_blk: don't sleep in ->poll
      commit: 158927c93eea98e604ffdccc5907b90f42b13f6d

Best regards,
-- 
Jens Axboe



