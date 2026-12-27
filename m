Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798379007;
	b=zsmLJazZt5vY0Wx0PSEwr9wiDwxv/K1QICo4gtYBprEd+hCxVzc6DBJmYnSpYwlQrsh5
	 8o60zauvD+dcKDQGk1b/VtCoidvHM419dyzSl3DBkGZGuubJ5MhPub+Tbgg1bBJEGIWxp
	 rI5ufc8TPBFEhXa8c3nqPfaEsz7z+n6WquBGXoa/ZDgt2ua0vwIqEcOd/dOo/lqErUW1N
	 ueMUucSZOnAdBXAWf/3Kz9OsXUuE2TsureegZnQT+mFOCHX2EdBSBsc2uRpzHXy6R7tHl
	 REIlyQMEd4eG5HrGCn+Uv87CEplLSBbL++kb1eL0eevJR820FsOSbWXyYaELKfAaEdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=4jd+ocF+bSkZPrtqaRaxTVrrQ3u/uugZ67YzZ/Z75/A=;
	b=SpPOozthG/nh1n/EBbonbh5jx8esVJguZ6/if57y/h0paVEVhTrHyyZfxNBQ+4v8Zjcb
	 Y7jc+t5/b2fbqFNNhKhCfWHrmO2tLR+QpnIEHgJF6kbgrHc6UzEslCKdr4G2LBB1eGI5F
	 l6/qOcoye8N/pTaek1g8uW55OsH4yhvloao6FrLUDzaIm/po0iJhxTshMDaAQzyTrT7g+
	 Xzrkud8plsp6WTfkC/DDe2FlW8EsiTlBpuKTLVs6zldEy6zALe1HK6bE0IkQfs8bPSsY9
	 aH3qK2l54jzkgsT17jj9POi2AyW++/atI+4s3KHPW4QXJ81zGXNh4qs61ZwbUaU97/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="Ufzo/X0i";
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C52606A31A
	for <linux-block@vger.kernel.org>; Sun, 27 Dec 2026 13:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Ufzo/X0i
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jy0zf5lbtzlfl5k;
	Sun, 27 Dec 2026 13:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1798379004; x=1800971005; bh=4jd+ocF+bSkZPrtqaRaxTVrr
	Q3u/uugZ67YzZ/Z75/A=; b=Ufzo/X0ik/ckTS8V78g8/CgzZNW5ktpHt7MKpVqo
	HXGm0qJ1r4atTrILzV2UydEQ3FF8haOzikhbwJDE6/wqFKuYctoKSfECb1haUKfZ
	ElnhNm6ynVvKv5uIwYrUjvQXulHkhCeYDxpllNNspM+pMSpUL23m9vOeWItdi0pB
	ok2pZXj2Aza3vXM2VLAs3AFe8Vg0DY9CzsXYIMOWoZRKMYyDr+kiOnwFZRCsjrml
	mUs/DhBii1DCPEC4VlcGX7vqQNn/8SQlgnHmXurrLRc0wE0JnN3OYmU6LwzZm+0L
	HlKFur0dyJh1KFfFBPBclyl5+E39iKfFEGCSuuVlVzajug==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id SE5OUy2chWXc; Sun, 27 Dec 2026 13:43:24 +0000 (UTC)
Received: from [192.168.51.14] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jy0zc3Vtyzlfl5h;
	Sun, 27 Dec 2026 13:43:24 +0000 (UTC)
Message-ID: <0ff3319b-25e1-47e6-8eb0-d4c85a52919e@acm.org>
Date: Sun, 27 Dec 2026 05:43:23 -0800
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
To: Wahid Khan <wahidzk0091@gmail.com>, josef@bacik.io
Cc: axboe@kernel.dk, linux-block@vger.kernel.org, edumazet@kernel.org,
 syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com,
 syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com,
 syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
References: <cover.1794865298.git.bvanassche@acm.org>
 <1797494506.0dfd8ce16162@bacik.io>
 <20261227132025.1634717-1-wahidzk0091@gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261227132025.1634717-1-wahidzk0091@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/27/26 5:20 AM, Wahid Khan wrote:
> I also measured performance, with the series as posted and with the three
> changes Josef listed (WQ_PERCPU, a second list for writes, MSG_MORE).

Thank you for the very interesting email! Did Josef suggest these
changes by email? I may have missed his email.

> Could the next version carry:
> 
>    Reported-by: syzbot+95c9d8eea222a3da64f8@syzkaller.appspotmail.com
>    Closes: https://syzkaller.appspot.com/bug?extid=95c9d8eea222a3da64f8
>    Reported-by: syzbot+9b95ff76ab8e05e53422@syzkaller.appspotmail.com
>    Closes: https://syzkaller.appspot.com/bug?extid=9b95ff76ab8e05e53422
>    Reported-by: syzbot+d89dddba22e48805d194@syzkaller.appspotmail.com
>    Closes: https://syzkaller.appspot.com/bug?extid=d89dddba22e48805d194
> 
> Tested-by: Wahid Khan <wahidzk0091@gmail.com>
Do the above tags apply to a modified version of the patches I posted?
If so, it would help if you could share these changes.

Thanks,

Bart.
