Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798595780;
	b=bP9IH5awdVGPxvwwgUkaq/rQk0+uMkEhnXHz2d1FEHQ+ZqEgRQYQ9/f+6fQeMidxhCW3
	 3NDc/2is2hEIvEzeZdEvhDdUYNryqr2A4fCgam4VHZNexgKuTtZx69mlsCL6KGcbQ0ixi
	 GKGYhCFxLtbNxeSJHLZRI0zGiXFMHfTT0CwVXb+EtsUrDRFc+8/e3t8uL2ajLpPP1MRjQ
	 c1UYlgYA7p3vKU9VLv/bPByeIiCTaq/SHw8n4er6hd+sJ5VmOv/MsTz7xMa+zrbqbfuFg
	 77hpyxZFM1VYh8eVMEchppK2kXLKPaagHEArvZ1AgDGD8g1EAkMAZ3MmkHb4zX1SpWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798595780;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=m9M140iGOz3VsF/bngrtokx/nIS+5pbiB8GLqNmsKEY=;
	b=sTbA502llzgwfGHgmAyHzgx9gfxh8Y9yLSwueZA3BQYTla+kgUbKOmjA5MXoxzGylkV9
	 UI2H1xG+LY8eSkhHdyqtCYBE6GeZH3COCh9eSNEVujYomSR9TNwRDcgmses6zC506iHeV
	 doNysaqhJ3AiR2iFGYRFaMqGQeopA9UYRggWRQ1OzVWTLYJrNaKxKrfzwENYllBeRxDPq
	 fH8DxkYsNdbxbGR/dXnjTRJFHw2ebk+afTGS9ruwE9ERNe+eVGdNTNrqsEjjGZpZhNOl/
	 X1/jm4fNJSHyGAWzEE80PEscm1HVl48wGAsFQCg4pIt3GxhHzWMf8+cmzuqkQ2oMh7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/xxzKKy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E595F606A31F
	for <linux-block@vger.kernel.org>; Wed, 30 Dec 2026 01:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/xxzKKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8CE41F000DB;
	Wed, 30 Dec 2026 01:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798595779;
	bh=m9M140iGOz3VsF/bngrtokx/nIS+5pbiB8GLqNmsKEY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=e/xxzKKykwyAnfCvy366fMP97XHKFNP0khl2DTDuT2IguCueGDGuIltXmUSX67VSs
	 mLr+7S6I/hDVxTZLcANnoXQVIDopOv8O9fhq2MunA3xZCP/x0A+ZmmORowRSckonkG
	 kkURs0/wunx3B2dclzWV9RIP5mse3gXPKlVMZRhT3QTVKl3pFVOfSkzOw3PfUw/ZIh
	 JNwjjzrcL7J2I/W16FepwzNkUhbREMb/LVOOrVwtO/HoCFcP8OdW+JE6JTRAF6iEmq
	 iWPlv6bhStOIm8pX+e1vgfNxRTo0MyZNHZrsAX7Vx6FE4mq5AZqu8/TLiyLGwuP8w1
	 uJk7E9+EtWznw==
Message-ID: <ee13d83f-7c61-401c-a78d-6dff1e7a3f84@kernel.org>
Date: Wed, 30 Dec 2026 10:56:17 +0900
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
Subject: Re: [PATCH v2 1/4] zloop: fix the emulation of a volatile write cache
To: Naman Singh <namsingh419@gmail.com>
Cc: hch@lst.de, axboe@kernel.dk, bvanassche@acm.org,
 linux-block@vger.kernel.org
References: <20261229144228.43177-1-namsingh419@gmail.com>
 <20261229144228.43177-2-namsingh419@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261229144228.43177-2-namsingh419@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 23:42, Naman Singh wrote:
> With the discard_write_cache option, zloop truncates the zone files to the
> size of the last flush when a device is removed. The write pointers at the
> time of the last flush are stored in extended attributes of the zone
> files. This does not work in several cases:
> 
> 1) A zone that was never flushed does not have the attribute, and its write
>    pointer is taken as 0. As the write pointer is absolute, the new file
>    size is negative for all zones but the first one, the truncate fails
>    with -EINVAL, and the error is ignored. The data that was not flushed is
>    kept.
> 
> 2) If the missing attribute is for the first zone, the file is truncated to
>    0, even if the data was already there when the device was added.
> 
> 3) Only active zones are handled, so a zone that was written until it was
>    full is never truncated.
> 
> 4) The attribute is not updated by a zone reset, and it is still there when
>    the device is added again. So an old value can be used for new data.
> 
> 5) After a failed write, the write pointer is too high until the next
>    operation on the zone corrects it. A flush in between records the wrong
>    value, and data written later without a flush can be kept.
> 
> Store the file size at the last flush in struct zloop_zone instead. Set it
> to the current file size when the device is added, update it for all
> sequential zones on a flush, and set it to 0 on a zone reset. Attributes
> left on existing zone files are ignored. This also means that the file
> system with the zone files does not need to support extended attributes.
> 
> A zone finish is not undone, even without a flush, as the zone condition is
> not cached. So set the flushed size to the zone capacity on a zone finish.
> Data written to the zone before the finish is then kept as well. For this,
> make sure that the zone file really has the full size: if the last write to
> a zone failed, the zone condition can be full while the file is shorter.
> 
> Read-only and offline zones were skipped when discarding the cache. They
> are now truncated to the last flush like all other sequential zones.
> 
> Fixes: 829def1e35ca ("zloop: forget write cache on force removal")
> Signed-off-by: Naman Singh <namsingh419@gmail.com>

Looks OK.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
