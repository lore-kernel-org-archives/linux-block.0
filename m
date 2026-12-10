Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897465;
	b=0byhSQ3q4o4MFI67GF6MoqiMbXVrWs7Vhn60XtdH5RTRW7tacnm9Jt0KBxTtBJu9mcDW
	 kgkfiNHGXYRiuHjw+M1K/OoEIANSADYKCQ6w5GP48IIjtVtxWw1MWUNtKtORzZJhPCWzb
	 nxTKBCbdTXig+ezPl3EH9UDg0hswDSWDPQk0+YLIurWILV6f04Su+ic1fu4qw/XgKQxT/
	 B5mz2t5jlpZUlnkFXeJB4tWih1cWTteg/Ovj/6+cRxopxaYhfolAOHgpJMlkQi3hIkbom
	 EV6jvWADkqOPVIbcw1wL5Q34K1sNRhtikRzc4ECtM/bCAfpG0/sFwquOwdnXgV012Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
	b=mo+rxlXJ9kkkkZKRck20N8kywAM8u+p3C9Kc4WWs2hLQ3XM08ZSbW9ux1rPtvUSVvFvr
	 Q7uvoVXOCr5GMZWxo/YIdy7iO5UkvgXax+z2XAgPp8QUcDWWUVFVPItT6BF1v8YxdwuFr
	 w5WXS1y42hehDZmXF5oYZ3BYetyPJn9bysNU4ofmIWjrXNJrvXJ8/rF+7KQJb6/omrxp/
	 BPQsJlcbQ4U8r3CsCR74cKO3E3RdBu1tCfnY8ziGU9JWGIWHlxZr/hwD2+S2P74EkUYKr
	 BJ4gC0NiSDE3a+imrio8u9M/iWBMISWsEViTac+pdycouJOikR/yi5JslF2w71VQFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR+e9uAk;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833FD606A69B
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 10:11:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833FD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DR+e9uAk
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so14490765e9.2
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 02:11:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796897464; x=1797502264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=DR+e9uAkM3jV9AiS7s8lIfog+BkpD3s5RI718Yzibd2qgxLwUquNfmVm5y8NgszXkc
         ejMb0ChNiwYXkXBkPe4EU4c+qGZguQT3W3T6ouGgS0Xs/ToC5Q0aalEfeVhDhabFGChh
         AUexVzaqw4mraIm4bp5Ej+HC87tyQwIlYe1NPPT8K37cIoTS9JJp9OwV5cqZlNiSRWzU
         TQyNEu9zoLlEAbeOfbvEEz/gTGVUpVnVJGmebUtg3R++zxXGbKOtYpz5HJIDHxxSXxiY
         D+pgMkbeGZRZHbutyaVM+wtrEkHIaWby1e49OKyOkn2i1Xkzsh9eSFjLVK+VJRWpzl4f
         iMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796897464; x=1797502264;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ePZN1HA1q1LOTNiSAMMNSdDYdw+zDVePcKe/h1hjJ3w=;
        b=sxyYfhEPSaW4UhjCqbWqn9FnIju7RU/xiXVrBFUbxHd1m9E0jPpLPAncTtkegjh45C
         54ft+tmcMeUIyRr1OIs+PKt2QkyNOyL6BBAyNShgo1DNeFBx5YiyPf533gL0L0efTyXP
         1NXuHwfBit/I1TTODYKaW5zoEx/E1RWtJjSLXurNKcykOVjEA6NoeD2Fn9bQ03Cj1ehc
         7qK8QSFKqKFyZsmfBJGFIgU4SHaS1Q4C7rgZmjQI288/QiEoVaEfDywDUzCPlndIijLq
         QzPtf4PC4ZjHvbScJe554Am5YxyLUnuvO9oJyL28+N97ySKvYj1MW/Kk30zwGh7r7Msm
         2h1w==
X-Forwarded-Encrypted: i=1; AL+hErHCf3u1Lzegtb+BGJ0/j1Y9cf52NjkBwQiZv/CJWZGiiuD4MUcIJms5PZg6UO9oZW3Rm/7dAVhYqB9M9g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ah+iXmioKjIfwkzzd7VqQL8ELHpYsJuVXoMRo4SO6rLWpuVIW
	57RANfLdpzniEtlI34+NTbsaAdXGC0RPQTPo7nG05MCd9Egj5+yY7Qpx
