Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606229;
	b=ylggrrmWupmuK881B7wil39y/ZnJbGc5r/MPi2DXnHHrZNV3+zaGGGtMKMCnJX2fA5tP
	 8j8fQ1/5UHAZFQ4PKguNn8kLZtkloXD4gpXwXWf0c1sYkzGgElqUckfutNUzhjUX0P4dH
	 OUeJTiXZ2kF7jVZZ74ZfDOb5ANdhxyIoyD6B1EtGXM9k9EnJN8ESrY6HEiMuLP+miztVG
	 Ck9GyxMlsBTv2HfHI5V3e0Oe5iplTblNaS+SUPkJ6hTLDySWzjKqz/0a9RoDdHXTGHhBr
	 EJ5QD4ltyE08O6lDG3IOT40h3aiq6jd/VYDn9EjID60lX2PfiZmho+Wv0Li/IblEBBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EwsH2Vdc4bBjpCuSgDZoSZv6WrplbYGEoq8pioHjtog=;
	b=eVhybFsZCjOWucOQMxsKJHCdGdcKAKYG8lWr4mlAkFHumqnBniO+CrNl4c+ghr7Aow2n
	 F9ezR+oqUpQT89gQ23J2NcDRPJfkkK8LYnvHwFRe4kto4zdsalDxNEP8drvZFD+BuIqPn
	 pof5sQw2JLHH1F1Z63PA6WkHRmNdyDGW33StxU2dGToNxQn8JkbwK1D8MzYvYbI5ZuesW
	 RdVrZ4Pa+Gtc6DxB1LC2WMnoKbuiFpRgv+peP1NMyRMpbYv82hqpGbFlnqwY8DzXL6oX3
	 5fY+wF2CeuE6j7L6HNtIOt3xYP2yVAGQa9xk68DBUJcpH5jMX/artHB+XdtXFPiRN0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AutW/Bxh";
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31850606A32E
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31850606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AutW/Bxh
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2573040a12.0
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606227; x=1798211027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EwsH2Vdc4bBjpCuSgDZoSZv6WrplbYGEoq8pioHjtog=;
        b=AutW/BxhSpfZv2p+BqwS93kJlP1ItalWQJ0G1AofziFJkXKHw688kMLOxY1si0dNjj
         za6h/yTL4wHG6IN0TvvgU6NtM0fPsS0rTOhXhpCAgJYqLTHGPOn4mwThZL01ojvpYE6h
         qCkFnSKdpvvW4hlbyxcg4HjVH3hRYGVALLZ4GBYIkPQsnqGFYktKuwxw1eTZBK1oa8GJ
         tHNtQ+1a2suHLx1jvnzoy+eb+gp3gGjXh5NejmQDuxKDWb0vQ0vKaDkHxcvhkWB/Ff/z
         9e/OF+r0uOYNZESbCmnLeQUNu3f9X9YafzBvNsq1jykhOa5ix24riQe+s2L0vdAoVJxZ
         KJGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606227; x=1798211027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwsH2Vdc4bBjpCuSgDZoSZv6WrplbYGEoq8pioHjtog=;
        b=lM3kFkJkN5YTPkMoXANCvoMbSFfpJYbS1q9FGDv+V0lyZHztYSYMu0Z4Jmq/8hsDxG
         nvtGE9kDeTf4XIhWof9WbS1blYhMpj54KWlzqvtc+Onc852ogIUINs0HdexqTEbmUFsl
         TvdB2P+mVJv7uG/rVt3JTrUvz4lkJNg+4JFyc2sMu/ctODJLxYc+QbC8DEt9q0FBUaTm
         aMHx9EVmojfq8N5W2UxGPKYqebTmF/ADvAANTf8S5pmpzsUudhgrp4/gIAKe8A67R5RT
         ypk7XeDXO3UELrGjXu438PM13ZPxdsEU3FAcdbstqYydKkqajjXsCLwnGzOk4LdaW2vW
         t5BQ==
X-Gm-Message-State: AB4q+uG3sBVjxUr08/IcbyNBgsSsa+aOQsYGkqpA4VDvtUNl7nHWS6/B
	YkMRafp5dNRka0wlMmv/vPhTDjqIANc4955RIxTYpiw9y1dGQTM4IdTR
X-Gm-Gg: AZFdTZc82vf1uMAzrNsSzB/GOeBHxpJTMlUFT6gTVzmF8FEUlJXxKRygHPKqP8mJinN
	PAkxSyWhUzxUCTTTU7vt0XHlmgT6ic8+C5ilpcvsnWfadfOl9kXtx04I1fEwCR5xmcqNKbVa1Oh
	aEw+fi5jib+AGuj6oOkRF5F3ooQnxWWOibgeEpTlhPsA5pj1NZ81bUuxm2nqObWONVQOE2ZlBJU
	GU65hXw/tTcvyQlL5IwZsDwdav29logyz9DSnQay92ZJ4sUvDrsJnDc3Nw5vdVx8qkRD49ZPsUB
	XFpqywYNah9FLlgwT8sPj+ghi8DTELYTf+UkGGb/kFQKvI1fnd5I04QS5DmzEWlX9o3j2FdOiI/
	ZzZcrtL31lzFX9adthm9k77Sv9cTTGwrZmSO4ioPBspBX+4Ff31s01UX+D5y2zR6raoMagtVv3w
	nJK7VJKqcppjuCMHbZOtjm6wTlE50/j4ZSqWUFsXivtplUUEPiD08O+XCm2VBoiQHWiWlxAdUg7
	kfKNUNrsEvlfXANDXr5Z1EqgL9dl3+QdQ+eLctsbCLyfX2+EDImzakL8UrSzQys+CN9WD73HNQz
	pL0kOBuCrez4Jd5BHqPZbXnDq9+XnuECjR7ZaJXdnr32S4D3O+I5k0SP+zFOU9AcGvK37beVOJ9
	mkczZqyTi9MBneg9/XfOxtQPjYQ6EtDQ+8dnhohxn15FrxGv8jYZ4FEoXU5AIG+QYraJJrQDwj9
	MTWe3Zo8EhRPeZXvg=
X-Received: by 2002:a05:6402:234b:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6ccacbb23e0mr1693690a12.5.1797606227284;
        Fri, 18 Dec 2026 07:03:47 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3312406a12.1.2026.12.18.07.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:03:46 -0800 (PST)
Date: Fri, 18 Dec 2026 16:13:12 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, csander@purestorage.com, josef@bacik.io,
	shao.mingyin@zte.com.cn, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] ublk: let the cancel helpers take a drained flag
Message-ID: <ayVNiKVAzpu0vqvx@fedora-laptop>
References: <cover.1797567835.git.tom.leiming@gmail.com>
 <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
 <50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk>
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
In-Reply-To: <50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk>

On Fri, Dec 18, 2026 at 07:00:39AM -0700, Jens Axboe wrote:
> The flush data request which waits for its post-flush is skipped here
> for ublk_uring_cmd_cancel_fn() as well, and that caller can't pass
> 'drained'. Killing ublk server while emulated FUA writes are running
> hangs for good, with or without this series:

Confirmed, it hangs in the first round here too, and the device stays
LIVE.

> -	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
> +	if (!drained && req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT &&
> +	    req->tag == tag)
>  		return;

The change is right: task work is only queued for a request in flight,
and a request ended by ublk is complete after patch 2. With it the
reproducer gets to QUIESCED and is recovered in 12 of 12 rounds.

V2 will have it as a standalone patch after patch 2, with
Fixes: f40139fde527, and test_recover_06 gets a third mode which kills
the server. That mode fails without the fix.

Thanks,
Ming
