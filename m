Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796918150;
	b=g7Nmp3CpZ6ej+/rERfn3Zt0weDuuDjW1SG8zVeDO3T0/Rd547uLXDSWDQfAdwJcx4mBV
	 XMI+i3uIqZIKccJVar9PmCmyH1c61YFgZsemFUTKwyArWdxG4P5YltGetrnNgdIqmer5K
	 9Sc9SezSrIfbgF4hhzcr6lS+U4i+TGa9VsdYN0e1Kj5ZsJlNzyOCbMC1l1sLBNym3LDpE
	 0bB0/xjkeVGiFG83LXJYizGNOjVT1mfpIuHuy+ZEhAPnhSJHu+sEwiFNBDcvhCPQtaf7E
	 w/TxZj1DEZdDqzXOIes+tvgCTbsc4YeAIzUzxq8D6YWxVZK+kTUN+3MfXiZ5Ldg9DkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
	b=OUnRv71TK534W9NQrM6Cqqb/pqOwsYdHUEdKQ6BgDO92CdquXA8OKQ1iaYR64K8uRsbf
	 dz7GTh0CmTh4XjZJEGcXtzG7bTdU2rYEV6XQ9sTsQjOM6BlwqzKN9HsnTwg1VwwdumI69
	 DLS8fQo1ZSAfj3VCE+l+ofuGDbgS/lFekzbZOi9pio6j0XP9kCvfnq7H6aicC0DOQTJ6j
	 /gVsE7LI2sxDsgR5y2kRkNWKXhGApaRB6SC4Ka5qKrLNtKNPd0mJ7oSCU88dCKXAJy2Jz
	 1cK+FLlCklzNeH2iyAOKoy7D+1m1V/ktushYVcg34TMtQgXKkX+52UMaruk7QlpF9BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aBcFrQCi;
	arc=fail smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429E2606A339
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 429E2606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aBcFrQCi
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5552e47aa3so333297666b.3
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:55:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796918148; cv=none;
        d=google.com; s=arc-20260327;
        b=XcNTX+3o9J6ZygnMjY3RTGjLTHXyrtPJ339ShcW9mLjihc6sk6MGe9j8QOi9iTjqHF
         jN46Tc2rNOuzUgQ2hWvxnqrGP/HMJEh2Xbs7/wkJ+MLYEYtkB9+7NOyKN7Zzt5p2zP6+
         GICVA1l+p1k0F49x8ihyAQgXpWCf10hgDLyy6ks6Q/RY7Y5Hi5/LwnUoQ7KiXwWNA/tI
         IWDQCbpJ5b6t3DoB/Nl8N5r66rIbKZ2Wc4ryeYz8jwVUB+rI52zYdLi5WjGLnmevLBbE
         OjLsTtljChWvLeifdGSkyrmu4M1T4bKz/QuMI+hWm+Mxd2QxKwoyaNTZ5/bdWiYwF2Tc
         CwlA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        fh=62Sa+jwDgITTydRmn/Rm+sHB0+A5WcyNjBcexI3NLP0=;
        b=OZfkvJKQehkizlDuTNOYiNkRDynpbMWWE3jbfJ+sydpe/r121x3HuMLGNdzhd8VjZO
         i49Jsw3BK08qslZCuIjxlzFimTysGlkZ12DUO4Op9QNiXwc+eFuC0VKHRf/3xQb6bR6P
         zgHp41gfnUyb0JNB7Y9kwaNhasP0R1jlhEV3+B/QaVcNzzy+/Q4cIBkQDe3FosoDt86C
         SoO7BlMS42OcIhZ9ZFc4tlDaeMLva7G5gxX3bLNRA3gMjoXQ3msnuqNomYVtMCnR4tvo
         Pw/iQA5+ojBZPAmIzwHwIOl4n/tOC3Ghy/DJFjgLH4Wg1KIdv/dQlT/KVhzPyhINxH17
         9k4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796918148; x=1797522948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=aBcFrQCi9w4PepKCiQbqrl0B0soxqU+K9NJCosICz2YNvNIBx4DPy3nSjjgYehwsCt
         X8UcbYEIxlFo2rM7BVsTQ8q/sRL7FyoDTlKDKUij/5miSG0ChVzJLpXaIaPgBwS4q8PD
         /n30sLFQYK5Y57LtTbE3Q/uYB54dfkRGOwzuAhO8efj90B7dYGJv5QC4KFe22cYf8WqD
         2M8WpqHh2m9i5UzkdnImua7uYNQnCLbLISFTNCT9AhUERzF7DGGPt451v5Rk9Hl2Tvf3
         V1Sp/dDA1Xb9snkVMhkqvIiSLZWKzAn66qoHf7a1zV8RkGGlshOOpU4LBy8WQSedf1WD
         4fWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918148; x=1797522948;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BvR8ROKV3uLChetiQzJpPEKDvqAvYjr4Mhel/LXnOCU=;
        b=ReGvbF/tPhSVGyKeZPuJUBq+DEAVAPGWw3Da/JkCdrMP4aO21/E9sDpdBoG8XPv7Ox
         INb8lB7PVgPBIhjEskwX6XxsrlY8zrE2/5wglE0Jyt7nbeUSJdG5Dt8nUoYi1wXTbdxG
         AKFfoatZLhOf/m9+vdy0tOGpJYbX7TE+KN3F2LPugaS2a39huJq/CfPFsvJ5sKro+kBT
         GE0Uqg8q0Oc7tLb0Cqak7qp4Gnz6vwSdBGstPTsudHI1b6VkKEtPJkgxSqheHAZ/y+dz
         XoEej7+JM/II6TZtCE/f+mjfuDWqvC7eBrKTT/1YqD2ad4nw7mS3eiZJLUTmIAFixM0L
         S3GA==
