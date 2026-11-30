Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065779;
	b=p2bUBXHUTE+s4QaZz2e31ss6cL+P5v/3BcNKXqe8RLn2T0eG+DIn5ZpcWkhzoHi6QgAE
	 n/4LKzFfmNcXEsiXcjJDs/h3eUWb4lReJrYfzzKxZ9lxuEII8TAnBeUqD4v5F2iz4OuJS
	 AWz/LeU8jE1RNCfnikriCLEyzTDQS3APIezO9OHrGhLplNCx1YwhHkm+WYxhtfTkipxWG
	 r1SFSsg+SfJFEMbqf5X4OWcFZXWqS01X3r4N5W4aXCiLJe4DYh6nt/L6qxyOzN2Op80Gs
	 Jw+PXJ+NwLq35zdrtaEAaXrk6aRxkxmmci6Q84sxtuj2jnquHVbc12EqA//K3Kc+rwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=D5zW1yjaBooDlkiGmX0C+Wd4UysrPqKqkFCPzdRxbTU=;
	b=v4IHQxufWdGbRmLQ2HPNz//1rAwW1zzM+4aEEUGpXQPV539e2Qypk9IJ1LB9ptHV/68Y
	 dGjHNbJVVTDstkRvn/R8J5TphejtnyCgCoLrf94Sd/ZiKZOz/Uw8Dtb9c7psbYJZz1XDf
	 5MnUKCB/HNE3imXBLZ4JFY1UTCMyD55hV6+I5QXepK3BkpAqiwrc3hG6wMQxhYaQCVXDX
	 KRZgoWgW8KmAv5LJ9AIidLw5+uiczR4BJrtEsT85ZmGRkNzTOhAhFTeRTbLhI8IRnX9LT
	 vJPcWT9si+OzHqxzDzTHFVPG93NI2SYRce5gEB6JWrEOQxBHFcpUZoG/iQrXVn0MXtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=txIWFVIN;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFC57606A320
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 19:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFC57606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=txIWFVIN
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jdYVV1NxvzlfvqR;
	Mon, 30 Nov 2026 19:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796065776; x=1798657777; bh=D5zW1yjaBooDlkiGmX0C+Wd4
	UysrPqKqkFCPzdRxbTU=; b=txIWFVINAUEHsIJDMmCyFTe9AS4piI5KvX3IJoou
	WyEeYADlPFyVxUqAGQ4hhdNiCWPCdEMVCZkBgRspyD5xWRSOWFPgmMPckWq+HtxY
	Em6rqOmARsQCeaPz5s+lKd2PQT6BjQzFoYpTEWlMkQ31Jt9y9wqIqQCZgvzb+xvI
	ZmnVsibWf4934pHnP6iM8vhhHPrPW1sd5aVPcy7oPdDaZ62mtsQDFjnvBGCIsAf/
	3PbhfT1GOlcTRauhY8Jh3mSAAj88ex8CwQYEZZ3FJusnVubO6DrJaUwvduY0L9pG
	PG40gArDGQByEnAmM7rrIMfvUDFMiWjfHfI+8sIq40PoBA==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id kdgeEz4_UcYQ; Mon, 30 Nov 2026 19:09:36 +0000 (UTC)
Received: from [IPV6:2401:fa00:80d:9:c95c:25b6:54fe:a8bb] (unknown [104.133.214.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jdYVS3jcszlfvqJ;
	Mon, 30 Nov 2026 19:09:36 +0000 (UTC)
Message-ID: <a8aa910d-8612-4881-aa72-8ccdb62525f5@acm.org>
Date: Mon, 30 Nov 2026 11:09:35 -0800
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
Subject: Re: [PATCH v4 1/2] block: don't wait for all RCU callbacks when
 freeing zone write plugs
To: Qiliang Yuan <qiliang.yuan@linux.dev>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
References: <20261126-feat-blk-zoned-rcu-barrier-v4-0-a4ab1d2162e0@linux.dev>
 <20261126-feat-blk-zoned-rcu-barrier-v4-1-a4ab1d2162e0@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261126-feat-blk-zoned-rcu-barrier-v4-1-a4ab1d2162e0@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 7:43 PM, Qiliang Yuan wrote:
> Zone write plugs are allocated from a per-disk mempool and freed with
> call_rcu(). Before destroying the mempool, which happens every time a
> zoned disk is released, disk_destroy_zone_wplugs_hash_table() calls
> rcu_barrier() so that no zone write plug is still waiting to be returned
> to it.
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

