Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594944;
	b=WvL6DEN7y7bfGKKr/KHoJnHxzeuZuto9znQyCTQjo6lmLeVRn4GocGx2S68ku8lOGdHY
	 oL2j7F2Q/Fa6wB2QS0qd3U6a3qXN+A52G+b7ivlmeMqWuIAgWj34dbzCwzH2rthhjlEm9
	 fEP29Idcuqp2shStqO4mG1A76Bp5fMxtAHCYXjZhWQHnzJCWGZs2ztU8sTBXcE/xECc1p
	 idMV/LRTjOHnj37Ft693cJ2ra5h0Blbz8flC/amvYlp3qovnTD1lwD6Eje5ricHi5ZmJG
	 GePBGFIW8qINEmSOO9XZkrYI9GWM/K7JypOOIej4TbJT7HT5O1xHuV2ZfNoZQvH7y8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594944;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=M3O2o1tNxosRQlF/zNlPHHl3GwE/BT1sOWPT3OLa6bA=;
	b=SNYEDdoRjXTF1kMBW1taXCmSHpEh3rFdJRKHCSexWt9FwcB+S4xxqA90ots24cJGY5Tp
	 9I5tSl5hvSA03Poy0D5L6IWDx84Ab2DvIAadKCWfbPQpUIu1qgGD+gaOCgh1UrBJYvIZp
	 CM8/ujTd6Dg91qdVfR/+7gMAgogLaK0mX8RYLcc/ihxikbaF1pc3utYogfp+zhXumnCrm
	 aqQ8KR/Z8ZZWI9DkiZWYhn+i56+9141O+PklhZe4nEXub7Bp/mgY5+h55DqiDRpsmQ3Ym
	 PDCEiD6z3uNAt3f6NvEL9BysgFAvhniHtETz6yofCfbYvjK30CsCGQEw1WQip2Y/mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ly3GnDpp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59451606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 01:42:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ly3GnDpp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302891F000D9;
	Wed, 30 Dec 2026 01:42:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594944;
	bh=M3O2o1tNxosRQlF/zNlPHHl3GwE/BT1sOWPT3OLa6bA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Ly3GnDppXthvzjBqadGJNGIDlz33znQ7KSQrDoPTzDlbxWxeF++dqUMgf11I7hWLp
	 rT6vM1oeqsW03xeeKPfuUfE01XccX7UufBmzbzNViovqL4lXDyZYg5WmhlLn/2xh5g
	 CmK7IoJmeNM5Pf9aAImi/RhZHosw1PmkNIGZmcisEm8rmBWjNgQUMx5/jGYG5/v48P
	 qnszg32MEw+Zc4O497rtopk5oOtp0wHaw9BqlR9hXf8lBLGjkAKhME30bbTQDjmSUC
	 u2ZmRrCeD2jkWgbj56TvWREfTH1NJDwCru7f+3Fc5PWcDobwxaEOORxPY+U4LmdEvT
	 3Z+J2IedV/FPQ==
Message-ID: <8b14217f-2f88-45cf-be3a-2a0029ca7e04@kernel.org>
Date: Wed, 30 Dec 2026 10:42:21 +0900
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
Subject: Re: [PATCH v2 4/4] zloop: keep the zone error flag if the zone file
 size is invalid
To: Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, axboe@kernel.dk, bvanassche@acm.org,
 linux-block@vger.kernel.org
References: <20261229144228.43177-1-namsingh419@gmail.com>
 <20261229144228.43177-5-namsingh419@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261229144228.43177-5-namsingh419@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 23:42, Naman Singh wrote:
> After a failed write, ZLOOP_ZONE_SEQ_ERROR is set so that the next
> operation on the zone updates the write pointer from the zone file size.
> The callers of zloop_update_seq_zone() clear the flag before the call. If
> the file is too large, or its size is not aligned to the block size, the
> function returns an error without setting the flag again. The next
> operations then use the stale write pointer.
> 
> This was found by code inspection. It needs a zone file with an invalid
> size, which was set by hand for the test: after a write that failed because
> the file system was full, the zone file was truncated to 5000 bytes. Then
> only the first zone report failed:
> 
>   # blkzone report -c 1 /dev/zloop0
>   blkzone: /dev/zloop0: BLKREPORTZONE ioctl failed: Invalid argument
>   # blkzone report -c 1 /dev/zloop0
>     start: 0x000000000, len 0x002000, cap 0x002000, wptr 0x000c00 ...
> 
> Set the flag again in these cases, as is already done if getting the file
> size fails. Until the zone is reset or finished, or the file is repaired,
> operations on the zone now fail, and so do zone reports that include it.
> 
> zloop_rw() still clears the flag before it takes the zone lock, so a
> request that runs at the same time as the update can use the old write
> pointer. This patch does not change that.
> 
> Fixes: eb0570c7df23 ("block: new zoned loop block device driver")
> Signed-off-by: Naman Singh <namsingh419@gmail.com>

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
