Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913033;
	b=UqCNGBr/pWWb8s2kpsi66/Asmb7zHdsWrGAQKUU7PrT8vUM8aArVlU5kxtYg9EbhiFaw
	 J18uhMcKQKpmtJl16xAfZIu6y9iBR1sCe3kBdrobD/zVVq11eMfhz8MU4eTXFMJa2HaN+
	 iZQnGhOCZQyDNnKBNIZstH4kknjoa2v/mWQ5maDF4Nj+yv007ippwagIBOc+PZSgfHhFG
	 4x0g0WpKmXVtPUmyolfDWcsEbZipjToGZHKrDoJ/pzRA9DwlpTR4HSAkpKNCSYpzPRloo
	 gusiVBQkyTGUhZjlDYakY01DL+d/E3aUvrT3VMjqQRIeCmd0LYq/SGqOKYwlDExzt6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=55XbJI5Tfx+HIRV+Rxq12ciutCqj9buj0LJyJEtSq8U=;
	b=bNCcxE98TAplntStQulmQvfllkDL4OCGaiUCeAtGQwfpE010DudzCLQ7eF2TPcd3Aidj
	 X/khkdxkYqzZVlhHi1PXs+bC5d2+3HAatwKHJDRXRFv+TlOBQ8bcdHWeA5JNJG/477UEA
	 bY7qXgWfeiB60xFLeZjv8dqxMsoZcW/X1/FaXzMYSs4hyVdvGeieOBZoID+4WxA4qQqWM
	 8PjrLlZ7hCyHcrf8fYkbfTwyEv6EP8PtAM9GrPBh9HivirHr4/IoqFB3F3LIoiYb9anZW
	 4EJYICiW2V7ONIu0QZ+vw6o9y3m/BM8KdPKcYZqlh44V1WOW+G2QRegh6HugOUKSvXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zUM1W18k;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD2B2606A684
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 14:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD2B2606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zUM1W18k
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso4208175eec.0
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 06:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796913032; x=1797517832; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=55XbJI5Tfx+HIRV+Rxq12ciutCqj9buj0LJyJEtSq8U=;
        b=zUM1W18kI2x5lIZuQg3L756WHkLuM+w84jgNyuwCPhvRdpUxU807gU4a03oz8Xf3XI
         YKPLolrOb7GmPHwRz1x9g6yZ7umJoxfUoG7+eKioxY/xjaWuGcPRnGed9qKU0ShhasGV
         OZxouKjJIA8ZROUlfY7k0if/cyqyvO+5zc/m8otjx6fNyedxSwoZNtW6w7i1ZO3bobLG
         qv7C1U1MQs2pvWhrm2hJWufY2sZ1Q71kk1WYX4KlSTyzcQqYmgJo3/SfqMWZYHcBLOwT
         fM+fY2foP+wquWaanvYOiAyr3MYzM5YjQbLLiZDn+Fg3kx5ghlncN91V0fVYWQckStz5
         N3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913032; x=1797517832;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=55XbJI5Tfx+HIRV+Rxq12ciutCqj9buj0LJyJEtSq8U=;
        b=bFtEPwdDCGcUQ2XHpSEcS8NWwhLbNgTxrBA1HI1X7aX7DbXh3c4EbXqDM9fgAmyId2
         pu9XbxlsLRY/hZiy9XJt6Do7UkZN648W7nuHm/R0QFTKo8ZZlezOL0HcuTnrCcwiu7Mh
         Rv6lsGl0JPuu7JPA6gGEEQgtNKVlMs6VTRLYXfv0DDgnL6VA+Vjh8/zdPg+Y4hI/UUD9
         eYEH+J4lMS5vfoz397tabvzDdAnRrAmFwIrBJ2aOtTJ51gTNBkk3H6SBlLZDOo27DRaC
         XrGdEKgkc5shh0dC02rgnZFE+iLCjMChNsE36ztYRzlPOQsLBBto/4GMJI4xoHsQGlrw
         Vo/A==
X-Gm-Message-State: AB4q+uHlYWD2uPQtYZIwHz3DrWj3eS70MDwZiiG0aOi85uS8C+PiOuV7
	pzL66KlvctlmLZWGa2YMjT+8IbrqHST2ZgzjCkw6v+/DRT2Xv9zjQ+Bv2uwe3UcZEf21hBXvwX9
	dEA22Wkw=
