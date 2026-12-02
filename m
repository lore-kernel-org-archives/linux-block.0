Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229680;
	b=iyQUTCJfEkPyhoZmpA3xCcq6afTB0gItB4V2f8GdNECNF3kAQwrB/u9GSNBE5uPLdYji
	 gEcxCTHFTLY9BUvOumYYmgAPWZ3QixBDBXmnneDLh+ZpKcJA57mTGzIMM+3bpJb8UKTqV
	 gem23mpy9p4iRON2TzQpdWq4hP43cvvy9YHPvOp8e7/qw7FY/LiUJOkZdDXxPgoNcddRU
	 UV4+I3FXFO/8nkj7vfa17Nt+h4XxGuunlFHIQGBw9FG19Mlc3X3/Mb6dZP8k8FM/vqZkM
	 nF7IPaUKxR1ui2TAkzBRyhY6InhsbdFivwOyP6zjsk3WOIQfdnGRqAJL1gtR2AdpOhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
	b=Fe7ZoemaEzfy6CiFAKtgNrMjhNKVQ3EwsQ6piCqeNCLweXdn8zdB9vFdbq+RUyfQjXwC
	 7gNTDHcDyeujMCVNWUNL9f45lWPpPl0eMZrBjfQqkOKvUSttCvKUg+a4QYT5DOdhdChzH
	 I5fdg/UV6MmYyo4x3elCI3GhWzjaBCcNqitdZqYbyeLI4X3XO/59ccK01ChRgH4glubWb
	 c0iyx3/jo0xjfrgVH5VFTuljSQVkwy3CWf7uoQwqYjB7gT27lNNFCnl/117Ipn527EGeM
	 YbOJ4yjOFRsmCix8uImqjPWNkI4DhpGhxsql6FQMsjB4vecozIguHhFHp5l7VPEfpQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B80606A332
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 16:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B80606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YLHuVWcL
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so2265530066b.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 08:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229678; cv=none;
        d=google.com; s=arc-20260327;
        b=Buh535FyKhtsuV3OYTcbKGmwoSMANbL+tDT0w41aAdLMneWHm2ON/3YeBXZFzUmA45
         FHASVNGXXtJeYweYaQEf8Au0e36aAsAJU5qrUnZyJ1fOhxRKIjMbQSJHcnn8wUZFWLL7
         3WZkLftnkl/g2DVelZexLurWLyWMSuHnoDS7HCTVIH3SjECQRCbOm4RyQJYXDzud1oiV
         i0zZbuAUchSYexn6oGJCDWnh9/oQjtBWTYSPj57OGLkN5BttuuoVN9n958L3lMiFCxAM
         3z1ZnXnsNW8zGSClrEnJlPMEL0bmrawwaPJXbi+HJ032GIs/KXvHQs6Y9ryASQxzLySm
         Hwow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        fh=17opShSybhr4RKxA1kAiox5g8+8EpqihLjkyrrfq8MU=;
        b=TtT7N0AAEagGeGkVORujuSqgZlEsiWrmCuBGxk8DyO6XRyfAAR/p18C/MNISGoSrhk
         P105wYZP2I85KuL1yc9Is5arn2Ik1dl7nxrIXNlNhOh46U+XCOWJL9fAk3iAhFqKI7aS
         QPotFeu0RQrrU7XSgGkljGvSToNa8sHRgNZE3Ug5E+ig7TGprMFm0aoIGpfDilhDtPVV
         KGZbBNjOal+/7sR7pzT5DTn5hc7cUya0Wq3P1ORbCzWYPV8vbu4IkcXxZUzVgH8A6kqO
         Iuq9DojeviNAf3m3WOwh0w3k14C/QPSZpDvrEtKd8kXnFqdwRPaM9FQIuYoMVkmawShZ
         xyzw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229678; x=1796834478; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=YLHuVWcLJQy82n3iq3b7BjtKd8jgtGm65AJL+30twWNAP4WkoU2GHwUMnaoattCgzH
         Fys9xuqvzOcvFsRmRGVoA0F8N4UgBWe/adDD5q2lyxTJFNWLCDYuqAMnjsX6Q8+UdXDu
         ulLIb977cMFjNJdwnK/yUiZHtvl4Ox00UzJ9dCPg0iSXzqtRVqovOm3b7tbV7D98Blk9
         66M/wy2nBJ3y0sfTq04LYmCNI+YbfvAZfZxQqoF6O5MsGm/JLpmPniClL5VoJadXi07m
         eTPYYpHVPedBVtYWreyNJXuSVLL+1bDQGXbk4Ri7UgGXnWHyVhIVac1MSgtZwSYE4pGE
         wbLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229678; x=1796834478;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VkB/j9IY+KR8BTJRYWghtN0EmM7CnZaMkFclM35z97E=;
        b=KuLoThyIkNfx5O4d+hkQ/UVuEzurUsDy1SMjSE3G9OOafLgLVCKF4oP8VEmBAo8LLS
         6WVNEEO4rAjaRPF0fVWGPCQixPnQNIHbEvf26Gel1UoBnM4CxVvZyGUx7Q9ewQgzRuJP
         5UMQn45SC+e4vHYtSBDZ0sSnmsN3RFf3Vy3pA07LW1hJuXLwfsisHqMTdICrbLwbBFNF
         eehYwcUmQNOHkFOpHuqIralRZunwWscJ3jAQ12J3Ps0N5HRs8kWY8VQjvFLFkgpMgT+R
         Vr9v9R1EX3YqU8TMB2YraC7W7Zvxeombkrlj0CAwbeOZSRbykFvCNjxsswdmzDI/9nJT
         fJHA==
