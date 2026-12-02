Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229096;
	b=cbwgad/mRrtQj6Cow/zqbM/tdopjcAv+2R9isEmqLSlBi3cEiRma30PEJDwUOVm4uuNY
	 3soaInb4pFXQZ81PX00XMMZynKaLDnOltsRff2KPWPQqMrfhZmY7VmvLwO+o5pBZ9ot+E
	 RxjS7quVdQ3pOIOOMDxmT826VvjKtBHIwnJGajbu1laGiMGky6AjAlorjEnhItgu4eV1v
	 NcYeLNXcSjNAMnLfTADxX46wvtVQfjT7nWmyhZvC+uit2q7Mk9h8Cc9BNA979hmggNXL7
	 TlDzGs+ilb1KsZvqRxW9W6J1Ba3wR88v1lC0N2sVNn8qOiRmFlmfcGGvDoPThmXCPtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
	b=agfiJkdX1/LTfvDESJSDnmh7jSYVFbnx1vS1BEGJl7Kly2bkCJXK6hNDPrznL/17+Wsj
	 02YpJvfe1WOROt1lvqE/zIknULGdXUcXQkb3MuX/0hJGYZfLJGpszKFetGwccyxMv5qxh
	 fAEdq7+uv+evcVXDYLVGrx5GeeE0fGTntadGG5UsIP+uiWO6wkSQN5twvBYG4HKlg3aK3
	 YBTTmso/0f3qs3XQbFFbt04L2wWWkKt3qLn1UIMQBoJOCC5NJQQgelE0O7MazPQoLZvD6
	 qfLG2T4khVxr/QCo7Nd7vWJSe+I9+ylbxFvbHwGweyTt8+5wSbA3plDIDTdfaK+Ni8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCFCA606A329
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 16:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCFCA606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lYb7vWw5
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5126505cb3so1804304566b.0
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 08:31:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229094; cv=none;
        d=google.com; s=arc-20260327;
        b=sc1tZSUaIPSTS0xHGeZj1SPwbwvMPckpR8+iydlZLXYu64VXQCP9jaW3mLlGFC0nL7
         RjzR1YJFxdY9CXuynBf+EXXhmh3+k0bqp2478nTAVW2wHkfT9WL9XUhq76ex33X7yXuF
         N/sxpG4nJQJc87O7DwqFN+zb4oFDNIogiO0I62JiFQE/VX4BymLixSIU+8wwWpN0iOAr
         eucff7T3IQOetfJTxTSoQXXGJ1jx+woqM0gxnLnMx0zZpKXnJmNGwE0NAUgrbrByupGo
         qTGR6Fb0HOkHtsDS14ZDxD8xgKxbQBQjF1U2DkS7Cb1Lkt0EdpRslPHUhKEGAEFCzxDp
         9mhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        fh=rKoJGixovDY7CzHeJwR84+pfu28wd4EciGhTZQWNl4U=;
        b=k/RNH0KtMPo1iWxPiY0rWJgulbR5ESmzsc1/4JUv2S035LWeVN4jG4AB2tgIpu/kIY
         YgnFdg6uw/0xvsoZIvkB32IMvw1T3pL7enI4ZmBWcLsrQxPJeCQSYkpjSa6K4oEkO3ca
         RSBd//y/7u6MSpcHK2b3mo0GMJED6mqjVGvUH30HrCFdYDu9tHY8BO9eB2ABKMOSCFlp
         b2kj0o9A+ZL/UMcyxYtcnOYJ6vbIT0ceEaPpHZljyzj1ULOkqzNsvLZTI3bfLbqB6eX+
         PtLgi8VPDuiKdjGoRSiBzWxZhipMr35msMSOgki1vG+79L6VMK9+49kxIBXEkHulvfOW
         mLMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796229094; x=1796833894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=lYb7vWw5K+us0RpAfin6vDglY5oMTp5H6+xkhFh60bUZAePxeeAvZoR6jVLT11hAwn
         funNd8FxtVkrP5arMdQ5ZZxrTBGit42JuXyyrKqZRtruKKDGnvNQTne4GNzn46gSLnQG
         S68JV6Vxvm/bZV3+ZPbqTe4o+axDSiiy4yb14ztAoJG0N7eBwDyTshxoXJZamhWz82xM
         k9XhnSKBIkGEyu61UliCKgmL20+5FZP+gU11UOSUO+g5SIotlYUDf2FcGhJv4xfxSWEL
         8B30Tqt+YnpzgXo4yc3hqjgSLkmZ1mK4ov0lHI6ZNNyAMsJ9qogDJAuGI9CAEPTTC3xU
         prMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229094; x=1796833894;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qfb9HHQowGLzjVeSZ6H7/IYWPjS3QUkBXZL9nttuUck=;
        b=mJbB9D1cO40GU5y1RvdYJ3UtxfXrA+YQbXDX5Q3Ly297OpxIBdDItTLoMULMtdfXdL
         tm9rw9nnyQAMwv7VPxF9Ly2GyJetsUvyhdXdKHF0UpJQBQczCMGoD/gVltuOB0SKWv3v
         VXZCE0a+HX9X4TfM8Ld+IVugS3xUvGaZ+FImpjy7edPWV4dwD8xnjlbmfaO/IALrrkuw
         nK1eYkpHLhTLrlb60XCyUZuYsAg8M3Ixsadlr/c95ryGFRCzy4tiTPB4tsg15NUc6rrc
         73ndpJ5yVCR6txCQGK+pbNKcgI6l3+tBSjhkE4sChQ1MvqlNXR+xoQJZtw30xa3PKyXu
         JdDg==
