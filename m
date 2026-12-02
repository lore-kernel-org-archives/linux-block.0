Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796251000;
	b=f31GIwVj2AsYCXCcZ5fly9cAPXXYntpnA3PhbwY8kttUCerDdEWMucS+eYYDfLFDqSTy
	 MVuKjM8fFHTQW9J9FobEqdvOb9wyOACKxGvzQyUJ+ayY8dIBYuK6QFebEWpO07MMZiG78
	 LdsKpnRHQteYdbmdAe0zVpPmTVpWxUcZxIz8Xbcm3z4r3Gim1qpKIeeGdiTMU/MImF7mZ
	 l2FtDCtD5UC3+rbm5zr15coPV/eO7xV+qztYbVDc3tzhvtDs9dJ+o8cn7XkR+f9shqa9G
	 gNHfDNHN/PhBnzSS+fECUve1iItyywaIdbSRGWLT8Vxcq90i6l+3Eiw/jMwu9PAs92g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
	b=oKy7/xiPOG/K+3y9mztcUUl7GtQYmyuX5FoBvTv3tqaLuwXICCFOkW+MvirMQoka062y
	 gEdIdbX2DGphQ2Y2byHngp7lGTwtIhvGLqO3eQqLxu4vSzCQFspw1LEpyMOMEoxm3lRAZ
	 e+79rX/MA7xsXzITOP8tuZmnzNRBnsJU0bVwOKyqV6BhXCAK8Wz7DTGvUXjmaVHbrfdxS
	 492ay9td2hSKI6koQruzdOcCPQ7XDcApt6ANcuYfJZYTQu2c34NnVjmUztFxFennprSW4
	 /5WJa589HVaolkg/4Vumjq4dZWi3UGTEJw3nLkaLHcsOjMD4oSJxuLsZA+I6rOCt9nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=jqLi6cGC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CBB606A32C
	for <linux-block@vger.kernel.org>; Wed,  2 Dec 2026 22:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CBB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=jqLi6cGC
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da69e7c31so15582653d50.3
        for <linux-block@vger.kernel.org>; Wed, 02 Dec 2026 14:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796250999; cv=none;
        d=google.com; s=arc-20260327;
        b=iDXhx8YXZvWGZ//O1fioNDSpzK4tEHMS6Ey8KmH1QfK8qBqClHOGByIUyLAFLYDs9e
         NroxACO0mbkj79vkgJ5ivJQI4H1KnkbmgA+348ZTuOg/rOPn41QAylitC+qooyQyKFKU
         phxEYyShZ0PnxLUG+rddxqt1KiWasAn7A+CVqSJrvtOncN2ZPX6DSi0R8TCTTSuAdvr1
         GQdk19UsV02cyKUINry3JzeouyMCsdg812gOSaWgiLXDKpu1XkNOFiEk5N7G3/kKo2G5
         vNqLW8vLjawhJajdAInePYoe/zgNLM9obAjzre0wlHzks1BrSsFaXu/eP3civnuyXpr+
         PnoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
        fh=20BskcVDZIHrMTKqsRGIoCQqGQoZzn9FfDd/HyWoL4Q=;
        b=kRYVSHVX5kEY8yG2fRmCz1zTcFjNz2h17gQv4HX2ZuBhoB+6gM64D5EK6vIrE1oZKT
         FBjtJ+Y0c0E0BuExI8axADTI7gfgvS7lVEedM3jETbgqZg8UdulK2R61H8nZLFgN1snA
         J0HNDENtKrvO84r8V4Uu6PuAGe79HkJlMzePTrhXKWNFcoYkoS7GQ1wWMrmMdOfmhPks
         L49h4x017YZFd02vGUBiyclVOPr2sA8Fi1yVluZ7If8swduJo+dqgffFvoyN1yc8epu4
         YhDRlrSScFWj/2Jq7rffrlHwbzAWH8fQdFoI1eRK0tHIUDAfPdtokng4WB33UeLS5z1+
         lcqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796250999; x=1796855799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
        b=jqLi6cGCwpG73LR9OfhN4OoBP+fjIkQ0l7utSUe5Z8vSihycgWNo7+pdhkgKM6lWkK
         aML/7YMoRy5saYclwvjWZTm9lR2cYbKAITE0CLW+rSik3RQkzqsXKs4M1cgbOjHM1INE
         N3AGYEAnX+3EiEVby15+D/6pMZS4k3thsJ9Ik=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250999; x=1796855799;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
        b=QsPi9mrb5OSfDzD/UEn6fpxlhgnl7CMMTkdJqT74zhWCUNpJM5dYZB7zcG1MvkHnLv
         jOG0J6/eyENvwSPstvbmierVLEUY09yh/n/5WN6HdDMZp6TktwZ3qTGPShdAKHLWRczc
         hYqMEoBk0vidm1ka3k5MhIymTXe0UG2sgJbTgwhucD4MvzBjg7xBNxMiSqrCndL+I2/y
         2/LL+cWjT8NkQYYXsDc+WWOHZlSu5wLkTJ5dqnNzjd4SvyrnD9nuMdPIEuSXimhAi8Y8
         91EbP0fIE4YbuwybXjAiqfx3WfFSf4V0ybHt95EgQD/JHWMw9A0TKoi/vxnjw5BBcOju
         0zYw==
