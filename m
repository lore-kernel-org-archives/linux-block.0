Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616878;
	b=S/VfTiuYNBNJ7/2xdxnXgKkOsqXDleRbeagoDv2Wygqj5DQV4qVnQao5hTqTCDisZfbI
	 a+pZLR/u25wdpAXUYmM15eN+hTcuhHdZwqCTDWw35NJP6mh1fl+MbNbs0Ve9YljaKyGxp
	 h4X0DZnafcGdsadwFndIoDUn6DqbVJZep+4HKb8y064K3OE+cLD7Scjs2CwEKJ641Fnus
	 jpnhUKg0p8MFSsUexruPlMibZYVEnzORoBJqht305d16VWe4I/nF3slQ1+uxGr4Hy8Kni
	 XTspMx+FjGNKGeLx/TDsEqLjOdWDN0vAsCx4VvmL8MPzThdHiOINQUDpzTMHHtKc1MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616878;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
	b=HAvjH5YavGu+VsFVpl5jzX121ghjZrcA4q5pMlGKBa3B4OLEA70wXbyNhCFpOn49jPDy
	 Y9httLoEUlutwdqemfBGu1Cj4Fvnb1tvOAOLq91CPQGB/D8iVcVuZqyuhuyEqmHLC1B4E
	 /10cnA3VGJDVaWDYrcI19YGOvGuHAieZvyGoEIyEw/GclZCDz25WYa6rml8F4DZAuFDQa
	 zsPwZ9cXeYq/eEPYuYvQ2l1Qm9kyRnGTBq3BmgtOMm7Ll2JbB5geMZ3AmZ9ZYKR6zNFUX
	 ionLIz/UzBw9GuONV1gJxHUxO1YSWEPX7wa63MN429kcx3mNbJGN06pRbuFjrP4Ag0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iEp2fSro;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="g/4Gz/yD";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCB6606A32E
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 18:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iEp2fSro;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g/4Gz/yD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797616876;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
	b=iEp2fSrow0z8pXxdfmrtfOvOIP1sNEd9ZxywGobilhT1xUNQy416Bm2wnceRJi8crH10cj
	QrQmeDSTpfPbTtS5V8WsiI7KAj20/jz3Ql06RPGLjP8f0HUnZLC3bi4cijmTMYg5smB/Ji
	KV+5/J70r1lafsCQI6ibg4jQeGfIeLs=
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com
 [209.85.208.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-531-1c9JM934OCmJiUpIx-VXrw-1; Fri, 18 Dec 2026 18:01:14 +0000
X-MC-Unique: 1c9JM934OCmJiUpIx-VXrw-1
X-Mimecast-MFC-AGG-ID: 1c9JM934OCmJiUpIx-VXrw_1797616874
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b706aec674so2251250a12.2
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797616873; x=1798221673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
        b=g/4Gz/yDZ7V3SKSL97/B3W1IERjNaj9xsnJbUTlZlgvhjyE+DgKjMPHnnpajQ9fQw9
         QydgWf/sylrGB8+2VdJy4hfFqeeVSEpLzWev923w+LlFG/YMCBsyq+RgO7txU//43xqx
         WbujNSsciN9hlIkOiPEwj97ZWrDSUf+OVLIWFMbfFHXx1lSfCfiovpp9TWhPXUSYx/Od
         1SRR5ykuL0Ad9NsSKb6ZhBqUu6zKm0GcNIjbIYjnEJMOSz8n9iN+E69vC+3lhxs9k9D3
         Ht+JXCRNFJ4aegd2aXgYSY+FFxJiEcEeEmxYcDEZivLn3t9UVvmWlBucYZSnR3yVlMCI
         vs0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797616873; x=1798221673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yZtOH0UgSPNRaOKAKe+v2+Exru0gIeMa0yClNKk59BQ=;
        b=kwneCDV4iZptif0/I9Ehu3Rg1gR24Amt/vWH733fhqm/yHXigBQtzD/Wx3iX3veue8
         ctdwIL2AnMQdrM6oXTV8g4bvuhqUxDRyqSt09ET4r2Oq0j5lmvRLYIPx12rt/RxTdUFD
         hQkIhqZ3qEDH+84MsrUWzk05Nb/DjyVucBdlGtgLPAZALgXVIW3JfAv5UfPUon0dr+sm
         52AJTpcdQ3qrS+lobOcKi86+rftLCgIGILmJ/FJl9K/3V4V5Jt1LZnTle89GPL8Jos1z
         mg6dwh4zEx77dzokb5W49ekBxQcvx7h/pT52GtwIUzww2GCboGyDdrzIHXX0dRF/bbNO
         Tkkg==
X-Forwarded-Encrypted: i=1; AL+hErE/gKhnOurkVnNov+XrxzJUGqic6cYz8tSuj1CeqUnkc4Hyi6/r24K7BcV3MP/3X2DH0eSMSA1ONBvXUQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEKHI1QUeEAbNFNuOAykfAdSZHKkhmyu4xjf4+f+0Bj8GsUnUFJ
	nw0UcR6BehP/bAkezUQA1w6SyZLrDTXqcZBfgRTU6ml1gJPs75f2IhPIXNSXOSHgSYJj15QhwLG
	wEb6O1qUXDHK/1QBkYMNtjk6ZlBYKxxfChzSaoLnK+z13pJCdIJdOSBx6vGcUJ5pv
X-Gm-Gg: AZFdTZcP3vB/E6G7nntznACSZXKvxoDY775ING7Sa61bezM62nzKIs6ThITlnweDEPH
	fsNKf6OjZQ/dZuMRIgPcJs5ve+oo129qjJ66ngZl85I6lyJIf84X25wm1P1Qn7+7CKyF6mJBS70
	S4GDk0dkxPx2M2SfNY3/mH39soJx6FoX031PzEVfDfOAa0e9HfuZ1SkrZYzyO6lD90wm+0cF35v
	a3WS97pkKS3XxsykJwNFlfRY0fLYGBzyTCuGZE5/yloaTfXtAcBOlY6LUmWmYBOtIDsr6NCBsU0
	ImLc8h2IejiFA32gHBWojqfaAQEmke+U/h3L3iodL/e44XRqd9zB/rOhJLqCC9dRLEo4iTypm6z
	Zim1ZjuJfKl5XK+f6/anua+x+SEALgrz9bg4xCXh3VPNt2cN6If7w9sLj3Lwnei/89kSYv9Rk4z
	pUgLzwGOpCyEQGB7xMNmZAxM3BP6NiYTeiYUnUi4AIGHA+is9JM9IPcnU9R3brrL/1IdjO/PGZx
	iCKa8FwgoZJi6IKySXsvOUmKj4h0qdruYUiI9yfDC6B3FqgINTOGr3ZAczzIm4=
X-Received: by 2002:a05:6402:4598:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6cb350a6ff7mr3681381a12.37.1797616873634;
        Fri, 18 Dec 2026 10:01:13 -0800 (PST)
X-Received: by 2002:a05:6402:4598:b0:6c2:fca6:f8f6 with SMTP id 4fb4d7f45d1cf-6cb350a6ff7mr3681353a12.37.1797616873169;
        Fri, 18 Dec 2026 10:01:13 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm4194619a12.21.2026.12.18.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:01:11 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Daolong Zhang <dlzhangak@isoftstone.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Jens Axboe <axboe@kernel.dk>,
	Dongsheng Yang <dongsheng.yang@linux.dev>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rbd: add "full-force" unmap option
Date: Fri, 18 Dec 2026 18:01:09 +0000
Message-Id: <20261218180109.4048710-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01>
References: <1797316332.6B20DEE3.004.4jpRzY4P5PzbrV@fangwg01>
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

Hi Daolong,

On ordinary unmap, ceph_osdc_unwatch() can fail to allocate the request
or its messages before calling linger_cancel(). RBD clears the watch
handle anyway, leaving the linger registered.

Unlike the old workqueue flush, ceph_osdc_wait_notifies_ctx() can return
while a notification is queued but hasn't started. If another mapping
keeps the client alive, that work can still pass linger_begin_notify()
and call rbd_watch_cb() with a freed rbd_device.

Please make ceph_osdc_unwatch() cancel the linger locally and drop the
caller's reference on both allocation failures. Keep the existing
cancellation before waiting for a submitted unwatch so a timeout doesn't
drop the reference twice.

Thanks,
Alex