X-Forwarded-Encrypted: i=1; AL+hErG54RYzTwhSXsJSEshdypIpBYlzhopeniCkR/XPgIeqqJx/51mnQGHr7Gw4i1sHlhcXasH0o/LT9KnMAg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+evZxw66ZNrs5khb6jehCsbHzTnbFI2n++2g0UKT0m/OUBgnqb
	vwqCxFdlNKmFmPMAxpXVMf7oAwJBCX9wjdrdNp1fgzTws8ObjnXe/ffhE6pSZVhZtgEL+4c4tz3
	munVXlskdRCRaXEnJhseATrEwfaBXHwvQr1XChGRu
X-Gm-Gg: AZFdTZcJV+t9oqIh5lT4yyI1Y9HSTETAM++B0wIjHHTjo5842GzNQ1AZyTiCu7omXe5
	T2QYrzohPzUvqg2X9YhSZAMVlU8iqu4YF6BCO4xXjWXayTno+UF9OawliooY6LIjQ4/y/e4m02M
	tWIvHHcuIs+FI3oOJbBxE95LhSm5MOBOcQtnrIXXEGuefcYYWKCrgGz0klpIsscPOA0h9+bKk1d
	GvlOSoayz7CDylPTZKVlsg9lW3TD3TopaMFGWdM8fyYl0xlLu6hahZVV1OK6xrZ9UludUifKQpk
	w748B7lnfkHYvjPiOdufNMpNMkcWQgaPnjzPbownGeTW9Kj+W+rcfLTQ3yWUVGYtTA7aGq9yZdY
	h1gvwBBU77BUlB3HDojIFiDuuwXlia/c7hM2Lsvp0ikWSjx/NYJIHozeNKAGjl0pwbRmWNMOtXv
	BqIEZKuKqjb6i69hudpqnF77Bgloud4GRq/6P3P1tACPJuu32XNsm4zMrDw7PhRe6LhdEXeAVFn
	j1NMvjDdEONudqlFUWTzDLZpBaw8A==
X-Received: by 2002:a17:907:3e28:b0:c41:7e99:c6c2 with SMTP id
 a640c23a62f3a-c513ac99405mr3465982866b.44.1796229093630; Wed, 02 Dec 2026
 08:31:33 -0800 (PST)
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
 <20261202023920.595207-13-jthoughton@google.com> <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
In-Reply-To: <aefad044-af59-4c91-8b38-89237392ef64@kernel.org>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:30:56 -0500
X-Gm-Features: Aa3M54oQS7w0Heyity9UJMp4S69cBzFqeOLfKo2j1KCm6uehEmXFE-ZtTfarWAc
Message-ID: <CADrL8HWvH1C954Z7QS+CM1cBdS_xB6=8nfRMkfGZoG=Ly65m9g@mail.gmail.com>
Subject: Re: [PATCH v2 12/12] uaccess: Refuse and warn on unchecked user
 accesses without an mm
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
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

On Wed, Dec 2, 2026 at 11:10=E2=80=AFAM Christophe Leroy (CS GROUP)
<chleroy@kernel.org> wrote:
> Le 02/12/2026 =C3=A0 03:39, James Houghton a =C3=A9crit :
> > __copy_{from,to}_user() and __copy_{from,to}_user_inatomic() don't call
> > access_ok(): they rely on the caller having called it earlier. That
> > earlier check may have happened in a different context, e.g. KVM checks
> > a guest's memory slots when they are set up, and then accesses them
> > through __copy_{from,to}_user() from whichever task happens to run the
> > vCPU, or to tear down the VM. So the check in access_ok() doesn't cover
> > these accesses.
> >
> > Add uaccess_should_fail(), which combines the NULL current->mm check
> > with the existing should_fail_usercopy() fault injection, and use it in
> > place of should_fail_usercopy() in __copy_{from,to}_user() and
> > __copy_to_user_inatomic(). __copy_from_user_inatomic() never called
> > should_fail_usercopy(), so only add the NULL mm check there, rather tha=
n
> > start injecting failures that some of its callers don't expect, e.g.
> > __wp_page_copy_user() warns if the copy fails twice.
> >
>
> Instead, shouldn't we try to get rid of this unchecked user accesses
> completely ? Linus started already to try and get rid of __get_user()
> and __put_user() completely. Shouldn't we continue in that direction ?

Yes! I am working on this (Arnd suggested it too[1]). From the cover letter=
:

 - Patch 12 adds the check to the unchecked accessors,
   __copy_{from,to}_user() and __copy_{from,to}_user_inatomic(), which
   rely on an access_ok() done beforehand, possibly from a different
   context. This is the path KVM's guest memory accessors took. I'm
   preparing a separate series that removes these accessors, as Arnd
   suggested, after which these checks can go away. I've uploaded a
   draft here[3].

  [3] https://github.com/48ca/linux/tree/no-unchecked-uaccess

The series itself is quite long and touches callers all over the
kernel. I'd prefer to tackle it after this series. :)

[1] https://lore.kernel.org/lkml/32fad21b-5bad-4640-97df-ef0f638cd9e9@app.f=
astmail.com/
