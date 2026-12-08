Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738534;
	b=B3tfTwic/kLgZWgPsl95XDTWEGent+WAYEblgr+/kgZjeLPIEIAxa73g/FoxES29VQoA
	 QrF6MQZ+M7My41uFjJzgK+9JHlR9mQItzCMrXc+ciPXXNHpsvsn46/H6oVmuu9iyHEDgC
	 HX6nfXI6oo0/t3kQWcLW5Yn0grYRU7z3zaHvEGs1lOiDzH2836mueY5JoKKyPtPgu4nD0
	 roZDBpQRvPF0qt//zezQplDd3nPzrAvh/zaZvjLldNGHAhhWAu1FGHmzMJ1hxE/k6E8uh
	 SaKMotQ6aJWjtC8jaz5OUZB/o4GbdcE/iBB1hBeDcJPgMwoUIF7aV81hRaSmW4sG35Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
	b=hlmiR9Ao6vET72N+8F68ed8cG746BvtXKs5GGMY8yXIT/jULSET3xk9+3V0zca6qlqV/
	 VzVmU3rg2QILKd1/z2PXr3zHT+9I12sSpmFa7DeOWSc85kthq0L9adWOCIc3xdfTHQxNl
	 /RekusAI7hap2xKqb7v735TvMnw9xqiL9PDf7rzWnKmsjeliwiKsFuytT0RKEDtz/J8tJ
	 YEgzgmUHCDN7t7e/XOMlpazBWd9wC1GlFD0KjCJzm3Qot826Mm/O9A5TLk6HP9UYthEX9
	 hCQ5/EZX/HZ+yPJdm3rYrGanK8XHYzrLA7o1OdDsgbiNpNIxiGLg0B1rCiLujAX4g0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1548606A695
	for <linux-block@vger.kernel.org>; Tue,  8 Dec 2026 14:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1548606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=JRJFeIXD
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c554de631e7so391594066b.2
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 06:02:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796738532; x=1797343332; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=JRJFeIXDmSNMyd3vdaveJrufCZhmHTgFZEZen6crYMx3TJhGXjytmQ4E4NXwmSsBh7
         +rJWrdq3Nc1I5lULa1AxafPW4B1LpbTw9ja1Q28kV6Zvpx/XSUJ+wu0AFQfhalVoadbI
         CzYQKKuRFhI8sLfPj5yxVFmsPvMZAg/BI/lYsa5MNYmLCSVddC9mjoM8la6/MibOOITJ
         /QQ4hBZNgLePS/GclZtPXJU8y7bKW08vwrzV7/Y8AQJC3hfqmRZuoEh9BUzhzCb1WWX/
         L01PK0YeTOjDAH+llV1bw6R/KU9NsXM1NW1WHMpmS+Vwkbn/SD0gkG29gAx4qNfQ3afL
         +YDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738532; x=1797343332;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:mail-followup-to:message-id
         :subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bph1VHvxDF8idvEetBwx6pI6HYkhISQqgggzzNCdPbo=;
        b=weJQ4gBAbyhqccE6l/JjaCOlEsK5cO5pIfAaGSVu+nJAG9vKlc3dNDcT7xQPoY4d4M
         SINfQNtwJe/+nXIWlFZ2qPdysS99CmD6HigX0EHBSVvZ4NNTiR5afVtLRjb9GzKYYDlX
         u2mVrHH31L6zbdndhvgoXNEONningwnBS7eF/PTh829pPD6ays8Ey0sBAduzlTmQcukr
         3C2ZHVblc4L6Rwy9DPY/kSs3rUgWs/CLhOA9SQ8/G+EXnCm65AjfDfB1rWyk/XyqiCi1
         wu0Uquj1bmo+3d6K8MVv4IzsgBSNrlgcvY0V4pS1oZgjV9cKA3Owc1lRx+MXv5MpeC3t
         B1oQ==
X-Forwarded-Encrypted: i=1; AL+hErEVXki/4CGfk/6ukyiq3fwWWymycagb6DRAegP6hlGoqdP8F2EljAW1KKUe73om0pS9SUFShsIcA4m5Ag==@vger.kernel.org
X-Gm-Message-State: APuU4Z+WjDi/4zxLkjFxw/2om6M/1gJ1B+6VDz8+73Uwpw3npex+wNBt
	F8cSqA4avLCCIzQMZ3s+9sKHcTZnjc9z+E0Woptc09Lp03wm62Sy/l3VIbKJagx4QD8=
