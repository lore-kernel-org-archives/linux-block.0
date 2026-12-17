Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490442;
	b=j/QW/g6bC5RufO6JCQw360gyeF6S8QekEyz1MBHFWnbJNZzhryzGZMztRlmc4efKy26R
	 1ofo1GfGjH/Dlwde6B86illnmpOPn0qeS+fbjghp+KnziEXTFB3iMbwnnxY96+TfZ1/fw
	 tlZhMBPpW5M9iXcdurq1mTxU/Xp5Ia/lQeXRoqCteZiTKQQIT2YUYsoVzO8eBxJ/8BgCk
	 M3l4eyklKPBxxDJEsH1+Kb73UsbipapGEAiQ9Kmf/a4K+hOKBreXMSTHv6Flyu6C/R3VF
	 RUXw5H5tp30A5IZTUUU9PS0vAP+ceBcpwOs4IcM/rRqJgPNoigXfsUQUIdgpqegnfQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:Date:Message-ID;
	bh=9aD6mIPpIAqocVAirsjkZn/wgWIk9RPrKd5ipY0Lxvg=;
	b=19Bia9QvqMX8wXtWzTgKSgbbE/GFMg+yPnHAkwrSItvobCnbUINikDhx1jQtlGsiyGRr
	 sGXYEBa4Li8Ii5SKIklY/j42Ph1WK2M3BuTyuNLHspp74UAL9OHnzYrRRr0OJhkcfPRHi
	 RHSrR2m/Jn8mlsBXEu3GaUVmr8O/oo29DQOoNZdDtIoypEHaiFlzDAzh0+ToIskLqibcO
	 SqVAdcEnoGGVAmLJuWhVQYco/GlAfTuqJD+DSf9/RXzQ+B9k4GulG1VvUxm7rc7Zg50jA
	 T3+mP+AN76EZzJ6y9cYLonKUZtuemCOoLdDu19RLHsmdO18dC6EvmaTDq5KygNibyZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bkN06FF;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8DE1B606A31D
	for <linux-block@vger.kernel.org>; Thu, 17 Dec 2026 06:54:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DE1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0bkN06FF
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f05b465cd1so2442465ad.3
        for <linux-block@vger.kernel.org>; Wed, 16 Dec 2026 22:54:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797490442; x=1798095242; darn=vger.kernel.org;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9aD6mIPpIAqocVAirsjkZn/wgWIk9RPrKd5ipY0Lxvg=;
        b=0bkN06FF4ZxOCvAH9muCvAcG9UK01K5+/eD7wQj2VK4DH+Q0PUpye21eOTC2JghZlB
         V4dgsJz8Q0UP/aTOnb9pP1oW1/m2te4u5fTV1X11S8crRDHqo8ZkILO3Fi3ecfLcJATS
         VFLW7ZLIWEj0WwzXL+7H1VezwvNQmy5xT67uGG6Co6XltZGT8BQs5evtQ3ZxeLjsuK0W
         5aECr5U+jRROKb7fWTdLjIi874mjksGlRodsDY4z5GiWGg57bW7ANBYFUV+upJmei3Qo
         /CnObGLZXORVY0TlUcUIKYrLKXcr1dC79l/0sKqk0rMjp8JEucp+IcLiLfka5fa4hYAB
         YKlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797490442; x=1798095242;
        h=message-id:date:mime-version:content-transfer-encoding:content-type
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9aD6mIPpIAqocVAirsjkZn/wgWIk9RPrKd5ipY0Lxvg=;
        b=uBnQ9nqPkEBaerZ8QYim9iJ4nZtI9Fymig2ochBhGIrMnDjgFWn2qONdd4zWF3B2bY
         OF9+B7DUWYoIqBJZdBtcji5a1ZYVXfVGuBf0oAF6UU1Sv4U20YaUlGCBikYIEz8vTDFS
         9z1Hie6OgNgzauCzpWi1n+DmfctfzgAQ8qP1xrBGnVqwh8oe8I3g5NEwbNZyBvW9fPDZ
         EiF0cB+Zxl0YwoUOd+N7XDf3fHQg2pFQnXo2REVJqtIy6bR0rAXGI/KhWBw5FemQGysd
         b9vJi9pDU0p2V/xo4+epSFSuAlp0olT8YNAwX4V5pzjqXgngj58g1U266qMkPhzRCxuI
         oEmg==
X-Forwarded-Encrypted: i=1; AL+hErEo4zY6AZIJ8Bt3fMKdFjSKQZeHE9leMsVgbKtNyHKysE1Zoh93G7XwmEWCdRhkwL2elUIsIwFgNDhWuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWmu0TRy5InX4QTA4h9PcaBsMEgtxpG3h+Pp/WPvqN68ludzmq
	wsSg3eDTL8cI9WZdGG3NOz0oefuugTMVDpSM/wFB7gfQv46Ud4ZUHe6DCTtCC1L+
