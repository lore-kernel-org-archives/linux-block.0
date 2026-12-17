Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797492195;
	b=UkWX4u/ehNROnfVj+Lxxa+ED1K3JQmXm5GUymvrPXK11zHoeMrNAAxDBrj4cGWrJsUWL
	 E0NYi8ps/+XA9yx1z7QyRtkVXY/gHcZmKSz371whicKnwPysGSiykOvHGCymUN2Z8d0Rd
	 UJ9q6gPm6mtKHueY67Pz5wZCl3Za8SsvRH5blo91iJBYsFDJXob0geuV667LNozEI3s6h
	 juEycG/fWA1qcxuzONhDb+pDS/XYmTElwFpzbmORCcOzu1ciDjFzYF5J9ucJoy5+UBe+e
	 OnmmmiqS2GNsg4XWjdpEXQQWAlUXqSqjtXUbk63UU/vSHT2OTh/Tze2Huk7/bknBkxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492195;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
	b=zJhipmotZuSxCqzTy8YYoMz43HSWGcve3wYKy3fylrnB+rS9sGo1i8UMEdESwPdkO1bA
	 g6fBeJD9kCW6a9y8B08l4tcUe/28Gv4lu9PCG6Rb0KnPrE9tCRZTKuRYfDpoOuDpbquQX
	 KeA5k0OLR/ysQX0hbidwtcqjz0N2TaTBO2tBN3swXc6PtduoM6CLVTrJA05fimYw68Anv
	 woP/3/Ek6WY7f6vSZia+e6KqaiX9n4twQT2Yr+4nVFQyFZf/fGD7Vu20uNdkEhth86cXz
	 NLT2rVf6On5CMKxPUJPsl18JkPkffFET6d8plhuX5JxdbVZvWrrVGscp0TbvlYnpMug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="W/fXK21J";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A836B606A32F
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 07:23:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A836B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W/fXK21J
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so417044a12.3
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 23:23:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797492193; cv=none;
        d=google.com; s=arc-20260327;
        b=CvQzXDMv5QELKCOw/NTNd+36RHA5T050waxLZ4ZaGXXWp6T4lI3x3PZPm7uUaPMw0V
         u2gxVZEcI+bySkxVGbDI49Y7T1pxmYHVPtEkBsbBDAGMTQlgmlsHSEuxI7Bw40cnmO8U
         LiwIfBYF7NmGAVl7uwmUSgY7tCtEQjhvMBlYffuTuuffP6mSkRN/xCxeQ99Dg7FTlEDS
         ZozrhXYM1pZevpc9+wGAT3moU5TcJeZrMCYsqFYSuc5t1KGnxyvbVM0OUYBWWjpGaFDp
         sKQRJOIS26p3d9cYu7jRF5/wCi4vgfuymuYj43BqKyjhpcEffIb5c/5hoYnE+3EUmkli
         b3RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        fh=nz8DiqiDupu3kfcXo23gX4p7wfv3OASA1KKwWlvKbA0=;
        b=rsM6KAuvif0cUKLHEtxiRhqVESAUXv3rmYTAqKo3PxQd0Z2GU/gqaKwnTGeeuYp2qA
         vhIHCSG9LB1eFM1W6NJs0SwBQU323VNVqgvV4GINsxyGgCfi3OaumjBqgm4kFvvjuvbb
         8LG7PQbMZLVwTiWHb1n6/HP+1KYMpJ1fVy965UD/DuF9eNzztZg7l0Nc7y9vOIe8GC6s
         0vE7HGyO5NH9lo9DpCI+sSF0miif2tK0E2we9LiAe+5B4/cxumFmLooEhU3tmDogms4q
         Pidqs0eR+IO/35jhXKDCb38KMDLqJ/+C1McAgXSbqEH8VEGLRummB7cdGbvI7Z0vE+CI
         QCbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492193; x=1798096993; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        b=W/fXK21J1Q2HZmrDdRM7Evva+b644N4xcTFYSkZXxRG2Bn3AxGPSdN6ynb7BgVUL2S
         p4P5Mh6krjC12JcWt7oefksYhX3ODSLqtSn5uhDoxsdKZewVK0MDZC7BEZXPm41Ul8Oo
         2pgpAt+2ZAuTkP4jZsiYN5229KmnXuuuIhAtD3bxFNlgqGJFa1xCaYAWVnjJ0+LEh/YP
         6eaorJSanE/mzG4nu440z1BElopEYtm7Y2RRe24k7m2HhMGdBpM4KfTcSomciDg5Vwi1
         QdH97NsMVXJ9MeUm5V3xzBbtrQd+M1Mri3ENHP5pu+cEALcsuiTt+QLqQ7Z8cvacJgUs
         qqKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492193; x=1798096993;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ohXiXdtDQsnOcju9RF529uBsgBoDr5+nr4UAiD2vJ64=;
        b=I7f3Z2HF7E9hNY5HDK1RD/K4hlVXsr9NXYeqcEc5QF7Wm+9os3tW84f1UtHnhMbEsR
         a5tPtpIu68JkC7+6x7c3ldGWJW4dhUawSyLgwstzaeqgXw9wg5WQgGvFvSa31v1Bx2bF
         5CQqlvELNb+FnQtFc7iRU6YA/U5UxYopcuEeNrbdbkshOD2rDx+tWEAZOsTrCZEG/4OD
         Qbx1t3EJg3IX/YEKiFFETs6bSxD0hdhDIiHKfj0RNGMnRXTp/n6QSFigTmcfNqmxkdVF
         GyjVok+wRySYEQ3gAYFtMtSd69y9ygJKQQP3857y+Ux10MQi09PUUbXrjIq1HJUjWcJR
         /cXg==
