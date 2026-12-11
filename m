Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003186;
	b=iP08RE6Q85FrfK9MbFC7cYjswk1TUM+Q7Xqjk67gZ7tkrNf2JtWFsld9exO4azeFaxkJ
	 kmxfoJI5gMJKsHwYDh228KxL4SagGbH+xvkccUfQcwW2FHzRxbeObSuEhdOX84rqPwCWg
	 KFTrYB+wtQ/KzAVufQqq2gSKvTfEmidiCJyKGJCmEoMmLHjFWz08m2NhnMPWXMfK8Ro5a
	 DdJqmIAWlPjjDHCGg0CeqIpES+85zon/9RC+BKMIZxIKBfySrNRqP3tWpfVOEk5pPRLQU
	 44CWmgWNNPcU3btblM6EaLxc5QELk/gdnF/w/KcrvY/45DUnMwDv4Dhf+r8IH2v+t1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
	b=a3I5zc2sjnxJVwiuSKSt8OVCGRTlfNL59ZB/J66/BE52r/bgqik40e32/J0FFG3PTEWO
	 EZM7rjJGVgLgTmambA+Aj7JVRu2GXZLNKGf0RJ8U12icdKFL9/2YQXCcBXqTiMeoOPpzu
	 YGXw9r1yeXm6hcBthbNocHlpFx0qYeEab7La5rjYboLJWdmRXbR2s8SW8CpNECYg+pp78
	 XNqPWT27iQIYTbhtQAc1oeK9GyLwhDMHNkRncizYuMH8srPpS7WvauHs3TQcueZffpSuS
	 pDILgK/l6EsDCg9YcQLrb/Me6JnKPqiVP0s2wDuDAH2n4uuwA7fO78JNx4HwBm1uJYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7CA7606A325
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 15:33:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7CA7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=F1Blg80i
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so1223834a12.0
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 07:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797003184; cv=none;
        d=google.com; s=arc-20260327;
        b=mdgRb6WurYj5e+z9fIeMrAev5s9a2swwF8LBqINVsPEXQAFJSbMnqtYltHhC7/Ckc8
         pNleD08o1wzVHHYw/U3ASubE/BCtNAxi1TBoFaYG36QkHRP981/+Rl1eEKFwLLjS55bh
         zH64vabaFomBCX8VUwT3OeQcgo0ieRT7dkTrg09oUNkgydRsvkAADXdyA+DEnpjbZvvR
         fR4NQTqFWw7RFVP1s/Z4WgE7N6HyMgXEpb8LTRb1fVqLzW5/mggBagh8embWpNWikBoe
         WVLm8OpKQ/nUrnAy0lWtl/GUFkw5kPBFAL6OIM0RcifB0dxWvOM1odQV90PtIhVRXwb6
         Ewlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        fh=JndbVAY7LyudlZD9fYWsTAkgMRk/NBS7/QN4vD2EyYQ=;
        b=ezLtJwNbzc8Rg99S2YatDsnbAxrP5QPC20iknuSrFVBRlt18PSgoh/CkUUUCr8yohC
         o+c9izxj+S+S5KNJTLC/n/f1Heu8heMqh71DYAea6U6kuguHYNgSKRWWrdlBX/wRKe/l
         O/AY0Xfct2HZHX9PYFo9yEiX4KOAd3M/K+DMTB+VowhIRvJvsTwYKMfd3Qa2fNddhdzt
         TWI4nvoOd+EOdARuLYQ0ZNyEr6IUIKgZon4I6eiF2uyfb6lPJTYHNjYidNuDqdhTAuBd
         lnAhfRNxaxuDguSSJ94+q9+kHgo4amtPCv7pQguR3N4OvJNnA1kkbzQEATu1kB/ORsuH
         3Lzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797003184; x=1797607984; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=F1Blg80iZFR8pzuqWYTeyOja/RJafKBOt/ibgM6YLtZWOc02R247H6vKj5Fk9tzEtW
         CHTUVmTAcpMhB1XGdBPulmC+Qe9zJfZAKKd2sq3rVd35i84ZbqTVArIKpKUHUQuPYHo1
         r/zHNMNITXaZ/RX3im7f51v8L5V/e95Z/10vYykXLsHdNVzMOraBOPFU3wnlrIPY2GGo
         K4c0REyVy+Dg7DdEQfwqc5i+NUiZgauLZx/9kypA2dpSr/ZSZAjwp4MYPcC0m473GWzl
         /+F6FkgBC97eA1jETPRJ/340eTF0+tgKDz2q2tPg2GBhfx9OWZD2JzZ0A5WQvOqU4zxQ
         cbww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797003184; x=1797607984;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9XlZAHyylIGN1OSfYZGOOnYteMr2vmqi7rbbwkKnrhw=;
        b=gHePvAEuNUv0qzpJoBRMQJP/3JgL+i9H11eVCHuRDUSA293c3vCefJLi5HMlF91vgO
         VKZRRblCnR5Hjwwi4ZqhU/ABUH0YgsK0gVn7080IYDqHF6gcSoIbxEVQvc3BzHNRFgUo
         M6BwdHtObBU2PN5POhuWPGtB728jLUpl7DMGlfmh9GudKLiD2SVMsT2XCFXP1U3uIRRd
         3c7ayDXm423hxCiDY0Sw1fmabM1JSSa8ty8MBUsZPME7D1nlu0HcRCTy+Iwr5EqyqMck
         3/UX8JHQYMt1QIxdgWbwYykL2e9MOClZlaiYd3iJAaDipG1czWU7B1byXEg1REtPNmYB
         e4mw==
