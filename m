Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658022;
	b=g1b5Wn30julraRWZTw4KBnHXqfPAFpkNCLT355Ek+p27+m4MA7t5SJ6e+l0T4MtPwvPq
	 tyg1bNVUQdOyBcIDAxDLOcVdVZtJfSL3ngGxPoMsI80YmS30GAnZ8hbSXBC3aDKG4oMdv
	 e7M6zS0m5SXRJS6twDhEQxs2SBelgFJOCzeRpu7GbE4dwWxaKDlQ2mN8mDjEobjEHSv1D
	 beB0n52O1Q7UGUvisJFAwNazAQCdjbMUsNttDZ6bB3tbedJzyMz4yH/3T7Gu+fuTocRji
	 QUXdkL5SbwifECzmzipeMLFaYDXo4nEYAqwCsC3eQTMmmauxxx5ZO+YGEIDfVPLseiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=olnes7Q8iC4ujw36XjdSsB9B6QN+onWEQz49FLAlEGM=;
	b=5HNmSKpPayHurHFdDl4f+zEXiTAm5looFMid0CKojBsPvu1rNm3HBSTt6b2QrVpzEhA9
	 BAjQX4aayhtybriHHaOFw5z8Mw4EZmtGfw1CEJv5S0pKN3CZ8ZiWPudmcCFagA/BkMYy4
	 SmxCOfW4P7EbyBrLeUND9ImN3dwiri9dq3LCC+J57iKEVJzUbyORkkWU1wodDMj7ySXmW
	 nyu/1iKQuKxf+Kyublc+hH34ECrxoXsoquMeJFjhF9jm8Ne/RHsl7rdZzYRaLEymtrrri
	 gTu3YllUgI/PRYf+ADZbWa8RqlyY+DLAJke0mM2LzgaaGInnGWKAgR/YKszum2gExng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BNexrAen;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FDB606A333
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 15:40:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91FDB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BNexrAen
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3869f03af6aso4230761eec.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 07:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796658021; x=1797262821; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=olnes7Q8iC4ujw36XjdSsB9B6QN+onWEQz49FLAlEGM=;
        b=BNexrAenpTpmGqQr02RrXx2TeZ7PBjBQPI9YQxEA59y6O74XEUCJzpM1uMMcXk5D29
         FO8w4siGzi12IGXy2tHZGoYi1Tr8BcMPJxBnDrk01j9Z3xvMd2INEoOEkPzflzuPShAJ
         xorW0WlDNxlOv/37rcvsNm0YIRp5U4WdtNeW86q4bRmpobU9bWEO4mlMyeGyx2UO+ZBK
         dHafhmSuBW5nqS0QW42SeTIM6zzh47tQ02hDHTpkp+DibJmFSxQI5JN2VW7+6S/3xNIo
         QHYHuDHdxb/SsGvlMmtLSdGO8OT8WwqMC8LI21VZMq3AzE2wbKFt8NDf6ZpZWOA9O5oK
         bYnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658021; x=1797262821;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=olnes7Q8iC4ujw36XjdSsB9B6QN+onWEQz49FLAlEGM=;
        b=nGm6fjWNQW/tUceDEQKQBAPqPl1DHRdDCrAzPc6l0G5WeqrZghpRjqtIYNy1ABSDqo
         mcPeg/QS2klzMekoGejsYpomLNhovrm9sAckuOuA7XrJZzY71/Q6h9QF77DPvg89cQS4
         9CkaXo5XWTVx0LLyOo71pGzXms4ju07fJoRSHVSS2WaVfDGvP0H86aBnci0+uIO1yuoB
         7Ks1dgzCvWiC2bdoSpkpHG4NW0nIaw1XDNncLJUTNhqHtNa0hI+0Ggs8hg7vTfCboGvw
         mgoJKyQ4ZKhzddma3CI+TJA8ccV2N8kqdsHcidl5XK0WlQhALo74VGZc4FJkkfgcXCNx
         rpQA==
