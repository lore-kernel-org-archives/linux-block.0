Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468854;
	b=NN++eY8yZsgdlanWEx7YdMtmcTIicT3gHSYReo8gd0A/4UFFwXB6NK2wcQzd+dI2tZz5
	 60fOesDu8CXRK6+oXe2TcFSzi+R1Ij1JDn4jxJV+Ar51i+JMHk49PA6e0BNYm5SwBYagQ
	 jnOOGLDJbKEyV/ZFVig68MwqJF0bz5IyYKyeBpok4t7R1ybAXrZ5Kq/eFQTSkECam/lYH
	 6dvBvA9afjFXYpZpSu3FF4rYrmwjsIqh+wiap8J3a6SL3DjEyFwrkP52+kOaBFwpMFvN/
	 fm7UBMx7DSOoUe2K2dtqkzRqPzZvskdiOP6j/C8eUZ7uAVmAs/tMcej0eLTAEtsFDug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=SFt1nqUjMj6yfH76QRyPhAKRupT38zMXAykxDn+nf9I=;
	b=PoEwjYAzfxXhUYEG/tnQOLUgYc2qohAC5BFqhW/EsSdiZfu3oC0CEOpmlvO3huJb8lRm
	 nI3R6HvcdufqMbgFMf8/smfi2goK0qQ+Uue6UonbdSAAZbF/AS1OIsOAr3XUz+BZ11Vas
	 7Ela/Dd72d7mk8rLHt3axmGqZQ77Dr2Rwyrl3xXj2rstLwZRRUJe4hDljv3Ehg7qs4kJp
	 pmT6JuzQv35x+X1/epxFyyfJSnnvSmGBCrmt4XtMTMmXj3lDMnxieyshvrzaGeNgzH/uI
	 Pd3r4co5cPAmZl/zXIVwNVIojeZdbcOKAhVS7gdpf8xNfMH2N0QI6Zi7QnSsaPdO/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfosGGjC;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A97D2606A31F
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 14:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A97D2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NfosGGjC
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8654be80da9so4004323a34.2
        for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 06:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798468852; x=1799073652; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFt1nqUjMj6yfH76QRyPhAKRupT38zMXAykxDn+nf9I=;
        b=NfosGGjCWHnIKVJHi1JBxEZ+tcysrQfjHO25VBEWw4VT6o2tnrso6pLXbE88TVGEhZ
         D0ZujyqaS3VcelJYbut7TqSArRrnmTuWpHVEU46iKXkNEq96prCZ7dWkxurMhCtf0bJK
         lzMTwXDSWu091XxpN3Y+uKiXWxaJBfBw6Q5VUofY3dDR6Dv1oaGTHqojBSO2OQyOSnET
         +IENfYcwkcV3Aasm4C1DwRRztW8gsFY1YrLO/OAX/0Lmsz0m7J4A6hTBkOr+aRaT+2LL
         aIvZn1aOE6nlWESVRFPa6vMKouDFSbGc+axCRBzcJyCKPyYi/W1KM3loVfOw9cm+54Dz
         intA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468852; x=1799073652;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFt1nqUjMj6yfH76QRyPhAKRupT38zMXAykxDn+nf9I=;
        b=NNQGjn77C7ntcXzJUmfsQ0HZshctCUfCWhe1m9JeoGzEIOc+2euGNm7LbJ8qgUYqtu
         TPva94VHhrGCWQyfzjeypwD0uOGZKOMuOU6MIqB5MaRIaAdvVETt+0JLXdiyy2Xhb1Do
         v87nJQXLG5TkxfeWn65mwtVCqGK/VT9eTwQZqoGcBfx0wHGbexx5K+pgzq4iCYHcfHTC
         6EIRq3Drg1FU8SZ3WB4Dpqy/hzOTAKtmojirca28YHpovvynvEvlRSko8V7qMl8gzFxG
         pmqCppQUcTl+O90rFrWXPdVvSl5/nbGW6HbZqNKE1JoV8zgbi547Fi8sclwvhQ7e45oH
         8bOA==
