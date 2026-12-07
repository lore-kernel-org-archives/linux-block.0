Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796606067;
	b=kQgwimCQSIr79AMV+LCDHJYqbyVj9Oa6wwKb5rWHgtzLx87HG+U9f5lezXSZ0nKZU0V2
	 m4tN61/uGVqrFuZaZqLfSe9YubWYUsOXAMA6bZW38Y7n0CxXfp7S4CsRPW9MhUuoEv4v8
	 HojIIAQf+FPyVLmKaGdwdXg0tdqVNpFFRuB6EiyzFeCKWBvj2AxoR/pVWHqmgC6BFblCP
	 ttd6KXgSG+fT5XPCXvrjnRUwglO+fHwRJyt2hkd6TnsYfXTmI2kZNfbEkXPXltb60aER3
	 QgzroP6bt9xiTh7vPuJZb4LOyJ3ZW2rP+Rwz1iTUwPpNzd1HrQ9QhHe4axDAsvLMeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796606067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
	b=M3dfhfVShC4SRq7FdcIYyiuAPzR1goKRja4RgMfLXLYk/RFUNZI6euq1R+sbosGSp9Eu
	 7oNz2jWyWU8+ITxToLWpG8xdzhl3O9dw+guuX9MJkmg5GTgmXAjrMijHNK9+H+IFmpno1
	 JamY7da6p2PYk9UNzLHif4qXvw7/Ao8iBoI3V/6OEwAusTnbWfNkJAM5PBsYOvpO1Ksyv
	 fZ25eezE2yyQzLjg/6xYvamkIKIhtfYzcEOl3d4ZxgYalaUNtqJ7a4QnstVRWoJ/eexae
	 GcSzpepWgAf4LEFjHNs64HxfhLLmoFDnMJz6FDaty6xyTPv5nXV56VBS/j6bQW/1U7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="QuBUKe/e";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328C3606A335
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 01:14:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 328C3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=QuBUKe/e
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3866a784546so3910765eec.0
        for <linux-block@vger.kernel.org>; Sun, 06 Dec 2026 17:14:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796606066; x=1797210866; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=QuBUKe/eXrTIEL472se0+2cMsTawVl7QwWVb55VUBPONvlJ7CX1HBYFsWQ+AIh3hf4
         J6z+qtK/e1WV/8ATkpE7GRAFyfrqMC24OtlLep5iqiXNKbrcHBCmrPc5E1ByOnwz4KG2
         9ylC7iThCOcN2157tzXGLtAQSnmvy/1oUUXXY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796606066; x=1797210866;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QRizB0GGpp9Bx4KJbOm7dn8EBtH4wQpSqgs7RN00NlM=;
        b=qlQphDVGETgqU5BNOMki5T3OsJESrBgazJtK+LVGsUrokIwdEIxjdlbKiCywpvzQrL
         NwSTQiSo42nXAZTUnHUQJDXWBGmyiPlk+xB9cMTp8nyY6hzIlt5iYiVt2Y+IJw4iAaLl
         S4r98Nq9I4GShC/sp0OjSTG0AVdn9baIKFPayHjywzUAvaWtLPw0CWrNZFgitsYQDlrL
         Zn2iA83h2Kzw/qjXFYU3YKJG9ENDSF7tojRPFVMI+HpBFXW/gPkMfnLf5ZmRxENw7hDC
         2NHLKHx39e3UpD4a6xsMyj7J/d/8JEH4QV3+WoVt3pK1wEAjTjEMUaAylFiNZ5n78oXJ
         iDEg==
X-Forwarded-Encrypted: i=1; AL+hErGk+6IrEwkaUBkIZxbaRyBTTF+wF0Juo01Bc7QP0pCB34/07vKIh8XxAO2eMANNiQ11lV1nniaHKHuwiw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUQcnjO+8b/DCKvVYfZkvtNBNtO1R1IvDYCFaMWp7lBcQUA5bs
	PYW/sUaKigf6twTqTv4REerf+WBWgD1vwd9du6Lh1uV4Iq5QMU4icoouhnIpaJEERQ==
X-Gm-Gg: AZFdTZeXpzlUFkH4DE8JXJ2AI97+q5zfK3/R45jWYuzrHXILaVhTkKobH5/ZfTVV6TC
	PMoKRvR61maJgT0AW819kc0pdZi4ROhYMc4RfyR89cvQ6eZMUiyV1iWLzqFeDlrdrHYF3Xm8/Ag
	rsLdUJVJPBEO15nnvIateCzuoDwzEvmq2yiXFiFqxg91P7cc8bh0dbETU2e71+KtlpRljaKf/gD
	boHCgm+mPJ0kUaS3dBoXD4cz2gMyPGLYOAt/Qaos8oCXo2bS/EfmqKofLu9F5hBDMiqFdjD6nDJ
	5XqosJUZwjcmMvwrySRgL4wWQHUrR/XYS2xfpMMkgtnneDAFoxnTwSVOLYtesh4B+OT5mjtamk0
	5OOBNrHss6fRgWz5uyt0FvXB9qXWtC6GQ5osKS9P3YdvvrGMMau+9PpaMX+gySm0FWUc7PJu1+b
	PuHbUjX49yMFCinPZF9o5wHX4/0ADTrbYNGWwErozWFDONLF/Wm5q5NSq+CG2wWIXQ3IY7a9Y3u
	pyEwBdRjyi1qI6vfO5oRUAOHz7aazNfbDMpcQZOVOHo2QQ/RNvn06uAem9NBS8UpTp/DvbsKDEw
	yKRYi187ZGrRiio4jSKPfMrA1ULfweJlMnvgKCzO/biTa1jIWo+S2ccjjwJxtDy7j/lJ2Ur5lEV
	iAMnetAfvZKuVIQ==
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr9035367eec.25.1796606066300;
        Sun, 06 Dec 2026 17:14:26 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:c478:7b0d:d73b:e808])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm55257609eec.10.2026.12.06.17.14.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 17:14:25 -0800 (PST)
Date: Mon, 7 Dec 2026 10:14:16 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Magnus Lindholm <linmag7@gmail.com>, Russell King <linux@armlinux.org.uk>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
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
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axYIOrW13VTnj8D3@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
 <axDTLreo7yRoRPrp@google.com>
 <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>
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
In-Reply-To: <2660216a-044f-4f9d-8b63-f8643ae3c25a@samsung.com>

Hello Michal,

On (26/12/03 15:25), Michal Wilczynski wrote:
[..]
> Or I can drop the patch and pass the levels through unchanged.

Let's do that?
