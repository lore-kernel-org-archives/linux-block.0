Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229835;
	b=ijoA16up6t8a44cznrFmDEdnd7jj31n4yv5ScWjJ/NLFtZXuTKTgi3E8/PhYuRjA9kgh
	 w21fPKQvWe82Wn/DHKWsGjFIhlDwd8X+WTVUZ9rigae0N1PVIALJE+PmW8FLJJY+CGukj
	 7Jh9n5nVUwee9rUx3eEel5KDRGb7G5+jZurskJimBJ6A92c9XIj4aqum/gNzrLdfXqZ0W
	 pPHG1Di5TvJyA5QTenoEr1Ow36nYwGLXCiqI4vMOkYSWXhIANVY6rq7fSUEkDTn1wlMw/
	 z/yQaMcgyDwoEAxJu7oVkRYNGN2J8gkLf4Knqam8m+1/cmzVL+UA+eh96GIiZuqDmZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
	b=WNG901Ztzj8qNzYaS4qo54iqE9j1HVrkSVfBoDo/MjFNJTZT6iyu1aAo3T1Sps/qWhGY
	 hu065S1I87YSvYtDwGXtTlRJB7wqYooo+9u2SHWVq75QpNs+boXJevOhgMOnpzGW6JIAN
	 oGwri1sg89sl5mYMl5vOEEkOtJ7h3g1ojrb4UkwSd1ra69kL1t13z1fbPF1sjdh0q1tmS
	 0qlDGwsUZ+Qo7Pt7Kw0iQvh9Z1oGcf3WZVIeErpxA5gxYPMSUN2Jilj8V0tsZ1H8OPp4y
	 fzpzhoJSvGCudo3QY7pCBAfxhZjdtTihTwr0n1y3+oLDcyHSkpT27mN1xhoZ087UiuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4892606A32F
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 16:43:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4892606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MQXqIfgW
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4395d31228so2331527966b.1
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 08:43:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229833; cv=none;
        d=google.com; s=arc-20260327;
        b=GeAfBQr8fSbDOyy6hsBivT6+YZ5YVEUvnRcgxtWLLl1UOstVSImMm7E88bXZ5RoKZ6
         CbNdfDBSHkbJlmd3gNI7vK+w2XgoddE5CXDlULF1QMsfh0+JxpNdnzgvcDRA9EW2/3HM
         j7Unt2x79uWMGJSyU5pa398SkYtqsY01CsRe4wCNOFrf0EE8sQSYLQ38DTGzHigMKgu8
         K3cD09xnXW5Yh8xpg3rQx4YDfxNCvk+DxaEFNAeidd2GKdAOkodp+JGz6NdbVag9fMYq
         PuVRvFJ60WUB6Ew7VPHB/ZqffpO+1JptthDDNYWd4GjYcgWaHzAXY93VnNULqsjr2iLf
         pLrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        fh=0arMr3F3U048kHpUnIA8povJF0oM75r5yY7fdZXVaDw=;
        b=pjN4eKM9lXRTU7DvD0LbbWZMM63lYvzvBNVHDKTSEuGkWN7tkay86CiRETd7a7x8Mg
         RBkkWwX/MnaRVuF4XrSRuWVtHxaYZOeRVVVqRT1/K3N0ubMMkLI4DjiXJ6YHWnBlNb42
         jlmMY4LWVaBhxwuy6hJq2jBuN1MxBPW98z2oTwAGrn1YZHqG5AzRR35ZjdJHvVVNWifc
         nngpz05GFAht/Pnn0L/hHxTDP9BAcLrUj5+vhCLyFurdxYPRONdCLgRGXzGO5LicMmfO
         V1Pr+hybtCnMP7TkP7qQRlKF7HfdYkUP/Lom8dP5ZAbyhE0WR24b+B68kLKHzqoLMfv6
         vJtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229833; x=1796834633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=MQXqIfgWuVCMmX6uSlsi+8JKzunrfoNeTgWeBGBhpFXgei234XPrJVy1CP6B8XtocU
         evX4lvF55kBVw0Un+FTE8wjhfKliChswcuYXepDz1Poqy+fk1T0dYGqIzUji12OawT/p
         EXvhiI3iTtSYsRxZIUTBJ4e5nXDOVOdosAX52MLV5dJWaj/YfMBdBDDEyL0IzB0HZemu
         vkPKEpVVmQOBimsr92D7ck8fs/Nn06PaT0D3Nj9ImROoE45pZp/TADYPzq4LkT9aA2+X
         6XXH9mZSrn/6LqsS/XdvDuRiEjRwsz9T87ry5OAPxg+q7B+zGZBm3jY2B9C+2TeRdNGy
         ulMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229833; x=1796834633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C7npIrRJtCWOEQihtWsQLcFY+N4n28dIaw386EG7HHI=;
        b=fnFlWcZ43U3eRJaX8VDW9F6fAByK7l7/OUv1rL/DJXQMW7QRyL83nL1UxsNBDXH53H
         BNZOM90gdM4Y4S6sCh7lAjggCdN3BdXf/vZW+PMxFrqbttHFUdUYBWdmrf/ZXOENe5lA
         PX4wVcPj1o/3JxkiM/TytILsGUiOR9xAs4iW8SRpu2rK5FUBaizUpbiBzlmILvrxfpCK
         djwGpX+VoACJ0elIYW7ObRwG3V4HcgDatBQokU63T1zbXC/PmmhbG9ag0QgbK29CtV07
         D14E7Glz93Tl/6ZMCKaNCofMzixvOrq8C80ZnnDqdVkKLTNopYn0+PsWfb2R9Fk+A0Yj
         6bXA==
