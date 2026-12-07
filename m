Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668701;
	b=SmnTeFSWhN5BTsAFENj4m38KAm93vGvWUzwRlyxMD6YdqKCCA68sanYV2mhYezSoBhXJ
	 cOP6+hAZJLLycML9ry2Xxtvx+8VKNrW8MkTQr0lMymBp89BuTszJ9ZdjkoaqrmWim8jPM
	 +aLuct5KFjusF742YhVk/rLQvODOECIRjzCbapOKJcclHMbOeq/AE16gNySXVq9rdz91R
	 VEvLuPgtaxE1JK6UApKdadoePJrXzsAWEmmN7IehZRqYwsBf0thU0mHQ7CfBO/BOWxruB
	 d/vpt2OV1MjjpR6BnsevOq5dD7M9gfC6ukHJr6jfkQu4+IKV2vI0fI6gZfOaODyuD4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668701;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EDxCX2AqV6kn3JFOl3xU/5hcgEM8j4uiD6K+oSyO7Wk=;
	b=PPZvTFHxLiSB7+oicj+ebQOWPd+C0jylK32GdL1et0FP6Ldmo+hzlcDeYsrGuQeWqgxV
	 91avRd79yjNA1dfIy4NXIIG9AMl9b5oJtjNPqd81GOPDJSGo3OFAbLSkHk1gRzsc7w6rb
	 /SlhGVFy6mVjuB6Mf11irDSt5iN1R7e9B9UqW+44LCFFYCLg2b2tCkbMLmdYa2XROFXo9
	 3gm0l7a/fdGqP4PTpauTjB+PDvmfkDbLJpeDMsjkde4vAtBTn1iGSR4zK/YVoAdXrgJ1v
	 7qUBRVYzY7saUrosaS74v4psqAPvlA7BHcbO3DZHs9fWMYeBTSE23XoCCBnb546Bf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fRI5ZL1y;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CE6606A333;
	Mon,  7 Dec 2026 18:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CE6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=fRI5ZL1y
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jjrT86JYGz1XM6JG;
	Mon,  7 Dec 2026 18:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796668697; x=1799260698; bh=EDxCX2AqV6kn3JFOl3xU/5hc
	gEM8j4uiD6K+oSyO7Wk=; b=fRI5ZL1yM6iAORTzYyRYZ4bx7vpRezTFbEDkM/9W
	qe0+S12HcgPNbvhoQEjk81UIqKWKof+JdUJjhDRpaMjvyiGXeLaBCH1u3STQpbkv
	+tzC3HOktOadmhhONa9FkvlMD2KtkGsvlA5AssdZrwY21+fFQs7BIboPNigXrNli
	NajdO9vUTlwP51hMim8ccOoraqg6n0tIo0HvLUIBAP0S6NhiDWbAM+h84T5U43ji
	9IQms24OoddRws57tVY2xSGLSNR4NjM8qV/PaxdYje5Kwpf/va1ucN9VTzEIujdE
	eb0ZdNYRG6ByCHPdoIsX8XjX/MhvpUNv+3mWrCq8qRTl+w==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 2-Nl5g4WgsaX; Mon,  7 Dec 2026 18:38:17 +0000 (UTC)
Received: from [100.80.227.187] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jjrT50f66z1XM0p5;
	Mon,  7 Dec 2026 18:38:17 +0000 (UTC)
Message-ID: <c5c8cc33-99cb-4205-b8a2-6fa3000dfe3c@acm.org>
Date: Mon, 7 Dec 2026 10:38:16 -0800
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
Subject: Re: [PATCH v11 2/2] loop: report only the first unsupported-fallocate
 failure of each mode
To: Tao Cui <cui.tao@linux.dev>, axboe@kernel.dk
Cc: hch@lst.de, Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>,
 cuitao@kylinos.cn, linux-block@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
References: <20261126054223.176824-1-cui.tao@linux.dev>
 <20261207095341.479013-1-cui.tao@linux.dev>
 <20261207095341.479013-3-cui.tao@linux.dev>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261207095341.479013-3-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/7/26 1:53 AM, Tao Cui wrote:
 > +	if (unlikely(ret == -EOPNOTSUPP)) {
 > +		/*
 > +		 * Silence repeats only once a work item is actually queued,
 > +		 * so that allocation failure keeps later failures audible.
 > +		 */
 > +		if (loop_clear_limits(lo, file, mode) &&
 > +		    test_and_set_bit(mode & FALLOC_FL_ZERO_RANGE ? 0 : 1,
 > +				     &lo->clear_limits_reported))
 > +			rq->rq_flags |= RQF_QUIET;
 > +	}

Gating test_and_set_bit() on the return value of loop_clear_limits()
causes two dmesg reports if kmalloc_obj() fails on the first failing
request: the first request completes without RQF_QUIET and logs an
error, and the next failing request (when allocation succeeds) still
sees bit 0 and logs a second error.

If loop_clear_limits() and test_and_set_bit() are called independently:

	loop_clear_limits(lo, file, mode);
	if (test_and_set_bit(bit, &lo->clear_limits_reported))
		rq->rq_flags |= RQF_QUIET;

then allocation failure still retries queueing the clear work on
subsequent requests, dmesg stays at one report per mode, and
loop_clear_limits() does not need to return a bool.

Also, please define named constants (e.g. an enum) instead of using
literal bit indices 0 and 1.

 > +	clear_bit(0, &lo->clear_limits_reported);
 > +	clear_bit(1, &lo->clear_limits_reported);

Since __loop_clr_fd() is only called from the final ->release with no
I/O in flight, a plain `lo->clear_limits_reported = 0;` is simpler and
avoids two atomic RMW operations.

Thanks,

Bart.
