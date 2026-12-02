Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796240412;
	b=1fsWB1YRIXT9RWttXT0yRvj1umwTwMBeQKEKgLAyjzy1XP0SvxFymkoTe7xoY9cuqzMj
	 U2qZWPSKn0aIqo3WEB4Q6YG+tWrYxsvYEgn869yLV4fk9943MH5YuX8ky3dHuUwAZ4PtX
	 K0wkIJHy/FL34C00I5OrsWpcgiTLGGhBT+iOku+vx0p3chqTSQs5V/bFIz4lD36FvD6gL
	 cbftTiJYHeE/b0Gv42rDYtttbdGrO2ePQQHMoy8qWfkZBJyfc99/wbkRTmwGG9spZ5X9a
	 oIQuWGzXeyydoLulfpYzItqLYNupFADAsexl+B/G/cpf24qC29Io2sMjTWHjifJiWxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796240412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=+63PNa9wgXAaxrCX6L/bQXKE4hsYMKFrNdcLcg5N2d0=;
	b=XKegtXUVagQW/m774k5UW0vXSjnyk3OqGoHA3JZE4NqDzOYRy+DDPTxNN5NfjF3l0Wvz
	 AO4dW1dTk7RNWCC1mhUY/zVnUD5m26mcesmtBjG33jyi1sb1/MiZS2beWEu9tPEtS5q8O
	 EbEd2ryA8szUL1+aUWUByfgmCWJjbx5BHGU1qKGtx5i7ASm0NXo7b5C2YD4DBpmyPGOvu
	 CotvyD7CUQjzYW+CZZtBvwi4JtxwjqYIQVW2/upJqkEArIRhg9Fj8aoLm0wP4fB/xLFVh
	 fvDaCj0t67hSIPiMMXouiXOx7nLVcd4sH63+qJpujZbTnL1J29LDGYDtqv61eXczpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=v9aoQjKO;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0ABC606A32C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 19:40:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0ABC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=v9aoQjKO
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b41188c8b9so8580687a91.0
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 11:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796240411; x=1796845211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+63PNa9wgXAaxrCX6L/bQXKE4hsYMKFrNdcLcg5N2d0=;
        b=v9aoQjKOnt52S78s3DWV2dTKIoOOrAWIVT34JxeuAwy/LibEZza2CP2EuLcirXQSd5
         nfqYxbbcyH/avAu2x98eC0LxyKGuJ5Tjt8M92JwBdrItVjkTbJF8nVHvpXu8XhbC+Whp
         sLkmjBIhk/pCb9k/Y2GIUGKpELhvx9wW7itCT9ZRC8+sOfPLPQnoEHQG3Y1UUtWuedpc
         i74cfNDoT62IKoG898nFGnJkzSWGa86QJ/460IW7poJ03DWXM3bGvkV5Mno5pK+hX5f5
         I1PgZr1te0dwdwRbgAYdmrZ930wSstTS0BH9WX1xvXzBcQlx0zXo1paWRr8U4/OJKgxZ
         Ox/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240411; x=1796845211;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+63PNa9wgXAaxrCX6L/bQXKE4hsYMKFrNdcLcg5N2d0=;
        b=HF+iRgiSZbmwMShchGh1Gvd9XXxDc07MnpJSgvKdkA7g3DOB5BfvRShNvGktqrXDev
         6hRW0Td1N6qjlN9Ro7OSwr84UXrotv2imIviPgctUu2MNOiQuDl47pUZsNS//mkWxaj7
         0Q3ntIdIodpCbCiVh349wWaSbkaJNX8WMdwuesHwPrBXdSjoYoyrTIPkYMYlhfW8qbHZ
         R1eITBUVk9UypUJ17aO3eaSvqrEmbLzS+HsLfXGFAfay6tbCEMK8E9Db6RA73WpMcfZd
         rJVW0sFL4loPpR4okah9kS56Lur8xz8ghn2JOO6nKRfBwqam15OMY5PEswAp7Tr2jT8T
         3KUA==
