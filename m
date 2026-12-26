Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798297232;
	b=QJ0kB0WlVgVkkzDCIT7eJAPpmDnpLVoLIZ5BM3tagDLIWXBRctqV3Pm9yC6K0ZGmQNMh
	 NwqOjB1qP7UM06nB8+Aj0DMVA7m1Dax/V2lXnUajIftHBmW35Q8geYhBizk59u8JI0gy3
	 kInuskkUq/KhVK5+FpIndZlwWpz0JJ2jToTvhRRdTu+Dk+szN0Iaz6Y0L3Ej5xnBktVaz
	 X729cUWhTXca+vGrTOwBb///504sG5MLNNM+e+DoLo2mvBEfsip7t+wT4Iw8bAmAZjdQP
	 16Y9ydlaE/tp6Z7TP0mR3nt1JE2KXSxePWy6IisTDkh2PafuZ3T7eJw8KCZ0N6CUmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798297232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:References:Subject:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Q/Yp/mEMmwFnPpabL0PknkhytIQJV0lbPKK6eHyxzp0=;
	b=BrLf+z/ZdIblLqkxYfAhFMde68JWMzm2JE2YgsCrZD6fHBTOMeMDXKgtXjwdvic8hF2y
	 /TjgcM0y5BNfU7Fi59ZRCtHqQHGMvDNL4LTvNBOL341s/iur9togiYjGXG5oVvagn5cus
	 gmL7VQu0F8I2lY7ncOS1X5H87GG0tGWcHFnahGwBr7cKpVAlrvnU9JwEuStFAw9NiWLzr
	 9BuxlX4oMXQYECYnSCC8N0nQk0xo87Y4bMI2AjdOfUx4fHC20kAqmpQA8rsTkEmYBONd+
	 j6MBAqDJ4DsoQ2hCi8qpDOe3NXDtjxOyekB/MqYRLgkgm4oXN/gXoIhmitvBw54mkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="L/WISqU2";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA0E606A31A
	for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 15:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA0E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L/WISqU2
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38aa42d64daso6753312eec.0
        for <linux-block@vger.kernel.org>; Sat, 26 Dec 2026 07:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798297230; x=1798902030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q/Yp/mEMmwFnPpabL0PknkhytIQJV0lbPKK6eHyxzp0=;
        b=L/WISqU2EAMd23Ncgjt3txe5dywXnGd5uXThcFCNtiI3YwYgxnwZtJaECA0A3/HIja
         sWVGwlRrtEVsnKGpe201WIW1dQl0xKQ4NoLI4q4tnABiTgB0EIqRwMXBWrUto17Yw2dF
         gehcCRMK0JSQpDfZ45O8Rz63hWElTKw9UULo5QQ7V/tyo6+wm/w5a5BI8G8wRKly4kz3
         fLJWlHxG9gFTTVpUBy00ONrsB5P8/YnJCxSFH3IIbK2IjWSDH01+/9A5ZnMNjHYrXkTM
         ZSJvoTU8oNvEopvSUJwLX4zE1+lIioOInREq9bIxfwv3oFw/+V0aISlaqk+jv2reb3db
         GUwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798297230; x=1798902030;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/Yp/mEMmwFnPpabL0PknkhytIQJV0lbPKK6eHyxzp0=;
        b=ExcTfn0GhP/FlxzDs7pT/tYDqMroUlqHrCEHaaHpbsDnSOz+tyQDDReE+8v5Xa6cud
         PbglXjRYWsYKnoBt/c34IThFxzoms6TJYGHHvMBc6aWzQ6vubLJl2HUpuqv39XMnYSn3
         PvqnnsvTU3LFpVO+gn2Xh6Te3Z0xDwBVMgXgf/NAq1x1QYiBdKc2YheqGQ9s7Pnns2Hp
         T93lkUDFYllWVAPbwkNJCzVlEUmG8Wd2x6EX3xbt1M9ruzl48QC7RSktsgpvmIhijs0d
         sJxqOTKZb484W0f/g2Rw4FGq+P3cGb2595SZ04j7isTALA2OAenpoDo6KSJpuu9dTw4u
         u5KQ==
X-Gm-Message-State: AB4q+uG7kREjs6u0lXEhYb8ij1ZZ6ClAc47Xq1omF4pAVq1KvfGdtmng
	ISYOqgiChfXiVZI7Gi97TzHno/iIYtRVxlmedkxNNw5SYd0BZR+hB6fvvPO+zt7LZ3E=
