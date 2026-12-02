Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=BOmSeGljTLG1/26XLAH9knQuWs/sFqPCraRrfiwMX2ynpylpZmpBzc0bHkOMBRLi1OR3
	 6WUrleA0qexkm2zjc8JVYo/Pu4ehR9L6m4bLHIHBdhE4pc2sdajbuKoTza5JL5RjKioD2
	 SGHZYivAdmM9a0M7PUhODMRKgHGXatwFAKS1aRPtzFJZ8dN9oQO+wTziNq7+srgd5xHnE
	 AJcVf+VqSjRopTE1/0ATF1uYnsLkuZ7ITqFziLHUKZaDZjIy2uLs17FSfLCWm+cayITpw
	 zTcl4dMS9GBSr8ILd4PxPQ9w68pWbebna3l/tsZRZn7KS+fH4oO9KJISr+AnwSWqEmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=tzaghU7GGWrLLjKP9RkTPbihri032DjXozKsH95w8ONW38tZTu4u5A2BnguZVB+ZCLxz
	 dpqJb3MMBYQzJBCF19oWpFPNPP3cgWw7dzdRvWTUtBIWlXJugWu8yOR+NmUBRT7Nfp4BD
	 Mj/fCA0dnyHGoMm1XQdoYSjLk0K3fPGfUdhfxTu0l1IUJxrU7+bK9tXr7c0PIdftoM6Dn
	 kRPqi0/4NckTFOHcZWcL0NnjiLLWw1vFOwOnnK6EjKZktzHeLz3xWQwH2fhKTA+alp3DQ
	 lnlteW+9toeHC71MEA6Rxj44WHT1L92hkWPipBF2HcPZywqM1+ufAZNDiTCFG4pqWOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2A40606A331
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2A40606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2125359466b.2
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=A9baBd8yEq7Gdmn9YtJypa/ZyB92GMGsL0kSo/2AzeSH5JvXdYM0L3d3aG5M83BNN4
         iCxXzr3e/T3UFSvihW2fAxADC4X6yMf0mfY2L476ZZxti8vTTb0QPraYIY/GzxJBV8Px
         dC7utPmqxKpaOiJ9LVmzcUivEX/2anlSaepRGS3q++C61h50LpMFzeZkqS9WzK01IKzd
         ByckO+/3rBxBKd6qj8vWlvcKN3peAhyVU8mO74ryUVI9IgP1J081gywm6yywdyS7Qm3f
         oJwUHPNM+ZTfvQfvCOPVHKSJTwmR3PlXkjtxEtIN/M6mCHDmgNdmX8OiqUuVQq2XKtXr
         vsEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=znYl/GkWEKXdc8Z2egMEWp3RwMJeOwWmNruq5bfuiTQ=;
        b=ZR9Nl/7LRGWDGTxMBOH44F2Hhx1DYHq8Xo+bQjFI//IZCbEdv8lv4/1oyUH4J2uXWi
         ygyxHwyJENShh5c+KPT9kNnI1/iWD3v6B/wtr70dMqmMWApF3PFaAmIBs6mBpcTdIlAH
         4LFOIvx/H+EAEZvjdVly4Sb+YVXECalDXGnCdmXgWymA7VgTDWbUha+9ToeEKuDwa9lP
         2g50qED7XHPSL34G1U83bCJRREaEdWR8MEixGE/0R8lEZ30ORmJa7D4HewBsRX7tV078
         1qpkab8xsZI1mYx8gDQNqg5m+AQpgieijVPGpRNm3/aFHuycFzNV6ROTA2gJRC4zXoeG
         QNyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=wt6Qc+RZ8ENj/sHjwvRptJvo7GBlNU8EIwhm0bTLY/4pCqqqKbbSXjsJZwC9ncUzNf
         8eBOTLDvbdbeEavun//pK/GFCLp1s/xd01mfXOiLBuSWFi4Ay3T0dCTAeVbzbZqN1dtG
         CXIVhWsVxotx6wxqVDHF42V12RQK2p/SW6onBHfJ2ZDVUjPAiqqZ+EHshrZ9ZGqi6VDl
         k1hDkcWUjySuZBhbIOk+tIPLgknyD+XsCbdNulRQlMYy2hhN1Ep6zXvZwSUKLfQia2tK
         LYKRb0NDYikmbgbrnHnfBRq67BjasOlIXbBiF6TXPMWWNYbzC0r0B73TyuXg5Mnsg+Jo
         BqPQ==
X-Forwarded-Encrypted: i=1; AL+hErESXwHCRyOvWpSGaXsfPiU5j4kPH9OWjq7dDwkpTYNhCGWnDjKPl3S+A2Hj/qj3pmsfH2978diTllV3zg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/5PbeuIK8brohvjtB0zOH848WcAz9MeGxvG/dz7ejLjrCtArvt
	QuQE0vV2sVjsZPdFfjAW6XNJ2EXI6FZYobU1TiDss4LrYuIZi5tr+Dqx1I9Sp8W5g0gydOuqoFy
	XZPn3Ov/j8pL+FzUTxCt9FwmRxeRlkWiDKMgtd5wT
X-Gm-Gg: AZFdTZezm0z8T0gcb4txpRe0tgpN8dolKaove+o3E9nQWJnTYZBHi4Bqvwci7ceU1PT
	luEc/QIcrj43v3dcEj8NTR7ODP+BD6N0EsJR9DYu+d0CiSEkl2etnpkhB37IY733neCqDidIFZx
	oRNodC8BwKzHhC4GHJqTgEpk5ursAJwFl7Vcva+IQsVYG4fmt4Iwb7aRKo5c2xPodnq/fib87iz
	M+udIXqs0aim92oKfnyJYj6pKXRjZJ2fLCJaEdN68PkCZDIMLL3ZCjdiQRgFqWy9KXyYSdrepxk
	1PHulroSpmOMRpLonZ6Jk5/89pzZbrwSyPpTDPUgimK1SHLaGtWU3WF9E91zhc2xGHdFZfrPgae
	qKqr72dTGridrCOpX0Aeyqk3liNu3Ql8yfE/gitwG1BJgdjRTZOXBrcOSuHwnVGjn4I0WescviL
	+/o6zvxlXTfJ2ifxd0JINQeHc8rYqymyOo/YMkQeiB0hw7KE8XyBkIusr55KciaV6AvAd7BfBkm
	SKhcz5U
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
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
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