X-Gm-Message-State: APuU4Z/DyxHSusq2lss8g7Mx9SgDdgTUCt87qS86+3aY5WPppfTMWlzZ
	1GUUm5IZ5xy9FWO0mLGOICChmDNp0cXZQqI+BjiImJy1NK+McexAZ4ZYyNTUvgtU8pM=
X-Gm-Gg: AZFdTZd8HobNFnasUA7nkFJMXI3Aujh+ERTooYENSnAPVbBduH9tmSLtRQ3ZWp/JOsJ
	jwwaJ+ZVkkZ8j6n/GXV+v+SbISeMFIUkzrvJFxoM2Du/wNVvaeuh8y4xVBqBC8oXywHKPBY6zT4
	DjYzcIpuCOxUKghY30DRVEjjS4CqtLIPcNBMROg7ko2hXiN2S/FVdBxvS2/U6touSNPvPavyoaA
	vUasLZlbKnpqOQ3d9w9PKh3jUUaEG1NzFeBJfsPWkqXNKSFv3tYTGkNd0YmXa32GblM+orZX1Xi
	8oDe0pmrqX1fi7pxGwQR2Tb/PIDe0vU2BpO0jZMv2ieQNZbpSD9ue/X2dPNQcRP/UIDNEAQ+DOl
	KCqqXubJaxymcPQ2NjxhMJHYfHR4GaMiCXQLCYvUx/GvuTHH2ypx/RAZUeAWGZEV3Uqma7u/sQG
	U8L6ZZ19N14myhcM1w8g+C5qwV4SaSf/3fci6E+suUeK76MQ26fij8jxIuR2cs/+JK8whMhLSRr
	pw85/va7MZ7T9m0z6+N1BTfyVV1BK2G4vsBr42efh8/FyJaXzjBtAIeJ8awbERhHX4dqC/z9fRa
	N76RoijJEWPItIYWOl+Kmkpgjyncd2+8EU9Ym03trIwG062GZHofCkCdO7LP7PjAk/E6wgLoCbm
	Z6SN+v8VVdOA+TMWMFy8vBYnar+r0avhJB0yeCO9sEv06WIqz
X-Received: by 2002:a17:90b:39a7:b0:3ab:a3ee:33ad with SMTP id 98e67ed59e1d1-3b41c8d95f0mr42650513a91.22.1796240410996;
        Wed, 02 Dec 2026 11:40:10 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm542924a91.7.2026.12.02.11.40.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:40:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux-block@vger.kernel.org, David Gow <david@davidgow.net>, 
 Keith Teeple <keithrteeple@gmail.com>, Bart Van Assche <bvanassche@acm.org>, 
 Ming Lei <ming.lei@redhat.com>, thanhnguyentuan2007@gmail.com, 
 Wang Yibo <wangyibo@kylinos.cn>
In-Reply-To: <7455ca4786444d289d5a6d3da74a2b99.1@linux-foundation.org>
References: <7455ca4786444d289d5a6d3da74a2b99.1@linux-foundation.org>
Subject: Re: [PATCH] lib/sbitmap: add KUnit test suite
Message-Id: <179624041010.262807.6626005689361881692.b4-ty@b4>
Date: Wed, 02 Dec 2026 12:40:10 -0700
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


On Wed, 02 Dec 2026 11:31:08 -0800, Andrew Morton wrote:
> sbitmap is the tag allocator used by blk-mq and the I/O schedulers built
> on top of it, but the plain, synchronous part of its API has no test
> coverage at all.
> 
> Add a KUnit suite covering initialisation, allocation and exhaustion,
> deferred clears, round-robin ordering, resize, the bitmap helpers and
> sbitmap_for_each_set(), so that the behaviour is checked on every boot.
> 
> [...]

Applied, thanks!

[1/1] lib/sbitmap: add KUnit test suite
      commit: 6a810e54342ffe3efe6c6d55c584a4c6244a087c

Best regards,
-- 
Jens Axboe



