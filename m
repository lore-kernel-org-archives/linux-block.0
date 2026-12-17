Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516869;
	b=i7tc6FhjTrCsvbib/Mp1n4m9q1cz8JyNVUeR720t/FR46sK/3BccYNLxpbTnwDscqVaD
	 yTaW+iIzL6zZvJ5WI+YkBNNAGNNm1+eQG/d01shLYpuaGyd3J77pZvGvVw/FHd9oIpqPT
	 tK43lCww1MqfG4ib38/AET7xDyOptZfeUXXA5dZWI8pAVN+BgydIEYSr5PlVGrtEhq/sc
	 7YDjlorECoCQgyVnMdgQun3NcRoyk6kxb7k0EeBr31M3W4mpYvKKTUXlYVsSah7engUgh
	 sIEYuuSylz5oPmF/c+UtraM9hWNbxZG7PxD8G8V2zrUOwKo6WR2sCZk7eJoUrBY1JQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ruLd38Bvb9/wH5jD2jT4ANbK47uGQXUjm1AvypoAzL8=;
	b=BSr6SmniPYcWmWYQSfG2PJIv3B51cmXlNwNFCvtd1WLCwI3dcpDKpk5LYqnIcXLSV9ys
	 hG20mD513FLEMBdpNaFaOzZcUJquvfQ0k1jo2LCh7y+cJnotzkK4Q5ZM7nOqnGXQIF5ZV
	 +YcnzTXj0RxkyMsWwm/qJ3BHbL6PvDsAs/vm1ANtYfYnjJCHOQ61uOZUZLzr6AmqEEb7x
	 vZr024BXqhZE3twfsfEogguzxlebr3KggpQ/dZjYAwLOvJ7X0uzrDXgBo1IqUni/HTtIG
	 epPfriFph6P3b1+gAMosPmHSbTcrD9gD5aQMTWVjlhciRPY1+HPtLI7IVT08Aai0o9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ncqQFUHj;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9476606A31D;
	Thu, 17 Dec 2026 14:14:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=ncqQFUHj
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jqt840k0Tz1XLkxh;
	Thu, 17 Dec 2026 14:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1797516863; x=1800108864; bh=ruLd38Bvb9/wH5jD2jT4ANbK
	47uGQXUjm1AvypoAzL8=; b=ncqQFUHji0HTR4Ggupr2jniLPp+g8cRCG4mLgdyU
	ObpuFJebPAZOzyZsiGtqjrzs6FVY9IgXUWSNdM+AhkuEftMBCygetxABMX1Wf1Oh
	Z5MY4JUb+hc+MK6S51oqOb2u3GgqjO8g3TgLRvE/PJSvI/eOK60i9TaRVXiVJEd2
	/ZB0SGFAD7CQHsHiCEsG8EmM+7Q/GwhNLOtGMhM9vwGT7DGXNLQLHHBmEODD7vwk
	gN+esZyC7qIDgDKe0CxO2GPSxOlRLWO9os68OvCCj3Gkw/XR1N13E7lUsX953MS2
	fsWLGfQkxjRdfbrtDdifIFf3izCeKGjE23k5c3/E/QPujQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id B97nwREHBP30; Thu, 17 Dec 2026 14:14:23 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jqt7y2jvKz1XM6JF;
	Thu, 17 Dec 2026 14:14:22 +0000 (UTC)
Message-ID: <5190e2df-16f3-41a5-91b6-4bff54ab3006@acm.org>
Date: Thu, 17 Dec 2026 06:14:21 -0800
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
Subject: Re: [syzbot] [nbd?] possible deadlock in hugetlb_vma_lock_read (3)
To: Brahmajit Das <bdas@suse.de>, Josef Bacik <josef@bacik.io>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 syzbot+31ecad7f62245b251cc1@syzkaller.appspotmail.com,
 Jens Axboe <axboe@kernel.dk>, akpm@linux-foundation.org, david@kernel.org,
 edumazet@google.com, jannh@google.com, kartikey406@gmail.com,
 liam@infradead.org, pfalcato@suse.de, shakeel.butt@linux.dev,
 surenb@google.com, vbabka@kernel.org, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, nbd@other.debian.org,
 syzkaller-bugs@googlegroups.com
References: <6b2160e3.7c4039fe.7e963.0177.GAE@google.com>
 <ayFielH3MWeSmOK1@gremlin> <1797350932.b611530326074063@bacik.io>
 <ayOPAJ39rhKzLKoj@suse.de>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <ayOPAJ39rhKzLKoj@suse.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 12/16/26 11:29 PM, Brahmajit Das wrote:
> I'm clearly not experienced enough to fix it properly and taking AI
> is taking far too long and at the moment generating wrong results.

New contributors are welcome and using an LLM to preparing kernel
patches is acceptable. When using an LLM please follow the applicable
kernel policies. From
https://cdn.kernel.org/doc/html/latest/process/generated-content.html:

When making a contribution, be transparent about the origin of content
in cover letters and changelogs. [ ... ] As with the output of any
tooling, the result may be incorrect or inappropriate. You are expected
to understand and to be able to defend everything you submit. If you are
unable to do so, then do not submit the resulting changes.

Thanks,

Bart.
