Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796264818;
	b=GBaGl0OE9upgmvWykxYHqy8XUCIA25tjsC6M6rdLtBra1YHtI4D3fg1YvZkI78QFQHgb
	 b6r8up4guqaoHm+NS8frH2Yk50wmklmUKrPwjCY2LfWyoDnQyzah56ovb+zNos3J1JY1P
	 XruUQkRQsPbZcZ+Nl4Mubu+c5AIJiorrRVZ0OC5poy7dMmb0N8jD3idGCkIafKLLQmVFw
	 sHYpzOddj5/LwVTCH8Ol+e9VNhsL1GH2YFGMA64lh7rD3V2G1swdWkeg5FEcYeYXDDmX4
	 vnakmBnjSOxCdc0YT2G90/lOKTIH44gh7khWjnYIFKlYE6sCHl9WtwNfHLHLFjS1oxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796264818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=n1Bl6O/7/MtMv5zqekCwrT99RlHRaDZM6rx1NQwsZe/yPs9gbXt+T2B8s7Zn9KQ4dfur
	 eFcYifM0cDeEqXpWz1iD1S7skbHLZGEYh9ofpUASZVTR8NqAA26Aw2pimPfmMRQY44+1T
	 MeBnoCpkFAg5aUKFj+FMK0mPVQFKZ3SO1cPX+XBeDkEvlNnMJCFh71ixUwQ08Vg3qC0RY
	 k8EuuIDzQABQuPVTX4LucY/7NfJfx663X2t1I3dhsSSD11+kt1oHl0pDEOS5OjVgKfpjK
	 C1u+p2/l01zLOboSty9+kz+wQxq+9HpEe+SI2U+7JWPC7AOiTZReMUwFRM9tit6cxXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24712606A334
	for <linux-block@vger.kernel.org>; Thu,  3 Dec 2026 02:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24712606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=WIlzO4tH
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8d1aec63541so2915469b3a.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 18:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=WIlzO4tHKIUWC4bUQ3VSLTRzOy2sWBDPupyMKY/n+y4wuPoRs89MMbGqpSbP50BRSA
         DtSWLR8s3CGaKxSjRN4XoUg70o9sOnjiGqkayrUiEHfATPWjNFgaKjp+UifpQoeGkp93
         gDXL/6EE2K9VYbzKyTRoKLvgLNWL5i9vf3I2k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=xYtI/FQXGW2vH4oEqyXWVYnGgA7waVIrqjAYXe1ghMP56dI3LmfuTnoWugXBKvScR5
         MjjlkrnILSbINC4MhDrAX1xbpQE0ECprrBWlKS8A5FJ3xOc9T536/Xuu+U1g+VGSBXqN
         W9Z87iFM6xXa7P8q/3QCYLmpqhmtFVw6EGDf7QcNLYbzGecS3jnB57YFK6oWniVcDsaI
         HEcnmWYmn3HFgU+MqwDiTk1Aq1wJyvdHwJBAmp2wWcR6CAUh0gIyZsxuSaeij864H8CW
         qv2ooa3rjvtAQGekHDslozYgJxoLfrbyfR/HOXS4adSp/PCvNG3OIMO8D6Hrl8iv6nWM
         9Dkg==
X-Forwarded-Encrypted: i=1; AL+hErE2aPby4VKAgnjdb/p883TrfIlF9An4bIUT14+Z03E16fL79+6AuNaANVfcSSaaKoZJH0QqIr9xiIU/6Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z+61X++leWHnA82B2inDKUoQq5y2TTejjslqOXglXDRHRIVsq5J
	AjJmvcSNFehSfc98LFaGUJG3/Lp4UqPErLMWKBRFNBz8uYBWiWVtupkFJ+b8ZYfaUA==
X-Gm-Gg: AZFdTZdfQ+daBn3aT4gmFnwc43PZdwcMStSS6ypkqAEEK7JQbYw1IadJWNOeTW62LTj
	1orULQo75hk9SzFbDTW+Hv+9tAH1x9jyCe7qN2D+9B7+IX59TEicnyPUBgBHQZn+4xVd5F/X0Iv
	rmghfatIO+3sTI+eqb5aj/bg5q+E1AksIR6G1bH/QJL4DoSLzE9PNxgLXfst5otr7Uky0H9zfVu
	pC8ysH5w/iKwm4FgyrxjCJaMQN7rMFA0UDMVF7tl2nMQUKa0e6iPcBmna+dCrRyX7l/6sFGc0cj
	95hSp9upCFfjqV8eCwBSGRYXgtjmxNUplr8P23NAf1i54L7TSEIiOU6HCx4XTSDrDRL9PiCp6hI
	tpd2wpHFvXFCIG12WqGu6ThDxR2aFFH7JeuvelMwC2wXRMjIbDttHQ7SHiWC+VV3kONgHMYc4ll
	Qn0dsTLLL+ij/gb/+KqusAGcj5cOrj+bmlGbA5tjpve+5KsB4PheYX2RC7kQe6ecogC2K9RpI+C
	fAeE+53vc09t1AJDybHBxZsPwrQ7f9/vvx9G7e48j+6cb3ca0AH1pA5m335ZkdaHwOWDrCBhbzd
	cZJzU7hxAAf0kdnahFRB96exKJCgSKGBb/Lwzy4wlc6kJTwrbH25s/+9G2cp/DjNNpCdjg==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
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
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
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
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.