X-Forwarded-Encrypted: i=1; AL+hErH3sK8UAYHzL5zRQWFZzD4sAmwpisieGb0pp6/lQRw8OLJZFkcgKblVJ9Ny4kLOqukkzpt4NLjE4ak5UQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTsPmuSUJYhGw3yoYqH1GMslQiiorHgnb70ZA0y62S/ss9W7HL
	jROgQS0Mky4+l45yRorrp2fRx1XLxK9NnlY1E3ffqbujvifOUosjyJug5doRSnr7tqXWqt5Z/Ut
	M/BkdH6omdmOEXQqxa3j5WeQXnAdJWqXjJWHenDmF
X-Gm-Gg: AZFdTZdZ6cd/A4WKuqXpnl2Xecv0W2yIWgWgbY4cj7djNUI6KgZzY+e5eJzp08IqasR
	y1x5BXMJy4SjQ4dqKbIP4eqb3hSMNPW2urWYZNnNLcvPk8pkvskmTmkikBzBvuo1negUCjAhsV4
	TIFu4C/AvKptNFr5olaywS2SjoBNu5b+MG0blyj9QJ7sV3XQOb6Sltv8SPv5bD3xhMCwIPhtWal
	QxBS/gApeHr3ua3hUJDcdazYEJ4VL73dVJofMjTb2CfDSu6qMPu79yWx1THHbj2yv129fZfjLc3
	8mecaL20ObN6Q92xO5/YQpyd82tjDQBX2XHOaR0iPcsvRPqN21BSs63t8nZM+DLxoQnH2f3R6/k
	6K/N/SkP+KxqXtaimbsd5DsPxjsc8CkeyfN/Xxtm0h6CDrMrL4EAHNzHdrvriX6zKTljRiqQSK4
	ZT6xHpskwR1h9GFEfVkDgqIw9VZ4Covv3sBcx8FCEsF03IOHTJfZ8th0e4Az+XRd9mlxJ3bifj6
	O7lzkLdaSjc5ZuBcE7cxHlTtDvF217TZWIMc3WxvXwP1pvRTreFwi0=
