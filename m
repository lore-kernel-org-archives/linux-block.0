Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744312;
	b=mHaOcsaa8UOdFdYY9OX2wzaDie73AQmwzD+0cHn02lbgtVSkX6s3AjtVWkeBeYM8Gkjj
	 565kBffXX7R7bDZjbI7zh2J0dCOCATXpSNTqUReSSEE5SgBoCfQzczI2vie1Snp57H42u
	 7Ih+VRpfEkeSWOqjLnfQTtLC7g+HNcRDvOILd1NwPASFYGrXYMRMACMrByvjUu6YXuJjx
	 aD8y6ofPPVPqaTXrClk+g+p+7QxHbzOdrV7wTOYrnwd2RyltHTBUsDOGxAm0E0X7SCtz1
	 kg3A09I3Gg1LxamxAPPmdHAfL+Mn/MpEXL3cjU0O1GhpV6wI3z6W2/995eiFUl2mi7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Jrqo7SioNOK0DHLYvkZtc6wP9BTWGjOwoub+wqAknMs=;
	b=ZyNxynh/x7AjD0qldbJbHb3GmJZbS7guR9alweJYU7nKGpuBNlWzEcKGqPCc/H/4wZfY
	 E8MtrarTTmFif+AT6YEjC9CoACPjZgUS5Iv6AyfLoHua0pgx1fnCIRmxh9s0Z4Xk1Q6g2
	 ONyacdJsFHLZFWqsJS616H2jhxFB/ZbDt2x4gA8AwVYJnU/CxpQzdmUxN0SUWKjii4Y9E
	 Hl/rYAtzSdPhibnM5xsBZBGfxB1aXpotxmDLXybBt2X64XVnHoC0NoSSJeYOINgIOq/VO
	 0+jT7BlbYee959Zds2xtw08mtuCUhzBRvGOgozS+m6QUdVGDMk2LGtzedyHoHMGlAyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b="a4/GUZBd";
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6753C606A31D;
	Tue,  8 Dec 2026 15:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6753C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=a4/GUZBd
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jkNRC67Tnz1XM6JG;
	Tue,  8 Dec 2026 15:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796744309; x=1799336310; bh=Jrqo7SioNOK0DHLYvkZtc6wP
	9BTWGjOwoub+wqAknMs=; b=a4/GUZBdPoOLL/8Q7RbRbiYMH5aiKbzIRaYKTpoN
	LHUi+ZHun9oOeJX5LLe2axKPBuv2ztrveYgr38u2gezn9+AQGS0yx56Hi8sHjMUR
	RbnGJAdbo5AeGDut8lLN0UZWset6tf6iEiuE3HgYckGorvoXLfv2upgH4uGk3Q1E
	iZrcwoVxyA6aEgUucho+9JzPYHJEdjZ6p/P+trYgF4rSaIoA1qnHxz2ugXftTOeJ
	gGI+RhdZ1e3WZp74TXU5ys1mW1RNNYwW21Fc4js0HQCzmmhC9rDj99oAA7khgyVZ
	lGdgooAGToGX+9NO9Unw7cjLAguMcwzoVURe2kihZ3Ejqw==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id fwm61ywOUtAZ; Tue,  8 Dec 2026 15:38:29 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jkNR90Q58z1XLwXP;
	Tue,  8 Dec 2026 15:38:29 +0000 (UTC)
Message-ID: <c11e2b7f-7edf-4540-922c-a0c732eb85a4@acm.org>
Date: Tue, 8 Dec 2026 07:38:25 -0800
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
Subject: Re: [PATCH v12 0/2] loop: defer the queue limits clear to a workqueue
To: Tao Cui <cui.tao@linux.dev>, axboe@kernel.dk
Cc: hch@lst.de, Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
 cuitao@kylinos.cn, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261208092202.618500-1-cui.tao@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261208092202.618500-1-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 1:22 AM, Tao Cui wrote:
> The loop driver clears discard and write zeroes queue limits straight from
> the workqueue that processes requests: a non-atomic struct assignment
> to q->limits without freezing the queue, so lockless readers such as
> bio splitting can observe torn values.  This series fixes the race
> that the in-tree XXX comment has been warning about.
> 
> Patch 1/2 defers the clear to a dynamically allocated work item on a
> workqueue shared by all loop devices; the work item holds lo->lo_mutex
> while it updates, so unbind, rebind and removal can not race with it.
> 
> Patch 2/2 keeps the failure report at one line per mode, which
> blktests loop/011 depends on.
For the series:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>

Thanks!

Bart.