X-Gm-Gg: AZFdTZf/CqT8IaLvw+0IiPcj5GvR/xi/RRnKleVpVnW+26RD7MqQkB0w48nughruqgn
	/T4nvEyI3tOzt1w6MrkjDAFNZY0JIFlnpFNgM66cAsaAcGviQzVhwfX5hlF2ZK4OAkR3L9Dmy0L
	5beyQGhtR86vmZV+EkNGhCMLNJzm8mXg5MuljQ11A9+WUtV/Tobz4/T71jwceirsDf83fRhhBd0
	ASPTsvbJCOOueWnslxgY4uaHmdjebJ0dEFbo8fol/raQAkBECmUWcPvGVQ2l94cVNizNTLVRX+S
	PDLInAJt4PX/QT+0h6x0uzEkYdB9OCDgeonq1M9SqbUm9uKegYkHodAsKF6tM0FcyQ/OX+v04KC
	JhGUL5SSqbN/IrIAdP8yFN0V4m+Vqo8busRXbMnmYLVcQJs23uGetxSxhG9eT1l7W3fhQWZj+FT
	3M1IbFM9llTUFWrng38k05dlF4Q+SyaUKRXaWe54LLSl6EbGlzg/5ntSyUU4ttGwSUoW53lBR8B
	89HEO//1K8NH+YpaucejNuGOi48cunswUvmOoADG1NwmR4JlXTQJ6zi1K0cFgjDjC1cb7f8nOw/
	9hlQp1LtWttwLcyUJMOLXltd2/qnaqcMFfWIEe+KJSY3TxfNzM9O/v54V70d06Y8t2z66ZWECz9
	UYliippn16C1Kn4BwsRSJ9OcLEDVZ4IE2+etYnu6s8PghS++Z2qFqlR1AEHcZpKRYP9AUk9vL
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id 5a478bee46e88-38b27835666mr21183915eec.25.1798297229487;
        Sat, 26 Dec 2026 07:00:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm24085623eec.7.2026.12.26.07.00.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 07:00:28 -0800 (PST)
Message-ID: <8f7d5ad6-4c52-43e1-b7a6-50faa1d1eaa7@kernel.dk>
Date: Sat, 26 Dec 2026 08:00:28 -0700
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
To: chenliming@kaihong.com
Cc: linux-block@vger.kernel.org, stable@vger.kernel.org,
 john.g.garry@linux.dev
References: <20261225103813.1913953-1-chenliming@kaihong.com>
Subject: Re: [PATCH] null_blk: reject invalid blocksize in configfs
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261225103813.1913953-1-chenliming@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

> +	if (blk_validate_block_size(dev->blocksize)) {
> +		pr_err("invalid block size value\n");
> +		return -EINVAL;
> +	}
> +
>  	return 0;
>  }

This part looks fine. blocksize=0 with memory_backed=1 hangs at power
on without it, and fails with -EINVAL with it.

> -	if (g_bs > PAGE_SIZE) {
> +	if (blk_validate_block_size(g_bs)) {
> +		pr_warn("invalid block size\n");
> +		pr_warn("defaults block size to %u\n", SECTOR_SIZE);
> +		g_bs = SECTOR_SIZE;
> +	} else if (g_bs > PAGE_SIZE) {
>  		pr_warn("invalid block size\n");
>  		pr_warn("defaults block size to %lu\n", PAGE_SIZE);
>  		g_bs = PAGE_SIZE;

This changes what an oversized bs= does. blk_validate_block_size()
rejects anything above BLK_MAX_BLOCK_SIZE, which is PAGE_SIZE without
CONFIG_TRANSPARENT_HUGEPAGE and 64K with it. So without THP the
"else if" branch can't be reached any more, and bs=8192 now gives a
512 byte device where it used to be clamped to PAGE_SIZE. I see that
here on x86-64 without THP:

  null_blk.bs=8192
  null_blk: invalid block size
  null_blk: defaults block size to 512

With THP, bs=8192 is still clamped to 4096 but bs=131072 gets 512.
Checking the two in the other order keeps the existing clamp:

	if (g_bs > PAGE_SIZE) {
		... g_bs = PAGE_SIZE;
	} else if (blk_validate_block_size(g_bs)) {
		... g_bs = SECTOR_SIZE;
	}

g_bs is an int, so a negative value is caught by the first test, as it
is today.

The commit message describes the min3(dev->blocksize, ...) loops, which
are gone in the block tree since "null_blk: keep each copy within one
logical block". The hang is still there (null_block_span() returns 0
for pos 0, and null_handle_discard() is unchanged), but the text should
match the code it's applied to. The QEMU command line and the test
environment section can go below the --- line or be dropped.

-- 
Jens Axboe