X-Gm-Gg: AZFdTZc8z8oxLXIhwc6WZ5buWGGdL3fHHMmhfvQc1A3cn9Xh8m+X7CXoaWtjMSIs0Zw
	1dstQ8UXa2n8Rp9W9ZngOaGKR2Uz4XN+GGTavxl1nTwQQ2uQuoxU3LP1nkdntdySm7EZTX8qOzh
	CyOmHtnlECrf/b6f0KLIOf84gZET6HehWRPpf8IZ+tQ/QtxXADpfyeliZ+wBhE8FK9T5XjOp7wq
	H9EYFHR1QediBAKHPj2V1j4d9sn6hlPdGUC9grJ1neUxwU+bQ3RW29eUTzSLlhG3Z1fIbdvAC/t
	HIKc4F07ICmaAtbhCG9vPXOqEW/YbzzcvONjLPRergE9QKIPrIQpCPeHKbDY7LhAQL633WBCRxZ
	hORHhdl+eoZTtysR+lFqjCNApJR0a4s3jkD/5R07Ck9UPkU9rUyw0w2+Kl1mh0CkkzVcAREiKYJ
	DXWEBchvCYexdlzFaDaQXmHMYsh35nzg2wm1VhqUi39MD7h7X1PJnesAN56xFPFIxkQ4sZL6Sfx
	V873KobVkXw0UzWHhuYMcjMuGTHODq23w4Uug8rgZRAgp10TYvy3C0BeMQGK9Q3VrXHJTw3/vMs
	1fdL/LCBxudIAB30nSAYpIkTS5v13pnTFInUKOucOtldYLg0W7MiZHmPVxfD9FCU2MiWO6k=
X-Received: by 2002:a17:907:3e20:b0:c55:8c17:377e with SMTP id a640c23a62f3a-c558c173d8dmr99183466b.6.1796738532157;
        Tue, 08 Dec 2026 06:02:12 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm31304520f8f.27.2026.12.08.06.02.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:02:11 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:10 +0100
From: Christoph =?utf-8?Q?B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
	Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
	kernel-tls-handshake@lists.linux.dev, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
	Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
	Dave Jiang <dave.jiang@intel.com>, Alison Schofield <alison.schofield@intel.com>, 
	nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
Subject: Re: [PATCH v5 00/21] drbd: DRBD 9 rework
Message-ID: <axgM71ja7qe_czQG@linbit.com>
Mail-Followup-To: Jens Axboe <axboe@kernel.dk>, drbd-dev@lists.linux.dev, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Philipp Reisner <philipp.reisner@linbit.com>, Lars Ellenberg <lars.ellenberg@linbit.com>, 
	Chuck Lever <cel@kernel.org>, kernel-tls-handshake@lists.linux.dev, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, Dan Williams <djbw@kernel.org>, 
	Vishal Verma <vishal.l.verma@intel.com>, Dave Jiang <dave.jiang@intel.com>, 
	Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
	Donald Hunter <donald.hunter@gmail.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
 <179666322281.13885.3137418719651229732.b4-ty@b4>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179666322281.13885.3137418719651229732.b4-ty@b4>

On Mon, Dec 07, 2026 at 10:07:02AM -0700, Jens Axboe wrote:
>
>On Mon, 07 Dec 2026 00:39:20 +0100, Christoph Böhmwalder wrote:
>> As discussed in [0], this is the DRBD 9 rework series, for
>> for-7.x/drbd and linux-next, and later the block tree.
>>
>> The in-tree driver is DRBD 8.4. Development has continued out of tree
>> as DRBD 9 [1] for more than ten years, and the two have diverged a long
>> way. This series brings the in-tree driver up to DRBD 9: multi-peer
>> replication, a transport abstraction with a TCP transport, the new
>> state machine and meta-data format, and an optional DRBD 8.4
>> compatibility layer. The patches are grouped by topic. Some of them are
>> large, because they replace most of a file.
>>
>> [...]
>
>Applied, thanks!
>

Thanks Jens!

Just to make sure we're on the same page on how to proceed: can I infer
from the naming scheme (for-7.5/drbd) that you plan to include this in
the 7.5 merge window? Originally, I think the plan was to only let these
patches sit in -next for a while so they could get some exposure, but
I'm obviously also fine with it landing in 7.5 ;)

Second question that ties into the first point: do you want fixes as 
follow-up patches with Fixes: tags for the above, or should I continue 
to send respins (v6+) if any findings show up?

Thanks,
Christoph
