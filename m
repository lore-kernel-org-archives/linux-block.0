Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796528655;
	b=BLVHrLe1RGVAxEQSYvrxeZ6ZcjGS/DzXTnDRUwGw+N4YaZMgyGmrtiIj9+0DnmOrK8x7
	 MVD3FUJyoLARDZYCpuB3FUzeVkKHkx+2xp01KeHjoo3b9jQREdDsPA2VALj+jyq3xWwTx
	 wopRxV2gF2DU6imfImk11pUIcmLHp3CNnJkKpxnhZn00c28WR5hbPnhrzy+IDKWabYGSw
	 pzR6Rw3dGr2adxwdo+H2wP2b27ZWBYdp2xuEbr1GHFcPw3/4hbcbBLD30oBl5tf8LtQnG
	 x6TczXRmX/tN/OzZYghZK2LPRxvTWQdJMUR4ynoYmEobvQeNVveE//ow/5O7OqpSVmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796528655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
	b=PE8XSwr0RqRNiV9FsBsc8F6txLbvfn84lC9sC2ZNg64XqXy8H41BQiOBNF7QiHZJmurZ
	 1n9WnK+QY6oxz4J+vJD3TWIZvuRpLC6mlLu+c4Bi1vVfvj86PNDCU6b9CeEQSXLqRUqOW
	 Q7JJG4jGwvzIAxtoWq/oRSJAqSYksGMw9zeknm6CGG/ogGHlbRTd+f2vmBvKRuW1oD4So
	 mCcY/k/aZHXBryFuJ6CyLdDD8Kpttz2SrTMRaddQ+vtNtRblD1HY0qQdgnnZAYka4Bv8X
	 5MWRhsntwoV3PC6+8zpwLYorP/IV7mzt7+k2TwNvHHCr62Te4L5oaH6vZF+OhmG9Ukg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Di8x6q2C;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5550E606A321
	for <linux-block@vger.kernel.org>; Sun,  6 Dec 2026 03:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5550E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Di8x6q2C
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so4012874eec.0
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 19:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796528654; x=1797133454; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
        b=Di8x6q2CNV+vPG3oqqCTvNHqJPsLMx7fUxQ48rvVZ+crqk5BxsWhrSKCQoLia8x1ry
         FVIb+0U6BtgNtzSbG4hszmSPXyUpxvb2GW9ygqSCiSjXXWgqxODGshHAWNUbLKXE+met
         ng8Q/ZbNgFTqBIMTUPnBT3SNOaM6jnK/DhrXo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796528654; x=1797133454;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EzwrS0Hc+CT4TX9bttaGPkp4E4SQGAa0pPt5Pvse2AI=;
        b=ljsVTnUeY/K6Z0TLXuq67HtbS20ownGDmS7GpQ2E340NEUbBzI+rwGqxW4MQF9uHzp
         o5I/iLNmokNcsNx3smPPHzPQJ4CadHugV8dwdxvzj+DVAlXD6LtOp1dxHeaGQgCvKeOQ
         wn2DQOjEZYLFiqOoorILwTdTYiChta9EZdNwF+hcXLJqWtdV9J3guXNFQLVWP/jMd9fC
         vKBT9xh8SW/UBP2RrTugrwix+aQJsY44bcYP5E2HIbE5wyeL4/uiIMhKHU1e0XtbInE+
         fXnO9YkrCaBAwnTK5vsYbHc3dsOiWLZer1/unyDZtHYNI8eRjqzFILYaNBx4KdNe9Erd
         wFAw==
X-Forwarded-Encrypted: i=1; AL+hErG2djgQauiAg2ssHu88y28bZm/UPbWAGqzBcT3d88cF6KyzV8dNmrmSBee1d707v6UJsPZIF3joava0TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uF8/26Ix5JvMKF8V/YIr1UsSeUeNeVtOon6GKwwne20HoCeZl+z
	HjWaJiIn7CxkBBGZ8g7P3Pwfp0i9OvlNGrfgAlgVtFaf85kfhKrKbugCkdaHF+w6UQ==
