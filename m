Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914910;
	b=fyOT5PWSM8hF9hxb+ZrztBVG+Ct0Ok4g0V3l5goPt27qx2KBUU0AsCqAYjRA0UJwYnvi
	 VMCecDfk1bR0GXADX+KGCQ0Gpx3Hh9iCHzmIIBF1Z7X+BSvV0kvmhLH2XyACsN277uKZb
	 fAVnW+TGnatUn0YTJhxToVwu0a62aE24DK4b2FTnOXEiMJsNZ4vHeVYCNCe/Ig4NU6aMW
	 Xe1BjJevQOVFRiGYLpBcYfG7l5ce0/sJYNMMcn6GBLhujInPYnz3/4xbwGC1DEJYd8u+T
	 Sbhha1VUsRD7nA4UUOqQWuhb9j9fqEAe2kqf9NM9sB9XtuE2BXoiFtOmiqHJ+USWmXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 To:Cc:Subject:From:X-Mailer:References:In-Reply-To;
	bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
	b=MJXP2kNStEcwuldqeKOZ9SZrKp67p4uxSI9AKtNLuihKxluSTKcOPQgc3yoQ9HL1sMbG
	 /AR+z3XaDPYwNuc0UnqRPAMy57aObqe28Tz41nHry4+RIgKHOrljW1yxt+vl0POl/jf1Z
	 KXExxHC9Z1doj63KfB/aQSKPKFYK15d7XXE8bcSd0OFTQ20A+dG8iM/obwT98jXDbUaw6
	 FrNpYV283hxVt/9gqtIUBZvK/URgsEZ09h/HyM/sl2Ck8PhdCQqlILrOJMQupXYTQcMXs
	 9twYiy6DGagK9Q3ejdk0CcVeDNyRIEfEZYPcsEgwWhcCrt9rfkvm2OrlSRyhiaP4g8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="o3/6E0ll";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B2D606A334
	for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 15:01:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6B2D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=o3/6E0ll
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1516658f8f.2
        for <linux-block@vger.kernel.org>; Thu, 10 Dec 2026 07:01:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796914907; x=1797519707; darn=vger.kernel.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
        b=o3/6E0llIYaN4ObJHKPj/lJ8ERgof19H6t9tizCem6X+SmIBvmrtl61hhin2RFEyZA
         WH7XxoIj3tK/eu+J17rI3ypcEXFYMG7OYyIyOC6uUeCxDgqfll0KVMSVHqbQ94YHx2WL
         WAGeOwhp7UzGaeOOj3vnjlHnWtU4ujE1Myrt2yul98FifLgIr/uCchBROdJaUSXUUh/Q
         QAe8Pw6Zni7f7xrvMLgHpiqB9DFlVoZwIOMpT8xAMBffjn4T1Q51Af1VLLgNIc9ftx6E
         l9YdBfKbJjSsJBaF9wWA4xCTMUwWzQBXPaoIOs8yoRLjJmV5q//tcC6ov4qkdMfi7qpl
         gbbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914907; x=1797519707;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z88tT/e7KHAxRtPjYfl6k30rUF1iHOWW9xww2lwz6Bw=;
        b=2b7r9IDclh5AHaAJWyQWIckiLvTm3B8lH5x/XuHkauYpHuaR4pElBaSesZWJWEu77C
         +y4+4Om3XrL2qrTkc/foVZV6r9rsVLbbQbzLAHjB4eLGoMWbVF51Z2WfAHYxiaB0EuAq
         vIcGbmzR6sdzWxX5Ulz+YQ8CTQAwXajyg6o2M69oli7MlhQX8on5tK4aK68kWo3i3w/m
         mrEXbRw6WVBVvzNjOxRqdEuC7XBqHh8403z30x+TVQ9Q8BFEc8k1BEpDLndPS877dlcV
         bbWEd4Jc6VXR6zHaZHV1NrmkY70D20w40b3QdAvze+2vU/qByrYrVSs+OxRhq3Mz4WEp
         LZpQ==
X-Forwarded-Encrypted: i=1; AL+hErERXMkRSShID/NTcFQEvLTnoF2AH3suJLuxHk0zbtSEVYUWXujpMqFqxi6lbQzDu4E9D6JlxUBVGQfrUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFlzVkwtOU3OoIUVycpcgMEKfuxmmqJb9Jb/to0iTieuoQaUJPm
	LgNEB4QvV7EWoPFwQ73TsFyHDA3GHWteI/vwIcDc2G42WyzMkyUTxU271DYct0KS65g=
