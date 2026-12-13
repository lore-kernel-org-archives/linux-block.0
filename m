Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173911;
	b=vFtn9h3oGBcBEYrImmMxePBz4u5wtBHLZvYUPbhohiuofJaJgJPHi3945M4vK1/EpP1h
	 3L+9gSm+orRkmh9KD/vgzVP0bE3UO7r1Z8ItKaW3V8PQctJ6w+c00QXXNyQ3IIXrRr8B9
	 d+ocSdmbGYqn0Y5R8G6eYRGSi2WLe5JfO5pNHSHdvR4LGwMXoSxHNimgu1bsmWSU1ATRk
	 ppt0u5f08TkXoPOIyvYbyfuhPneESGmVbTiswIwgqZKxCKsJ8vNyQiAlkmZsH2bxMktJa
	 MQgn2YroNhLSh+1TU6fK2rq/vCHpYhp56fApvMnbJ7LmmrXXh1BGIk2L9Cwii36hz4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
	b=R9kAbPQZzshMfpn0vl0RyICF4+8ib7G6UqLuRCFrbYCkq8AIwufo7hW2OrEYxkJ9SJhC
	 ShAsn2kPoisRCvslxN52F5cwc3fDIxaK9+T61Xls+EqF2FLyylk7cxpdZKc2NIx/Lk7Qh
	 cZuXx7LIYjvmq82igtHd0ge1P/fqSEZ1CM/ZQTV34tG+/4ZNlqAuNSLB7p9oPwB4rXWq7
	 0HP1havQNRDG1ymNMgCuWs9vlib6OyDs3pUShLDC2diUWZaWVKXdz9CwTqO9baDsirEgU
	 189zNVG9zJDbmzDuRG6pMNUrr+m2r7vOhJv9NBmvEsS4beRMmVFJzt7Oa7nd1QU0DZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C934606A32E
	for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C934606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71c180e6d00so1117065eaf.0
        for <linux-block@vger.kernel.org>; Sun, 13 Dec 2026 06:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173910; x=1797778710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=BdfWTeIi0u6puxnD/7aDUf45Pf8znU412yxmknXihgLk7vB355/8Iu1sQ1IUgBSoSz
         RJ+jMbTD6y8H5r8YXzEeo6IHwyrIEuxPmLC13FHujHOTFbjz28T6CXKJfBQLx03aGEwc
         tz/0EAzwwPL1A5p+sp3q6xu/ilK0eJXn7quOON32a8iGzqYGcUxml6ZXyNGz9cteKoXe
         ypRRyn+sAxqTzRNW0RIG7AayVZzM6nhhcnaYjVNA1+r4J1+F6Z7wfswiBZw2af7tRCd2
         O0ZbcBMHBpaJCOi6ZFVaXVd/+RkkaEAbUSOt7fZrovo8K42nV3vf1lgwyFPNtf0FtYp3
         94Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173910; x=1797778710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=2A/AnztZMeFDFg2n18joUYCDZDEw0G5kKfMSHWaOD69MwtVy096KC9r1D+dID7vtEZ
         UHfk1p+GQ5cLpFBeyCsro8TgjXuofECaMvtCDuKa54z/j8KhdHzuUvqgFcoXeRd82cVu
         D9GQz2fdhTGq4FOIVMh2KgtJ7c9WQRmhJW8xwPacH62GTPutgQlQtxrOm9uw44y2+85T
         4VCo9YW2qDtTjIWnYxU2qPOOlIOvokFCu3Ve1gy8BUSpRabKy9HiqlatGRa6nD77AEUS
         yWvae0TNpPvFGGwOQE1NflE9qrxFLIKa74512UsYwBTV/M0TMw2D/4WFt8n6cS7ASZUi
         fE0Q==
X-Forwarded-Encrypted: i=1; AL+hErHYdO6w1koqCf9R9ZcfmdHmkx90crBo8hKkopnxtfODFic5+/UVhpiMR/5/ZVZggs1XjhZIInewQkuajQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/e36rEusBo6wH/XzeY5NP4LjVK31ZKy3vzhzdvB1CHNm/GWHT0
	DRz5Yg5a+wGCeFKd3Ge9bYX2eHZA/mnlxspJbeVujRIcI/Z3mNdG2Ccl
X-Gm-Gg: AZFdTZc8G51g2gnoWT8m6yRA34gwkHo6gZtGaF6++SJ03bd/t+4CmCB9jCXCrUCFAKx
	2KKI8WW+3ZSOMz1HPmph7ke1pvvv7kzdw0lykFrUMCRp+d7t/DdwU08AQkaLKA/kpEqhxCDttCj
	cY/dOp105Y2PVzoGVXzT+w5MjuPIUNl/ZKUfw2Ioyl8cu5/zRfq+L+NTq7gnLLKLQqeldkVn1Rn
	umDrL7JXNbPlZqGh1QnhyLUKoeZqaZFyzCONwRI8WhXSD+j0bITxZe4Cc8NSXjlgWds6DUUxn+3
	zeOTWmzjpKm6ySctqsxXP7+Fc13y3ZJZrff5XAj79Czuc8n4Rio6Zvh5bb5hSvIqzSD0ibnTiqv
	M1hBwu1l2GUY4rEwuSd5DTSkMRvNwtOwzwIcazVeEzZ+utv37nBOFvn/JRawtEfLCxZFZZMwwY7
	Dkdz3llVat1awxGDaGCePmQS6D/z+qYjfqj+SiaMb5BbYSi2zArr2dtaNAS459uAvhwfk9CQ5TM
	K+HmxhaQYSN8ZcupOSl40bhJAds4FQVtvaWOdUi8ZMUTQMtNrKVAqjql+bZ0qsgaHtluhpwyus8
	LcckDdx7BgeCopQbA1BeTslY109Qi8n4l/BBv2K5LX2p+9a3gE5Yv5XX7kSt6RYrU2I17pA1/ef
	OfnyLjG2bt3ZRJVgb+5g9bk22EfHbgGcVrNiFbECamete3J29BpRSzPw=
X-Received: by 2002:a05:6820:2016:b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c5fc9d404mr3764467eaf.65.1797173910024;
        Sun, 13 Dec 2026 06:58:30 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fda084csm3473216a34.19.2026.12.13.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:58:29 -0800 (PST)
Date: Sun, 13 Dec 2026 15:58:18 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-ID: <ax6yivwZA0cTIWIc@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140538.d235cdb9ec748da8@gmail.com>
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
In-Reply-To: <20261213140538.d235cdb9ec748da8@gmail.com>

On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> pages match a registered shmem buffer still returns
> UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> buffer index and offset in iod->addr with the server's buffer address,
> while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> The server decodes a bogus buffer index: kublk fails the write with
> -EINVAL when the index is invalid, or if the bogus index hits a
> registered buffer, the server silently writes wrong data from that
> buffer.
> 
> Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> Documentation/block/ublk.rst.
> 
> Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> Cc: stable@vger.kernel.org
> Suggested-by: Ming Lei <tom.leiming@gmail.com>
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>
> ---
> v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
> instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> corruption when a bogus index hits a registered buffer, and document in
> Documentation/block/ublk.rst.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>


Thanks,
Ming
