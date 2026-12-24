Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131673;
	b=wTB3F3BVeHjnwCrTZe8O++V8d6R/2DwAOYeGN4jyA8WHYntIXg4N9QWTFSi7x8XRhKhT
	 Mm2AN6Y0YZg77ZbLIhb4c+LyLR0AgYBIMtxgOeChBU3rRMHfvVAvPqzSRnGU16ME18ITp
	 jpCKNuNlOqXe515dEZF2aWnNlBtQZlTuAasmiulbnSA/akzvexfNC4rKm5odUrTtvTLJV
	 XhJ9nQ7Bzd7aYG7YH6U4jKww6nJSQeA4SHb0OZe59nfoDjlKa3dwWs16Q2YOUBYx96HZn
	 CBUWjdHgDJEuKJ0wHajCJzPke4gY3YVmm3xxhLv3xDnwENWvWxM2TWUdLwgAVZMK+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OYDwA41VWyLUOhbcZUyO7oRMlbcxcmu+SQ2v03+7iOg=;
	b=scCYum8pEtvZaL5n/kwML2BYpHxHCoXH+inNBLoSezN/ggL8CcMarIv/vXcqz2YXQeJd
	 uHfnALfCaED6NR9Xi0aI4CPLcBf71KhCK0NR5E95M7iQl2rlyxtMkNClPPVVEd08In7z+
	 pyrT2MHthh+PUnrUbeMj2nrKS1rb+eWLS6ADABwSXPfT6yLhf/dgCUy+phXKC7zZ9bFwV
	 APENOAbcHS7+3CGG+Zh0Ytp1Ej3ty8D4qnracKLMqsZpvpLVnErTXmb3/Olft0IchS3JZ
	 BC5pZWYV4w9UPmTdT5gCI6YjOXTyi3fqlScGoCanSvLXDce7ijAzF0fcSj7YaBCdgvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZQilslI/";
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 392EF606A31A
	for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 17:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 392EF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZQilslI/
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f402a8ae66so3311055ad.2
        for <linux-block@vger.kernel.org>; Thu, 24 Dec 2026 09:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131672; x=1798736472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OYDwA41VWyLUOhbcZUyO7oRMlbcxcmu+SQ2v03+7iOg=;
        b=ZQilslI/59gZfD+rdr+UhEnfPRn9fSRR1Ok9OZcC7GHupxmFULlhkflyXIyA5U2FJC
         6EwN+T1RsG3afmZVqI6hwyUPa/HlCwnHAlpGFj2RVDx4vw6oA5hxiCQYaqOl342LDy/j
         o9ME7UARaMvpZVa8wPc6Ye6jiVojl37F19FWdJAh/sELLe4/6Ibf+bD+kfZwznbiH6OG
         LfH2SxQ64lKhoBdXPWFwpcZ76nAHZM+O4EgdV8HFZ69IWzpOXScxvaSTkxt7FGhnTjC1
         3bIDAvjMFD1j2ANJUoQsiSulNzjmVkoud+ItOHRomRBjOYzao7CJ1XJBMVFqRqYAfl48
         oJAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131672; x=1798736472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OYDwA41VWyLUOhbcZUyO7oRMlbcxcmu+SQ2v03+7iOg=;
        b=jaRV8hZXDHCEbXh+ptd3w8ud4NlEbROaxqkc8Ad3UvYck/85QgB6EpT2HOazL++L+u
         ExrNPtZX53Z36u8pjQ4//yCcQS8VkQyxRhk0qOLBv4MAjodI7SpYTsBNCmUhTcBFXSjY
         lF4vexsZx6qKOEnMxVEeam/uH5o+F9ysWrqo3KjXvPB7wqW+k86l5hHkJRePbJbjTdk4
         IiSvFfyMM2YipNd6AAVQG4rk94D0OMNHuoMzwR3KXltknP90bKB08ciKeJVJQV/XbIT2
         1ftpvH7hbZys4+5QshtP3I8Vc+5Ai4zrzp1WCt+mXOFSvv16la+Z4xkDsYTWjotFPvZM
         etFw==