X-Gm-Gg: AZFdTZffvkWUMUNBV7AvGy/dZCTZh9Pp747nVw3uWOv6ReNBktxDRe5EFoZ+y5ZlcZa
	u/zs37ODTtdjAnLpY04OfF5DQ/bgKNKm30wPANlsaOlbLBbYGeTNn7lhedim61BgmBVOjC5tBWp
	gRLj4gnnoAw4+K4tY2zEIGxTxcK2pnmR4OrseE5v+XfybFZd/te45P1KmzS3fX5VEhYgKh6Yml5
	RqOXHADs9QLWmDQ1yB7qVxvniy8AFjWQ62HL1OdOmUgztM5nIXsoir67NLby5vx2O3ydeawEKCu
	DxnmyrAN1OvfvOWoMz0XPmxd8lG+McyEPrOx8CjqE9KjxNB4wq21bBAQg3pObX/I78GnSEnRR0b
	poY7qYX5YP3dQVVQyj86fb4qnHRGgu8Oij4IvOiaA+BaxuWoF0LAluQ1FFdq4BGAxejkcga2Bba
	9v4x799RFiRUo9bxgDbL+NA9rp1awC4L6FF27Ib7H+5+1nAHCoJFMMbdlBOTa4YAtgB0BNj2BhA
	Y/sakEdI+NL8O9xCP+t+4v008b6PjNT1oksQGnMdA6peEYGyhBDJdYaOyfX2ozHPa1KWYaBvJx6
	IzJC9Lgl5QHvoseDk8CWg1ozzXIQ896Z2MSwo7QxJdjgrQGvOeymhYR9LXBFK+78KTGXFt9x6NY
	rxXFoxf/J1zSpZ1i7B/x/I5eXArGVuATh1iDf/Z5zoRqJwkrF
X-Received: by 2002:a05:7300:f894:b0:387:235e:da0a with SMTP id 5a478bee46e88-389bc5b43aamr5769675eec.22.1796913031664;
        Thu, 10 Dec 2026 06:30:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm39751166eec.3.2026.12.10.06.30.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:30:31 -0800 (PST)
Message-ID: <45a4b5bf-a655-462e-a418-169904a50380@kernel.dk>
Date: Thu, 10 Dec 2026 07:30:30 -0700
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
Subject: Re: [PATCH] null_blk: use xarray instead of radix tree for the memory
 backing
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: linux-block@vger.kernel.org
References: <20261210-null_blk-xarray-v1-1-5fe7f743b43c@kernel.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261210-null_blk-xarray-v1-1-5fe7f743b43c@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 4:59 AM, Andreas Hindborg wrote:
> A memory backed null_blk device keeps its pages in two radix trees, one
> for the data and one for the write cache. The radix tree API is only
> kept for code that has not been converted to the xarray yet. Convert
> null_blk to the xarray.
> 
> nullb->lock serializes all access to the two arrays. But the xarray does
> not allow using another lock in place of its own. The xa_lock must be held
> while an array is modified [1]. So storing and erasing a page takes the
> xa_lock, nested inside nullb->lock. Looking up a page with xa_load() only
> takes the RCU read lock.
> 
> There is no xarray equivalent of radix_tree_preload(). Instead, use the
> xarray reservation API. Reserve the index of a new page with xa_reserve(),
> before taking nullb->lock, so that storing the page with nullb->lock held
> does not have to allocate memory. The store only allocates if a page was
> erased from the index in the meantime. If that allocation fails, drop
> nullb->lock, reserve the index again and retry.
> 
> An array that only holds a reserved entry is not empty for xa_empty(), and
> as a writer holds a reservation while it waits for nullb->lock, xa_empty()
> will return false during this time. Therefore, use xa_find() to check that
> no page is left in the cache after a flush.
> 
> Use xa_extract() in place of radix_tree_gang_lookup() to collect the
> pages to flush, and xa_for_each() followed by xa_destroy() to free the
> pages of a device.

Please check the 7.5 block branch.

-- 
Jens Axboe

