Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797503836;
	b=obzp1Kxrg9SWI66qOkFpgnTqBrBKMyQoRaDn/xhgHICkrU4ixcKqxUiBDj3lBSO5S6ap
	 7U6LdIqoCkfjtkafb89fk6+5eUceuyRkyWeGV57bC37fg7LVEZbAaFZTTWCe0rkRGxGNJ
	 b1L+PoP6tbHeu2KG8pn4tzBEeSruUOxPSX7Lti9PExSsSO+QUF3ZrSYiWdw3hNxIFB64z
	 pPbvP5j+8KtovuDFLLuanZ46Sza+UMdBJxzNENAbzdE46tfu5R5dSnni7gHCtOKHKK39f
	 EEqA2rrBWY8lkybNc8+GRsyH78TpRhaNMhXzlU90mBuzADagqL6pi7Lp38a5tcmLF5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
	b=dFvC2K9pJaCwNIrqfMziz4diAm5IC4Gtw9DLtTEgxz7gMSP6IlN279w2iwszSglK/mHd
	 VcXYT839MTYIdLPZQqUpEWqXtqONCCEZm3YQE8EbMLF5TEti05yFijcUwSQ6OopvKvlEx
	 NrojZl2y9JdLzzEBrdcrtVLGcSnexEytmYlEkX4KEGsHcOxfzW0lMRHiaC3lDJztEsn5U
	 lcZtQgwouoZqkg8Q/Gl2uWNnaA5rDxbZdWvSUtVWuQhUX6dXSkC1KB0CMytnPNrtFyt4s
	 SEAUL8Du7PzHTwbP3wTFiQWduwAgPj/Y7Aq1heE7RlurPMi5kzzCHBFxoUOQ7Wb0dMA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+HwdyzJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBC4606A329
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 10:37:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADBC4606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q+HwdyzJ
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so315520f8f.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 02:37:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503834; cv=none;
        d=google.com; s=arc-20260327;
        b=LjOsjHys3bUnEo6Xxv4Z6ilVRl1+In2VWjFA/N9pcYZLgi/nXnrV/EHX8JJ6akHpVq
         mnKtUJK8POLjVRZguvQS73hzV3ioUNiJgw0Q6aOzBOn4aVPHtkKkgZjFPQfhJmFAChT1
         jEaP0noo3KO6BXFixQVpljzbLOmLSdP29OVHDFWvR47rwHff6TTY8dPuC/7F0Q2ilOeu
         vstMJ5libdpt/pReglzCPvl54OgjYGedJuIboJIa7sL73mBZG+Bgzd8nAz6ORhdGD1/3
         w5FTCbN+l9RTMScj7hM9sGZwAIj/iLSbVFXSvec3VOJACo4bTgilPtjrYFqhC1930mD+
         2vzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        fh=Om2oq6RsTd+B61LIOw9np9Jq8BASsWllRjDkUP3sQJg=;
        b=jIZt6h+eFGx6xxw8cljHDWT2RPBpXBo8CYBAKN+r7OMarf2wVvVWbn4QitE7vOMBK9
         4MEciq1x6/oySJtiHTXIc7hc44LO/y0NQSJ7PARpVHVIrQ3/60L0w6OhBwKmlbY92lZt
         +vSWsQefG+0p8xjyar2osPeTjkQw9QgjA7fd2oi4IHE6OG7XekO7Ca3UQ7OCMxZgLkl4
         8hQ6GPeaAL5AKsF2br/agxUrTIXsVi+43gXzTNvCl3z5xApf7jYEZ8KLBzX+qnyZO32z
         j0AZkzNZzIPojNRvlsSe2wYoRcuTIp06MC8lH/oCtzMhE8it8ojg7PmvBQABQ28OjXxg
         Gqxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503834; x=1798108634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        b=Q+HwdyzJT//U0KjZDuSKUx+bIgONchx0rnNWw3tLZoKND7hu7UjkdUzwrxfmyfCT0s
         Ey62WIo7LgrLqTlSdfpQDPBJWrI2AjKVH4IjQEENnoe0OqAzJLRrRM6Gs4/aVgc4M1Yq
         EeYsYIjL2/WYiwCO0ImUuybYX+xYHTVIvn7Nf88m6wd0ldeEfOYGDwsLv/fYOBF7vru9
         mjDHpxYAi8wG7KIJ9eFLS2XxG9XWJvEKAWyu4cJEjhkAlRZCkQTCfRtrDazP/NALyYGB
         y7ha3Y9DCIGfkcOu5tszoJYpMaC2g+ON91beSzeMhCbfoqlnwMyWEtUqbeBTMBt56ktD
         xb9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503834; x=1798108634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KgdphhfOHEhDPzD5V/7TWDgF5Hld1OnM1d0ZScACYdU=;
        b=nn5SMtGWgiL6KgtkMZY3RMG69s5bySiBPvFXun+Ef4whaglSKiLA3NSkpIF2mah2up
         21x8H0Ds5T4PB2zNh6yhnru/32gfRa7M8kOXFqb4CY/Ps8bL7HaKDSvv3kPYFhHkFYlr
         GNerYUdj+kGM8bUgJ4eveCZpbOkBd4zFhmX3vMahciM/QUV1sKwjnYdvTpnZko7nmEtb
         rK7LXlbnjRPHQu/noqMwsJUJqzFhQa6yi5K3NT5EAgvQJCWBR4U4G405ANYPROm063bz
         54kGSnT2I4A7UWHgAJztqFNMDdoNBbI2aV2+LlHTZuomd5VCrs/1ScIm6oa8gEHSvDR8
         NZWg==
