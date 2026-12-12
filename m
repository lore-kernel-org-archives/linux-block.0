Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797055360;
	b=ouCvLMBrE5iE/p1qNDWehs3toCMF/3XgBXDhmospBA82KhQ/xJrekAHc4K4DoQRKOPow
	 hxyht3y4628bxk6VqW7nBNXs+LNLS1SkKwF4nVuZ+Roua0IwLj88phX4upyzWjoUtI7FI
	 iwz4SRRn/WXXu2YEwYRSSLJX65XHk54htAA3LyJqsoRBhT5fLmC0S+4yoj6HwZZUezv4R
	 7doxrxJR3x2ChSmlILhKojAi5YQsAHWMSnvig3V2t5fk456Z6HIQMWwFZAYOWIAr/wvy6
	 2ZvlAdDbo72YZczbmU+QgRZVEacXnuZCyWJLCSvhlp1dEZvgjecQfQV1VTuefr/5erQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797055360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rc2KqrMIWUmeqv8Pbf9V/EPmLCRZL5KYd7yYG4R+uVw=;
	b=oPUVMfmzjXpAoY6j3scszS2yVTkXqEXOJjOmqZBwNmj/qwvDUoTvpMnVy0CeCr4Lx8sq
	 xmwdoFnH+zGj5F729Hw8anbRxulzEglKOQN8QxgsjOBBrLFbr5XNHG8Z9zqsS8Dx6JGDv
	 P+8lmLu7a1gnfUutlrBnxIZdbWnMcjiD3qi4ZIPYyN5qWKO+aZHKiVzE8VWFRXhzm9aVs
	 orpa46efET7eufTBKhRw9uPO0KsYIAXjLdMum136jq9fSGn8IzKTQy4mN5eJ6VmFHUcp/
	 VGvZAeVAb67TBAl1IEUZngDyt/n+ppmFwpoRiX07MepBUKPz2u24fVHn3pyTjkATr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nrxbm9Y+;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2EAE606A31A
	for <linux-block@vger.kernel.org>; Sat, 12 Dec 2026 06:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2EAE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Nrxbm9Y+
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5361e313e63so18172101cf.3
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 22:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797055358; x=1797660158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rc2KqrMIWUmeqv8Pbf9V/EPmLCRZL5KYd7yYG4R+uVw=;
        b=Nrxbm9Y+3N9Z/6wa4dSLbVpYg13IBWr6XHPicqEZQXyQjXU7mJ7f5Dq5Tz7kPyYA7p
         TLLWjJoAPkCwh0vSnNOIB2JGgXCts3DNpeIF61jM6TMx+31s8ZP86gGIVpk4NGWsDr0E
         W/zt750c9tvUHacOVey8NDDanxHycUa0TMuvY7L1QM72KQC0VBMQ+DpHkEG5kiWv5+SI
         mok69rnbUuJ/asB29mCpy7t3rOloiqgOM/9TJ1xWWqqVMryUQECaTI7AoH+L71hTtjHj
         7mAbHrjtT7KIKwtCWY3bzA6RPrQ1sJdQLNiyq6DhWckjtB7ZI3agD5P3KGCtwfkW5SZP
         9D9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797055358; x=1797660158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rc2KqrMIWUmeqv8Pbf9V/EPmLCRZL5KYd7yYG4R+uVw=;
        b=Zl00u+dSMmSZ9ZvO7bCdIdHYdqmAuFb3jd0OVN6tojOuJBVfUUWaRfFxsWtT+l2Gk7
         gmfhgyju+xqABFiI4H0dQ4nupuG2JzF6PVMR8H+aef4q1Y9+TYWaNW07HEPFpOsdTUYg
         VicfdhMpIIZcc2qod8ZmVBv/UOtJEN6tPYpL1YCpfDYgWBgL/3KT2+e++nAAdWR7e9oN
         92Mll0sND/A80PYAaoRW7ID+YXB1M7YDLe0qZrRTE9noMNhgIv3LMoCnVNMZ1ZUUhqaL
         968lwcIZKWUCK0MkPrfoZ6PZcUUqye3y83jmstknN8YwdHQ+1zZk7aQbzDiQaRs3CaDy
         svLg==
X-Gm-Message-State: APuU4Z9qdpfrVeJ22RvzPy+nOITZa5QZGhu+aB3PW07CSrJjSeXnWu3+
	5JqidPmZkCXAQCVk9BGQLtggKlALSvvuxC+AukjgW43FiwHptd7u3+/mOfXvRuGBfVA=
X-Gm-Gg: AZFdTZc549RkcmT+0uFU6HHr+BcRnMDUf7/56IByCYL7oQEXBW2otp1sdHS/MTmjp9k
	apeBlGEb/H90sOL2MCIgZCsLxKE9XYvxE81s1XU4PHl7RpYTaoNpUodSqUNgNV7oiKo+Iv+hND2
	I4K4M5qaei4faLlcu/nLFGAmaIiorRPKT3lqbh5DDnN3433GCncnmLwU1qUGE6524JtfMYWhJv9
	Q8Aj7Nd3AqgM1zkVqFCKII1IFF4SVIo7xWu5R73kIz5KTMUdEzFUWG+7FW2dEJYo4UjOv8Vdc85
	h66Xm5WMjzHhMThLahxKqpFBA4kmXf1TP8nx+xPErbVeTP7knNf26SMEzYbudiehsA9r+TKuzZJ
	TqsHZ6ksBS5fGoHFx96HYfIycImcwZjEj/+pfUDWmz17SkRgzQHBiy2KbYD81kAdFo6v1R50bFy
	DVAsgcbco00oOQeLS8OJZsM1xH2PLKGO+/aewkjnMKPUQ5AJw+zhDsHrviZZ5if+lBGQ5qw5w8Z
	TSH+VeVPdksJH0ou04gYDRenJ36DCsxMTbKreD/779p/HIVdXTeTe1sdnFnNck2BJ+YCha8pVfq
	jSAZW928M+FWVwyy6Yy3q1qSZj2TGT8xC6A2mIGAe3osGNBkcMXTL+ngUlwePrr1+WbYpmXoX38
	zoiWpSM3dN6YNxWDfhJ7VSBE=
X-Received: by 2002:a05:620a:472c:b0:947:a247:6afb with SMTP id af79cd13be357-94afde4ed16mr88212985a.13.1797055358718;
        Fri, 11 Dec 2026 22:02:38 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:dd5e:58b9:ee7a:d349])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4a4bd18sm403132485a.5.2026.12.11.22.02.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 22:02:38 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org,
	Josef Bacik <josef@toxicpanda.com>,
	Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>
Subject: Re: [PATCH 61/98] nvmet-auth: authenticate the I/O queues again
Date: Sat, 12 Dec 2026 01:02:37 -0500
Message-ID: <20261212060237.15800-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261028164415.1262013-62-axboe@kernel.dk>
References: <20261028164415.1262013-62-axboe@kernel.dk>
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I tested this patch alone on mainline b3b75d4f18c4 with NVMe/TCP and
DH-HMAC-CHAP (no TLS). Without it, a second, unauthenticated
connection could read from an I/O queue of an authenticated
controller. With it, that connection gets Authentication Required, and
an authenticated host still connects and reads normally.

Tested-by: Andrew Stellman <astellman@stellman-greene.com>