X-Forwarded-Encrypted: i=1; AL+hErHidfz/x+lGJ1f2Vu00XVNAad+Pi01427qhRDCGn+01g23fRjUYQE3gMJlAwQpzKt+c5tcO3Ri48rB9Xg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+BgkavuumITo7hiStth8rhUlnVBJf/ZpEbB57ET3/Fk6HB0db4
	Fevm5RKPVmw9LmV8kKPQV5b7QqF+QQjBD68FEMwZrSea/y7oy1ZoHv+XKk3VnkJ2r+zwz+lUWW3
	vz50LRgmt8rQMk0xLTfZKDBAqdoyt8EOPX5q+dZcH
X-Gm-Gg: AZFdTZfXkbFcOmJE5tfK3zK/6z2q2oNBZxVLdDhuax5UVRv3Mn/sjvu5ghKMGna5dLD
	DbMTuPW0jzThC4lq49jAMWv/j2hgObWFpdMCKIDw8WFNh71havUQ/jrXt2WPs+SOQ3y4cABiZCf
	jDP9UHsjb+dYRk+NkqMZ8LyLhby3lbbqz6MBOHp8H0oIcJz61uzsu008EATd/Oq7EEN4XbjYphr
	5Ws6jctLYRz230ySljgMy7OP0TNBnBFKqMIpfDk+ftBJ2haAkuFMARILO/SPhKOjYmuxLKeD4y6
	ritBDJI/3hXkKcnVa5WHOdqPPMlN3W8dLMVXbOXGrjv8LFXKWcqjV4Jl2LN0qJdnp7MJux+zWya
	261jjQHgbqG7JC+c7VhF6kVmJYTlPvylVTgjzlTCnIWRojf3KXLg2Gtetfj+qYq0kypwHsgTqva
	lwvL4mtPu+nYatKlg7x1EzZovzb9uXQeL9XO2uqJNOL/zw3TvB+1mz3ovjWXpJD3Gzg45hoT400
	3KVxTu/
X-Received: by 2002:a17:906:2b0c:b0:c51:22b1:e797 with SMTP id
 a640c23a62f3a-c513a5e20f4mr2738356966b.10.1796229677262; Wed, 02 Dec 2026
 08:41:17 -0800 (PST)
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
 <20261202023920.595207-7-jthoughton@google.com> <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
 <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
In-Reply-To: <a611a1a5-e20f-4ff1-aeb1-520a307e6d30@app.fastmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:40:39 -0500
X-Gm-Features: Aa3M54qH3Ajv-WFQHf57TkKQIP6_G21Svxuu-7JqNiv_3bwvOqZ9hx-qfTPH_MA
Message-ID: <CADrL8HXNem+4wdiWfbMURp=wLwRaocEwX0PHNEo3ajgPzBkbew@mail.gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
To: Arnd Bergmann <arnd@arndb.de>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Sean Christopherson <seanjc@google.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	"David Hildenbrand (Red Hat)" <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	"schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 8:02=E2=80=AFAM Arnd Bergmann <arnd@arndb.de> wrote:
>
> On Wed, Dec 2, 2026, at 05:07, Alexei Starovoitov wrote:
> > On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com>=
 wrote:
> >> +    /*
> >> +     * Tracing programs may run in any context, including kernel thre=
ads
> >> +     * and exiting tasks, which have no user memory to read. That's n=
ot a
> >> +     * kernel bug, so fail before the user copy helpers warn about it=
.
> >> +     */
> >> +    if (unlikely(!current->mm))
> >> +            ret =3D -EFAULT;
> >> +    else
> >> +            ret =3D copy_from_user_nofault(dst, unsafe_ptr, size);
> >
> > The nofault helpers exist for callers that run in any context.
> > v1 had the check inside the helpers. That was the right place.
> > Nack to v2.
>
> Looking through it all again, I agree with this now, as it simplifies
> the rules. If {copy_from,strncpy_from,strnlen}_user_nofault()
> silently fail on !current->mm, a couple of patches in this series
> are no longer needed, and James has checked the remaining users
> for correctness.

Thanks Alexei, Arnd. I'm happy to go back to how v1 did it (so we can
drop patches 6-8). Here's a WIP of v3 if you want to take a look [1].

[1] https://github.com/48ca/linux uaccess-v3-wip
