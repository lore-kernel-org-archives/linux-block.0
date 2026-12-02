Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796184427;
	b=BWh964vateDxKd9d++AmpzXESVpTqsDBxAUqieJ4tEt7aaDzknCodzMO66vAuYUAJ9Iw
	 mFV9QYjTATkFRnjZ+ohk1PUYAh3o3jTjHEbYOwCD1INf1eBqeDaR4oQJBTOcG/aRhw/aZ
	 UnwF8VCb1TLVyDTaBIgFH0Z1fKqGXsa8CSyroPS6raO1ekZ4EZB8ocTIjlWhrXpjmHwBa
	 rb8qvEed4KSzncA+cm00HDXEoIGFHx5QELlr19uph5MrJoBOW6FfI3ZcYg+M+0wHAsbbO
	 8AHlMzNIpLMGB9LiSZ9IVfhLh90b97p5vDIFfXwnP3DBkh5o6uQbtRgpMqfOA2lraoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796184427;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
	b=cWixyGi6vJ2T0sjXRywE4juexIxrjQEpKhQDDKoUXnbGiACG/Cj1c1WZehgAlKEDrpcl
	 0L3GLf+4V8tOD9DJZL5MMrki+6Ya9Wjei3xdr+MKOvbc5Tbnr6ZbuuurJrxncxU7zqtXj
	 x2Yplmkq2U8DSXgaKI/L3ryzKKZqUiEcUvLqLLowNupBGP0f3c6iGY5bb6jbsk5nZdUBT
	 zsR4as6ndWupUexOBWJEY0zC7V+g+gVkNpSz6lZ2krcd/i4y4u20FwsEmsLfMl7o5/pVp
	 4fx15Wwr36hRW+bjPcgiE6Fdf/PSN+6veG9WRCxzadk6ZBgNo2t/tBHlyzRlwGdzyrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10948606A32A
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 04:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10948606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XHjqw7LS
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8a05b210703so5909889b3a.0
        for <linux-block@vger.kernel.org>; Tue, 01 Dec 2026 20:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796184426; x=1796789226; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=XHjqw7LS97Jf6ow0mBEQacQDjPFfNoOCJ1DEpKaIWdZbjptrkLaKjWCTLMQRA6Jiqs
         GvhGHMRibNLz1l0tN7yeme5B8HFYdRuK+jl2EbPwbrz/9ighFcY6vD3UJJbsrBpFy5Xj
         JYGb99XVJs5sWaN9K/4NLt7RPuZlvBRyo+6jrJ6NzWDnxCdqx1DG9hAeASSv1Aay/KRa
         mIxOkOb/fOjTSDgn05YvOJoyN7aaNAyBTysiP66wOY1biU/D2c8lPSMygyxYmKQzWDEK
         kFrwoTILFkjwzLVCdNaDLPKOyyQjBh7JC0HjxQHHb3qwz/eO/ZWm1rD5Li7BlrS4z6pE
         ngtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796184426; x=1796789226;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ICAIu5rsNFAEp+o5alrfqdl+znI9wwcst/4cqHXUf6U=;
        b=GTMcCrRmDmgfJBOgqAKFLks1eF36Ca0NwRi8WQBr55UGWw3/IYdftZUqTVh/5/duDt
         CpeB+IKsm7DDoIB1IUAxwpgdjtK9+kV6GgE1/1uiwkpikPvquGKoguHcpMTfRMW1x216
         xL3jsgHAIcLGd/MjpSp1W1WV4aUzCFOPcJ/kwX/6B8kw1g5+xtPBUEUtUAHqYqE6FBYC
         9YdsqwmtWz5jk0jyKu34F0JelOIQCFMnyM8bnk5I8BI4rCLgZfTxwVxjGZGpOM61dijY
         LGUnx4UXDMBzY7Tk0CiPN1Y2YgJhXvNN6v0/femtkqNFN9xdT32wMuvDhXYA8dWswtbr
         j4cA==
X-Forwarded-Encrypted: i=1; AL+hErEXTPTNSj7HHAzi3QVmmZkCx8IJ5KQ0uSuJLaIln/DXF6iuny4zVZVg4qG9v+GeiYTn8PhQ2lxqfUrFwQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9vYdalIF/MvpK/apalIiPvyRlqZRZErfsyOiQUKvTmFO+LEYPQ
	3XgepVZSMshr5NVxB1Pl+5Hc2m3BHPFSDYmC60fluCm0NmXQ5KkBZtjr
