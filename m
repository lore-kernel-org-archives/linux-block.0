Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786527;
	b=wFFwPDq26JQVi1lZAaOg4HvruIcRUiG+2u8yVrFvDmvZ4+A2oiiEX86IJFrOJWJH/MQf
	 Wv3HYZA1K0DFZ/Hfn+CPZAD3p2OaDl+PjMsz8LWGjIzULL7pyhniR8w3Iadp3kYBd60jd
	 VK7Qx3LHAT1KPbxu61Xr2kz/leamSzDuxE9q9CD48QpbJzSlWYzqZRZF0S5DWHKJWcbS9
	 mRjhVlYh+uM6ou9F3PUWBTUu2vCoeDFZH7ofTjmVJxfPTLtsXE4k1wt/tIr6rqrqjh3AN
	 BdkGNYQbh7TQxt/V6Nag3Ffvww/0addbVNQCrt7Oza+9aPiJbo7az8WkWq6HjHBmiqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=KbcfKsNFkkF3kA18oDIVnNdP2lUqoxiP3TGeRSHg/9Y=;
	b=oo64YP5pJYhSQJ4+YeHGLjLIb3wX/xpdk6bfHnX2vsPmqEnNe5XntyCxFlpa4lbYm9Ul
	 NDTl1noMNG772/D8sknnmA4dRksMRmXNXVa6vseZ7g5EFghsttZhsDQLV+gMNX9ZVWLk/
	 M7W7fFsW+hTsdJySuI4p23c+3nqARMt2WLr/FE28l3SkDiUmKc4xZsCFZRtRs9lAaQBX8
	 +3py/LMFkoY5nyJ+JYDk/oCjz+85BfLw6PxYpQ4PDWhwT3R6ooAYQFLRkN+PGF+hTKAyG
	 aPdGNjAX7Q7VtODZelFgeyNYLiokbOX2XgIhJ+BuoyG7Jt6UB3YGPE9XtC+iXqcKZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hOQIPPkv;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E386F606A335
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E386F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hOQIPPkv
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3869f03af6aso672183eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786526; x=1797391326; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbcfKsNFkkF3kA18oDIVnNdP2lUqoxiP3TGeRSHg/9Y=;
        b=hOQIPPkv//Z4frasmso/hqjwwKa2vOEAtcTJCkl2OcXnk5DTVRGpSvpe8/E6gqWWmT
         qRkEsSSUhLxndQh5SPnMwlVXWl8ZcV4dBj5+S9Gvfepze7x08FrPBsXyoyLTz2nmTR93
         sLk0K/Hpn+FeT6q+rl2WPJ5BIthzq9bn2pz3NWCxdO/v2RuH4D9OvaqzUoaMAmI/oiBi
         /uOegrtTqVMp/YVSPE/baAPDM6hNDRRsWxFeKuFTK7sZXT1DPteAkMnZLLTAOyuUB8YL
         iFzJ3yYS/dCA91FBCnQFNTvH9ceaw3obzRPkaA5A3mj7rUbZ6Db9LDDMWmrpqa8+kzZS
         YcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786526; x=1797391326;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KbcfKsNFkkF3kA18oDIVnNdP2lUqoxiP3TGeRSHg/9Y=;
        b=ET4ZiOkZIZQPjBWcmICRyPDgGRaiQME9t2ejE7kSeWtl74MFLhhhSt/3+1Tw2qF1v4
         xR61//KULGb+hIQybQhKJeVFujOHdamd3QJzOtTjPlWRka1o2TsXxiXy4xmrHAAoUtU4
         r9LIJ0L922C3MIuOHM80HkdDeNKoCFu1p9qt9mozXIUBqz7SL7adGyHmCLSIgJvNZY/2
         nRgZbgiDF5MBUqJyY7ekSC2zgSHsK+8WO+oa5ddUq1jQPp4CQpSkASB2hEpO3z2J5IWy
         XIEO1aRG/ptVANSsr8FDQVhdUfJrifNdyX0waP4UUcbID4T12t7wJrLUZLgnM+V4AkA8
         tgcQ==
