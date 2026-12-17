Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542947;
	b=b2o6jN98FNlnRmhQDb3kNqkgSJOGb1Mur2OyCuM6gl9Y9TOOs/ZrjR2NONZkXywjT3Qx
	 AJAMUdXroON8y+NsqTUhoVy0s6hXw3NOXKhCD6nOOnc+CqdJ9WRY+sLsE2Idu7GiGfyDg
	 pOrW2JywifVwKctTaWSu3prG4A62DKDbJayT7wyXlHUrAytZkmZ7OK+2C0u2sl5YM8aay
	 8KUhbEb6Cf/kxzP/9eqt+/MUPMep+pna/aamDy9iuFekavwht51jr/4jxxGQlto1scAt0
	 kZYg07gjwfajzLI+WhuPYrYa1p01R9TL/pX65ws+cFpVo0vPSvOFyOueTXQNBV0pomA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542947;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
	b=fH8xHad9JFVtB7yxJTK8NGZ5Xa4ceb4xVGE/56XoSlbxIBipaDWLjexO77oSzxzvuQMe
	 m/vQL78quzMNNnQDzFTsycbR4x7cDw3Z8SEwXzs06QmWe6Xibix7l4dB+5yT7VFTIHqXj
	 MVFihbUVgJwD2KHGvRoqwKL0IpDpGH/pWs44SOfKSrz5IOeAxVXyqOAgu4Z0ey39efYHn
	 cdFBEIP1ttaBSPILwUMPbmw48Ux6uihHzuw/kGcB+hcdzMNz3H2YmIDOj1tmxNQ3jtDx2
	 X5n9FQR+0HhxWAqZq4vYXCuwztIvyHmTr1INWBRpXWWkgSuWmphXmPbHX2nPIyeIpsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZiZPBmew;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C11606A32C
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 21:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C11606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZiZPBmew
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1088225c88.1
        for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 13:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797542946; x=1798147746; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
        b=ZiZPBmewfd23Tp63juRD9RthWsBSLgpC9azyvkZ2IxxtjtmMi6Z9WuzL3uXKtelx+j
         fp17+k40EE41fj0uY7nE0lU7mqUwpOgDJ6ypvsHYqiNWQEevlu1rfy9h/k4uhNSB/wwp
         LMb1DH4WbYK1+8h4wShTdwp2krJxbIVMuiefkjTCIl0C0IQJP5MZU+9dO1BHM3Wp4xim
         yWnxEKN2ruW4MrjAPHtr+6HkR62hYcIUupWpWSucl8IT3924sHFN3AXofRzfYMC8b3T2
         E2NRaSbP8kf9SYc5xQaEfiMtvQ2ydl5JOOYCmZ02b14XRSXtqPpPzFnuAmQs/adzhxys
         205w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542946; x=1798147746;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z9AznE3/u2QNICenVPGpCvi1GUFt1c06TqmSyfO69OM=;
        b=sI2YyrWR/mkMVEiz6mUmJmAOl0HAzoeWfeUMPSQRxdirNUnX65/YYycGnLyE8UQpFP
         FQLtmOQvpP1s3D9sRJK7XlHNiPQg2Cqpgjzke/HkP1gZwhYpRH6aUH9TMNB5e5evl1ZU
         zVx4k/HTpvZ2UElTnNIwnh4RhH7KoyhQM956EWNIIXVxf7WSrkcGZvutUCuwFhPltk/+
         8GaCZCoazlMxAhNFHZEc8rnwGFAgPIThAvckh1k1BefizdkREWBx/vITWN+zT7sCA24t
         dAau5dOTyK9E5ENG737BOsiuor65NmVvdJ3OTdWvi3HfZtejgy6DBzXGAGAZS81pU2bC
         PQmQ==
X-Forwarded-Encrypted: i=1; AL+hErHTrcmeQkDk/eXYTrmH2Dalkd50jalako2gAtl8OjNyTYB6nrb5Q79m5owNistQoDNivIBwn4qyZljq5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uHe6yGNSAeC3Z0C5Mn7CNajT8HKHDL0NynEG9lId/dpxD1NA5K4
	muBIXNn2fccYzfPXtd94i5WPYYwWIf8geCrW9TOnju0ssgVhOwmTRLCIOX1Ssf1NB4w=
X-Gm-Gg: AZFdTZcDZDw00qgCPwcY9VHv1UBPDvUbnNWBrsaCiuhIPtkGhjeWu1U/5B6oQTHBO8v
	h3AQFtB7o1iitoQdi1746NQbkw+puzUg3MbjsjGWltJ7rhG1zYHM6DNFmn6VbDttWRIbihv1DSo
	S4qGXAdlogFbSljox/hz4h+OCf6Nqix61LFgvS4d8BOgL9qIXOcQqY8iX3jhfqYBjJYU3Nf7730
	jaK+TVEMbtuAoRKOF6g7M5VnY3jS+YsO+yIMDiXHaiXFS+pJZt5uWn1EArbdnsn6OICxr4edp5p
	mk4T5rxl4fv2bLScDe2QPjFlLhF6ojCjhRPD7VJS0Rh14NYwpqI7Aj8rsLcOCbltjCK+6KEX/q5
	lP2T7mNGVYAe3oalOGMsjwYBdw/B7+vWV899buMQNYzX6H/wMh+HA9XSxoc2eKhzXN8wed8Ritv
	3Sw8SzSChAD9DFHRPWRYRB52xBYKK6t/MX+rldk/E539is9ZIggMufbOxGdrihDeMgRNAk9r8lJ
	kYsMhHOjtLWQSS7rCvHOdU0mVKu3z7wxwb5EY1lDpw2yfk8Lh1tM7WVxcUD8FJMTkl3AlbTta4j
	zSIrFCZnz0WixMMZPPxyVPeuCX94TfdSpfnNrZ9uT+atL9bhfVnex7MtO7kDfkB+4ypM3OJJFJo
	ccApsPR3GT/gpyan6VQu5kuULcDPv1dyqDz3xWJ468ChLvGm/eUMY52U8+AhvCCahlPMHBuc=
X-Received: by 2002:a05:7300:c87:b0:387:435c:c225 with SMTP id 5a478bee46e88-38a72602cfcmr3746762eec.24.1797542945830;
        Thu, 17 Dec 2026 13:29:05 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm24974372eec.13.2026.12.17.13.29.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:29:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, Yuho Choi <oss.patchbox@gmail.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, 
 Stefan Hajnoczi <stefanha@redhat.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-block@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261215180458.3089298-1-oss.patchbox@gmail.com>
References: <20261215180458.3089298-1-oss.patchbox@gmail.com>
Subject: Re: [PATCH] virtio_blk: set up the queue locks before finding the
 virtqueues
Message-Id: <179754294485.558498.1466614827983601481.b4-ty@b4>
Date: Thu, 17 Dec 2026 14:29:04 -0700
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 15 Dec 2026 18:03:59 +0000, Yuho Choi wrote:
> init_vq() initializes each queue's lock and records its virtqueue only
> after virtio_find_vqs() returns, but the virtqueues are live inside it,
> and vblk->vqs comes from kmalloc. A device that sends a used
> notification that early (the spec forbids it before DRIVER_OK) makes
> virtblk_done() take an uninitialized spinlock and pass a garbage
> pointer to virtqueue_get_buf().
> 
> [...]

Applied to for-7.5/block, thanks!

[1/1] virtio_blk: set up the queue locks before finding the virtqueues
      commit: e4e0c57b3ba9268862cf8feab23247bc02ef1f75

Best regards,
-- 
Jens Axboe



