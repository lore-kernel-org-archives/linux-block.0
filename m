Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796843002;
	b=fEjb1Vx29wHxNZaxpkQZfOqMG1RvH0dckPkMOUtt5plBU0CTav8YFrSLwhNcCEZcpcOJ
	 67yQOG3rKRzVXXgcesw/GuzMlNxNFjXWZCr89OqlD5UnqksS+b/i6YZLO5aL222jOPRZM
	 NDvuih+Xu9T2mjVfmEdcfdpYtaCHHLIIhMFkE3V8RP+BUMyZfZKo8VEXE9O/xSmmNkV93
	 A+xJhzo1rcdHRX/pQiECAMHhpwTFkv0ddZ+xWjoePTaxmyUW5MQcCyvHjAST5GK7auCa3
	 vkMNzaWGcVTyM58UnE8L7R9CNkdpdC/dj19Q92GVz7xfzWQofa0fpNrpY86htU/nO2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
	b=mcu+mGC/PiQIqybx4TDb/KLvBEWZkC4s9QBP8QNo7OIk+3m+7am3vmLaGgiAo3zPiOxW
	 D6zkEtIFtmuPU3fBBTZcy48e2WS7NKp2Nj33R4Jo3DV4L5Q3qInNELgs1WddqQ1JQGIOc
	 tzCnRxR59qQ9D6Y04Xfik7QHRh230vWGL+VPuxAGhhOwncyGqRbEHLWZeFMo55qYewpLQ
	 s4mnmxUD3GvaX9KEU/HrgKHPavLZTFAOYrBpp9J2RBFjvLJZqjK/7JwDY6WONF3s6ooU8
	 vjepfhtt3CemR2qVlr7TmHZNNFwJkHnsbsF4LyTTZWa8ozJETv0fBNgxs98zfpTSraw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499C0606A68B
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 19:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 499C0606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tv7abzqW
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5235be7be9so182788266b.2
        for <linux-block@vger.kernel.org>; Wed, 09 Dec 2026 11:03:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842999; cv=none;
        d=google.com; s=arc-20260327;
        b=XLjzGp+69PORcpFzE+RfFFwveqQzkY5P6ZZoaKjV/xpws9Xntuz82OfJl10VjNgEsG
         mSlfX0haXfI5ViYZCBmoZaRRKjqrX1DppWl/ZOM7Zu6MNKkWxznkMhzwt58JjAPacQJV
         oxtgUh7Sx7pHcWOQcckB2XeNY9+UJKb++6YMq+Jparwvp3IgYzRGSfPzTatQWm3xL8QC
         hIugKojCcfeECNushFpczsbKk/UpveTiApByNyd10lx/e5kIEE9fDc6pBhZuJutfpjbr
         DoYlfBqmh3vxWBsXLVW0Xlbnquf+QXGF4oidCubxQL0lrWotFfL2cSDIk4As+KSb8L77
         VNjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        fh=lGGwF+ITFTIIeocFCOaK506rnhJ1wFgj0VZd+XLrvBI=;
        b=YuB007VA/wZ8KLEoWIid247HRw1cFiwDx7t35pqz1rfQmVa8JwUBFCM7HNzB3khx6W
         dNGoZpy8dFkySYhAxgPzgfv5xGGZofkU6HobHfiJRXmpSdHT1rKYPoCA2XpOuGLw7xaG
         c2q9MX5Wp9izurz0D8uk090H8hamWtd/e9k+ufSIvacaFFvXRd+b6J1r8exoSRsFl7hx
         AMfohyM2Ll/+MEuy7YtiKjKAd3+GqG+oSwYvZIvuiPdS8IlmWuqy1+0VL88qCL4VTAcD
         0jyXfO6GqdVWc3JPXSbEJtahgK/ncMtwYPsQjIXce9w/XfTS9/jevWZ9hVaqA7y2PADO
         dUCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796842999; x=1797447799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=Tv7abzqW9QSqKfNodX4s5PqblU5qrgN44yzORq2xS1+YMBLLK6/IwX3e+LKCK9rh7i
         1wnuaELYKOTdZ/j/NfooMYJENjKvYsg+e3gsfSjnGLxRyIyd6ZjeaR2KRUGXKZB3BI4t
         opQnUx8bCS9sRIWCa/QQgPg7f0kp/z+hDdqzceu0XimN1SjOT3h7zIawUBPv4wnd/LPv
         VSLfQNKGNWDm0aoz8jsSUWq/aXh/el+jNTyWMQSHk8J6P+G6q/hlmmFQ9j47VlhMMdCA
         jH+7MSetn8vnR8FovM6w1HwVQyPCBiogErBmVXS3gaNqMN1GoC1IDh6Il2FrHYe6XckH
         kflQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796842999; x=1797447799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAvfciefYIedeHM5Olz8f6w+Vrj+W29cImXDu0pYwvQ=;
        b=SRKMoRiDgZfJKMgzQ8uUUnVLMiuDCYuljJZImgQXsDmfLB0Wmr2eoXKlDVf2sox6kx
         vOCYCuhzRli3/YvkK/NTDV/cRptMxDbqZpWqR4kFwIsREGztvTIzBWRItat+PNw1iovJ
         TPE1D8cnpo7Uu2wjVne+AOV6Ny61aV8bKyCmEo1Fj0SymTd+HR8r2YDsLyl/epcJEXk0
         zpPo8mKDsc6oPwI7cus5nAzpt6ml+qJvq/ricBuXvhXLcEFEeNcq9st1T5cz0qz3J9BU
         sqSYpV37HeENLSE8nFj25tLqrNI5zpm2H/R3JC6kWxe2W6uqdBz7Z5xCTfU6Cl1odcPP
         jIqg==
