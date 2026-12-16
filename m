Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429235;
	b=E5xa+FYf3tw1gLQ4lBJE4vJLOAK8YAnDbRg1CC4uXSLZAqMJUjiNa4vh2tnpbXrlSRrW
	 Ci62QOzCQdNuEPHbQoOKq2s86CFsdimOOn/GBJVuIZ0nFfJqknWBNi3GHqEuDVmCGPDcf
	 ESIvU7YwcoBkDds+jb8IaXtFiw+B1AZghqZPlbrse3IyGwow8cRKpDRt95qU6XZD1GF8e
	 Yp3VC+pJUPG2Gcw1/r6o95gITNuuRuJwpw2UQsTb4ezWfOmpTys7fQ4JzIupplRvOrZBY
	 bk1fHM3JgFLc9nUINOYe5koEerQl6zldhK/mNzCbVQf5WacgAX0Jv07LMDh0CNIaBYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
	b=S8wECjYLu2hVlBoK33DVbHIksZADX2htbbfah/TjlalH8/S2azgtubXz0iUfYMrSe4K+
	 QRX+vERX+hP9DctOjScUtKQByr67rgyoO/vU4v9XIyrv22WmRGHi2csLplrLD3YYPUlF4
	 Sabgxg1ZYOew8sYGtVU1a6CIA1s2MOpPv1+9KGgmDR2nybIwGycyJeKiCl+VvgJBp4xS1
	 yvgmgxb3Ey8oX/31eMj5rCFxMm78w8/7+7sWhKtqjiVpVafFyADXCi1A22SZGqLJQ0ACK
	 xa3FNpgX3loRy/Vd+rQxRLeJkLkropCCZR/STdLk2Ir2lB9AlpCay0rDA5COggI+g3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A258606A32C
	for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 13:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A258606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=i+4IBebN
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2761c69fbso3604079c88.0
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 05:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797429233; x=1798034033; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=i+4IBebNuF9mC9pylOxst42YWG/ohYjcTIaTsKL4zdLVIvJSyOw/TZ2kpgyJ/HjJqe
         8QcbFMkOIfcglIKM7fz3eeDLBVc5eWan3JJYhuT7XFIGvxxxM0s/BHqJIz/2ux2y4EU4
         sxTi/3fpq4sZBxBguUKdr/QqyqUscaKdi5UxCFhPsSSxmc732mrC4fHUmQHAzEcApp2q
         EbaNZ8EB9nuVs1kt5BfHN2dwO5SIk+mYkvkfqfcjIVMOPgmkySnhoIAFJ4ZmhsYkHvNE
         SQQUw3U587dmW7A9WCH5fKLyD9N/AqzDPWA3t9WHXBAOcl0R/3H3v7e3phVhI2ak7z92
         3KaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429233; x=1798034033;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u09Cx8Ragox0s0J4xLB9JXvxduwgh4Rt0CdhxBELYpI=;
        b=gkyW0FKpnsog9E5FmgSasg32CpAVsuju86ZxZOW4tOpPYib/Yjf/gCyyaV6yuV2UvZ
         YJ6YXsj2Nmzo27QZD6d5pAOkUJF+1JyuM6+DNoQg9KF4VGxifTt4CopJy7DBGK8c4IiE
         b4rd9yCA1PGR93cvHximATGcCkBx1I8A4MK767ha0uhjqwRWn7iRd++YqLM3n6s4oYbR
         87B7Abvi+czldXpEvnVCyE13h3btrsYOo1aqE7pzx7fah859ffXg5zBQnM93ENNM4xXE
         JfwMcXJhjQ1dTd0KqZZYw+pG787dlhmRU0PHTALPdUdEKMW1BvmEnDPFRaC9q2QnrLVc
         z6RA==
