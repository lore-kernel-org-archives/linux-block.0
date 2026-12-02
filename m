Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796235287;
	b=IShkwxgn6Ixv6yVPbBIqBV61qdBKs+BAaemLZkMKt2rda6Qh29AaGDP33vpJNeQFEHdA
	 RYDe4enSphCwaK5BG2Rmb//NjAwLoiKSCPCh8pfUGpBm4124DkIBlTX9h1IA/4FvppePN
	 2AWLXACpKqdZFIHAyXXJewQyvyCjHr+SmPGvQew6JKjdQ2O5Zg44yNiV6iKnrsCIXOEv8
	 Rsk32hqhtnG9SXoWQL9IYNCoVLEBsWYr9tWSlppaik/ECkdzzQ8mkEXAvF1ifLpwF+z0D
	 7fjMVfqL78GbzQk0mvhhNJjWn/oGI+p/lv8wK8pfjMNjpc/702its01lkEtSom4hQ4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
	b=tVh1JiYYbjit087yiYbuK2YLhtxlzkaY73qvWoE0E41juBNDtTjVFmt2w43/iLQlCqI5
	 7s9c3ms9JHzo68QZXaRX+Mvc+SH/TMg2zOWlOVxLdHHkENm+9ZAZjNGOV0FvgTl+FJmON
	 yFdg0+unCDnfqB2+dbW0fx86lZlMa+LfrGRpe7RnYSBleyvpM88acYNFCync3WpSvhsPx
	 +2ZVg0tLjozRexga7UPbt+FgQKXSP/n1cW4QN6DDe44Ek3716WOUoSB0YbioG6cC458g5
	 LkCL0ccULxdlRJ7DrStsgUuYKbC4XdAkLcS0xb7rLOIGvhXrDLnCcaqcymU6+FsEq9Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76347606A334
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 18:14:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76347606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HwNg62a8
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c4d28f75d62so2283468366b.0
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 10:14:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796235285; cv=none;
        d=google.com; s=arc-20260327;
        b=HFD+NwKCv7AxinyRIuCS2XsoG+g0iNvlrJMPN9K+M94dCtra8wj+9xKgMH+cZltDtB
         jzZQpHD1G5qkTvTvuDqqUjKYLPBp2wC4m3UxQmiD1rwAiWBbnQ3Gk8Fu9CbJkJ3okUbV
         4s7YhCGUwPqSbX0b6wXAU1Zd4vqkAIUhJqZWvXIcfAib7LcxQcC5UOHEd79YCBU9cXog
         uAClwuhmY+kR6MycBQV5e16mjUzBNmVSjM1LH+8qD3DSoFRuzpSO3T+clVIuDVWH/MTr
         jbFH66uoJ9BXPMC9VV37iQcGi/LBWGJWWVzwnBC8uU/8WM5ByqdtVJHr2+2TLa05qF15
         x1jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        fh=YRDJiIMcJT3kUJ6/NI+LYdHIg5M72oiiM8j8NLTwhME=;
        b=NPnOzVDaOly7lS7NYr3E9gAjpvxsFcvATBpxB9TbnCgcGBTz5kagUiHRLgQcjVvsYl
         BdkYKRHmMMj5svjjLvOHXJmO13OUoH1Z4fdorGGX60OLQlo0ypyBUWuvliDnZ35coOvz
         Krw4VNa4/PwOoeVAfgzLnvctSnn6R3nCg8sgMR2k96/pd04Ta4LjNp5ym3UQDYPEBqq7
         M2BW9hOg+MTwHL94Hrj6/rwWpwRfD/VU4agIXI4UjLmq3plmKcB2Nq9z5hruPoOBMZee
         iZV1BtA85DWUQmMuPlvzxMQE/6i4ne9huG83HyBmSmBVTE9LAESscVRW+TgfNpRGvW9l
         M/cQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796235285; x=1796840085; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=HwNg62a8TZof+xIkHUpS3c9POLexjOwTiwkYtnu4RnJq/DkELuLiHZ1r9d8NrRdHll
         p2+LFkY/ZdcaX1+TkXhoPxXmbXVx4rb7QpZMeV44nsK9ftmh0AV1c2/QYCZNwmVJ+E93
         DV4wqNqkusiL400pr5t+FYedLV3+/8ycyKWTxXjIPiaAGRUIdFW2gNwi53rR+r+otbrP
         3QTIpTZ2Vpp1MejnFzaQsTl9Yilz2QYkG2sEdPsm9Dg/VZJYtFqF4ns4OWehrxDmTdIj
         RjtMiS6LFusXMuMlxH439JtgS1oQv6Qm8lsL4pXS9RBqAZ97imAJAYcAZTDZLvkZisKb
         cOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235285; x=1796840085;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pNS8Z0OybPFgQM1mPvoFjuYUcEKrLqjJcRzyKEJnaZ8=;
        b=ekmcPzWD0Jn1ebNMZxPY7MqPVaIcqYgU7mq+7a0jd4dwIID6WkIDHpKhtvHSSLCiPY
         D5F+s8ClO8dXvd3RNthzbVva193JVsQeB1yoWpSnGyAnqpWMV+0fa/uQSazYDODgYbhl
         80+r43g6+SUZUFvxHC3T/FHBCBP0BCqcfW2HB17+9PYzN2Pka92V9Zs6C56I2rQzfKmH
         FV4bqJGW3pMCD+k5OODCpFTHvLmUiKGJDuffeL2W93qVBMXKS5xRSu1NcPGpeLUnkyyD
         DSRPN0070WaTmh/jndkvr0Rbm8F+gKAqqEt4L0Trp8sVNfSYL1FfIXYjP2+X6uOILxTu
         siZQ==
