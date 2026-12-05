Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796479584;
	b=Ds3jB+e+kfAGZSKcbfpt+CCpNH7idRFs2DqqCHyICEvIDM/e3EjsM9FTbohxcQIhlRoJ
	 rG/MgNB7ySmuxb2QUZ1n1Gkyk1AsNG9nc2xEUu9TgqJxUgZXC39ZTQxhFdydviMBMAfd/
	 fnTwQXkwIMEKV2qumH1Ghu9UID7yq8qVk0zojc9Q6H7Ewb03h3D+zIW7knxkURP1lLh2z
	 9gXFgvEIC7UYVtZgd+9tU93q3FXNQgcJPCdlrrpwpPzwJZubyZwgGmyOBm6NxBfAVtH3b
	 m6g6vengEzTs8otEUsu+kp7PexR0ydv6Gwk+daSlTtN7i8KQonRCCBWREXURO2bYpvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796479584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
	b=Aj+C798DCM2rdz/6qTrJhGjZ6Qu3xa3eBBgatFMP3sG0grxCcNO/MQjKjdbAiC2UlLg0
	 UBB6AISJC3u0IZOK2ibPC9RLwIMa9rouBIqkxD+PB8v1pdJhL9pU02fKDqBuzkStKEk1/
	 H+Ac7q3T6iK6iEgrQLUQQ0dMyBqS+uu0d56gSuXWlMjx5J83GxdjXMzilVbCdosLOr3pJ
	 TA32v1y+aIouGf6LqZhE/1BVTAb4i3VT7vRGfl6gU/T5HIA2cnZ7o61ovLBk0SEi3EIm/
	 XZL8t8ozLOxZn+gNWJUvp1vdPlyGYluEkYNWcRlfNSgnZQqbk+TL3DH1fk+Qbp7E4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="o/E1sHVZ";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2886F606A32F
	for <linux-block@vger.kernel.org>; Sat,  5 Dec 2026 14:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2886F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=o/E1sHVZ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso2998682eec.0
        for <linux-block@vger.kernel.org>; Sat, 05 Dec 2026 06:06:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796479583; x=1797084383; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
        b=o/E1sHVZI0a4mOPWQuxs2FUWVakwq3yKaP3Lo7P58+oMyL/0qsWE8iZlYkTdGo2eij
         AYhaxtRcdMKSCnAbUsCxkZg4vF30Q3tZOCjE+HicmmzyOVPhoiEufJm1EuVdpo3yIZx0
         dHRMo06fYsbCLiaBj5H0ImSHWXNsSLcNAaAeewVAtZaEwPgpzFcJmboGkceF9n4CGgh/
         +A7L/jx4Gdq+CFBRYNyh+XjDXZ8NNHQPXvhGmMaYmLz7sJi25Az2zCo5b0GWw9m7fCws
         N5bnL7agi0VKQsvcwh8KH+y9rs4LUXTR+fDnAl5TW5DBIxKssFPkfyJl+qkhbPIDvX+S
         rv2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796479583; x=1797084383;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FrqQAAxqfVA/LJZXbxO34fcORq+y3TZJsulhD0DO2s4=;
        b=CTDtjiOgqJfCk4U7kJ8dkl4PNxxWxUTAb9OBDO2OtC8r1QNWoRzwH2I5Ox/cbd5yWn
         IfhT4+KUGwVb0ZqzPWKmZd0WgAse0Ys3xN9tWBZ1saPqKbyRLGaQy9Y9DzFpnh2bgxnY
         J5iaM4MsKNotiKA/kzN3y3jBrVQ2xvwp4Lt51m4PNzrN1ESfBTckYVvc6Rq36gO8NXNs
         FRx+jZyHWTAcnuLGWqU60tvDwxYTXqwL3tQOXjJjlAhdp77p/Q7VpUq8ZriuGT0oLR0i
         hxJteNZ328bvjr02UjCjY7VRjTIsbTYKGp9Xp/yUUB2+1CqzCStP1qXIiEEU5zGCGt4+
         /0tA==
X-Forwarded-Encrypted: i=1; AL+hErHpZD8vbqph1PvSitvJZV7wE4iJ/heU7Awwj6fWeh04+WfiXgDgbQzdOXEsD/zFYbec+nGmmzYDYb58Gw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEUJjSY3GOQAy7xXq8pwila+BgJ3hy9J6uZIpHYwmWvEi75S1qk
	eH7frV9zdokHp2T2CSNwp0YjbnEu5yvaO3T4l3eXh/NBUP0dC52NgD/0HSHk3rP3RmYjT4GQdqq
	hQq82chw=
X-Gm-Gg: AZFdTZfmyOGsJ5uC3nBPmFr0qr3CsSlR4TmSyL/nQo2G+qWKUeY6WPtm+UFN2ZmdMzv
	QKnJ/IbxFhZOKtYfevlFf/FIx1Yj00tZEmVtQTxCCsqgq+WyLxYxpwxVKyYZkNEbe4t+TiIJzby
	LPK8Pu4IZ2Y6ZlCOXbWY69MxT2hduTtdzUk6R0H03TVBhksDiwA3OmGZNe3cKcCi80jDdlImEPm
	BYi4oKXk77XQYoNh6dVd6HURPa45L/rUjceTnTnTWOZ3EPi0IKkHSyv62apo3IF4moqgpVtrbPm
	v0lP6w+UsJCq+BSya+kK8zBrvrR6yaK3PnqTROlD4OWcFy5hsuRTRu2SlOBDRYhmcyrXd/LRQvU
	m4T0fQ49t6V6kA2sPTWs8K8i+lKfq5q4XAKw/w+VwqoXbWFelcfQrI6M9Mj1nQR1xs9kay50AB1
	rxu9S/A7s3ZM7DGTe4hdZS7uu5gqHsgf865R+1SWpevotDM6X6arUIU+t5m500zWt4YJCUDGa+U
	3qbxXVF901jH0K/SLplo0fIxMre+Xx6EHpvfs63YXYiKeBq6bhcNnZ8lV6V379acXL5yIe/STnY
	TfmaeFBMti8WQ5P0LaG1hxn9gaiBHElA0DUT5gv1ahUSGJRhlyA2RXBIP05ZFNlmi/gnBttJX0G
	r5sVOb1M07STF+SLYy2Ex7R0or7ghDEuBicXNvpoDKETIYdU=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr4426687eec.27.1796479582966;
        Sat, 05 Dec 2026 06:06:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm27570895eec.7.2026.12.05.06.06.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 06:06:22 -0800 (PST)
Message-ID: <a7da714a-a058-4c6e-aebb-77ed3eba2779@kernel.dk>
Date: Sat, 5 Dec 2026 07:06:21 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] block: hold the disk while error injection delays a
 bio
To: Haris Iqbal <haris.iqbal@linux.dev>, linux-block@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, Christoph Hellwig <hch@lst.de>,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261205125510.29717-1-haris.iqbal@linux.dev>
 <20261205125510.29717-3-haris.iqbal@linux.dev>
 <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <f974c5a6-bdd0-4818-9e36-1071d825aedd@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/5/26 5:59 AM, Haris Iqbal wrote:
> Ugh. Apologies for the mixup.
> 
> Please drop the patches marked */2 (this one, and another one), as
> they were an older batch and they got sent because I mistakenly used
> "send-email 000*"

Please just resend a prpoer series, this situation is enough of a mess
as it is without potentially having more screwups.

-- 
Jens Axboe
