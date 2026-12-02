Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238030;
	b=D6f1Ndpo5wYqf6gLbB9BXZ8rdiqUw9B9Koy2UnINQssTq12bAczzOOPRvanTMsKQb0Cx
	 37FuHB+tQT2mxFBx2Adgc81ccjd1OXsQ9nywWORWfrD00Vw9uSp+vTocLYdfq+oRu5W8x
	 a1TpE8k42trgLaILo5UO7zTP/Uvei+7U4K1KMcdSUi3bv/ZKSq42JImFpWf88JQk3NG27
	 Lh7+qhacorv/C7azG7TRwCHI3jE552Qks6qLrXSJa4lOdoJwyFRdiWIHNx5FZYHCIs/bU
	 Ruqx/6dwfhV89rXx0TejYlUvNKA1bPzXRmlrN5E/uFBByBidUa23TqFpddUWUKtynJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238030;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
	b=igX+CXg1JKB/UnbOj3Gj12AETg1ewzGRhH1rvAdILNHMnZW4B45c8rthjrNlk1GlBijW
	 UGEwqsS9duNkbGIelFRf1OXgyKlPHs9LQMqmtZXXXDJHqdOS1bVvhrR4ALYA5rrzcivXg
	 /e7K1YGZazuQlPnikuFPigUqkUE5lYY5sPg3Uo06PpMjh6jLKF/0g6wbAwA0AdjWh3q5P
	 ysCAdDJ+PM7C53q6BtI/BQhTsR6sTjTB8kd6YkIF/IB+mk32ihGwU58yfdUoOlKNnMwzO
	 opyxd7h86i0zvYa4CiWYRd5+KvEje3m1wMr3xV+WOZzGvmTnKr+GeQaafNasyU71EdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P756KL4Q;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E897606A337
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 19:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E897606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P756KL4Q
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso128289845e9.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 11:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238029; x=1796842829; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
        b=P756KL4QzrGsaoJDy0J58bn7gO6lalom3lcWG3P2AVbxgd067au+HhD073Iw/1pB/Y
         wMceU1z7BPlzn5UWivUojioy9KnkI5i9qH2qouDriFKsapAyQC6ay12RxC4q8OiJbtTk
         5OJRYDbhkK2RlNbrNOcH96K7CtR9I5n0Nv8VYiwXNjDm42axAOW9F+z4Ov9LFFDGnfHr
         kQfHyM0IjWHEVHwC4gAGN18ZMZ3zM2H+GvC9HgGJSfbqkIc9AxqpCdkqrqR7jQDQ6MsC
         i3Y/CvY3vxg5u9ta92uxDWTIzqYxky92OIJA+gLYRWMgFtMao5ea3JDqZ3xsANr4GTmP
         wbNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238029; x=1796842829;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UoQdeQvFK/CQKA1FerFY8qfpk6Dol2UHcLr9pp66/0U=;
        b=W6owzMUUJ2Nb4NzNjOfLHay8T2MZzYSzA7UlFLqIlHGOz2GIJDBZ2LuSsfp+aujeJg
         ID+w5Y9J9t2MRbZeTstI/kAVy7OcTkefK62LGK5LgrF6/ELMcH55mnWpDLYYcuv7vQam
         BZWXjygDOET7BdsFBQCU5PnvR/7+GXmNzSzjSDFQO2JRKjT06uLk6x1PuhiDCl6RBqtz
         UdbNN0xitjI9KJGgdvk53j5qkwRlW62R2duXhLvZGVPAaydx2B0veVmj0lVWhuUn1sgz
         VMj9OZc7LnIzpJO3xEO0IZRi+/1gmLsd701pJRRB+zkc3mFWMYEqG69lk0N0ixvVvmVe
         nbwg==
X-Forwarded-Encrypted: i=1; AL+hErH+8Uh5oyAjU5qc2p+nd/QzZWY510+1EHWe23hSxJ+Ow0rmPqEIVAmskYgWY0CV+bTxhxHCzt4o/5B1nQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SoGSO3d6740xc6fljN1e2CifCvr4+uQ5KHDAcBB9P53s1phZ1
	R42Dw+oxz7Ns/aqbpOF6aWqr0GdzuaGVLimAZlYETWlZloqs4n+Y6M0l
