Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797697411;
	b=SdgngKzdrGoODwjqAA/QUdrdJZ1VdMQOB5EKeZsCMzewW0IvaWIz7WVVU66eutHtWB9K
	 RKD0KOs+wGmkWbICFtExTeA+qjaGmPV7STUMaFAKZWAXlYErTabjtza9H3TMDUE7RGkHn
	 EA+FxyWO6XE6LYvmNBfDifvC0uuiFCmxAZVbLol5Tgp7QXzs/EGDTAF70MCSRq/qpDab1
	 R7pjLzuwCi0q/TBa4xbAFDXiRvBaCUoiW4GRgBierJe3LEnMrgM/8JwH4K4J0l3sMpuQO
	 l7GmquW5fQdOT3l58tjN+/1/alQWG7PNp57X9hBpNWbgRn84XXJT5hTRX/mRmbXfowQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
	b=OTYsjkxEPIeqvFVx0sttfQ8k1CqmqAXGD9zrJi0lwYqHlcT3iCSBQ5GWJQahwwD2AQ2C
	 NetpiLnQx3D5IYLQjL6nD5CLnBZQ9xwhww25bmhfiQCizkOP92GwH39FW9ZtnFLbdkVtz
	 hSPDj8BjapX+8dx35bFGxxeCQIzyvbZgQbUA0jwuILLKa6paRVQLHvqIXizX/Ir1FgVJP
	 a+4qCX60LzfwFrZTZeJ8qfZrqLWZQKppA4HjqYq9NniWk+Tgbz+6phPUV6OkA1FFgda5E
	 ZXguU+X9sqwz19KdVz6lzkD7fAdYffAnefst5m+DPQjNT0ZMs0D0I8xRPWTZhcPmQdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6B24606A32F
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 16:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6B24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-53dda625f63so1851512b6e.1
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 08:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697410; cv=none;
        d=google.com; s=arc-20260327;
        b=SmWOGdAZcPGw1BXOLpmVzmHnsSm1RrksbZ1APzi67riH4vb7uZCivrr8N5ydg9eywN
         QpmjiAJTuEHSnHiK3LX5qpXGDa55n+L7u9n7Sn+Q/aPOnUBdQxX6FKKAHumaOxnBrySE
         W6VVZHdOC7aaefsOZGkyHu48gpDHwTku0joNcxVlPh9798339Oq5WdmZg3wyy1zneHuu
         6w1/XBRYeZ37+z9Y+OL1ZkSWZNetDHrVWtEry5GaNiZZazKkcy5C1fA7+rWe50FsfhHV
         rit/thloKHDJfw+zafqMgv+VbgpTYhM2S+zHWm3CpxldlUIO3NSyOFB5FTS85GboY9oG
         s8QA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        fh=tcHw4e8iWzhBsYZQYbhC+ev2WUEMqEUOxvA8j6ldBvM=;
        b=PIARJpLJp97Bg1N07tK+weOftoRqE41ZmucHgSZRRSY/tCuzYck1IfJC3MQbO7VKWo
         TtzmsWxbmqeW25YONgfBZNIGsc1tVkPzGiLmXgwhGM8nZsRMG9wLVMsI1Yu7ruYgVP2m
         CW5hXoRFXi3ZqhZNw9SycV2vQj83eOKxm8ih+ZTeqiF/hCFMe/gAIZjC8LF6YC7zlXq+
         fl4mCDC7uAwhJd0iNe/rODdU0RNzHi7t5kmIhf7+tHX9O+jKWRMNzBDEGUGUBUnoOgL2
         XuG3uMfOyNVBX6j0cr62rq6+R0Z4divwb5wZaVLkwCaJNbT5NcIBJ0i7B2jctjAsLLbU
         e4UA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697410; x=1798302210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=hANyUBZmBxG1zl0XGFMnilWGgobfzWJWM0bYq5VtS6d8J+4GASZISLBIm5Fhd3/ivB
         gSJHcvulaeF46YNilAkqC8CjDph8sC/W7Zu9h/xZ9EPJeZVyV0ZFHi0IBYQB/KhJGrw0
         +d8sr/+GW4fKwHYCpljVB+IjX54gegYN3A/u0I8T5G8JwNJ8TKxRAZ382L54+zDYILO7
         ti4xg3fuChorfPaKwKNEiJCv30HVsszeW9ARyJgfKQOIs+mDKjOXdJUXtqNIpBI/kKDu
         eLhdX2eKnTJtJ0ilg6g01LtSuwO01deG5/rBKEv46HKPGx9fmS6BQ+o1K5PR3oV2uzwP
         51vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697410; x=1798302210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=SgiitxZ2kGJOJ+ejBYWRokAyv0CGJUlWvwRiVPWmDyZ7uMrda9+uaLMLQ4x43fQZV/
         97RGU14T0eR91/e1khG3ld0TEU57vGVnYgJA9RXyTdp36jNzZdRek8PqgRoZtD65uV0I
         c+m0wodhdG+gGY2DvNe4a3Q2X1CX9+gEaDCt+TMz6UPBef3NyjA/qVRDiBDDuLCwcQS6
         ioNo2cemqdDah9Y9t+UOgLEAFTtCII4bR1SEB/1evqTzOHhc70r4nfZUXi+TK8uAYQ7I
         /QHi7mYs4ORqMPGc6gg9PSk9MnFqA/p3Hpwl8X+Dra9oooG9QsRNwpqpIx/Ch3tXsWwh
         pLCA==