X-Gm-Gg: AZFdTZf+nx0AiRgWd5GkhEiosrlrLcopE9MjjZP4KixB7ApI0SSSpNU88bwAHPTqK5g
	yVZ1F/FCfncBbzT3LkzB/7fxAB9leGWVxhCf8eqQYq0imfNr+Xi2oFODau04b0v918bpTooOu2N
	7eszkDrcKBr6IzlpGeAcBLdpPNlhVrKoLaEte9se44mONIF8gpjyLHfx56r25x5jIGl9fU7Ht8F
	/Fdb+EOuEvHQhbyz0PxOs4SfGf67XyC5MAHNFEsxjNrCzNs1qnOAcNM4EuWnbJROejpjL77GPFQ
	r9ZEir7aqd9pSDE613kfmy019s8FLmHFJ2uFsY6fcjCI5guQ5sikQL3QlJziyBVWsfAB3df8DYH
	3lJjt0CH8c+tkORMI5VqrietbBU9OPICLcRlta8ybAjTQmztEeY/YHmahe7DX353/+mgl0q6iB3
	mpEY6XLpFmutooL35HWQc1uS3i3lxQA86nXVlkCuI4nwWyTBqOtv1Jozm9ZpBueVAe5FN0Zd5iK
	eXDi5lw/lstYSrpXZl+lCq0vDJ5tqL6I41k/nPmlj1ARymrXdnL+xtxAA9gvQ66a9gE9ZsAQInG
	EVP4VYJdCzbPclIpm16oxPAYXdxyr85+LrkNJb07gIn7IUfluU4O1xnE5Jns0YVgBRgJ0N5+
X-Received: by 2002:a05:6000:4517:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4e04d625286mr8453060f8f.48.1796914907056;
        Thu, 10 Dec 2026 07:01:47 -0800 (PST)
Received: from localhost (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5d60sm14620656f8f.16.2026.12.10.07.01.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:01:46 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 16:01:44 +0100
Message-Id: <DNH56771HJG4.YXR5FS827LTF@linbit.com>
To: "Weiming Shi" <bestswngs@gmail.com>, "Philipp Reisner"
 <philipp.reisner@linbit.com>, "Lars Ellenberg" <lars.ellenberg@linbit.com>,
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>,
 "Jens Axboe" <axboe@kernel.dk>
Cc: <drbd-dev@lists.linbit.com>, <linux-block@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <co+4618907cccdeffa@bugs.sh>, "Xiang Mei"
 <xmei5@asu.edu>, <stable@vger.kernel.org>
Subject: Re: [PATCH] drbd: keep discarded packet size unsigned
From: =?utf-8?q?Christoph_B=C3=B6hmwalder?=
 <christoph.boehmwalder@linbit.com>
X-Mailer: aerc 0.22.0
References: <20260927142033.297349-2-bestswngs@gmail.com>
In-Reply-To: <20260927142033.297349-2-bestswngs@gmail.com>

On Sun Sep 27, 2026 at 4:20 PM CEST, Weiming Shi wrote:
> Packet lengths are decoded into an unsigned int, but
> ignore_remaining_packet() stores pi->size in an int.  Values above
> INT_MAX therefore become negative; min_t(int, ...) preserves the negative
> value and drbd_recv() converts it to size_t, allowing the receive to
> overrun the 4 KiB rbuf.
>
> Keep the remaining size unsigned and clamp it as an unsigned value so tha=
t
> each receive is bounded by DRBD_SOCKET_BUFFER_SIZE.
>
> A KASAN reproducer reported:
>
>   BUG: KASAN: slab-out-of-bounds in _copy_to_iter
>   Write of size 32672 at addr ffff888027129000 by task drbd_r_r0/5002
>   Call Trace:
>    _copy_to_iter lib/iov_iter.c:197
>    simple_copy_to_iter net/core/datagram.c:521
>    __skb_datagram_iter net/core/datagram.c:435
>    skb_copy_datagram_iter net/core/datagram.c:537
>    tcp_recvmsg_locked net/ipv4/tcp.c:2846
>    tcp_recvmsg net/ipv4/tcp.c:2949
>    inet_recvmsg net/ipv4/af_inet.c:896
>    sock_recvmsg net/socket.c:1159
>    drbd_recv_short drivers/block/drbd/drbd_receiver.c:322
>    drbd_recv drivers/block/drbd/drbd_receiver.c:331
>    config_unknown_volume drivers/block/drbd/drbd_receiver.c:3624
>    receive_SyncParam drivers/block/drbd/drbd_receiver.c:3671
>    drbd_receiver drivers/block/drbd/drbd_receiver.c:5366
>
> Fixes: 4a76b1612f35 ("drbd: Map from (connection, volume number) to devic=
e in the receive handlers")
> Cc: stable@vger.kernel.org
> Reported-by: <co+4618907cccdeffa@bugs.sh>
> Assisted-by: LLM
> Signed-off-by: Weiming Shi <bestswngs@gmail.com>
> ---

Looks correct, thanks.

Reviewed-by: Christoph B=C3=B6hmwalder <christoph.boehmwalder@linbit.com>

Thanks,
Christoph