X-Gm-Gg: AZFdTZcxKLZ+luMcm5L3lxg1e4lyoYxqrUDG/YK7zuQ1WeZOcXjrhoJi9vXewWes1MU
	1wsjQ5bA/oS/kQnO8+1y9a9lSTMzidcoWErJNWxW6IKE8HB9mbP2snB0en9efPS65u9a3eisv8R
	bhSqRQmQlvemt+ww/PsERw8FWcEH7iSa82NAcmrol3sBp7vjFLNvRNXlq3FBR+IIEEY4Iyj9uW7
	peswBJU8soD2IuOXpVaPo+J5TtEziXwqoW3sAINeE591zSOxTEkfqMyBjTmBuHylP8wKkRw/AL4
	LUxBT3nYidY9xj5Mwmi1PMxgopTpYAJ3SMnD8kCXVTajYe8taQVmHt5eTIZ6An01JB4LOw4Sl7X
	v3JiB8u4YFGOQysjNWb/RqiLNCp6QB2v8ZAI/y2FHropvdnTi3Z11hqLZLuyEsCzgOgBu4t0Em2
	jOkigtkFttAFc93/p43E0xyWsaSr1FYM8v8gUHjs0lrIFZKodABvmEIzFRx8HO8DrbCyvOxM79F
	W6hRPi55tXfMeDv1VWHMIwVrzH0YIn/wdFNPls3REgOeKCAnXNLXuPCkp0/7oz9wv0B+6MyxQt1
	0WllFnaTktFzsH6KR+wUInXOqhNzKW5XFaEWVtq0SVDRTb/iPMVqvNUjaMDkIzfM/2EwZ2Sk3gI
	UP7awRrJvZL4rhx5AAdctv0Ill41WCTENZtT9/w==
X-Received: by 2002:a17:90b:53c8:b0:3b7:e5d2:6378 with SMTP id 98e67ed59e1d1-3b97023e2edmr731280a91.29.1797490441777;
        Wed, 16 Dec 2026 22:54:01 -0800 (PST)
Received: from [127.0.0.1] (151.240.142.34.bc.googleusercontent.com. [34.142.240.151])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9351edd5csm14598024a91.8.2026.12.16.22.53.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:54:01 -0800 (PST)
From: Ng Tian Xun <luckilystar08@gmail.com>
To: =?unknown-8bit?q?Fr=C3=A9d=C3=A9ric?= Nass <frederic.nass@clyso.com>,
 Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, "Darrick J. Wong" <djwong@kernel.org>,
 Christoph Hellwig <hch@lst.de>, linux-block@vger.kernel.org,
 regressions@lists.linux.dev, Théophile Bastian <contact@tobast.fr>
Subject: Re: [REGRESSION] block: lseek()+read() on one block device is
 serialized across processes since c0e473a0d226
In-Reply-To: <ayIa_Vy0kAsRujRX@fedora-laptop>
References:
 <CAFgQXt9Z6DJ6mrkhDwbeu3Qaj7F2e2oDOre8cecNbDGjeBCmmQ@mail.gmail.com>
 <ayIa_Vy0kAsRujRX@fedora-laptop>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 06:51:21 +0000
Message-ID: <179749028162.97412.6182481918615916230@gmail.com>

I reproduced this on x86-64 and arm64 and confirmed that Frédéric's
change restores parallel buffered reads. I built mainline db76e4b3b62c
and the same tree with the proposed blkdev_llseek() change.

Each test used a four-vCPU guest and a memory-backed null_blk device
with a 100 ms completion delay. Each worker independently opened the
device, requested POSIX_FADV_RANDOM and read sixteen disjoint 4 KiB
offsets. Median wall times over three trials were

                                    x86-64 (KVM)          arm64 (HVF)
                                    before   after        before   after
  one buffered lseek()+read()        1.663    1.663         1.647   1.645 s
  four buffered lseek()+read()       3.744    1.664         6.501   1.652 s
  four buffered pread()              1.663    1.663         1.647   1.650 s
  four direct lseek()+read()          1.663    1.663         1.651   1.647 s

All builds passed the supported seek modes, out-of-range and EOF
checks, 40,000 relative seeks on a shared file description, and
SEEK_END after growing and shrinking a loop device.

The x86-64 builds ran with CONFIG_PROVE_LOCKING and
CONFIG_DEBUG_ATOMIC_SLEEP. Both runs completed without kernel warnings.

Ng Tian Xun
Work contact: tianxun.ng@bytedance.com
