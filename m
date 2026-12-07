Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612493;
	b=1JxOyPTSZP5x5EcThQ14SY8FCOmzlSTbwomiFr4CccnrosKW4LjFLkz+ygZabx+eDR34
	 FqkdP7usAGUiogT6tGo8c53k3euGWbzdMvn9kVghQz2ujvR5p2kWpujKuJEWOI6tEu2+N
	 sSqo8n+h2Xnux9Y96JAJTMvf5mEPxOfkg0zNYo50ORXdgOss6nd8uwE8v/CqJNZqpIAQA
	 Qeds9NnAfTEJlIi/6vIbel3okErhulWsCb2RexUanxy3CGBb4DO5fOWVjcEzHc/FpKlkC
	 T6Mh8ccuMhghq+l+A4BJlo564Vj+L2ja885yibvV3yrg0Zjz9+o19p2IHwx6v99j0KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
	b=SNxdtFoOFN4j0tbnGHLWEz/ZaVVLPOj3btKLfZm24u917VgVP1dcTj0yOBm64N4yPZ8v
	 oJJubHkPu0mXkT53lCdlFPY7mIHkQ2uOYR6zi2FxrhGHB/DRH1ZxLulHsW5P/QO240qts
	 DVwesPBHBv/gBs1/URDjElMl76sY0l1ekOG7D7YdkwkEQiiV8WpLKESIoljXsQ1s02qbK
	 8yUNVkH7Bm2CZDUfYqN1IlCoUVt/tlc6JmAnKukwXhPsk0H+EG0RwGm78mKnXbH8cQT7N
	 FsZ1YjLz0WZQWT4UmFpW047nG+OSTddSeabub0taiMNqtr3GNYeRhlit6OMikuf7Jmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1247606A333
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 03:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1247606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=UuJlI6eE
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so4357142eec.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 19:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796612492; x=1797217292; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=UuJlI6eE1UbFERyvhAL/VZzuzqfm2Ei2461t5izRpGnDdmrkkc4o2qM/evaHOeYgkH
         C/NFuCKVfKaJ1qCuYkpgaGS11ZqBaOa7NkMGxgP0XwkvPZ12bgTp+yWiaI/KcEOFLJvT
         qsG/uIdv2lVtRbybc/zqY5smeAImizJgixfKk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612492; x=1797217292;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbg8oEnRFyzsk+Sqp3T6p/wmBSnnYwUN0sshooyrlIw=;
        b=A6E2cXB98WIeZ0r4E4mz5cekUn0W5tIrcUFaJ8hpgcldH/1zfVwvmrCx6Cy0mx2cNm
         NcA/g36hTE8+/jzp5gQdu2aBadnEALYnzgdJCK4UEXgD7rUg/8KysIXOfQfzrgrUSDde
         GerfQGEFkoSY4kgxDXJc6bKZtK4GVMCmSCy04AAjbZheEjOocIw4E0ofeUOXlGewEgPh
         2TbNHDpoGo6u3CYAwTqAyo5gQZ009fWYHjGIAmc3005DFOvB2q6HbGp1r2d5PWT7fALz
         fusWigYDGOarF42ieGV3b9DTffP8SQarMDq/M8SfdOT1NOiAnVLeoZVA3M5cV18+biRm
         GyWA==
X-Forwarded-Encrypted: i=1; AL+hErH/v11sBVY/rFRVsn0W4IVYXNu5gHTzZkCekrxc8pnaMiw0PyVHr15YGW0HfCslQF+ppzxtkOtQEU9S0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgfQWaSKxzUogPKMOHFkHYbB+SxqqvAD9tsp14OjTdgU5dYF1I
	6b7ChDBX5oNJ5GZ/uWIkhOVKpyZAnuln42BDDZ06lkfBA80Borjif7oGeHSCFOaILg==