X-Forwarded-Encrypted: i=1; AL+hErFDosUumVLntDyqPocEqbJEdZH+etVBuztzB5I7oABH8N1fkRdeqxVvtTfSiNJYxJagGmLx5YLoZXKAng==@vger.kernel.org
X-Gm-Message-State: AB4q+uHPIqpGGcCxq2osIppU+En5VuLV3A5sn27vs++8+JGV8krI0jYL
	X18BwedY2mp4L00Ca0N/TKu6sS2VNaNwvypiIIKzFlFTHZcQQkWQqRAvsik0jNgLuNcRAE2qoJW
	m1eQHuiIbH2D6CeckQEd5PnK8GPJEasw=
X-Gm-Gg: AZFdTZeXuqyj3LbqIO/yPeMFv5PNCA8GeK+mDKAcPabU6aRoPWtE8HZqQXhi0G/+T7E
	cUw7B5Llyfv3g+JJuiUfBTsjpl/xg9pOR9hd/Zni6e9hDHcURZAPZwm3ito3kPJEiouhQpvwTYY
	IC5+2WjPnEcFRXM8Fq3OLLaUG2uzFXbN41b4S5yaQCvV1SL8jE8byEK1laQKRNR60ltp2h6iXNr
	4QCjIzzaDcJdemyoYwBA0j1gtx8PzkRxiT0/Ho9qSQBdxIEQu+5fSPhqWZZyMse9kX/kGalorCg
	5M82QIUzjfsZdHw/JDhhl6PasuKttCtZSN4OSgc9V1kqEPoVKpD6bC2wp69kARgIuE8YB4s19Nj
	97CgYbzkeZ6BvIzrUnP6Gn5B5SQnPrIOBVEaW/QC8wYYwixDZFrhUp96sQ+MpvWybrEcAR+rFTi
	B5tWbCeb/MnVKbkskzRmmxVxahgByc86YHZDYScw==
X-Received: by 2002:a5d:5e8b:0:b0:4e4:c9e4:a45d with SMTP id
 ffacd0b85a97d-4ec1d0dcc05mr2644662f8f.30.1797503833766; Thu, 17 Dec 2026
 02:37:13 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-batch4-work-v2-1-be7e35af9fe2@gmail.com> <179750270610.3443699.15453206292673068815.b4-review@b4>
In-Reply-To: <179750270610.3443699.15453206292673068815.b4-review@b4>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Thu, 17 Dec 2026 18:36:58 +0800
X-Gm-Features: Aa3M54pnKb2REGScb0lPDAlhjPid8GyXIN9SmYj5lvGgJxNffwfoKQ2N36uRUqQ
Message-ID: <CAGdLfDeUmBziKR=Xjxw7AV6RxGZRr0ZWJEMKYUTKw10F2+hrPA@mail.gmail.com>
Subject: Re: [PATCH v2] rust: block: allow configuring DMA alignment in GenDiskBuilder
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Vitaly Wool <vitaly.wool@konsulko.se>, linux-block@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 17, 2026 at 11:18:26AM +0100, Andreas Hindborg wrote:
> Please rate limit your re-submissions. Two versions in a few hours create
> unnecessary noise on the list. Please allow people to have a look before you
> resubmit.

Sorry for the quick turnaround and the extra noise. I'll allow more
time for review before sending future revisions.

> Please also carry over the contract from the comment on
> `queue_limits.dma_alignment` in include/linux/blkdev.h: drivers that
> set a mask below 511 must be prepared to handle individual bvecs that
> are not a multiple of SECTOR_SIZE.

Thanks for pointing this out. I'll document this requirement and the
fact that the block layer may raise the mask, remove the comment in
rnull, and address the other documentation and PAGE_SIZE comments
in v3.

Thanks for the review!

Shengqiang Zeng