X-Forwarded-Encrypted: i=1; AL+hErGYliIwnQHSFMuC6mb1ZhHYnfchlVvcF3ywA2uYEBJ+iy1MWjhfUc9KT4H0H0XPcESAaoZ9rirYur9byQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/b4ZYneWVaY8ihrsW/IbhkPIFyiZM6VBIGWq7CJDWCH//GBlrS
	bu1aYgUUwfJbrRTSnjpArqhzmDTeuuZuWhPRT/RO8kjERcsKDTTIrzUVVRDuuN3PeF3nePLGE+0
	jidE+kN0FOoX4E8VX9A1Mfd2MUDJxHoIdLrw6r4Xw
X-Gm-Gg: AZFdTZfyCVG8fp2Sgt7Btg1bMiqfSZFPStdPjjzkjEQA4432sS+HD3yqVAm36+ohCn4
	AP9VQYdxYq8l5f2Rl2f+pbTkLmeVvTVpCacY6AG1UUxHJNjmhtSSSiVTjUtr981xzzPjJr1Oh1K
	A+L4O72tNp17ypiO04gkSj1Dq1n/zTp//T0lR+5PTOx07733bH392UUet8N/U4cCWVrHnlQT2rK
	r9zaP26fuhaE0pAPGSJPOKcjAtn2f8f+QSTMq41Ua2AOuhefqhrZY+d5u6uCsQ7KGvLUgzPLhsQ
	zkbMkdrAt7MchYYPpjn5kwUb58R6uVxyYCEin5/aieIzomcja+DTHLBuN6cSiz/JSfpZbmLolYG
	hbICRRHOTGzYmKWRx8EBsY7l681gOVOOT3l7MtH5ENy0rDVYxraZIL97PPvn1KRYnGhT2gJ+CmZ
	mc2u1QGIHWRWb0BhF4acJXTmKK0q6BBD0AInV/uuWua/jG2JHUJqlU2veGw741Dlur05KsSRcFS
	0KUuEtc
X-Received: by 2002:a17:907:4d0:b0:c51:f6:216a with SMTP id
 a640c23a62f3a-c513aaa8eebmr2651987166b.37.1796229832652; Wed, 02 Dec 2026
 08:43:52 -0800 (PST)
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
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:43:15 -0500
X-Gm-Features: Aa3M54oUhvU1418s_h0NkGLyoe9wE-NiCxtOMeC4Ks4BoZGFIIGqNqv-nmQ3RAA
Message-ID: <CADrL8HWgLMrWAVF9R+7g1HhRLW63H2fybQBtvJaCXVQDdaYBdQ@mail.gmail.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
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

On Wed, Dec 2, 2026 at 8:33=E2=80=AFAM Steven Rostedt <rostedt@goodmis.org>=
 wrote:
>
> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -             if ((unsigned long)str_val < TASK_SIZE)
> > -                     ret =3D strncpy_from_user_nofault(str_field, (con=
st void __user *)str_val, STR_VAR_LEN_MAX);
> > -             else
> > +             if ((unsigned long)str_val < TASK_SIZE) {
> > +                     /*
> > +                      * Synthetic events may fire in any context, incl=
uding
> > +                      * kernel threads, which have no user memory to r=
ead.
> > +                      */
> > +                     if (unlikely(!current->mm))
> > +                             ret =3D -EFAULT;
> > +                     else
> > +                             ret =3D strncpy_from_user_nofault(str_fie=
ld,
> > +                                             (const void __user *)str_=
val,
> > +                                             STR_VAR_LEN_MAX);
> > +             } else
> >  #endif
>
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you a=
dd
> a helper function for this?
>
>         strncpy_from_user_trace_nofault()?
>
> Where it can be used by places that do not care if there's an current->mm=
 or not.
>
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Hi Steve,

Thanks for the feedback! Yes adding strncpy_from_user_trace_nofault()
would be much better, but I think I'm going to drop this patch anyway
given the feedback on got on patch 6[1].

[1] https://lore.kernel.org/kvm/a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fa=
stmail.com/