X-Forwarded-Encrypted: i=1; AL+hErGh3YkLsr5C0LzFItSpBToknosq0RGQACMSxySAHdxvON56o/YRh8NR6B5qXLxhHvAEQUD47G5H4yKKyg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pviA0jBW1N8vsCSoqd6dUAdzXFdMurZGe5dIukYIWHjsXBWJs
	yEElrnRTG1QTAy/Grnsf6shWAQD8RWLGBCO0NikJr4ufmxLLDnKuD7P5JjhvwdhtBoQGy6GqfSI
	qSrntfyqxqJHOu9cAztjvsSc5kyUngmJO9dZgcoa/yg==
X-Gm-Gg: AZFdTZdbjiFKnD2Z4lKxBGV+DhqgsvkUevel292N9KwAL6K9KgM8VU0x4HbPqzWNGU+
	jzUkDiwP+QS+7/vC8ylGOfkpupNut1d4x4sAD8PBQB/PfnxFvU3A/XcY0aHyVwo9ph45vPhtDt2
	L6j94+tuidH/cxmJO8AWIYgN09jpOCQO7XeywqOGsx9rJn5JbeRT1wcqfpbqowuZGcwnm+HMxFL
	SaPwNKYs3m1wxmdm8pAYa9itiQ6WFfBaVJXW2181IMxlbMA8Id9zfY0+OSSfPsciB2PoKp1ulTr
	R4hKJfRscJ0kPUMHSrZIFu0QDlJg66pMDc+g4Kpa+HNV1BOHWbre8hWA7NPPmC5S84Oig+5CseD
	2qXSYJAJo1iReO4Y+x8MTPUEWfBh8fJ7+sBL2zr4NsQjkEQSVSqdM4N1mo2VrYOm8uT2RS0j+C1
	9PMO1MZlhh4n2ZmMRkqaW4cGovb77pJRWjvS2JbzGCz0Um/zcEYYwXRMseHf7uF3L+rXxB2qnUz
	M9vupbeuSoCeXKjCSaa9kKNd/+Lk7XUENVH
X-Received: by 2002:a05:690e:128c:b0:67e:8104:676c with SMTP id
 956f58d0204a3-67e81046993mr8986678d50.85.1796250999293; Wed, 02 Dec 2026
 14:36:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 16:36:37 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 17:36:20 -0500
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
 Wed, 2 Dec 2026 17:36:16 -0500
In-Reply-To: <2026-12-01-1-daily-reply-0018@kernel.org>
References: <20261130-blk-612v2-v2-1-135ec32566d4@certik.com> <2026-12-01-1-daily-reply-0018@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 2 Dec 2026 16:36:37 -0600
X-Gm-Features: Aa3M54rigaftvfwgxoAQICTKHLdx630IhPf0PPFgdEtyKIk1H-zWS0pi_Kra0uU
Message-ID: <CAFaZ9epC_aJLzY+fUhe8na1DCrOju0-4v6hbWy_mwKnMWOWHrg@mail.gmail.com>
Subject: Re: [PATCH 6.12.y v2] block: Remove queue freezing from several sysfs
 store callbacks
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>, 
	Nilay Shroff <nilay@linux.ibm.com>, Christoph Hellwig <hch@lst.de>, Ming Lei <ming.lei@redhat.com>, 
	linux-block@vger.kernel.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 01:48 PM, Sasha Levin wrote:
> queue_ra_store() on 6.12 took no limits_lock before, so could you send a v3
> that drops the lock (keep the WRITE_ONCE()) and names the two folded commits in
> the backport note, 5e40f4452dc9 ("block: protect read_ahead_kb using
> q->limits_lock") and d23977fee1ee ("block: remove q->sysfs_lock for attributes
> which don't need it")?

Good catch. v3 drops the lock, keeps the WRITE_ONCE() and names both
commits in the backport note:
https://lore.kernel.org/r/20261202-blk-612v3-v3-1-ac10f766d1b5@certik.com

Thanks,
Dickson