X-Gm-Gg: AZFdTZesiArWWkcl8HP3SoSsXU+37jesgNckhp4rMeWUrUds7cRyLAqweUFIP6LVEs9
	3s6+JT1NTc4z/VCjakhPdL7fky7o8D4Gb4AnvL3TZu+ydKA+dDuSXFuaNJWSFF8fTae+Pry3SIT
	1z1bFJ3Rob/Z7QcaZAZwPO4ZuQvyDOZm67RWOaNq5IOdaLkliZUT6BCh7/vZXxTBL5Jz0YsE+K2
	1G7/Sof5Gsdm+Y01XMlF84XwASOx9NvEI3QH//yZ60Zh6wYB14JwT+nbProTSmkzPEV4hLM8L0d
	GS3fvIdcr8390MTmYEfRvmIwJ0uIrwUqNdF/6iZSYPwBW5KuvbBksx5eZjHQvuqa8fgXheqcXll
	a8eDN6RjMbz1LGIc+mzDOoTUYs3Zjub9twwOvBSMfVGdqNnWAbOvRIbQA9C9RaROJyjd3jBsty1
	nF03yOGcXL0wBJbFbMT3NKAOdnPdF5hYcMtOBnjl8thTMl9wlwefWsnOGrdYwH2fX6tv0SkmHu/
	VFw8t/61Pfxzxucao2tp+4LDAB8PosWbTl58Pf1kCgDPER4yXOKWurOhRZ/3qC0+/bEsuKs1EkT
	89jLh9Pm8gGDZuIDDkqg2EUdUVcV/a71oXaskG+ysplHuwql+XZq6K/iRArFIvQmETUd2fRH8Pi
	i+AOCP4ZuWAB1LT7JgHY9fR+x7V8maRVr0boQcflNXGiy9ivANkz8/vs=
X-Received: by 2002:a05:6a00:10c4:b0:886:3bd6:fe65 with SMTP id d2e1a72fcca58-8c87b9d0526mr41994300b3a.19.1796184426014;
        Tue, 01 Dec 2026 20:07:06 -0800 (PST)
Received: from localhost ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm20735054b3a.14.2026.12.01.20.07.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:07:05 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 04:07:04 +0000
Message-Id: <DN9Y8L5AIGLD.W827PTR0U1KG@gmail.com>
Subject: Re: [PATCH v2 06/12] bpf: Don't read user memory without an mm in
 tracing helpers
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "James Houghton" <jthoughton@google.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Arnd Bergmann" <arnd@arndb.de>
Cc: "Sean Christopherson" <seanjc@google.com>, "Paolo Bonzini"
 <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>, "Jens Axboe"
 <axboe@kernel.dk>, "David Hildenbrand" <david@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, "Dave Hansen" <dave.hansen@linux.intel.com>,
 <x86@kernel.org>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Chris Zankel"
 <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>, "Dinh Nguyen"
 <dinguyen@kernel.org>, "Simon Schuster"
 <schuster.simon@siemens-energy.com>, "David Sterba" <dsterba@suse.com>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "KP Singh" <kpsingh@kernel.org>,
 "Matt Bobrowski" <matt@bobrowski.net>, "Peter Zijlstra"
 <peterz@infradead.org>, "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt"
 <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-mm@kvack.org>, <linux-arch@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-block@vger.kernel.org>,
 <linux-btrfs@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <linux-perf-users@vger.kernel.org>,
 <linux-arm-kernel@lists.infradead.org>, <linux-riscv@lists.infradead.org>,
 <linuxppc-dev@lists.ozlabs.org>, <linux-kernel@vger.kernel.org>,
 <kvm@vger.kernel.org>, <io-uring@vger.kernel.org>
In-Reply-To: <20261202023920.595207-7-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com> <20261202023920.595207-7-jthoughton@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 01, 2026 at 06:39 PM James Houghton <jthoughton@google.com> wrote:
> +	/*
> +	 * Tracing programs may run in any context, including kernel threads
> +	 * and exiting tasks, which have no user memory to read. That's not a
> +	 * kernel bug, so fail before the user copy helpers warn about it.
> +	 */
> +	if (unlikely(!current->mm))
> +		ret = -EFAULT;
> +	else
> +		ret = copy_from_user_nofault(dst, unsafe_ptr, size);

The nofault helpers exist for callers that run in any context.
v1 had the check inside the helpers. That was the right place.
Nack to v2.

pw-bot: cr