X-Gm-Gg: AZFdTZf2FWo314ObrvkRtXp5IuMmvmV1ltpnlqBNN/uBu3g9iQALn4xzzW+wXMJ/TS+
	SEzCvkYGeH2Lp2rMd56nnsos8HHEoIPLfqn1zvGqRol0Aznq1efInvka96YPEyorhtqoJOYqM1b
	Jf0EkRfcC/fz2eWzakGlhGXZBunMsZir8wNG7W6mimWsVJqQ5eqKEuO2wg2pkk5E4NtAtlRt4QX
	Aty/A/baxh2AYYf4yejZyNABbeUUjMmf/nHsRfA5Vebp+wAxLF/iCyfC7FruNzuOGYi2E+4p4ot
	KlYhcexk5WWSppZlrts1hLLyceLIoBqd2cPOpCgTyjqar54L/z8LCMGbvQ2Azi5zQIhU/JN44EA
	MMNvdIda5DiioUMt7uMHIK8CPdzT/QcQA7SkOaso/rDVmDkjY/rXIF5vcqYYXsXxP0eddnRZHWO
	Tp/Sc6M2z0y2DuaC0SdaA3CkN6TiwkZcW06VcR3m8zB4s1mxjRGCfncjrg6Z8xa8h5tElrH1Sfn
	Dbctkf5uY/y9C4Srow7dwwKYKKMuNS1EZzbtyv7eArzie+p9wzxPkvmmHIKudyeJlcuo1DTrW6K
	u5eMaPBFjfdmjrao2Kv2ExjAywHFmYdfBgxwsX1mWwczgOCckjBqDPqMJJ5ngr4A
X-Received: by 2002:a05:600c:46c4:b0:4bb:6a5a:7834 with SMTP id 5b1f17b1804b1-4bb888106damr844364535e9.20.1796238028776;
        Wed, 02 Dec 2026 11:00:28 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc9f80c59sm85003845e9.1.2026.12.02.11.00.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:00:28 -0800 (PST)
Date: Wed, 2 Dec 2026 19:00:26 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Dave Hansen <dave.hansen@intel.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, James Houghton
 <jthoughton@google.com>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>,
 Sean Christopherson <seanjc@google.com>, Paolo Bonzini
 <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens Axboe
 <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas Gleixner
 <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Steven Rostedt
 <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>,
 linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 00/12] uaccess: Refuse and warn on user accesses when
 current->mm is NULL
Message-ID: <20261202190026.2b1de6dc@pumpkin>
In-Reply-To: <e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<ee6d6795-0966-4349-b982-76c10f6b94d6@kernel.org>
	<b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.com>
	<20261202174146.2a41aabb@pumpkin>
	<e4e5bc3c-0988-4164-87b4-039c451c9530@intel.com>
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

On Wed, 2 Dec 2026 10:07:13 -0800
Dave Hansen <dave.hansen@intel.com> wrote:

> On 12/2/26 09:41, David Laight wrote:
> > On Wed, 2 Dec 2026 07:24:13 -0800 Dave Hansen <dave.hansen@intel.com> wrote:  
> >> On 12/2/26 07:04, Christophe Leroy (CS GROUP) wrote:  
> >>> Also about the masked user access path, the principle of that path is to
> >>> be branch-less, the whole purpose was the remove the test/branch from
> >>> access_ok(). With your new check it is not anymore branch-less    
> >> Branches themselves are OK.  
> > Sort of - unless they get mispredicted.  
> 
> My point is that misprediction alone not the problem. You have to pair
> misprediction with an attacker-influenced access. You can put all the
> branches in the world in to a path, as long as the attacker's actual
> access is neutered.

I was talking about execution cost not speculative execution issues.

> Look at _inline_copy_from_user(). It's full of branches. But, it's safe
> because all of the paths to raw_copy_from_user() (the potentially
> exploitable access) have mitigations.

I can only see one (x86-64) - and that should really be optimisable away.
I think the code is basically:
	addr = addr > KERNEL_BASE ? KERNEL_BASE : addr; /* cmov */
	stac()
	asm "rep movsb"	/* Aborts with rcx != 0 on a fatal fault */
	clac()
	if (len)
		/* failed */
In the non-fault case 'len' is %rcx from the 'rep movsb' and zero
but the compiler can't optimise it away.
	
David

> 
> All of the paths that lead to "goto fail" are safe because they skip
> raw_copy_from_user().
> 
> The can_do_masked_user_access() path is safe because it masks the
> address (mitigation #1). The else{} side of that check is also safe. It
> has one path leading to "goto fail" which doesn't do
> raw_copy_from_user(). The other path has a speculation barrier in it,
> which makes *that* path safe from bad speculation too (mitigation #2).

