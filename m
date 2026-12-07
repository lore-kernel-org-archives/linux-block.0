Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658023;
	b=OBOFNB8RcszfDvRqbQU6zQnFeKcQBvXPqOZlIObVLLspB5cD0S98PQfJvL/a4KHraU6K
	 cbQK1owwrQLY7OZH8UYDHmsNlRdULAxp14L3uFXBNAXcPqecnkdtYIni6WKDj6YqrpDnn
	 BjC2ydD+s4JGm2AqFk2VT39ub1NXaLIwmgDBwmmsKqIuKA36VA2iVTExlIl88pJWwmWmo
	 g3UbAUYzyxWBLos6hFsTHr9g3Hi3LHyB+1Ys7D6d9jb4GbZIl6IZRi+ItXZdD6upx1u2N
	 +UrY1XvUpu9y3Bcuwtly+OU3/sPY68sP6TTYPShplAEkP0tiYGK5iEL9Df7bC2cd7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=GCB2xQ1oIVrv2mck2llA4c/861IGP2qiqsez90UdrC0=;
	b=fjMOe5CxInWsWS5soW6wu0SfYAbTQP4tABRPED64wljeBrq7NnxC3asqLp/kV9ueIfYW
	 D5577Nby/FcJkGDkpCB2vyuA5EdAvKlP8/Z++8t8vdpmXzNtwSCjj26dLIz7KANpxB8jK
	 V3yu6T1WKNgkojQfpWhiEop5ewwQgF0qQdB99MKcCcto0149oWTLgollhPrKDY6tciiFN
	 dvJLW7sQnYqs6zV61P7qn3FXMaVif7+EIXFc+qU8ZfBxSShKzwiYmV9PbvtHxxrCFaolx
	 nIrmo5pWsyynm728qM3t7KHV0rgyWWqC0BQrkCoclTplDLeegFNDFKGQpPYPrwgPDbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uY7d6CcB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 943BD606A333
	for <linux-block@vger.kernel.org>; Mon,  7 Dec 2026 15:40:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 943BD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=uY7d6CcB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385c497bf94so2529478eec.1
        for <linux-block@vger.kernel.org>; Mon, 07 Dec 2026 07:40:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796658023; x=1797262823; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCB2xQ1oIVrv2mck2llA4c/861IGP2qiqsez90UdrC0=;
        b=uY7d6CcBzjMaALooEAHbB0PJfAEkTwvcSRti9LnRiAJg++ayqhFTxaGuDSu4bE43wO
         mPwviI7Ym21rWKkeYRemEgI/soVU/c1mDMpCZZHWe9bQVfg/awANdErOcRcDBrStJmeF
         KsWvWHQGW9zd9LBVZ21S7iN7v6FaR9DdOgPj8Ek28KhmrHdLuPZKl9FKfP430FeyExEg
         s9dGacMjcQOURj3u4PIdU1t+bjsk4LKyytoXr5lIXGDtDeOJ6BIbsfFVWc7vSQHzrbJL
         afIzPD6ovE9L4O/Hlh7NCJFQK0Q8urX5FzG7tw84PlqS1XxY9U/xlIUQMFQn7Xwc+vgY
         /Ebg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658023; x=1797262823;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCB2xQ1oIVrv2mck2llA4c/861IGP2qiqsez90UdrC0=;
        b=F8Ks9JiDtWDmxPRRrZggvkzzemhIDkHdiiBVqGWmLA4RqJOWx1fKV28iXxM9T9yjO0
         lz1mdTUwxLrCAExiBwRNstOY/7nbzxIxrTRgN3KFF0C+eG9gl7GcTFtnhCFUviY9XiBz
         8jyJIAvwRZ6+fDP/RbotRJVEI85qC6+i6LzjXKYWYDKQxw8emmTod8sjdKnwTrG8dQUR
         GZgZ2X23bh+7aShFpBT1kGEXKL/gTTezz5cNwMF+Rh42GxmjiHOrlWZopkhKUYdDst6K
         Dibazsre+AlitVjMEZh6oNRi1CIiRZqVQ0IW9jSaXq3BkJRGP+6/tnauxY6J6iSvnHDj
         zxiQ==