X-Gm-Message-State: AB4q+uGf4O9DKEEvusFNqqLsh9eYTsvJ1wDytL4FyILxkCNLe1RO2NBy
	ZrWLKfK4+85939TUJBcjygyzDj9+sAi2Au5kOm61ySPTnJdnd8Y0Odrh
X-Gm-Gg: AZFdTZdwtn0LWWwnSO2LAkZI/ZvyODP+RxkTmecqYrYyumSmy0p5VdLkNG4QVsayMlz
	R/htiA5+AoD5810V5+KkD6EHrKPFMT9vYvmfzV4y6ungUiHFE2UUPo3Bq9nnRkDLvH3zI2xm1Rk
	py24YtO/liYq0zF82sbiwqfQIvSYlPcXs9lFS3UumYvq48WsN/6mprZdm1LeKsTijzS6iS4IsaX
	LW+IacKMvjLTPl9kEcTKYgzbfaVEA0nscM4i1IRVD10YdPwzGaRmRKzzs+tvFO1dkoU6sYDjpTx
	9r3YXV8C62ey+91nrO7IQpAaVsbuq4LSuFPGcmp6U1PxkhOz4RntSSw9UrZitWKK9299K7ivPpn
	UCrQEkg+5IvvfJzbcAmddm9ZQBhL3ktPB9Ofp+oi5dy2B28+eAxSLWkccbIEq1kXmwpU+e6FZ6g
	WGUHifiBTiy3+sDDdy2OedlA8A0o56vLQn1iF5w41csNNVP7F283WZS0It1OeZCD22uUWH6XNw/
	SPXm98uEB4aYXv5WGkWUVm6eqyZPb1YBlLvlPj/25ZGDPl9gCOb16j7Xspo0i2jHt97mHZppBhl
	AnHwmN+VHJxJ7uE9BV6eLvrA0cKwiyMPf9WJs1SM3FuINM59wCj7r4HunI6fH8iLphFsRbMXblf
	aHzte/dPBICAh1eRx08rVxi5k0FYREUHsvjs2z/dCn1a+fTYIL+QuCv4rCFcExzVDYrsnIw==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id 98e67ed59e1d1-3bbbbce2405mr11402420a91.6.1798131672238;
        Thu, 24 Dec 2026 09:01:12 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (180-177-200-47.dynamic.kbronet.com.tw. [180.177.200.47])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c41db686sm26656238a91.10.2026.12.24.09.01.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:01:10 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
Cc: linux-block@vger.kernel.org,
	linux-nvme@lists.infradead.org,
	Christoph Hellwig <hch@lst.de>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Subject: Re: [PATCH blktests] nvme/085: test a file namespace on overlayfs
Date: Fri, 25 Dec 2026 01:00:49 +0800
Message-ID: <20261224170049.7051-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ay0F3_4SkUN-YL-5@shinmob>
References: <20261221-blktests-nvme-085-v1-1-zwwe1f@gmail.com> <ay0F3_4SkUN-YL-5@shinmob>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 24, 2026 at 08:54:40PM +0900, Shin'ichiro Kawasaki wrote:
> Thanks for the patch. Overall, it looks good to me. I ran the test case
> on v7.4 kernel with and without the kernel fix. And I confirmed that the
> result was as expected: it failed without the fix, passed with the fix.

Thanks for running it on both.

> One nit comment is short options. For readability and robustness, I suggest
> to use long options instead of short options, such as,
>
>   mkdir -p   ->   mkdir --parent
>   mount -t   ->   mount --types
>
> This guide may make some lines too long, so no need to be strict too much.
> Please see if it makes sense for the options in the test case.

It does. v2 [1] uses long options for mkdir, mount, truncate and stat.

v2 also skips the test without CONFIG_TMPFS, stops when a mount or
truncate fails, and unmounts when it is interrupted. What it checks is
the same.

[1] https://lore.kernel.org/r/20261225-blktests-nvme-085-v2-1-zwwe1f@gmail.com

Chung-Wei