X-Forwarded-Encrypted: i=1; AL+hErHp3r72bvvjgLmwm+bKo6XF9kx4wucVokGyE4iFrQ8fdNGlziokvtX1mExIiYvFsHe0qCFMeQHibhjs0g==@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ebmukw2U15ETXcqV9n+u68uaJqcsFMNADnyvI5uIHZhs/KW/0
	wCxoUYW0b5hMH4Ka+n/F+3dahCEJICXhVTJp8Ou+JqlPqiA+SNyQ4pu1J99u8xu5Wt5kvlXNov5
	cAmzqP5TeKEbuswNzLCHOgbtYt7hCN3gL9pNLO3lR
X-Gm-Gg: AZFdTZeJFnxDrDdx/bbxOGd3QhBByC3DoNn+mH9Ps9Nxl/SCfv1rhwXJcMzv41ziUBz
	Ebt5SJnfZzxUTa0F0LgUVfx+FdYrfhwmdBbkwZTpuIDIDZH1cIETdVfhUUFcJXiQ7SBDcDo98c/
	730swAXUtjwj4rAVFyfqbdDUiw33Kk3RdI6BMwep7ts5AbLYVJh0rqYVW6g4d+zoHPRQmLY1/kR
	bXeNJY0qDgt3AkzoJwaY8F9LrRUKIm0JWkg+TKp9gMiuIN0xEYLFf01xcKP9P+56uq3VgcsR5//
	bZcFxC5zFFoosooAyZEEhWqNSscHoUVpwuYTKcxhN55szQPpshRRDFDyMsGw/XYrbH0VnrGl5t4
	3MGy+nv9VAbk89f4zg3XDewjOBxwYusbIPtCtR7Bwx0kmLM9mnETqPej/2tXlWhjlYkeX0OzKao
	ZXE5KejzhlsM7MuhEAWEXuojJ1xjxzu0tmYp4rxem6TkRHQ5qW2vAv9Bc5MNZTygcsoItqsddSa
	/2aegQHOH/iOal9BKjSpDEicH93FDPEtmc4lsaTki4pTsJAGNpOpILh
X-Received: by 2002:a17:907:1a91:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c55d1145e06mr243311166b.18.1797003183654; Fri, 11 Dec 2026
 07:33:03 -0800 (PST)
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
 <20261209163830.476066-8-jthoughton@google.com> <20261210100636.08ecfdc4@pumpkin>
 <CADrL8HWkjKOL7W5s-Psk4YGYGOmJBS-m9fa0PCKHyOAO0V9JYw@mail.gmail.com> <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
In-Reply-To: <a8b39a5e-485a-4c7d-ba32-fb2c04408b44@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Fri, 11 Dec 2026 10:32:26 -0500
X-Gm-Features: Aa3M54rLwQmb2uP-F6HoUOIM-gJLZPjvobrJ2xVT-fVDfcC_IBYqb-kTx2tAHuE
Message-ID: <CADrL8HV0hqxHxeVo8iq9OyMu40omNUBMwdW3-smjaZDzttZBxg@mail.gmail.com>
Subject: Re: [PATCH v3 7/9] uaccess: Refuse and warn on user copies when
 current->mm is NULL
To: Arnd Bergmann <arnd@arndb.de>
Cc: David Laight <david.laight.linux@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	Christophe Leroy <chleroy@kernel.org>, "David Hildenbrand (Red Hat)" <david@kernel.org>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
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

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote=
:
>
> On Thu, Dec 10, 2026, at 18:00, James Houghton wrote:
> >
> > If we could make "runnable without an mm" compile-time enforceable,
> > then I could get behind the static analysis argument. might_sleep() is
> > a useful preexisting analogue. If might_sleep() could be made
> > compile-time-enforceable, then we could make the current->mm check
> > compile-time-enforceable too.
>
> I think I'd also prefer a compile time option here, but perhaps
> one that is default-enabled. CONFIG_DEBUG_ATOMIC_SLEEP is usually
> turned off in distros and mostly used for debugging, while
> CONFIG_HARDENED_USERCOPY is already turned on by a lot of distros
> and by kernel/configs/hardening.config, though the default is off.
>
> I'd also be fine with making it part of CONFIG_HARDENED_USERCOPY
> itself, as both the current->mm check and the object size check
> deal with runtime detection of usercopy bugs that can lead
> to data corruption.

Putting the new check behind a Kconfig (that generally =3Dy) makes sense.

CONFIG_HARDENED_USERCOPY would be a good fit conceptually, but it BUGs
on failure (and its checks are more expensive). I think many
production kernels will leave CONFIG_HARDENED_USERCOPY off but would
want the new check.

So I think something like USERCOPY_CHECK_CONTEXT (bool "...." if
EXPERT, default y, in security/Kconfig.hardening) is probably best.

(To be clear: this Kconfig only applies to patches 7-9, *not* patch 6,
which adds the current->mm check to the nofault helpers. The nofault
helpers are meant to be callable in any context, including without an
mm. So the check must be there.)

>
> > +static __always_inline bool uaccess_should_fail(void)
> > +{
> > +     return uaccess_without_mm() || should_fail_usercopy();
> > +}
>
> I'm not a huge fan of mixing these two concepts here and think
> keeping that in the caller is more readable:
>
> @@ -114,7 +145,7 @@ __copy_from_user(void *to, const void __user *from, u=
nsigned long n)
>
>         might_fault();
>         instrument_copy_from_user_before(to, from, n);
> -       if (should_fail_usercopy())
> +       if (uaccess_without_mm() || should_fail_usercopy())
>                 return n;
>         check_object_size(to, n, false);
>         res =3D raw_copy_from_user(to, from, n);

I agree. I'll fix this.

Thanks, Arnd!

James
