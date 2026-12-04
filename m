Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796414766;
	b=ASnQn4BC26g3XZMoOrgabH56acAHHbz0D+HN7mcvG1rXNL6GUUNks0ApDeyTFqTa+jmj
	 30tXrubVhBeh6h7haphqSK//UDnxQfHRP8yUsQ4lr5zVvinEgSnwy3tM6wrzNZqy0GLTU
	 j9OwWR5ucv/DR9ofUTcAzklHbmEGIvSJ9YD5aR2buth9JSI5bw0kpf6Pp58USRVgKIrJE
	 sHlowoH2vxwnvlSKOFxDU/Ih4Pkg5h3LUPhjNuXHiopbmkMZH5zRCFjHYVIc+w0m14F9Y
	 7eyjbvi+QvT9VMU/su46dyyRSh+Xsrmz5m1Gn6TvU/2lY6cdXRLhFSM4C+FbsO6aW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796414766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
	b=yLrj2O+v7F7sLNQzYVJApvaLOSZ4Ahkuy4ETCvsB5BbIUcA/nX62WXqCLpBKe0SLrMC/
	 qm7y9NYSfNT0BHh6BGhwc/gx4M8hbfBtX9CVDPi3shyOODjgtTWtXah3AHdKYMBWTvFN5
	 ZsnqyNf1z8m2GG0r7f45KRD94o0/rDznh4QeFkeeJ6/oQOO3DoDw17CXucZAMglve1u3q
	 GlBa917rML86xT22tmSe1btmTCtD9JDf9QYoI8BpH3zJjmKhFcF165m+EshkCH4CNah3E
	 PYgJCXla0QqhLvhYuySH14JRKSDVj3fe2XYAEucFRtNMRsJHxssI+RcFViLFeOOZbfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DDmNulrL;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D8D606A32D
	for <linux-block@vger.kernel.org>; Fri,  4 Dec 2026 20:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3D8D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=DDmNulrL
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so2829824c88.0
        for <linux-block@vger.kernel.org>; Fri, 04 Dec 2026 12:06:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796414765; x=1797019565; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
        b=DDmNulrLykcwpYKRVRjuSbArTDPh8v9WacTHBYIY88FEV/BBMtjWfby10ZyRcbNELM
         MZdoTurKx2qKOuvv7w72fgeYsPhpHFNQC4fN+yKfAqts63g5xJLKddizSY4WDS5EErFD
         txWIf26/lNd7vahDjU2qIAyf60XvT363SRZOpQHkvfjXkNS3lRQq3AfBJ1UdrOCz0q0s
         v7Vdwvp7MVg3+a1kXXUztp5dQRe49u7Hb3f8WTu7Y2tmMoyfwkjMpZgriGWa2C43LCqN
         kunTRK5ytpqizuCQ1G95PTU56IENZUwzzfHJfmp4sPSb5KiEIuTdo2O4a7hF7ex+v1Fb
         qfoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796414765; x=1797019565;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X7CmMVUk76SLCxQ3i3TJjHmAVgJH0P8XdGjgow9RDc=;
        b=Q8uP8wUvq7HGx59019xwG3zZsh80eZKPUR+yrE9fDJoqxFDEMg9gKU5aDoPN2nfSVG
         q2SpxiAEoMH7EMLxPbEsf1L01i9s6uwBQsbPLEMYBhl/CSAkeA1kDNJURElhsIcODP5j
         s+qeHDp1MaVu18NYnZ/ci7l1mZe98SLGBACwaiCvPAY/9YnsAf45vh6wdJQOYFr0+ZHL
         03+uKNpLdv0lv1wyLp+QZ9dfubDE4Btw225aBHzP9RCqU8KqipYXkK0M+vZDsUuvjH+/
         2EloTtj5hPOXrIplJv+pgvCvexkphUDuZRTbXisqGv0OjmLA4N3RKtW0SBhlt307ixoS
         Pn/g==
X-Forwarded-Encrypted: i=1; AL+hErHhiv1h77pisjbh6kGC++CklIG6yR23exrnyfYL3cjrZrM+h7FBJms0yd9KZU5OJFvS/4JyDLAXlKroWg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8NTBcyzyPs1OH+t8btMlCPSMnBH7bT7VhGex15CKsgbUvc+NW
	asRiLIasvhgHfZPbahdXGZe4cXn3FyIWydsLrxmtX/SV1mUGFlw0nmjLQnS6EobDU68=
X-Gm-Gg: AZFdTZfnqSxRE3ynx3e9L3j3EdEv8q8umH8iGDzPbWpNQOlmSlFguB9jn7Zw2lGhomv
	92Yxh3kgv7gve64AxKi7FIs4BxuKVQKSU/WAz101gI8u9JN0cZxiV6MJ3sLcHLRbGBpv1urIZN3
	kk5C9NBJpzQTK+rUBB9dK81F8Ac0PY4uDTiHcCS3aamIgqHZEr8LDLLq1pEeacqrjCqVHNnBY52
	rWLiBvBE/xCD5GjIMVzTyGYBjbZfeRuxs/oQtcODiiyBKipiNu1RxpG1BvGNxjPYAckrUsOBoG8
	RWUNH+93HYF4YHZLoDHGO4Zt1w0pvTb7OKkaK4phW0RYamQBlNwHUfr1RGgByhZr9M/c3I42J1k
	PCjDkFtNd9JZ/bU1owS7ufUlm6OoC2ok4vVZm6q1/KvaUKq9zjaOT9pe9kjEFagCySEjhlORz0Z
	pBqL4AqVhq7oZVbIn78iwIo3NKR8/K409IUMzKZG1S+Tznm69usQpMWaNse74IX3VUlP8OErBDx
	p9VfWegIPofk5Y00eK2/tjpGDKH14D+Qvz7BpYrcIJRNdVH/HV/PqEXkzhsG0BK1pOL7ZkFik1s
	YMaDgdp5AuSl+lKrh7us76Uk46RjbyFpsJ7y6fKV7tsYTis/mATLkL7L7b4T3rsjVzWvlEUPMZZ
	4EcBFRgURImYy78KxkF8694Mi3eGVuBIwZayXr+KHknJe1iQ=
X-Received: by 2002:a05:7022:1715:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5d70e2b77mr2754832c88.15.1796414764676;
        Fri, 04 Dec 2026 12:06:04 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm10311399c88.8.2026.12.04.12.06.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 12:06:03 -0800 (PST)
Message-ID: <9ec17dcb-9a7e-451e-9937-e016948c5f35@kernel.dk>
Date: Fri, 4 Dec 2026 13:06:02 -0700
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
Subject: Re: [PATCH RFC] block: rnull: use range locks for uncached storage
To: peder.bergan@gmail.com, Andreas Hindborg <a.hindborg@kernel.org>,
 linux-block@vger.kernel.org
Cc: Boqun Feng <boqun@kernel.org>, Benno Lossin <lossin@kernel.org>,
 Gary Guo <gary@garyguo.net>, rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261204-rfc-rnull-range-lock-posted-v2-v1-1-05d1181eea5c@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261204-rfc-rnull-range-lock-posted-v2-v1-1-05d1181eea5c@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

https://lore.kernel.org/linux-block/0987f045-f31c-4866-b044-8305c7fbbe74@kernel.dk/

-- 
Jens Axboe