X-Gm-Gg: AZFdTZfJK4SuPDpvwuzDtYGaLtYFlW1Pj54929oz88hQYXRx5aE4ySMcnCCCWiSH3Mh
	CtnEqIXX7woSVlEFaMAzJTQioyZ3VRtNqHXIUdSbB+oRshSD3VHesuI3dvIeHJLkJ380euPzcuX
	NGW6/XJhzohLRc/KJBhOt2m7MThlcCjvsKYAmG10OV1fiERlUgX3AwS2zaIHBheoY7JtGjXaXsw
	xRl4zzsGQT3+W6IhVIxX6DWf9t3LQE/XA/XhC3ALvfEKGy6Xi219i6LgJ4KPkAtQOg+2R8IfvMC
	OtkQs7O4nXmP6N6JwQ1722c8o9VkDUlyqDcO6tNzF/8JOrSMpXnHaZEGVIFPsJVskfFcD1HGN4C
	onMdc7amQ6sE8ov23Ew74LRMfioa/F2ZIH1/+noiBnAEJhoJBNAgzlIo42besX+Q6Zcx3ViQy7r
	ne1R63iEHVLTwdkStEUEH9Wd/Wu+UiiAe3zysWwqISXqDgt36m5wQ7T/3sTWWaTQL42OSMR5SdA
	9RIF/gQw6RYXLy8MLouvGrH9cHcUTL8sf9D7vvPwWVihuVAiDfjYxsiBWMpeRRspzp4VNeoIUFF
	eVUbKc9xkkFXDkyzSzl4EllyUrcdlJ+EwhTQyHIixivKPksZJdmkxDKG/orcYYmaqw==
X-Received: by 2002:a05:600c:290b:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc0ed37829mr73997745e9.30.1796897463373;
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc24306bf5sm2024535e9.11.2026.12.10.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 02:11:03 -0800 (PST)
Date: Thu, 10 Dec 2026 10:11:00 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand
 <david@kernel.org>, Chris Zankel <chris@zankel.net>, Max Filippov
 <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
Message-ID: <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261209163830.476066-10-jthoughton@google.com>
References: <20261209163830.476066-1-jthoughton@google.com>
	<20261209163830.476066-10-jthoughton@google.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed,  9 Dec 2026 16:38:29 +0000
James Houghton <jthoughton@google.com> wrote:

> uaccess_without_mm() is inlined into every user copy, including every
> copy_{to,from}_user() call site on architectures that inline user copies
> (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> adds either a __bug_table entry or an inline slowpath call.
> 
> Keep the NULL current->mm check inline, but move the warning into a
> single out-of-line, __cold function, uaccess_warn_without_mm().
> 
> The trade-off is that only the first offending access in the system
> warns, rather than the first one from each call site. The stack trace
> still identifies the caller, and the access is refused either way.

This also adds a function call to a code which might otherwise not
contain one - so reducing the number of registers available.

David

> 
> Compared to the base of this series (vmlinux total size):
> 
>                       inline WARN_ON_ONCE()    out-of-line warning
>   x86_64 (def+KVM)       +894 B (+0.002%)         +919 B (+0.002%)
>   arm64  (defconfig)  +40,948 B (+0.095%)      +24,601 B (+0.057%)
>   riscv  (defconfig)     +888 B (+0.004%)         +881 B (+0.004%)
>   ppc64  (defconfig)   +2,836 B (+0.007%)       +2,413 B (+0.006%)
>   arm    (multi_v7)   +62,832 B (+0.195%)      +18,521 B (+0.057%)
>   s390   (defconfig)  +67,899 B (+0.222%)      +48,896 B (+0.160%)
>   loongarch (defcfg)  +58,496 B (+0.122%)      +51,381 B (+0.107%)
> 
> This saves 44 KB on arm, 19 KB on s390, 16 KB on arm64 and 7 KB on
> loongarch, while costing essentially nothing on x86_64 (+25 B), riscv
> (-7 B) and ppc64 (-423 B).
> 
> Signed-off-by: James Houghton <jthoughton@google.com>
> ---
>  include/linux/uaccess.h | 8 +++++++-
>  lib/usercopy.c          | 6 ++++++
>  2 files changed, 13 insertions(+), 1 deletion(-)
> 
> diff --git a/include/linux/uaccess.h b/include/linux/uaccess.h
> index 067f919e4732..bb8f5a111b3f 100644
> --- a/include/linux/uaccess.h
> +++ b/include/linux/uaccess.h
> @@ -25,9 +25,15 @@
>   * that keeps user addresses belonging to a specific mm must check
>   * current->mm against that mm itself (see e.g. KVM's kvm->mm checks).
>   */
> +void __cold uaccess_warn_without_mm(void);
> +
>  static __always_inline bool uaccess_without_mm(void)
>  {
> -	return WARN_ON_ONCE(!current->mm);
> +	if (likely(current->mm))
> +		return false;
> +	/* Warn out of line to keep inlined user copies small. */
> +	uaccess_warn_without_mm();
> +	return true;
>  }
>  
>  /*
> diff --git a/lib/usercopy.c b/lib/usercopy.c
> index 9146c729c47a..3d547ecb74df 100644
> --- a/lib/usercopy.c
> +++ b/lib/usercopy.c
> @@ -26,6 +26,12 @@ unsigned long _copy_to_user(void __user *to, const void *from, unsigned long n)
>  EXPORT_SYMBOL(_copy_to_user);
>  #endif
>  
> +void __cold uaccess_warn_without_mm(void)
> +{
> +	WARN_ON_ONCE(1);
> +}
> +EXPORT_SYMBOL(uaccess_warn_without_mm);
> +
>  /**
>   * check_zeroed_user: check if a userspace buffer only contains zero bytes
>   * @from: Source address, in userspace.