X-Forwarded-Encrypted: i=1; AL+hErHsxEqOzoNuXh3KaO+uD5mcccPDr1tc6GF+pd8VJiUeqjjFzyVDFAJsHP+sJgPLOXXO6V7VHQzuMYPllg==@vger.kernel.org
X-Gm-Message-State: AB4q+uElZiA+T1Gvg1fXjgFahRTPQGbQopm/XAsdSGl4lwLysqmHJF7/
	RH0HyjX/E67JE+3jS9D1p/sBcZCSv8cyLNAJtCsGgunU09fsACQ+Ip5w
X-Gm-Gg: AZFdTZfEmyDl0lmYB4BqRxr55Ke/pNfHw8DawffPHbHiVRGFBWqMQN4HMwEk9UZc5qv
	XeHdKXS0qJxMBUFhVM43s71N3U6M0advlIOfZUc5CRhkRbrzTc9TbwdJGcTsQumprP/qWM/8zzF
	ZdQmm1U8VzdEyyBZrF2p1hEq6pTDZSEYpiAQ0sk9aVw19NTTFzkKvVrw1etCDGbsXCrSPdCS71b
	hCvAXLYA8BAjwF8NDa9Gm068lxeKbCK8dCk7MgV4UcTPf6me3/FuJvQYEXX25ddku5Ip5/Ce86a
	JJTbE9xOtl8SB6H1DjmS+bf6Eou7oyQ4XWqQri3P9BBuJsIomGcYTVrNIWHwFoq+V+zO+Xrn5Xv
	FN+0Y8cRcG6gy0Cw4ka9D28TU8Heh8N3u4pzlaQ5AJ8lGMJ49/Gu1ZZWCbfIhQK7WnUe6u7qpaJ
	JUPC4ebfM/V3MjKURi8KcUdp1rJyQiUnXPsyXT4XB4k7KOJumtBfasRmMelQ3afUIutoomDqczo
	m3dnTxtRdqIM2jB0U2bbk8jlxEbaoI/alfmym0ngmu3zQyreg7b32U01S5dNiINF2sR0pAkfwDf
	bL/41d94rBe49fYRQ7YJVMBMQIc/loc41uEu/aXl14+KjKa198mALJfVXXjnoq39XY5+fz7Edci
	TCeMFmZ092hmnrlN91OrhmsPIT1e+mox2v7Bkcf+0P1sFM6jzvNK7C3yAj/E8GvsAw/iK8ctEdn
	JkUNZNWvvFe6KDM2o=
X-Received: by 2002:a05:6820:351b:20b0:71b:e2fe:5af5 with SMTP id 006d021491bc7-73ac75e0d33mr9776377eaf.70.1798468852695;
        Mon, 28 Dec 2026 06:40:52 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6ba05220sm22970698eaf.14.2026.12.28.06.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:40:52 -0800 (PST)
Date: Mon, 28 Dec 2026 22:40:42 +0800
From: Ming Lei <tom.leiming@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org
Subject: Re: [PATCH 6.12.y 00/15] ublk: backport fixes for 6.12.y
Message-ID: <azJ06l2GyDrmyx8G@fedora-laptop>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
 <2026122840-undusted-starved-bbfc@gregkh>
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
In-Reply-To: <2026122840-undusted-starved-bbfc@gregkh>

On Mon, Dec 28, 2026 at 03:00:22PM +0100, Greg Kroah-Hartman wrote:
> On Mon, Dec 28, 2026 at 09:53:08PM +0800, Ming Lei wrote:
> > Hello,
> > 
> > This series backports 15 ublk fixes from mainline to 6.12.y. It is based
> > on 6.12.123.
> 
> But why?  And what about newer kernels, you can't skip them.
> 
> Please always do newer stable kernels first, before older ones, so that
> you do not have a regression when you move to a newer kernel release.

I won't skip them, and the cover letter mentioned the plan for 7.3.y and
6.18.y, :-)

But you are right, I should have worked on newer kernel, thanks for
pointing that out.

Thanks,
Ming