X-Forwarded-Encrypted: i=1; AL+hErG5NVCl/BjZpoz5xcxuL1Jf1THfzKvAs2HtSd2GVeSCJ+h7wu2a9aSNkQytfAuhCYbG/MmSIY7RtE8tYQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WfXMZkXisT9F3NKas5VXLQqnHw7sPrkhDRZvcWKKzWTKQr5KI
	RmeU0/Ph0PYhGi8w88c1j9qAbIVvpGcu7XLiumfVHrWFjPEUltrlylpAieXynGkZ3NNrTc9Vtkx
	Xt7WXoBS46jM0VOKz+jAphxnO3zeF7R/GeCbsLn4m
X-Gm-Gg: AZFdTZdKTilsCrNXV1f2akjjyTa0GzyXxAp08CLWSiE2yMXpcFlcjmUSDw6yTfHuZai
	4WdVdhrTBbyUA6NgCT8ysq3DxFVLZVHXdZ00CKUY9uoj/6/CysDdMZS2twMGkLRi+RHdxvpdblE
	Ry60v3wnU8cxFO36Yw2sPfi8S+5ymHru3hzj95Ax48KXjA8R++CY67BH6wIEPdnkK+nrw/tIexn
	ynjl9ZZcbehqBZ8DxCsxCEVoUy69atJDmFeEGMkNsQmzfWEy76qU+KoXmAgzwzxBzCmC+yGHEXj
	STljqUpxNgH+YrfWL6PJIJo3RvlSDRRTKC62/b3ZPgbs8HrSN+tR4uthFjWlV1TcFyClW6Cvx0V
	BCXxJ6n8NAJYFwW7C/oNd9yEqQSxiXdwYPBwI5n1CFx35wRDNfvdzY10kbVN1RuQtOyKO0wyvH/
	PifmJOsyKjPOxGwUM9kKoXZsQNgsf6VlBGW4tQu+PsDwBreJ4KTkNf4DTWH7JPrZyCAqq5hfHit
	9Gt6SsX
X-Received: by 2002:a17:907:b02d:b0:c34:1ed:54d9 with SMTP id
 a640c23a62f3a-c513a52b544mr2508514266b.4.1796235284467; Wed, 02 Dec 2026
 10:14:44 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com> <20261202083259.6a20484c@gandalf.local.home>
 <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202172852.4b1c5227@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 13:14:07 -0500
X-Gm-Features: Aa3M54ot2Ih7nxEZ0NaI3Qfp4Bn7LLBJFj9ZXNpQYlJJAUUH6qtATeaKzDS7tuQ
Message-ID: <CADrL8HW=uxtCcFzOH3PV0L9tExP9iHLTkv8Zg7BUwRFpW+_gNQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, 
	Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org, 
	linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 12:29=E2=80=AFPM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed, 2 Dec 2026 08:32:59 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
>
> > On Wed,  2 Dec 2026 02:39:14 +0000
> > James Houghton <jthoughton@google.com> wrote:
> >
> > >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > > -           if ((unsigned long)str_val < TASK_SIZE)
> > > -                   ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > > -           else
> > > +           if ((unsigned long)str_val < TASK_SIZE) {
> > > +                   /*
> > > +                    * Synthetic events may fire in any context, incl=
uding
> > > +                    * kernel threads, which have no user memory to r=
ead.
> > > +                    */
> > > +                   if (unlikely(!current->mm))
> > > +                           ret =3D -EFAULT;
> > > +                   else
> > > +                           ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > > +                                           (const void __user *)str_=
val,
> > > +                                           STR_VAR_LEN_MAX);
> > > +           } else
> > >  #endif
> >
> > Instead of adding all these crazy checks, and then we need to play
> > whack-a-mole when we add a new one that triggers the warning, can't you=
 add
> > a helper function for this?
> >
> >       strncpy_from_user_trace_nofault()?
> >
> > Where it can be used by places that do not care if there's an current->=
mm or not.
> >
> > If you are reading user space for tracing purposes, it may be done from=
 a
> > kernel thread too, and that's not a bug. It should simply return -EFAUL=
T.
>
> Is there anywhere where it is valid to call strncpy_from_user_nofault()
> when current->mm is NULL?

Yes, tracing is one such case. BPF is another, see the previous patch[1].

> So the check could be moved inside.

It can be moved inside; I'll do that in v3 (same as v1). In this case,
it will reject the uaccess, but it *won't* WARN_ON_ONCE() given the
legitimate callers.

> Unlike access_ok() (and friends) this is a slow function and no one will
> notice the extra check.

Indeed.

> Thinks more...
>
> I'd also have thought that kernel threads won't have anything mapped for
> user addresses, so the access will fault, the fault handler will see the
> flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
> instead of trying to fault-in the missing page.
> So the extra check only affects threads that have mapped user addresses b=
ut
> don't have current->mm.

With lazy TLB, kernel threads *do* have valid user page tables. The
user page tables that are present are those of the last process that
ran on the core. We can't really get rid of lazy TLB (evaluated
somewhat in the cover letter[2]), so we have to deal with the fact
that these accesses are not guaranteed to fault.

[1] https://lore.kernel.org/kvm/20261202023920.595207-7-jthoughton@google.c=
om/
[2] https://lore.kernel.org/linux-mm/20261202023920.595207-1-jthoughton@goo=
gle.com/
Please see the "For comparison, I also measured making the x86 lazy
TLB mode eager" bit

Thanks for all your feedback, David!
