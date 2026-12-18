Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607268;
	b=EqEhJ5i2Jw9zt/lp8NpF5xkN+g+zEnHsmcsZJhDJL7G09KE7eBz1ilL2k7SaIzoqJofk
	 yQXlnN1I7wGq2cypgIGVITY+Wd2d/4uMYPNzu42IItb2lid+zhvJGyfGYr9Ed7uMJt0+6
	 iej6SmtuObktjGQX81VGGRTCbnwfWtAta4smHJ6ac//Hp3DRXLIZ+0QCHu2MmXVzhqlCC
	 +uKLKBXD752G3K2964U84k1DeNWj3KoTNaSdRoozf5BP00sSfA/wETJIAr4yk9Im0snqY
	 ZROeHP+2LrE8usEqKU4/Dsuae37BgRMJLPxGPA3yCcWF8MGlgPT0QsnwPitmb7+/wCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607268;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Drqu+3Vncf9XqLrAd1Z1/kJJgauFnmzjXXSFVTpm67k=;
	b=MgNVUa0LyOF4RKpqgMIXM3cz3+0VWD0NXBXeJIgLfcSUmyz+VyV6uGPuTDTIwFvoL+VD
	 WTSy+eEbyUKgiam/iID9I/WcY2djJqrSdBpWWuSTs+tBtrxrATKwu0PCwI1jObK6yuAA4
	 fqc4y0f8+uermBC994SpilPG0ev1K8jnx5LwgHwd1I6moc8ElpmOJeENAC9rgGIPZyZzd
	 if2ie7+XdyOBSSuDxfoVNVEhZxuAJUVjS+2ctLNcKVqBqxv7x2Ey8LJrYFoLRSTpjC/dQ
	 aDGS7F9/+S+LC6mhHhioAmVmFVoYmEhdOZTLkbP+6byErG93f9nwZSW4wB6+i0mELVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=J2CWZJXa;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D1D3606A6B5;
	Fri, 18 Dec 2026 15:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D1D3606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=J2CWZJXa
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jrWZS4vTTzlfhPt;
	Fri, 18 Dec 2026 15:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797607262; x=1800199263; bh=Drqu+3Vncf9XqLrAd1Z1/kJJ
	gauFnmzjXXSFVTpm67k=; b=J2CWZJXa1vHF6Mqu5Znoz/alRAaAKKRkHGZf+oGp
	rDHIUFbQSC0+CPW7zBhHzpgmFwRHV2VD8lUjCzTU/KAz+dd0LUCxoI8d7TBNx/LE
	yxTLkb7sL9dWJ9JkX4MXruYTqo/0pxHf7Af66Kf47fftQhHEm5Ye/A3rVzXtkIfg
	+gB17lZRwexPRmxt0sKtNVNxVEy7wopqYGKr2JJAbNp/BYc1Ig+xRy29Egr1T3Cq
	JyjtyQ/plM5FkfkuW6zYadGLSzGGl5MltulVGZ/ysOO0YbO6NDh13KK6fWTPiYhM
	a5aYdDRQFhRqSbH6ydXYdZWXDOakm6SW2Drg/hve1suw3g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id AdLewtXu25kf; Fri, 18 Dec 2026 15:21:02 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jrWZP42JGzlfpMf;
	Fri, 18 Dec 2026 15:21:01 +0000 (UTC)
Message-ID: <964d3499-8657-4a7c-a7f5-f6e7abab8ae3@acm.org>
Date: Fri, 18 Dec 2026 07:20:58 -0800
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
Subject: Re: [PATCH v2] block: don't take i_rwsem in blkdev_llseek()
To: =?UTF-8?B?RnLDqWTDqXJpYyBOYXNz?= <frederic.nass@clyso.com>,
 Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>,
 "Darrick J. Wong" <djwong@kernel.org>, Christoph Hellwig <hch@lst.de>,
 Luis Chamberlain <mcgrof@kernel.org>, Tal Zussman <tz2294@columbia.edu>,
 Ng Tian Xun <luckilystar08@gmail.com>, =?UTF-8?Q?Th=C3=A9ophile_Bastian?=
 <contact@tobast.fr>, Ilya Dryomov <idryomov@gmail.com>,
 ceph-devel@vger.kernel.org, regressions@lists.linux.dev,
 stable@vger.kernel.org
References: <20261218150519.74965-1-frederic.nass@clyso.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261218150519.74965-1-frederic.nass@clyso.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 04:05:19PM +0100, Fr=C3=A9d=C3=A9ric Nass wrote:
 > Link:=20
https://lore.kernel.org/linux-block/CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8=
cecNbDGjeBCmmQ@mail.gmail.com/

According to Documentation/process/handling-regressions.rst, Closes:
is preferred over Link: for a regression report that the patch resolves
completely (though regzbot currently treats both equivalently).

The code change itself looks good to me, hence:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