X-Forwarded-Encrypted: i=1; AL+hErHjUvB53AE4fl0JR8P5YYqTr2dWylABV+iPaw/7VKpq3qYy55ISbsTz9E3LA8ICh5tj52bZVTyI9QuAWQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8zX4e79JOLn3N5RipRJwngdXRtuFpVFpvv67rHu3Jxm4V2Uuo
	Sm1FBGkf6ey+X5LWFIP2LHXR3rzcXZuQStrjTAHXFm3wl7RieGVsoxaHC4HMSwG8zKigT3/etQQ
	8jN+8lVUL0CFsYsTJ00459nLHrpRZtI4=
X-Gm-Gg: AZFdTZdKr3dUCAi5CYjGZR/S2wqGw12fyOdOYBUi5DjMlmDKUy1Pp1aVnTwVjDnX/p1
	4UMHNG17jQXptgY5/S1AaiXdHumxh5QrsCn5peMHSSK+6BTKDwuR44cO/EmSzLMNedvYugrbGUH
	qqW41QnZS/gju6YJeR8M7eDTbFpcNTWRbRXhQvlDmt3J3XysGoNbuZmBVEtwDr+913gz0e3r0sL
	I0+BHa59pJ2awmoRzui+DyFUfJj2iMVZNJQIT5tHA9McYDYncpOkdDXJGAQwE8mH+Yx7fCc9JDD
	iICFb/F9Zc2UZy0FQAbhxFkUzXnCPDyQvW87xE9ixG3/TFnI1utScnBeA1i7NNPBmOiMhFBznbT
	z9pZgrBhbTxHZi7AE3BunBlGXWxhVHLlJ0WCo2lfDxdBX3UdxEFUQZaBb7F4s+WXVArFmR8S1E4
	U+kYnwCgUV6mvw
X-Received: by 2002:a05:6402:c4d3:10b0:6c3:7712:af71 with SMTP id
 4fb4d7f45d1cf-6cb33921641mr346332a12.7.1797492192938; Wed, 16 Dec 2026
 23:23:12 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAAFOosa2WLf--T17cujJu5CUsN12NNjgTitOvno2LY7jAr1gfw@mail.gmail.com>
 <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
In-Reply-To: <CAGsJ_4zMbunpn8XbqvNSr5zfM2i23eAZMQX-e9aO6xNhu3Ps8Q@mail.gmail.com>
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
Date: Thu, 17 Dec 2026 08:23:01 +0100
X-Gm-Features: Aa3M54qc4MDGutvdpRhXM2B8SuKktNotvJceFaJ_HajP_aQvS7tnxFTv-dngU7g
Message-ID: <CAAFOosbzkvpuaGazJjFWbH7wE5tHtQ2PD4=mEo9A-Sjwj3D3vQ@mail.gmail.com>
Subject: Re: [RFC] seqlz: a compressor for zram, between lz4 and zstd
To: Barry Song <21cnbao@gmail.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Nice results! Has this algorithm been evaluated or deployed in any
> commercial products yet?

Thanks! unfortunately not, this is just a personal project of mine and
so far I could only evaluate it on 2 different phones and my PC.

> I'm also curious about how extensively the correctness and robustness
> of the algorithm have been tested. Have you done any fuzz testing
> or long-term stress testing with data integrity checks?

I'm a big fan of fuzzing, so I've invested quite some time in this. I've
mostly used AFL++ and spent in total about 25 billion inputs on these
targets:

* decoding, with exactly allocated data so ASan can see when a byte that
  went too far
* roundtrip for all compression levels, where the exact input has to
  come back after encoding & decoding
* differential fuzzing: I let a clean-room AI agent write a decoder
  based on just the specification document [1] and checked that
  this decoder matches the output of the optimized one
* A generator, written from the spec alone, uses fuzz input to generate
  blocks that are valid according to the spec but would most likely
  never be generated by the compressor alone. The generator knows the
  expected output for that input and checks that the decoder produces
  the same.
* Adversarial search: I tried a fuzz search for inputs that cost the most
  time, by counting instructions and turn that into coverage. I did this
  for encoding, decoding of any input, and decoding of only valid input.
  That didn't find much, it seems the worst case is pretty well bounded.

As for stress testing, I use a script [2] that builds the kernel with
KASAN, lockdep, DEBUG_ATOMIC_SLEEP and UBSan, boots it in a VM and puts
heavy load on the memory with a mix of pages from a real zram dump and
new content. After roundtrip every page is compared. KUnit and the zram
selftests run at the same time.

What I think is missing:
* Stress tests swapped out about 35 million pages, but ran only for
  about one hour. The format changed after the run, so I have not yet
  extensively stress tested the latest changes like e.g. level 3
  compression.
* Nothing ran on a real phone with current kernel, as I only have one
  relatively old Mi 9T phone that I can root.

Martin

[1] https://github.com/martinus/seqlz/blob/main/docs/format.md
[2] https://github.com/martinus/seqlz/blob/main/tools/kernel-port/stress.sh