X-Forwarded-Encrypted: i=1; AL+hErHb4MdS7UEIruavxE4ESR64VNEy8NW6FTTrthtDUysmefEXTxQ245LjaovnE6yTqufXS6B3P3cRiwmlzw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHmAwYKUFycc5WIoSvBh4xixiNhm/Mc1HX3R8c5Y8ExYWHxgtXJ
	zd4pOWA7M5bsbNlu7MWK4OGmjnVRUg+bsokRzii8VsrhuN/ESjMebQSCzxt0DZbFimkH24FKAOO
	126HsbwwM8iwq4SNK2iTf5R5HDTsdGIgvLAsnnA4+
X-Gm-Gg: AZFdTZdLWauBcZtt7IdIVD4vA5naUjZpVKCi7g6apXMG5k3gcU5eow6LgJh5wxNhtVl
	CMAbaeZQkQXm6PFpEAH761aM7ZIHpLBslbWpEXaJ1Gqr1tuSc5X+MK/4pDAL8lhYS7JKVfX8Ntu
	LgKIOHVepfhN4vnt2uMrxKa8m57T9XkHTHr3cPqeifMT7QmMYVt4w+YUr3MJBno5bGJlRZ2PJhj
	mwIMP5uIFCNzhpfFhiFd6e9dyqZtoS6OqSXKB3VVCfmzneJDMOl0PH6yrCEOSc+P7mIPLagClj3
	KUmDj3XAd5v0zzlkLYgxgYAheWpZcrk3nJerhjDmnCzWRMjx+puJYkUhx2Aw/Mr5FhUofr8k3V5
	1FaBwkJ0lxiSnynDfXV0NFgiVoiXaawFNk98bIzjDJwrVImxTkCYOB8ICUElqlKAJU3qNuxiY7j
	+I60sMgKKVO8tguRpg/wlEGz1PZN1M3rQdwdkoDPDFJ6NtV3jrRbVEzbkyhu2564dRk+zu2/2Is
	k4T96GzfzXJnyOdIKmCxm+YKvtIkSPfUA==
X-Received: by 2002:a17:907:b043:20b0:c51:982e:28be with SMTP id
 a640c23a62f3a-c55963df8bemr236530966b.26.1796842998136; Wed, 09 Dec 2026
 11:03:18 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com> <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
