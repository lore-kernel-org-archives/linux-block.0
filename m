Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795915957;
	b=av4Q/7XPSmwnOBGOg77rNhAAyLcZBDPF/BtyfmlAzmtCXU+zQrRNKlwRrvOmVvzMBIEs
	 aAjpIyiTSt/gbFpT45vjPa53R4NJv+JqKIvNae5dzlJdVPr1HAbgUGtBX/dVmsbZAn8ky
	 gfIou6aeY7aD3teY+hz9lxYF2eFBsR6c29nyVMjAQ6WztIX4DmU07LuNuKYJ+kQD6zMeP
	 u2F9x2Op5vp1P5UkhsNr7H8mFwx3NEo0pK0ayW5+QgRWakQOefckp4XQXrnXo/IWjt34S
	 0FQp/uhw0mEDnXYOO23JvRi0Xdn431PyDLSbSOcPCbfcsvFNEu/+BsPVhPdVBj8CRLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795915957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=iwCD586xscxk653CvE5prp+gY5anzu7ATeat8TuhkKU=;
	b=pLYntslGpUG1vZ/TBhxT6/Zhretm+MPCHTzoqv/rO4DEJktcYV4QmPDPvjowpT9R3Hw4
	 Ss/irgmmusiTp0VEWd6UizhPBpPGP/lbFI8o02qR4oKQOQ8J6U7/az7XuejudCMMeQWRY
	 f3Yx6vKotta8nRVEiUAZxgpkF7wZ0Ek53TzFumxthOB4Se5FUa6gAr3lvKrfacf/nly01
	 STa5nj5VhuZGIbKuhVMA8V4cTwfHS2djolYopqUJcVm53o9obm5e05S4nB0bPravBKWOJ
	 oy76RLnahC1KRT/HSxVWGtXF7B2ZEYhmqMEdGyZpK95uvfQpXghdkDPwnetDpcM3ZcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Ki1B8xJs;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CAB606A31C
	for <linux-block@vger.kernel.org>; Sun, 29 Nov 2026 01:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17CAB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=Ki1B8xJs
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5127c7abd5so1415868866b.3
        for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 17:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1795915954; x=1796520754; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iwCD586xscxk653CvE5prp+gY5anzu7ATeat8TuhkKU=;
        b=Ki1B8xJsQQf9Kuiyqc5xPa/eamyFZfDwTPxgfwxly+4nyIVG0QnnW0x7VruOevrFq4
         usyKU9+Qo5XZfy6vBMfWmxumBV754kR7UUgX1GA/8khbU/caCtH1Zd1rpeuSMdL/j/2w
         SG7km/5advEEBxtErHfDRDB/WrPb8H55xT5NY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795915954; x=1796520754;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iwCD586xscxk653CvE5prp+gY5anzu7ATeat8TuhkKU=;
        b=wqpQK65YIkvGNCYSbNv29aU2aSVxEih0hzaLfVSD3rD9XEZsr1QpjJnKsrnOkHjd/8
         0SxPD2csIKDgGFzQAVAiTxu7bsTJt89f4OAB/LPxkiG+HW5IuLaWCXsZ+GbkjqIKzHQe
         p2BYVmE7lToBkzXgdthdFDjF80F7MmN3249X1CTFQVpNcqLCp+U8TFZ3war8uxGBLAFV
         8p6FknxifFwPl0qTkpugN+jLgb0N0B85t3aq3ExRG3Bkf3tOmgBOewSDncxpS/AKDGxm
         9Xw9CVEgPJHwAfx9+ZkgVUQidvF7fZobB+HFmSPcq6w5MfkCni9owmGnDOogYQjk7y9F
         sYIA==
X-Gm-Message-State: APuU4Z8DwklyBODUz0gdzu++GFBMwHJ65vVdFP3H2SdsbOjiZfjqGrQe
	JU4CyvIMWXLhKaljO9qTKuZQGTQqrliVmcfz/q/ypfi+abgOBNFBvPA6UHe/wBSxlt5t3faC7/K
	SPBvHZok=
X-Gm-Gg: AZFdTZdzl5WAPM+6ekSBnNzePxlagElFDkt6K2jqkvhqt3k12ZWVJYLDCU0L4e49jcY
	n512N427beaMlUDbkJBSyIq2TbBiedCXu2tR/jtxhnnjkz107gMKX3sVEp5U5xG+EG3Iv84/Ttx
	De15LvKkUyslT1Ay+9fi9EskwjJs5nffvW7aoEYWvIWACBgXidQLAdP0dYPe7rDbtnhIHxHKwFm
	PpXPI4m1MwTwnUWTtNetJ13u/tLdeNBjPUdKYM4McI+Km52iass32g4dMx3g9f33O3VT2uDgzDk
	bZzduwqxxJPUFkUiqq5wR6rpM20C5qLQhPtccNH6rtqBCpPMjtN5JZ3nsn1x37F38VBowLB0YXN
	ERzIwFk8/4xaXv9Y0vcvrxp7DTLAZvFY68Y5kezTCY+DDYYODXn3/UrM6QvDliJP8JvEhW4H9qJ
	Rj3SboI4ub/zmf/iA2tLaVFQvVHyOXEAsKfIIdomR8ZB4UzLS9/23T7yb4j4QBHORHvpq87Ec96
	LbR8+7iCmxF6EUziK6LHNDwwedCGoZQLXOdhCbf5pdFupnCgM45IpxUWF6XkD32KsJIrWAWPh5C
	S705qkqhtWyy6slC/OIYqJ2A3Csh9hqJTsfRuqKIfGLGJa93X1qI+353cUxJDtLNwgj7GV4WY3g
	wH90=
X-Received: by 2002:a17:906:6954:b0:c25:504a:1e25 with SMTP id a640c23a62f3a-c513a5ebc65mr1842018966b.13.1795915953841;
        Sat, 28 Nov 2026 17:32:33 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1006929066b.53.2026.11.28.17.32.33
        for <linux-block@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 17:32:33 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7514041a12.1
        for <linux-block@vger.kernel.org>; Sat, 28 Nov 2026 17:32:33 -0800 (PST)
X-Received: by 2002:aa7:d849:0:b0:6b6:e6a9:bf45 with SMTP id
 4fb4d7f45d1cf-6ba37cc0d05mr14961421a12.5.1795915953294; Sat, 28 Nov 2026
 17:32:33 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
In-Reply-To: <5a6a58ee-f07e-40ae-8601-0f4aa9a6f4fe@kernel.dk>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 28 Nov 2026 17:32:17 -0800
X-Gmail-Original-Message-ID: <CAHk-=whexm9p=mMV6-0XrD5jQm3GZYc8Xky+eVxk_ZbvWDJ0cg@mail.gmail.com>
X-Gm-Features: Aa3M54qjJeoSeKlgptbQgQJ_g4T4X0sf11udsFrYA6auF2ys3RPiS33BLuFhHEA
Message-ID: <CAHk-=whexm9p=mMV6-0XrD5jQm3GZYc8Xky+eVxk_ZbvWDJ0cg@mail.gmail.com>
Subject: Re: [GIT PULL] block fixes for 7.4-rc5
To: Jens Axboe <axboe@kernel.dk>
Cc: "linux-block@vger.kernel.org" <linux-block@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 28 Nov 2026 at 15:26, Jens Axboe <axboe@kernel.dk> wrote:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/block-7.4-20261127

-ENOSUCHTAG.

Forgot to push?

             Linus