X-Gm-Message-State: APuU4Z+APp/fL/E1jIAXDnLC9MdbKvdfBbbtr3ceqtJvYUrTOuCM4G2z
	3qD+iQubegyg6yMUDqlKdAuPuogBjul14IAYCRBsGqotdsbOJL02/9eGUP9rwS43nTsuLp9ttUq
	Svt5+ncw=
X-Gm-Gg: AZFdTZfUehEPOnqFKMKNFYwIgMZQjpxrCZfQL1IIpoKKmOgFmistcYcUKBsXk71jl1w
	Kk9Wn8Mnu5yCjU1P/SVJYkC7p37sI0J8kc0TG69ZOQ9pCsSgMyEB5llLSB0vrewHDcu9wMjplQK
	mu6UXb17DKrh6lC5HUKpyaYcqC8unSk/CffYEst5mNxr3inFsTho8JMXuox9PyMSfi0Ub+8HiGr
	xk51TR3JVCvVh4PpXVidQ6sUWTX9tsQBhYmtrJG6KwkRaEzEBJzw0Gesib0BoDCTSUi9DcZPErE
	DGO9SBtYKJ5X/zbBrwEEDnFASDi/VvZoj3O1E1vm0EGV/vwKPgxkf27WtsARgBhrdJ2a4/Rzp7j
	XmC4O7MPx6hu0AH+pcAA8C83iY8gs5GR6nGO228aY1CjUjJqXdzsxTFruNuOW961+UEnmDO9zOZ
	VrJo4j2Vn3GQgdKfwr2inLPAKfZUT0IlwAw6DyHmVFqFcj4y04KZqgbE6Wg6ixezHdh8WxDa1PS
	I98T0JEq6dYbFxgqhGU5l57AdSmuG7DSDGog3aUOXlKooJoq69YsD9U/99ls2uZ5frLzsOx9oQl
	PgZD9vfXqtInS2jW3hWQ6A9agbdu2SgvTwakaKtkunZoVyLa7s+kItUsxhuswh85xhxx6+eEq5U
	z8tNhZ2YzgSvy/vFbKBSYDuVaRkz3oQowChzoscA6TifggwMxhdjvrHqZfGRiyV4KJp3Ajg==
X-Received: by 2002:a05:7300:cf94:b0:386:d466:51f1 with SMTP id 5a478bee46e88-38742cf7ce6mr13161058eec.4.1796658020553;
        Mon, 07 Dec 2026 07:40:20 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43188216eec.12.2026.12.07.07.40.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:40:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>, 
 Niklas Cassel <cassel@kernel.org>, Christoph Hellwig <hch@lst.de>
In-Reply-To: <20261124124239.146858-1-johannes.thumshirn@wdc.com>
References: <20261124124239.146858-1-johannes.thumshirn@wdc.com>
Subject: Re: [PATCH] blktrace: fix ftrace record generation for v2 format
Message-Id: <179665801975.95235.10337683766483194591.b4-ty@b4>
Date: Mon, 07 Dec 2026 08:40:19 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Tue, 24 Nov 2026 13:42:39 +0100, Johannes Thumshirn wrote:
> Since commit 4d8bc7bd4f73 ("blktrace: move ftrace blk_io_tracer to
> blk_io_trace2") ftrace's blktrace records are in the blk_io_trace2
> format, but blk_trace_synthesize_old_trace() still copies the raw bytes
> after sector like it did in the v1 layout. With the 'bin' trace option
> set, the synthesized v1 records therefore contain the pid in the action
> field, the action in the pid and device fields and so on, and the PDU is
> read from the wrong offset.
> 
> [...]

Applied, thanks!

[1/1] blktrace: fix ftrace record generation for v2 format
      commit: 3ae52318c63a2b7bf1fcc65d2841acd4ecfda8aa

Best regards,
-- 
Jens Axboe