X-Forwarded-Encrypted: i=1; AL+hErFE+Pw96YK3A+uC0ObtvqH9B+9ot2GTVlPkqqrr0Pbmd/5VmLi6PpjAK3SjCyHKl2l56VPmmW9WMYTwAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE2NSC8e04eDsfZ8/fexCQEemlHAuQzS93qxfegWCWVwoBofnkB
	OQ1W6uUOyIxetDjERMDhxQhHanbiLP2AlXEWrS+ayjuWXH37QiXX+btoWyKLyOoIHT4=
X-Gm-Gg: AZFdTZdkJtDkIZJtudt9F3lQqEeF1/w6QljMmUx6bCzJ/U1+8SlzkPl3f363R0o1t/u
	WSnVlnNJeryZGOg5XodK3Y2mdfGH9EsrmJdWr9nkJqXNO8tzQxxiOD9DvHuUW73oJj8kuvtSyOP
	uQxZ3kTlipcCB6jHirU1F+tP1bdoq9fKXcR9e/diyTALEWcG71x1QGCLMX7OzD9o5MwJpZF+Ce9
	7lb7/hWDt67u4n7v913iFQ2y6qpHxnVTjQHSJ6QvfilzIZx6Cc6hZ54FyNYUQKFqgel9H2DAzsZ
	3r5X8e2zBVs0uXVn7J/g2kDva5BBVplSr2ZRxnvWHLdJBLx7eCxZ/9TQ9755ReNZtiBlONBd/l+
	Q6dvP0km4dsyJvmPwaeEgyaRigrTdgUArpn8/9UHMdD04GS1VxZmXRwWkbOFu05IvdX/IHmMA2/
	ubQJBloOnObiJWfGWvOWEVow7jCJw9kcxnzWpZdShaAAeVKoByYWDgKKZk+U7x4vjaZ13qfGEZw
	li7M/oMEHe+AeqZbTNJ43rQ4H4et1jcIOjRv8sg9M6bVQMmt50aDoYqcZD0xfC+v9RzOGGJ7Lug
	bscomXQB9uzb1xQ9769SUb+hjF6Bf4+UYbf/1C095E/iPYmzktRxWLioAD4tSEeSPYLWquFkrCt
	mouK2Lwt35u20ACcXqTsTLTziwbBN4BmANdmM5HoUwg9DVX+N7HNqVPQ+gtLThwy+Pf0K4w==
X-Received: by 2002:a05:701a:cc55:20b0:167:d73a:e994 with SMTP id a92af1059eb24-1b859cca970mr2933793c88.24.1797429233401;
        Wed, 16 Dec 2026 05:53:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a59c5sm11214073c88.7.2026.12.16.05.53.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:53:52 -0800 (PST)
Message-ID: <f3de0730-41b5-4d61-9143-e99f032ba392@kernel.dk>
Date: Wed, 16 Dec 2026 06:53:51 -0700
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
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
To: Christoph Hellwig <hch@infradead.org>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>,
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>,
 kernel-tls-handshake@lists.linux.dev, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org,
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>,
 Dave Jiang <dave.jiang@intel.com>,
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org,
 Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
 <axgM71ja7qe_czQG@linbit.com>
 <1ff5480a-a572-4ca5-bcfb-2a729e361309@kernel.dk>
 <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <ayKN1cY6Dqw2z1Vm@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 6:10 AM, Christoph Hellwig wrote:
> On Tue, Dec 08, 2026 at 07:06:48AM -0700, Jens Axboe wrote:
>> Either way is fine, I'd probably prefer follow-up patches for issues in
>> the committed series, and then when you do v6 at some point we can
>> replace the series wholesale with you having folded in the fixes.
> 
> Eventual wholesale patches would be very useful to get a new full Sashiko
> review.  Right now it has so many complaints that looks valid that it's
> hard to track.

Right, but we get wholesale patches start of every cycle when the new
and updated batch goes in. Mid-cycle, follow-up patches are easier to
deal with for me, and easier on the mailing list too rather than get a
new big dump of patches.

-- 
Jens Axboe
