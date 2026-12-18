Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797591322;
	b=liaFWsMABKcy9Iit7SKxlqLA7vKz/8U5y5CZwdAsv+seRBVUMumxy92IORXDBM7oTHkh
	 eYPZHfivqmRU42EMlugzRaU4V922bIprmiHV67pGwxOhSIk4edQmZPBNcOGXUOx9L1M0b
	 M9+zqwWz0pUwlK54IB2QODqaH9VITuIy4KCDh+KKkPUEyHc7jcZ/ECKU4ziNGo5KHCEec
	 soB9TcH2VTbRhv8cWKgwpo8661mJLlinlg6d2RnPaJM4hm2t1G8WqAxdgs+MRsxiTxqJm
	 VzjmCjUI2vGRAt0znD8C9TaIwj31JvlHB+KpnhLWLKtL/ANiUH8ym04oMoQDV0Pms2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
	b=fzuvCgNJ0UAEdk6t7e3Tbbgc0u/sE8JeGF/ZAoZ9lwvCd0ESehiUaH8/31w4vXCpASrr
	 PgE5qpLOGieSd6aCEFlogB/CENwDpegPOnx2QaYvpx3JdtPU/Uf4hHyGw1xqEZetiL50c
	 WNfJY+2IMl26B+Gdj8YJSVdaKLQOKQiIEkPjSHZfqk30XVAzf4ntMtB52eCImuoS+ZpnT
	 rbYpUmPeJ7UKthISOq8sQuhXF9yaVZtGXMOh7aqGRbrm4JuT5qoPR1pj/5OhgmoLsMH6d
	 GUZ6Ly6hPF5BpkGIRAYlVhcw8POR7jpiWDJB4fpo//pF4PjrVzpNYCnAI2J7leEE5cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlSH5yo9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40BB606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 10:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40BB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JlSH5yo9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc36889656so11812865e9.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 02:55:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797591320; cv=none;
        d=google.com; s=arc-20260327;
        b=kfU75LzUoD2Fn4WNkyqjbUodr3hlz2tnxdxN9SAgTQvl5lXfOdjyoENVJsqaHFkbsA
         p94eT47BkvlCpsIhehMlzx8CdkpBoTjyrXYCP17F4Df16DYZnmQnMfgHnHXP3CJReYRC
         A/gbApHbBSXRQcESG3hYtjU3j2hfxkS7bGBbCrTUMwk3iNX+3WA9rNG0NXSyK82gowWg
         VtlXyMrj2fwVZQxsmJkaka6hGP8WA9AG1TUHZ+KWypspAOG89R+v2KAWAHGLf0tVt6QO
         qqWPI6lsOA785JMdBrM1KsK7TYqfgAVsQgEN3VMAaQXtFd9S1s680eoKLZgTkrlEbOyv
         Hegg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        fh=O4HhdpS1GnSQbXsOuFFmh/ODBUjPJ9o7MF3/qUvtCEQ=;
        b=Rtt4mjwxksletLWOfDvKaoH8s89arhT0DgvEkFAc33HHi49RmSQgnMT/Q5kYIL0VwR
         a+MbcStm0NrCWXIveYoVBk4UZKMd2xhZy3If7HswzdOlm92ooZDrzi7Yiydn3tgZNZ0p
         GZSyhWO0T+LzONMVn9SWPhGDizAVF1DZ0qSSlgrxPFatWvORz/u8VKFdyvk+IhQE8rdY
         R3gm2YrIMgbq3GRxaulvSlgOp2Xs8EMqljCsvkEjztbC4RV1DUvx2AxjLB7OMg3FTLBJ
         w5g2PF/58mk3Yw38FCMrsyJiXdgv5VT90jVL7E2rB5lBuVxY8jSByw970G8oV8767A8P
         FLFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591320; x=1798196120; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        b=JlSH5yo9YlHrunXtove0xx+btylV4OZZlg/cBkRoOaRXBHCxtlWrNP5x7+l7ngSuRb
         efUgrE7k4YsRhcF+ACU0VEF2c1/9Sy29PYiaKQYr4W/lvVSNVcEWwHc5dvvOYunY2S4U
         H4DEM8j8r58qINA6AxcskCNf5miyuxsIL3ZsNKN1+eIii53uW2qnebZQ9ri16fv2GP4Z
         o1c+7nnr+M+PmFC9dVmySk3zOKSWK9S59Srv93sB/KpY4rA+bRKXr3DAybpkaGmdDcOu
         kIcsPmNgaOAZL0icdCDMppfOrBYQyBwmGxeIAgG8em45PVCjeBRUAOUfQNrdbiNJ3ou6
         3RGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591320; x=1798196120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SJAF7pv7TwpXBR2rmdSayCBHJi/lGES+7J4PH2oGSGQ=;
        b=mV0gpytwfgk1AnzVCNQ8INsHNIERw0Jetnf/MeCfHTzEes0qS1LRg8DkZTgyFa65op
         k1Zed17jTt+vhd70IJHkTXVOTBbFGBmsCJzAIBGL3HjTZWv2xd9UgyLtB8X88/qnvLzn
         OOwUNXJsopRT0KmU7MsaP0oY0nkvZ6HmR6/uTd1pw/ge9NnXlDaxX2bm+bDMpMvU2aGP
         yEnhhe+efaYFwaBaamrt9aPw2tXq8qR/Szok4iwAvJVJuIxHVurmCIzaQX/TilHDWK+z
         QBoKQWTvG0zo0aGCDo3T1sV8StFj1/ig9a+w8Dxp2vFuZ7BuUMNpUwcG1rz1Iijt2HVj
         bwkg==