X-Gm-Gg: AZFdTZeaiatQsRRhXmK1H/56y+KOQeX4wm8bR4MCLLUwtjP5oOoVywdm6qCdU7c6EhJ
	zTQP2VM90xiGAjhs2WbRP5hQyWsranVxr3oG1p8gd4KcQmE2phUELmI9gN7SDTSNXtNASYT1VM1
	4qYcoJuYnpgYXMy2ovlygzrFHXhF621p2X7SIOkNPREgw128zNnXbAKAql6/UcE2WNcCvStSv8k
	M5s9F5dOfwwzc6NS7aGcV21ScK8s+5H0PwsUo38t91QnsoZCorlRThLE0/Rw2qryNh2mhglpXq5
	X4LXbyHCygKhvpbwC7d8gzjD/qA50zH3A3AnZ5wE57nIyAKdfZxDghgGRqco/TCksErXLNqzjeN
	EkXefxg/3s+4nQnT1IOyzsT0B5PeFCrOcUCMw07G7QnVNCxGanOjQBt+6L8kHeBahcAuHUhWFAp
	8sA3/j6WaJ0SF6LlrWklTrBp+LqTSLoKlFP/GozodvM6SbAXqKSK7cpgM3DYsqfd3/6Fb2j30OZ
	uHSuEID3EThyG2dWj+u/kWtWqD3VyNrbFlLd2uXmTnFxMbRj/ZtAQtM/WjDBU91TUAviISNgslt
	ICZtp07EUf7cOdh3N5nCKm1kYChqiBWdMU2WqH8Zv94EJLngYRPw5aQCrfqePB2eBrpF
X-Received: by 2002:a05:693c:63c4:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38752142073mr6377339eec.11.1796528654376;
        Sat, 05 Dec 2026 19:44:14 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm25622985eec.12.2026.12.05.19.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 19:44:13 -0800 (PST)
Date: Sun, 6 Dec 2026 12:44:10 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Barry Song <baohua@kernel.org>
Cc: Hongfeng Chen <chenhongfeng0212@gmail.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Minchan Kim <minchan@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Yosry Ahmed <yosry@kernel.org>, Brian Geffon <bgeffon@google.com>, Jens Axboe <axboe@kernel.dk>, 
	linux-mm@kvack.org, linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] zram: keep the hot statistics per CPU
Message-ID: <axTZov3HJ7RKrVgv@google.com>
References: <20261123054746.2579253-3-senozhatsky@chromium.org>
 <20261204035642.582133-1-chenhongfeng0212@gmail.com>
 <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAGsJ_4yDdXCprwLa9gv=wWbjUhCnMy1tjYH3mOBx0oHmenjQ-g@mail.gmail.com>

On (26/12/04 12:15), Barry Song wrote:
> On Fri, Dec 4, 2026 at 11:56 AM Hongfeng Chen
> <chenhongfeng0212@gmail.com> wrote:
> >
> > From: Hongfeng Chen <hongfengchen@xiaomi.com>
> >
> > On Mon, Nov 23, 2026 at 02:47:37PM +0900, Sergey Senozhatsky wrote:
> > [..]
> > > +static void zram_stat_add(struct zram *zram, enum zram_pcpu_stat item,
> > > +                       s64 amount)
> > > +{
> > > +     struct zram_pcpu_stats *stats = get_cpu_ptr(zram->pcpu_stats);
> > > +
> > > +     local64_add(amount, &stats->stat[item]);
> > > +     put_cpu_ptr(zram->pcpu_stats);
> > > +}
> >
> > On x86 local64_add() is an add without the LOCK prefix, but on arm64,
> > which has no asm/local.h, it is a full atomic64_add(), and this patch
> > makes munmap() slower there.
> 
> Right. On x86, an RMW operation can be performed in a single
> instruction, which is atomic with respect to the local CPU.
> A LOCK prefix is needed to guarantee atomicity across CPUs
> for ordinary RMW instructions.
> 
> On arm64, we have to rely on atomic instructions or disable
> preemption for CPU-local RMW operations.
> 
> In your case, get_cpu_ptr() already disables preemption, so I
> think it's safe to switch to non-atomic operations on both x86
> and arm64, assuming there are no concurrent accesses from
> interrupt contexts.
> 
> Hi Sergey,
> Could we squash Hongfeng's change into your original patch?

Hi Hongfeng, Barry,
Sure, let me work on this.  Thank you!