X-Gm-Message-State: AB4q+uG+KgB5bvrxbX6hKUH5zIZzoDDyAKr4N6G58RsNCWDQ3L6sbTRF
	QIAdLIKxItgPFSoN7aMGAWA3Izv3rZPgK7zMadpaDHcRDjJ9xNoWJxzpdReC0/SwXV2WXKPXEsL
	0t9S46m8=
X-Gm-Gg: AZFdTZdz1f6ILP6T46ziPeN74fAJaCmFK6oHs2W9KEYQ+sGWxvHtIrShBq/mvo1aBYy
	xdC+9Gyyba2PzKajH1DH3EKlL0q7l5Zr5I/zIwizUk5mfDbLezVp15BsbSAmla0l1CCtdS73CxG
	Ah5NQKnrc4JPwV+LP9oF5M5M7IRxdgpx2SsHgoC50LNXKyILr9WVopuhrFp8FuRFgens/q/cUHF
	IQ6rXOIEryLM3F/55Oll26iK7ofJvgH5X2iuo8kObAPDDxsRQ1H/6038ntcx9daV16xnl+AbvmO
	8tae4d05Zk+4s24CQWY5LLXQOBw5MpQ/IUXn1/oMzgOuUcnVZJNO6E48d0OJFAQ0I6ieJ394z1e
	ecaep+QzKlgqaAeA1rxo8e8FD3MmwDKsezSeFgQwBVsR/cCoIDVVKGap80GhKN4I1i5tCNiTVsE
	x2kaRIm3/PRRGlH7MqWmJcKarH/TulAZsU8CTyqL+J5vO4HbHVpKs655UpPBkEkGJHP4fGle1ci
	poK3iGJID0Vz73p7xguKq4V2D21heY+QYEIkm7qH8+X8wRWuky4KU3uZQbKJqlXzcVhzXkjJa4r
	wEa64ROYRbrZHX58ZO3xtqWpt0QQPDowtyPmeA4zJAJzaPE8iiWY/Nn97S306xMSfMhOyfd1Lju
	eEsnUPddVgHSKqGmPLsqpyjOOs3ALEf/9vMcHzuNSQA/abzSV
X-Received: by 2002:a05:693c:8858:b0:386:8d2:929b with SMTP id 5a478bee46e88-387521b6515mr11009005eec.23.1796658022400;
        Mon, 07 Dec 2026 07:40:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm43188216eec.12.2026.12.07.07.40.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:40:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-block@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>, 
 Niklas Cassel <cassel@kernel.org>, 
 Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
 Chaitanya Kulkarni <chaitanyak@nvidia.com>, Christoph Hellwig <hch@lst.de>, 
 linux-btrace@vger.kernel.org, Hannes Reinecke <hare@suse.de>, 
 "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
References: <20261203092748.1960101-1-johannes.thumshirn@wdc.com>
Subject: Re: [PATCH v2 0/5] blktrace: add support for tracing I/O
 priorities
Message-Id: <179665802072.95235.989728072606730003.b4-ty@b4>
Date: Mon, 07 Dec 2026 08:40:20 -0700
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


On Thu, 03 Dec 2026 10:27:43 +0100, Johannes Thumshirn wrote:
> Now that we have a new format in blktrace, we finally also have a chance
> of tracing I/O priorities.
> 
> This series adds tracing of I/O priorities to both blktrace and the
> block layer's tracepoints.
> 
> Changes to v1:
> - Remove mentioning of SCSI Command Duration Limits
> 
> [...]

Applied, thanks!

[1/5] blktrace: add ioprio field to struct blk_io_trace2
      commit: ee86077f8968ad8828c4790041186fa8804f3109
[2/5] blktrace: pass ioprio to tracing data
      commit: 73a7d01ca8e11936307cd13e0179b1364bc57d10
[3/5] blktrace: record I/O priorities if requested
      commit: daee6e1cf5f311fd69ab80e1c469cbc6309f91ca
[4/5] blktrace: decode ioprio on ftrace block tracer
      commit: 9f40b914674384654457c0506a4de4d1809f87db
[5/5] block: add ioprio to the bio based tracepoints
      commit: 537338f3ca7edc90776bd6d48cb4b38dc3da7aee

Best regards,
-- 
Jens Axboe