X-Forwarded-Encrypted: i=1; AL+hErG2ajCZAN7J/tmGlNGkSxTPAVXybXXgtPPC8kg21MFvL7owhQb0iPhMGCS7ajkj76lCwjQW15BbkZ4eAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4TfoO6dQ3oOCNmMSVqHW4B7Vy7HRRYmKKfzm3mboRPKcvnJKO
	zmUsNHGX/ZKALT2uXrC+z0A4J9TzLPwS7/9+8K+clZG0QTb7KWE7s9isYK3Z9ohR+60xyCXR0rq
	GFFBNaZId2hr9Affvp59V06x68DG+gsc=
X-Gm-Gg: AZFdTZcuXLD5TjZ4hdG5YFNB9qBB+Ea9bLmXpVkfAPZoJXjeRAZkDAbA9qlu1Zb4H9K
	jmkcNMsScLdwd/WM3o9wIxE3aoJ2jKlYY0AcnDzEyJhvRORZO01qU/Bxa2bxDTQUGDt1k/Y3wEe
	VMlOa4FrlK2luDOZhFDd0bTVvu0zLL2i2es9DamqiyeYKbXIbspjfwklMPe6VB6oD7L/kcy0/1B
	buCCFfn4rIQgDNxVx+2DTVYi7gaREmwUFmuUSvKGLlMhdQPbvU7F6vHuf50NGt3GYI9uatCrmfE
	PL7gVR4mrKrM4A3ygFjwcq8TIBNdOSCwGZLPyjTwUNOMVqwBWIfOTmbVmHTX4+TW91Gj4RmN4Y/
	JRVGs1FSyNoJ5Enh5i1GxChCZw4t+rYZP7d5tmivr2VZU28GeoDufHI67U5YcaJUtMtY8iPDveG
	ae45lHz4XvKPHdffn7MYp7BvTjJ/Ot0p28ZbPzM8hbA1hOkY0AOdDiFvs3AcpOMln2deSo+SSZ7
	LKC4aHj34K5Kzd5hvboENXuoD2XVahtOeh8Y/DQ3qoyxJU=
X-Received: by 2002:a05:6808:238a:b0:574:54c:4dfb with SMTP id
 5614622812f47-5854195b2bamr1828909b6e.15.1797697409810; Sat, 19 Dec 2026
 08:23:29 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com> <20261213140538.d235cdb9ec748da8@gmail.com>
 <ax6yivwZA0cTIWIc@fedora-laptop>
In-Reply-To: <ax6yivwZA0cTIWIc@fedora-laptop>
From: Ming Lei <tom.leiming@gmail.com>
Date: Sat, 19 Dec 2026 17:23:17 +0100
X-Gm-Features: Aa3M54puMT-F0m9uJghF1-V8YlEuGn3vPvRtk_EX586k7vQ0Y5a_T6UiqcDtOSI
Message-ID: <CACVXFVNjK8xeDHQtm-Eo4LpP2ZUpf7z1oRjkfkx-c+VtAnuz0g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:58=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> > With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> > pages match a registered shmem buffer still returns
> > UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> > buffer index and offset in iod->addr with the server's buffer address,
> > while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> > The server decodes a bogus buffer index: kublk fails the write with
> > -EINVAL when the index is invalid, or if the bogus index hits a
> > registered buffer, the server silently writes wrong data from that
> > buffer.
> >
> > Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> > ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> > writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> > UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> > Documentation/block/ublk.rst.
> >
> > Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ming Lei <tom.leiming@gmail.com>
> > Assisted-by: Gemini:gemini-4-neon
> > Signed-off-by: Peter Graham <petegeeg@gmail.com>
> > ---
> > v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(=
)
> > instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> > corruption when a bogus index hits a registered buffer, and document in
> > Documentation/block/ublk.rst.
>
> Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Hi Jens,

Any chance to merge these two patches?


Thanks,
Ming Lei