X-Forwarded-Encrypted: i=1; AL+hErFBSC/+putZ5JKU572tN+ElUFldhhRUpbdlUpl388qYkplZC4djqETawaeCGGZQQ+WenLGq3J+m9P8DVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHcaZno6Jfp27gbKntoOq2C4X+jQwqd8yd5bVBFDX/taAHWbpKM
	LPB23BVUIItzdOPTAgeHK2HWpYqwlI4rVMivzJqIqcW34OusE/GxxwMCrFJa/c3n9cNhT4eE/Jd
	fL+P/zoeNChcy7T5DP1XqfudsurshSGk=
X-Gm-Gg: AZFdTZf53307HTOXRoiicE2yCEgAGC/cP3ngAlmxszVJ7zOsbae31dafVGMCqdr0d6L
	U32FJk09Xi1o4qRP6Es04sW7+whbpNWEVvql1/FIVKoNUUtZ0dDfdA/eHVimS+dOaAbEnOi7xzr
	WlM4Wdlg9zsA05DxMxUE5LCbrq4DU4YxrJ9JSNF/nEwmQ3Jac+HfFaRqTX1pBy9u/qm26PnWrEQ
	1KoBysSwGI87N6gRVF1KsKF0qpr9C9NBu1k6Iiin7YufP9ReD7FWHgU36uWeX++UEO0H6zkcRO2
	CzDJvKY6cQqT2crwVf+5jpsyZsfohqmEVnY+8zzDm+EuGB4luME35yCDwqzR30Hhcq7vLRCgcO6
	7fIACgIYaeZelD/TVqdu3T7VbMrK4aHmDFPWEuehB+cYKtXvdGkUsvfwqDVfFZEt1RiPvWaJMx4
	VVrxN0QSwROzTbNwv1f58=
X-Received: by 2002:a05:600c:8b27:b0:4bd:a3dd:189c with SMTP id
 5b1f17b1804b1-4bda3dd1b21mr38459165e9.7.1797591320026; Fri, 18 Dec 2026
 02:55:20 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204145156.2564382-1-poilandgginchi@gmail.com> <179758821666.3884985.13618926476705991402.b4-review@b4>
In-Reply-To: <179758821666.3884985.13618926476705991402.b4-review@b4>
From: Poil Zero <poilandgginchi@gmail.com>
Date: Fri, 18 Dec 2026 18:55:06 +0800
X-Gm-Features: Aa3M54rmq_7X_lsDSP4fdtkJGe6tPbPIV3W2ZzCYfFCtm_V-zEtgddO85u6xboI
Message-ID: <CAGdLfDcfM-qOm_GpRxUWQJ_UxNqoiJAEvQ6k71QiSeLFATeYMA@mail.gmail.com>
Subject: Re: [PATCH v3] rnull: reject device size overflow
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Jens Axboe <axboe@kernel.dk>, Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Asahi Lina <lina+kernel@asahilina.net>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Zhi Wang <zhiw@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, Carlos Llamas <cmllamas@google.com>, 
	Yingjie Wang <x-professor@outlook.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 18, 2026 at 11:03:36AM +0100, Andreas Hindborg wrote:
> You may even want to split it out to a separate patch: "block: move
> BLK_DEV_MAX_SECTORS to blkdev.h", with a short commit message on why
> the macro has to be public (the Rust abstraction needs it).

Thanks for the review, Andreas! I'll split out the macro move and
address your other comments. I may need a little time to prepare
and test v4.

Shengqiang Zeng