X-Received: by 2002:a17:906:3e11:b0:c55:8af2:d1d5 with SMTP id
 a640c23a62f3a-c559647436fmr348550666b.39.1796918147961; Thu, 10 Dec 2026
 07:55:47 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-1-jthoughton@google.com>
 <20261209163830.476066-10-jthoughton@google.com> <20261210101100.143fade6@pumpkin>
In-Reply-To: <20261210101100.143fade6@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Thu, 10 Dec 2026 10:55:01 -0500
X-Gm-Features: Aa3M54q-4iNP2XkXZGRjHg7-dh8gFNsZnWTufnG39vMD4lLJPSxUc1Iz4nKsUCY
Message-ID: <CADrL8HXiSc-xi1Ni8vE-Ds+=zNtLM0LFy-125qgYW72rT+m_iA@mail.gmail.com>
Subject: Re: [PATCH v3 9/9] uaccess: Move the NULL mm warning out of line
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, David Hildenbrand <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 5:11=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  9 Dec 2026 16:38:29 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > uaccess_without_mm() is inlined into every user copy, including every
> > copy_{to,from}_user() call site on architectures that inline user copie=
s
> > (such as arm, arm64, s390 and loongarch). Each inlined WARN_ON_ONCE()
> > adds either a __bug_table entry or an inline slowpath call.
> >
> > Keep the NULL current->mm check inline, but move the warning into a
> > single out-of-line, __cold function, uaccess_warn_without_mm().
> >
> > The trade-off is that only the first offending access in the system
> > warns, rather than the first one from each call site. The stack trace
> > still identifies the caller, and the access is refused either way.
>
> This also adds a function call to a code which might otherwise not
> contain one - so reducing the number of registers available.

Yeah good point. I don't think this is an issue. Maybe I spent a
little too long looking into this, but I wanted to be quite
comprehensive... :)

s390 is the only somewhat concerning case, but I think the text size
measurement I already did shows it isn't important. Let me explain.

For architectures that don't define INLINE_COPY_USER:
 - `copy_{to,from}_user()` already calls the out-of-line
`_copy_{to,from}_user()`. Perhaps this could be inlined with LTO, but
my tests with CONFIG_LTO_CLANG_THIN=3Dy revealed no inlining. (Results
below.)
 - `__copy_{to,from}_user{,_inatomic}()` on powerpc/riscv/alpha calls
out-of-line assembly (like the non-s390 INLINE_COPY_USER cases below).
 - `__copy_{to,from}_user{,_inatomic}()` on x86_64 is genuinely a leaf
function right now, so that case regresses, you're right. But there
aren't many callers, and I'm looking into removing these entirely as
well. (Perhaps this line of discussion will come up again in that
series.)

For most architectures that define INLINE_COPY_USER (arm, arm64,
loongarch, mips, sparc), notably excepting s390:
raw_copy_{to,from}_user() calls assembly defined in a different .S
translation unit. AFAIA, the compiler will never inline this, and no
forms of LTO that exist today will inline this.

For s390, raw_copy_{to,from}_user() is in fact inlined, so we could
genuinely be losing registers here.
Some .text size results for s390:
 - Without this series: 21,008,672 B
 - Without this patch: +46,195 B (+0.220%)
 - With this patch: +54,440 B (+0.259%), delta: +8,245 B (+0.039%)

+0.039% extra text doesn't strike me as concerning.

For completeness, here's the __bug_table size:
 - Without this series: 178,480 B
 - Without this patch: +19,152 B (+10.731%)
 - With this patch: +96 B (+0.054%)

And the x86_64 defconfig + KVM, CONFIG_LTO_CLANG_THIN results:

Non-LTO (LLVM=3D1):
 - call/jmp to _copy_from_user: 808
 - call/jmp to _copy_to_user: 660
 - call/jmp to uaccess_warn_without_mm: 54

CONFIG_LTO_CLANG_THIN=3Dy:
 - call/jmp to _copy_from_user: 808 (+0)
 - call/jmp to _copy_to_user: 663 (+3)
 - call/jmp to uaccess_warn_without_mm: 55 (+1)

Thanks for making me look into this!

James