In-Reply-To: <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 14:02:40 -0500
X-Gm-Features: Aa3M54oAArMCboOP1iOnHEa9FfWRA8TGj7a28hHROvnQdag5DVkE3eHKrePNavU
Message-ID: <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: bot+bpf-ci@kernel.org
Cc: akpm@linux-foundation.org, viro@zeniv.linux.org.uk, arnd@arndb.de, 
	seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, axboe@kernel.dk, 
	chleroy@kernel.org, david.laight.linux@gmail.com, david@kernel.org, 
	chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	kpsingh@kernel.org, matt@bobrowski.net, peterz@infradead.org, 
	mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, rostedt@goodmis.org, 
	mhiramat@kernel.org, linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:17=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
>
> > bpf: Fail sleepable user copy helpers when current->mm is NULL
>
> TL;DR: Behaviour question: with current->mm NULL, bpf_copy_from_user() an=
d the
> dynptr variant may now return -EFAULT for zero-length copies instead of 0=
,
> unlike the _str and task variants. Not memory unsafety, but the patch is =
Cc:
> stable.
>
> > diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> > --- a/kernel/bpf/helpers.c
> > +++ b/kernel/bpf/helpers.c
>
> [ ... ]
>
> > @@ -664,7 +664,11 @@ const struct bpf_func_proto bpf_event_output_data_=
proto =3D  {
> >  BPF_CALL_3(bpf_copy_from_user, void *, dst, u32, size,
> >          const void __user *, user_ptr)
> >  {
> > -     int ret =3D copy_from_user(dst, user_ptr, size);
> > +     int ret =3D -EFAULT;
> > +
> > +     /* Sleepable programs may run without an mm, e.g. on kernel threa=
ds. */
> > +     if (likely(current->mm))
> > +             ret =3D copy_from_user(dst, user_ptr, size);
> >
> >       if (unlikely(ret)) {
> >               memset(dst, 0, size);
>
> Does this change the result of a zero-length copy when current->mm is NUL=
L?
>
> bpf_copy_from_user_proto declares the size argument as ARG_MEM_SIZE_OR_ZE=
RO,
> so the verifier accepts size =3D=3D 0.  Before this patch, a call such as
> bpf_copy_from_user(dst, 0, ptr) from a bpf_wq callback running in a kwork=
er
> reached copy_from_user(dst, ptr, 0), which returns 0.  Now ret stays
> -EFAULT and the helper returns -EFAULT.
>
> The dynptr path behaves the same way:
>
> kernel/trace/bpf_trace.c:copy_user_data_sleepable() {
>     if (!tsk) { /* Read from the current task */
>         if (unlikely(!current->mm))
>             return -EFAULT;
>     ...
> }
>
> so bpf_copy_from_user_dynptr(dptr, off, 0, ptr) now returns -EFAULT witho=
ut
> an mm, even though bpf_dynptr_slice_rdwr(dptr, off, NULL, 0) hands back a
> slice and the copy size is 0.
>
> The zero-length result now depends on which variant is called:
>
> - bpf_copy_from_user_str() checks "if (unlikely(!dst__sz)) return 0;"
>   before the new mm check.
> - copy_user_str_sleepable() checks "if (unlikely(size =3D=3D 0)) return 0=
;"
>   before its new branch.
> - bpf_copy_from_user_task() returns 0 for !size before it looks at the mm=
.
> - The tsk branch of copy_user_data_sleepable() returns 0 for size 0
>   without an mm, because access_process_vm() returns 0, which equals
>   size.
>
> This is an edge-case change in the return value, not memory unsafety, but
> the patch is Cc: stable.  Would it make sense to do the size =3D=3D 0 ear=
ly
> return before the mm check in these two places?  That would keep the old
> result for them, and it would also avoid the warning that the later uacce=
ss
> patch in this series would trigger if a zero-length copy reached
> copy_from_user() without an mm:
>
> ba06d4e01a1a ("uaccess: Refuse and warn on user copies when current->mm i=
s NULL")
>
> No later commit in the range 322f85d41002..1efb8e5831e0 changes this.

Thanks, yeah this is a good catch. I'm not sure if changing the return
value in this edge case is a genuine problem, but I'll add `size =3D=3D 0`
checks (two of them) in v4 anyway, unless someone tells me not to.
