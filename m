Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249123;
	b=xaOWjbKcB1nIsNa6+9tagC5bzaxyrXic7222e+VeG24Tp0Zu3ACJrFUUVhJgvNhC0z34
	 8vSdhurhMdlCSTqLSt4e61uFbcknSkArztNaEWtp2nVGwKe1Lj4o6g/eAy1SQsMFSDCwW
	 X5ZvuGjaIblouwK6WT54SNVzS76hNa9TWpr2RtGpMr3kTW5bg8iHTDPFtA8nU61TOO+VM
	 zIX+iew5SibQrWzIZJkPQNxm3NNCpwXgr3zeA/dBwfg/gLYSjL05myCUtH9VgGWE62zjh
	 g/Dqb3BLLN+tgeELw5yLnBfLFGur5D5QWJYUmxWNZaou1XJOb4p4a2B1s/X1lqh8UiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
	b=MX9qfmixvigHL2/0UZ7Nkz4Hxz6IJcTJUOR7fP9QP7WFD3U1/BJk9t9OWrOYh/fszBmy
	 ifoIHK1zspZ6J38HUAb4ocRosZyjopu6BclMKJXVsKmfABEp/6m1g4xKCzqRr8QB7pVD+
	 UUjLQr47FPykFPpfeJo7O6jsqfJW5yYxVP87FP0D4IvN0DMCkA9vEngoPRxp9J/XHQUTt
	 Ph55Qfbu0IN/cimMZ00KgHmV1QpFrR/Pwm1Deqm52z+OQYXPwirosAMxyj41npfmsVYv1
	 ZNv3r6/PvdfBY390eb1URCy9MKh3ZUPjTS6iApkpfJSUtu9NsGu8Nx+55c7H1UInDTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=co15frrG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5DC606A31D
	for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 11:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5DC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=co15frrG
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db0791748so2999688d50.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 03:52:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797249122; cv=none;
        d=google.com; s=arc-20260327;
        b=VQ6Za8TfgzxCOmbAupLDCakYvbHAFwaZiMrhGxko6YPoC70CuEhg167FcM7BZivmPC
         7VO0LCqiFeApQbgc88Ql36mC9GLkc1HB1aE0gmR88IhvXW1YbZaK4TKHTgIj9o8utvqS
         4RzM1+B/RLi5dBvsvprYJesS6E/n/BCH4H1lMGUxHKUlCeelzvuZ/47wl2N5TU45qN+V
         V/SywjKMZnbNNdtXGDghjDptupmz6AqXJ3C8CrKaurL8y8iN0XVyOTOfBxAmhX5f5UXk
         cKjx403TT3Rjcr2FeWVQ+goKEixZ3VTngRbICaAlg8vWoJiXKo2IWDJK2v0uePKzENYT
         rhKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
        fh=BmnMHGS5RXmapjB49wccRo3Gp0wYxIcTzoJsRd+rv3g=;
        b=HwQ7hGbmHTtwbujFCrVRygGrc6SW3rgPZXx8U6muPX3R0fWIheeQ6Zdss7Ikte4pay
         DvAf0AR0tW++BLlYc7i1W/3ivRn77bsYmKD2Q6y62mm61ZkiF42tvf4v+1Hebi94uK3e
         xwHkDwKuaxSN7RDvEQquna26/6Gy3zlcdKxFmZk5pSDgwDDt/q8JaNKj7wR7EWcmHF7G
         2NojnqCkZ+stDHmEBm+jGf2PIhsPmp2P2hEfZ1jKuUoZltBvxojVBd0n21PtrDi3AwjC
         Qg0+T37yACJweGTjU57Spueen8hRNcg3uj16rvAnHsKxTca+Q9T7H4NfwcqDV+YNRdwW
         sVuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797249122; x=1797853922; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
        b=co15frrGE4acM5T4XY1Q8B3y8Sa3XH1g1gTvscE3ruoucAqHq+8xZJGT7cZCQFgePG
         s29qt3E9375QlMv6gsaOJ3A7k9SR44QFW9qhoevAiijJov+PWWT3Xu9+pqZCARS1wkOJ
         mJpw9aL8L9ULok61VhtdLfRrSkp6+PJqR4tiw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249122; x=1797853922;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
        b=jRZXr04rxKeytppcET7WAIB+h0PA2sc/NulmsVxN7Kin56Y1ykBp+cHHswdxSsWrya
         tYIhl5LcYfUtk+I0QRf6PZqyWNZMKUdTu3VRqnFGhwHzuZPKwPjzaqvaWeQGH+gZVpez
         zVKAeXTz4EY7iv6So6hKAQ3Hs7oLrfT/93DL81XlrnXpNHas+spcx97kZSY/J4NkVK6b
         ogIr+fYKaJUN6QgjrQgnVeZEVhBfY3vE5CYGVdO1eHYdeNu/Ca76dqp8aG9qGlyq0+W/
         eLZ4QQVH1HNtK0IadLsBs2RZ2Pe2h1IoFf46mTXMhyWVySQh5i9npqI6jYzk+pta9RII
         UtFA==