X-Forwarded-Encrypted: i=1; AL+hErHXvSb8YY+wd3TNvirqFgxeWtCOLCnYt/5hSfkhuA2aAXBHuJHmIPUGxgOMLw8dIy6bMeSwd7CdzrFwEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGMEgS5iAEuYkJKepPIiKmEGucZ9Q6LfKxSPgtf2dweslv7fiGj
	TKZqNFxLrBTC88DW4uV3lAyb4Zg0MLSxMVEQSlx694ESYO7vKEBo1rJONpeE4ynfSWU=
X-Gm-Gg: AZFdTZeNbbJLhqzpfQrdSJr1yNm7/503JjOmYnsf9z3cGyDzCEGkmqgoZmHx4snLsar
	EiM8gVHhnF/u9gR3Z4jkuL4lY89kb6YKQ7DfzcuLppYjheiLCit0ZKflUzTMNVQ2Ia8v6bv8J3H
	31dlvi1v/tXpZkffVeaE/3hd3XmbVklmsNk7xLH44zW+GBCFjw17Mi9Bg4Zz37+G9OKd48cLF0/
	pgXMtWMcjAV9klG1qnt4kjvhr0dd+gzKJN/4uUI5pwNp5lLbFJvC4fFW19WF1CTWnpzNz8SkXCy
	sQ/SJj0ADQBJHKqq4hCDrAqJRiVTPjiCKNGRx/vaYDYay4aSzKOB8flKsaPkugHa6qP2CE/J5hw
	b/HoBU1m1CtXS330s310Jvgba8cMR2t7zj2pz1Iy5NGyx1cgYoXhBOcBABTkcyvtfItDewB6FAK
	/JUF6n/BlciA1aV/LQ+kZ4l+UC5t6GoU6j6EJg8cQbJq1aGqkY4SZSYzXF8/VVqL3Fl7N3c0Bsv
	qjEzVT5LsWLmWop6ip/JRAhkDQeUuDU4EuScIyvIyG5zsm7QSfWAZDqUvUIn8Y9txHwoWncscTA
	KIoHcz7dHVRMMmZAA2uvp3wo6bS+j3vH0sGR19H/6w2KzVJMNJlLK75KaiW/2t7FmsD3ojgUYVJ
	tmPnqDAQv71+XRaY7+jCH6fUrKXdp8Sjd3yV9uSL3ALw/vKAqVw==
X-Received: by 2002:a05:693c:4154:20b0:389:bbe0:312e with SMTP id 5a478bee46e88-389bbe03a32mr1510309eec.10.1796786525930;
        Tue, 08 Dec 2026 19:22:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: hch@infradead.org, linux-block@vger.kernel.org, 
 =?utf-8?q?=EC=A0=84=EB=AF=BC=EC=8B=9D?= <hmi.jeon@samsung.com>
Cc: =?utf-8?q?=EC=A0=95=EC=9E=AC=EC=9B=85?= <jaew.jung@samsung.com>
In-Reply-To: <20261125073914epcms2p653a329ef9213d5a9e2f74ec5401a3018@epcms2p6>
References: <20261125073914epcms2p653a329ef9213d5a9e2f74ec5401a3018@epcms2p6>
Subject: Re: [PATCH v3] blk-mq: scope the no-sleep requirement in
 blk_mq_alloc_request_hctx()
Message-Id: <179678652481.15559.7356232809563511580.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:04 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Wed, 25 Nov 2026 16:39:14 +0900, 전민식 wrote:
> BLK_MQ_REQ_NOWAIT is mandatory in blk_mq_alloc_request_hctx() only to
> keep blk_mq_get_tag() from re-picking data->hctx after io_schedule().
> But the same flags value is passed on to blk_queue_enter(), so a caller
> also takes -EAGAIN for a transient freeze that has no bearing on hctx
> selection. There is no way to ask for the hctx guarantee without also
> opting out of waiting.
> 
> [...]

Applied, thanks!

[1/1] blk-mq: scope the no-sleep requirement in blk_mq_alloc_request_hctx()
      commit: 605e3b22855dfe44e7d227ad098a41666f0c2f3d

Best regards,
-- 
Jens Axboe



