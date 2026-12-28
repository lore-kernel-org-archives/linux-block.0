Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486808;
	b=ODqUzYBqoW66rTunvV5KKtKeifPKlvtSphRozPYY+5YWhY3v4N/LMcwptDt07fOrfTCd
	 y8V9Y49cWq+k1GPyj5dH62kDj4lDj9JaIolPXPifBS4SU3AdWQNBFugm36FUR+JbRRWB+
	 1aumRAQ8AEH2GrzfO3z6I8Q3EHbGWYns6gxNAuHw9iqTpXybJbUFVrqeMlLL0ZG952cFR
	 VqQu8KtAOb4KZPsXjHD3Pqf2Hgkp3dUhx6W0XjhTHP3ywhe/2CCD4COlxQa1M/7q/cJVK
	 e0WBlhrotT+bXF9GKI74ndHAyj3OFqtnI5ERMFBXIb4W5A2jP7l2b3hTAuZn0HGWniw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=a8rfd6NPaS0wPAGG3TQRPvKWl4dFousCDQ1quuwq2vc=;
	b=oEAhzJfrIE4puWa+XbdB84m7sdwMRg+1nh+WLZWRVSlHRaC3EWokezTRskX/Hxyr3+oW
	 Coe81EcS2GwL93O82G4l47IIRGS2GMwRXyFuI05oaF8Al/GnUEFzcl75HJUChgI4t/gLx
	 Lxz8/GwRcULQCH+yxWQ24sXdukqFep00fOX39Is8/u9jY/SRvyA9YHX0iPCuIPVAZ2PtN
	 7MNaaLXmnhnE/u7Rx2A2o8L/KcklhFgu60XACYFB1ZxFGswW9Khvk2AYUdztrwtQ+378+
	 CuXeceneypnXN/WTqyWA1h12VTytQo2hRzQ/FwokHI80WzLHrq8MvSsEHcedw/6jNEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=imQ7hngm;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3361606A684
	for <linux-block@vger.kernel.org>; Mon, 28 Dec 2026 19:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3361606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=imQ7hngm
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jymrd5klCz1XM30w;
	Mon, 28 Dec 2026 19:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798486799; x=1801078800; bh=a8rfd6NPaS0wPAGG3TQRPvKW
	l4dFousCDQ1quuwq2vc=; b=imQ7hngmH5C8DMT9Fj2ogVNsLXDM7Hb1ddfaqf+U
	BjWEmolQgxophqG3tXdKn4TEwTw/361lzqwQK4UiioywnydXTgaoLTotPYyy/uan
	MdtbUtgBWY0ewxmVFlWfAvocX1vmoCS+adv3mSCsl6qKUV21hrpkkA8EnIzC2znF
	lXlVOYrhNRT6q9QT02aXkJosHpMcBXH+Y31kO9u7yuGrAnUvQw8hAyKbcDPN18cC
	p4Y/Pk4GGLhbthj/oDdaI/xoMX86IjzzJ1QlAxzta4wfBw86aKmlagZkQeYafgeJ
	0785qoiS529YW30siNmlqdXbcUNWhFn/wvgXgIPGOXS8CQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id am6dN88XQ3pf; Mon, 28 Dec 2026 19:39:59 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jymrb3H50z1XM30r;
	Mon, 28 Dec 2026 19:39:59 +0000 (UTC)
Message-ID: <b14bbfa8-f391-406c-a835-ccaea4f4d0f1@acm.org>
Date: Mon, 28 Dec 2026 11:39:58 -0800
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
Subject: Re: [PATCH 0/8] nbd: Defer request transmission to a workqueue
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: josef@bacik.io, axboe@kernel.dk, linux-block@vger.kernel.org,
 edumazet@kernel.org, syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com,
 syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com,
 syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
References: <cover.1794865298.git.bvanassche@acm.org>
 <1797494506.0dfd8ce16162@bacik.io>
 <20261227132025.1634717-1-wahidzk0091@gmail.com>
 <0ff3319b-25e1-47e6-8eb0-d4c85a52919e@acm.org>
 <20261227161126.1780114-1-wahidzk0091@gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261227161126.1780114-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/27/26 8:11 AM, Wahid Khan wrote:
> On 12/27/26 5:43 AM, Bart Van Assche wrote:
>> Thank you for the very interesting email! Did Josef suggest these
>> changes by email? I may have missed his email.
> 
> Yes, on 17 December, as a reply to your mail in this thread:
> 
> https://lore.kernel.org/linux-block/1797494506.0dfd8ce16162@bacik.io/

Thanks! That email was missing from my mailbox. I downloaded it from the
above link. I plan to post a new version of my nbd patch series soon.

Bart.