X-Forwarded-Encrypted: i=1; AL+hErHlS9JgoHX2xaMk051T2EyCrcrNdW/9oe/EGSMWeqFkJaBRCch50NctLtsgHeQMQfia9+OdUYlcM7qbpA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdLwPQEXJEQSBI1bCX3cCI2PDfpc5BSb8SMw7OEkn1TNWN12WF
	oJ779y3jWg47PvA6NGsfiaMwXcnCYPApB+KtaTvLaGzxhHEhVjqk2emUGBblL9gBJY0nk0pKl3u
	36GvbBTOZvm08ePjSNcfy25dNzASgpcPOo6lmlDoZLA==
X-Gm-Gg: AZFdTZfrtnwC5yNR0hMsRrSA8MPriRlXIVse4TiyjrSHDP8uUEryKMnk6s0Q088LsTO
	EByW1CRoRk7jtTy4/IhYFKwj8wwHlk9Sf9JOIyI+YLUSr1scG3pCc5BSXKhg1dW6lgOeOETpHFj
	L4Cxkmw1prXbLxEh3PfZnCMCzCvd2yhkXLvb2efyeGzj67G+ip4/ZO1NKpFPP9Qk9x1cHbuuWop
	WJQ1z+hfr6r07sbe4CHB1IiNfDa4KBj8Y0Pp62FANnbGx7j3kzudBFCOkot4PovT8OFLwWySf2v
	lXHuH+ADD+xjZPGBTKLGMNXIylAbTQkjKh3RSXkl9Nf8TUcSRdVOzTl1iGWdOIHctQTl+9OoQ2G
	0lXLud1ETixjB7S9w4vRMePcFCAk+WOLpbL18+zi1+W4uP78P72FawdJmxfrT8puO5/NeTdpxnF
	b9wCR8bohPIEPBmTtPXeOxuK2lrUEGkwmRRO4Rclg9zKDFqjqpd8epgxo1TrSNPFFmFfLPbZ8Rz
	sJBQYfD7osJV3FIdAC4oDwYGpe9YLmadRul
X-Received: by 2002:a05:690e:4845:b0:67c:9cf:ad09 with SMTP id
 956f58d0204a3-68067e219b3mr1606793d50.82.1797249122231; Mon, 14 Dec 2026
 03:52:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:52:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:51:56 -0500
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 06:51:32 -0500
In-Reply-To: <2026121432-anatomist-riverboat-7d7e@gregkh>
References: <20261213-bvecpin-618-v1-1-a0a59e3054de@certik.com> <2026121432-anatomist-riverboat-7d7e@gregkh>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 14 Dec 2026 06:52:01 -0500
X-Gm-Features: Aa3M54oc6rKldGysV5nzIpXVS-rQWGSEL7UU8kO8_qlHD9xlVJBO82cnwW-QpQs
Message-ID: <CAFaZ9eo_xhVq22=Q5rV00R=HKhFLW46tD7H2oohtKjxF4xFP6Q@mail.gmail.com>
Subject: Re: [PATCH 6.18.y] block: unpin all pages of a bvec in bio_iov_iter_align_down()
To: greg@kroah.com
Cc: stable@vger.kernel.org, tz2294@columbia.edu, axboe@kernel.dk, 
	hare@kernel.org, shinichiro.kawasaki@wdc.com, hch@lst.de, 
	linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 11:01:04AM +0000, Greg KH wrote:
> This has diverged from the original a _LOT_. Why is this needed in
> 6.18.y at all? What bug does this fix that you are hitting that you
> can't just update to 7.3.y instead?

Fair question. We're not hitting it. I picked it up because it's
CVE-2026-139435 and 6.18.y has the code it fixes (20a0e6276edb went in
for v6.18-rc1). The leak needs a logical block size above PAGE_SIZE
with a large folio behind the buffer, and I never reproduced it here.

That's not enough to justify a rewrite this size, so please drop it.
I'll stop sending backports that need this much adaptation unless
someone actually reports the bug on that branch

Thanks,
Dickson
