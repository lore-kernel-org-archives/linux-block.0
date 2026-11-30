Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065816;
	b=zA+fQG691ODj/Tv+u4eKMOJtbHMsQeOpyO66ZSqqJp4E3dxJmYJhoQat3RtMGdhopJZk
	 aeU8IYRwRM31DtEVnHSturUvhUULJXXkjxVqpVvIUU7az7Ovw1BkY3HfboG8+ZUFmMLBQ
	 YBLuoWskEmc1oS1ND4D480oEx9m+IgtGUQMO87KEtK93FNFQvWxD3H3SE8oE+of6e1mS5
	 Ykt2dySG0zpZa8WdV2AXdZG8BaWwobeydD0smR/WJ98mGV/ld0FWLCPDBp/9wrUhaqHEq
	 UI1c1H6ydc3FNr7ZV6x36xjpdZFvqMdXvXe4civ2kFgDqLp3hkkqafgwz0CdaM7vnvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=/rhh56Z4EeiLwHzGEzOP6InIvG4JFIva9P/ep1lQglU=;
	b=JOLX3HKR5FpH8ICvmDdUC+SSJhtvoSmxJ01nkiViC8CvSW8dMdSPFAd0MHvy7y1L1bBn
	 v+vosAUauq7tWznP6HSNXhbx+vo347VBJiuQ/SSCuArSQg8HgCuNaAD/tB5xCwoN9MJs3
	 HjTpErRKgjcqp8jNy8oBiRRvkISEXoSuvNfUQH1UB84JVGbhsPG9zCT5HULTTEU95b4E8
	 1Li4/IqYkJ1L1qz9NmLEplHCdZs1gR5zAB2edoFNrfoaUwhUMv6GaFAw0f97TR5BKKy0l
	 7qC6pPSlk74yZuu6NyPFYSL0Ojj4YM2fWp7bwySL3pzka5Zk3FsMFLdfyBJPKYKSIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=j5A34qkZ;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B0FC606A31C
	for <linux-block@vger.kernel.org>; Mon, 30 Nov 2026 19:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B0FC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=j5A34qkZ
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jdYWC681CzlfvqR;
	Mon, 30 Nov 2026 19:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796065814; x=1798657815; bh=/rhh56Z4EeiLwHzGEzOP6InI
	vG4JFIva9P/ep1lQglU=; b=j5A34qkZY020kuDU22oos1kBZZfn31zF7R8BAhdW
	11E/maswLa4EINGjf4lg+Z8XzK4TXoXoER22v93+mrWVUikzbvN5xKMr0IdZIhNn
	XVhvbFceCFjwwDqpFUs2dMj2RdeHCsVIEKTBmR7An01v0nbLWleBKUPmeovylr8q
	N/T1dQn2fVwSHpz1qc0p9HbcwTgcTdPxRvcbu5JX7M63ggNR6WUygBya/1E6ubec
	OWp677eCS6m4JtuiV2kC9eFYyrvFTzuhxqMgjXsYlhngShoNT7kEKZTVcZobKeeZ
	sKUodAGdDnSrQ30OJC9l8AWoHwfPOfO86aPRn29zhjPhZg==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id G6IlPmBL4q2A; Mon, 30 Nov 2026 19:10:14 +0000 (UTC)
Received: from [IPV6:2401:fa00:80d:9:c95c:25b6:54fe:a8bb] (unknown [104.133.214.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jdYWB1sdjzlfvqJ;
	Mon, 30 Nov 2026 19:10:14 +0000 (UTC)
Message-ID: <c509b89e-125c-4968-9057-53e1f30a6558@acm.org>
Date: Mon, 30 Nov 2026 11:10:13 -0800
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
Subject: Re: [PATCH v4 2/2] block: free remaining zone write plugs directly on
 disk release
To: Qiliang Yuan <qiliang.yuan@linux.dev>, Damien Le Moal
 <dlemoal@kernel.org>, Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org
References: <20261126-feat-blk-zoned-rcu-barrier-v4-0-a4ab1d2162e0@linux.dev>
 <20261126-feat-blk-zoned-rcu-barrier-v4-2-a4ab1d2162e0@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261126-feat-blk-zoned-rcu-barrier-v4-2-a4ab1d2162e0@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 7:43 PM, Qiliang Yuan wrote:
> disk_destroy_zone_wplugs_hash_table() runs from disk_release() and frees
> the zone write plugs still in the hash table by marking them dead, which
> drops their last reference and queues them for RCU freeing. Nothing can
> look up a plug at that point: the function already walks the hash table
> without zone_wplugs_hash_lock and frees the table itself with kfree().
Reviewed-by: Bart Van Assche <bvanassche@acm.org>