X-Gm-Gg: AZFdTZefRt8O5NFssQU/s/v47ipttt7jPmbB16yo9gSsZwXgd+NnEg8vpG1wtPaNg0j
	qs77aDkSFeAwVhoyZRweqMgqWMo4yQ2rGyiT29oaaLnBLLKIkwMng2VD4qg+TK8c81yqM7BYhxK
	XFPT3GPON8ottEHS4F/Qy0Vh+K1G8d3/aLINoNv+w+OcQmeFN5rghqKNBNY9j7D9NWCUOjC10I3
	HHWj0F25NxHldo8abb/7gRz2d3VV3vnh45LAOQaAytESBxtF8uCHTOGSD1Qpe5ZmWYCfcMScENP
	r8qJz/ug+p/15UOGdkV4md25HHsnhzSz5cW/peKEKQrQJ1F9OFwklfdJzy1j9GvUAQi7A0Hyg27
	WbaHexmSDlF078+PdFdCzDJcT3ZGn/n06U31lm57R5t3BqscWk2P/ULjR9MXj1d5pEgdlsGhOOJ
	BWlfQyrvqvFfbcKshm/PI7BBYw1sJ15LfTjK6S2Z+aB6B2EZHYopyo/LmQLqORF3aDSg+IavTaY
	qux0XRnw6RkhgMR9CxHoQ1ARIYtyrxDlx3zNtBsKLsAhfrssvaGl1rXDIXkeetBC2BKBpogdZ7U
	igRMruSgmT2jlPnWqJqD92VXDcuS4dxEyopa9AqrnDIpTgjjxakBT6nyxwc2wFnSTGXVccwLihI
	g5gtZK4CPITLOxA==
X-Received: by 2002:a05:7301:4309:b0:387:4952:474c with SMTP id 5a478bee46e88-38752142299mr9435113eec.21.1796612491748;
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38752204591sm42751552eec.21.2026.12.06.19.01.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:01:31 -0800 (PST)
Date: Mon, 7 Dec 2026 12:01:22 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Jens Axboe <axboe@kernel.dk>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org, llvm@lists.linux.dev, 
	linux-alpha@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, 
	linux-parisc@vger.kernel.org, linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v3 16/18] lib/lz4: take lz4 PR #2216's lz4hc hash chain
 search speedup
Message-ID: <axYg7RGyOhgTTheN@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173418eucas1p2e78299f7a2ab57d8398c8b4ac6d8b747@eucas1p2.samsung.com>
 <20261202-lz4-vendor-upstream-v3-16-a53bffa82fbb@samsung.com>
 <axYgcgKnVdGxkv2M@google.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axYgcgKnVdGxkv2M@google.com>

On (26/12/07 11:58), Sergey Senozhatsky wrote:
> On (26/12/02 18:33), Michal Wilczynski wrote:
> > lz4hc levels 3 to 9 spend most of their time in the hash chain loop of
> > LZ4HC_InsertAndGetWiderMatch(). In v1.11.1 that loop reads more values
> > than x86_64 has general-purpose registers, and tests for an external
> > dictionary on every candidate, even when none is loaded. On the 4K
> > pages zram compresses, v1.11.1's lz4hc is slower than the fork it
> > replaces.
> > 
> > Take the lz4hc.c change of upstream pull request #2216, "lz4hc: speed
> > up the hash chain search without a dictionary": input without a
> > dictionary gets its own copy of the search, without the external
> > dictionary branch, which checks the maximum match length on pointers
> > it already holds. Output is unchanged.
> > 
> > The pull request is not merged yet. If upstream changes it, this patch
> > follows; once a release has it, the next re-sync replaces this patch.
> > Note the change in lz4_deps.h's description of upstream/.
> > 
> > Link: https://github.com/lz4/lz4/pull/2216
> 
> Worth noting that this and next PRs are not merged upstream yet,
> as far as I can tell.  Do we want to wait until they are merged?

Ah, #2217 was closed in favor of #2230.  It probably makes sense
to not take any un-merged PRs (now and in the future).
