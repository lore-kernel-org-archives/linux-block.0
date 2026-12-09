Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786537;
	b=w/tsOKbojkZ0Kg6ih/48/j0IlU2RVcK96msLmXCKNMfMcjVEv5KLw+WBNRPNxNtoXpB9
	 KLJCzahrpx6/2POB4ZhluLIdkoqh3OAo3DCkZK7Apn1ybmGvMDJzrsM6PdLH3Iib4jMCA
	 KnVug8trT/T0SBKmpsQ9r3lmNe7BKie7X0cN0xSLe9jXSR0vPKIEr2tEqjpXnC6XdqHLq
	 qmCYLN5Qm2wHuglHdN+ej1JH3hC4+a8nvFdjlRDm+pebzGU0tt9sEZNTpfQcj6DoAh9De
	 vnYWzAeQ9ldwNuRUZb4Ll9wjS64Su5MaSt4bCdUcUKI81YF+82+KpY4YAcATERImuKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=HefDIafk5mqCt8i+hjIj6fSDI2C36WskefyYB/Luftg=;
	b=wrm3quRiai4i/IbN2Va+iACVHcZXb+4HuEjf6UCyg8bzN8sqwRRRta4wscKt+ATsaT5O
	 j6CwD3IzPphKFO3AdbdGZOkJd4KHf8WajTq6hThLz9eYOId3f3HHVZ7fKlAy3MKS7iS46
	 WmsQb2kILQJLF+yWGU29nCoz0frOCjqzgF5pEqVO982ML7qOHP5ewO6bNsOQAWHtjPCst
	 jgAyisTEpiQ7AnSsSECEGU9wvl9RkuEtC7XQHLosAjN1OhRq1d+OkB0ByWBSFMGhWLeCE
	 w/8iIKAR7CVHzU4mmkJ1IgkKpIcVs6D3+a/1gYHPkzoFmSIDcYJ9RP9f8eMVtDu+oTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZBvV9H7r;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9C7606A339
	for <linux-block@vger.kernel.org>; Wed,  9 Dec 2026 03:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9C7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ZBvV9H7r
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38431138772so667083eec.1
        for <linux-block@vger.kernel.org>; Tue, 08 Dec 2026 19:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786536; x=1797391336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HefDIafk5mqCt8i+hjIj6fSDI2C36WskefyYB/Luftg=;
        b=ZBvV9H7raL1dq3IoKYeLnfRvMDAWjHPn9fE+q/SdPdOJLc8PMUVUjJGLU37SAmSc4O
         1VbH41OX0he6apFFms6enSGYcXSD11WBYO6uudazrtfs1vDXl4nqn+5toHt9dk/+7j8i
         /1EUWI8nntuSW8Sx1a71kTdW1Hj0ASECQi20XeTj6zNRhIMOFXaJI+6d+58BIyh/RA5V
         JoJMNuQSVNn4N8x/acwxwMbguihPewHYjCxwDbCBvHIhQ4PUqWg7JMURN/uTCDnd4Cuj
         ItdubMyFdy3+7BbZJjq6Vr0V6qtr3lP9qbZxAxwU1bjQELKnIMqO16B2n80BCeFXsAq6
         RZKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786536; x=1797391336;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HefDIafk5mqCt8i+hjIj6fSDI2C36WskefyYB/Luftg=;
        b=pOHoX512OefxYKp3BLcRl5NycLu2SUuprzYo4ngi9X2/hOIHPAYae2Li8bUP/3tBT3
         LoN8b2m0k2xzeSSfV0yn2nSZFR2Jf73l73MdYpJHnacU6ekR1/LfDbK68xd0xDCS6GZd
         Vg/m1PrF374NEtGpHQGVugBWb4J5jhrg//RrRsmXq41LLCMtcw7K1cGGE0XAzd1dMwdn
         hdrk5pCaRaf9CGG/pEaGZDbu5YsRfFkSW30rb8gSCbReTI1aON1skOvpT+3BBkv0IGSL
         QiHyY9BAJTfAtBNQ9192PPhO0D2vAHa56fSeEvNYjwfPra9oQTIAGA+bOTTuMtQC29Vl
         f7mA==
X-Forwarded-Encrypted: i=1; AL+hErHSjCYZHAe99mR6BgmarLtIlCqn0AYXVyWSfYqADG/ZZ43ImP6og/vptpT2ezoPQfZjgYcnUQMAV3vBZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uF+ip7AN9r/TRWsRKdoEE3Ats5MC7VZQOUgnc5lQANKcmTWE+9p
	7/HpnliEbfcmp0TdQfZFOClZR2ZEAYIERQng8UVVOyNSfDwKBQU4nFiwTMxIKTR260k=
X-Gm-Gg: AZFdTZfk3x/CNUzHnqkJTMhwHvdKXK7KpYuEtVtWaihCtWnxgivlMz5Q6KWTeXMpxeS
	atkSR7xYa/IuKwJJ3h1syMkp/UGITYEuRHYInGwZYNlfEq3M6SUvfWqRzat8iYMKLGYbWEcIyQo
	vCQuSQiKGK3XqFMXmIQm3yJxi9qG3UfFVYtP1qnRChks7Q8IOE3KJinwG/ZneipHgXmv6REPUio
	v4Dh3N51nq5BFzect8iQ/03f8p1UatXu6gl1grzMYF4TQ3kr5Sh7YBsMP3/jAjXMBVMokCb2CE9
	Wl5Gab0l+iHEDW7vI6FMmqgF2c6X2OimElrY+gBI/JzWaMMO589CoI2mDIHJrwcOFKyipmWRxG7
	jKRABLKTpkn38HNHLX1tCaiS10+c036pMwG7Xmbm5693nOjgddWkxUlXQr46q6+F728NWvU9cfF
	aTW4X0E0NpYMw7G4tLRn2KJESW7uzb14GV7h7cAP0Uhq876DZuU4Mb3CcHwMJ3WJ/ZJ+weKB3VD
	vxqUVOIy0Ef3c4gehXIWLh5qG/g5K+3uWQmJpek5sTra79K0dyIcXccM64CA7vPA3kZo9KH+Ynz
	i7KriN7PzDnv5oMnkHlirCSef9GFDSDvpyn6lx53LZcdCOMVF8E5nuiSryVoNpgXsSwRySljbwu
	ly8eCtSjEhaomEN+PVYsXaOAsTq3ufPxdsuuJrWSXMZdYoEfA
X-Received: by 2002:a05:7301:d89:b0:385:8851:fa4a with SMTP id 5a478bee46e88-389bc5ab316mr1678034eec.6.1796786536165;
        Tue, 08 Dec 2026 19:22:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@toxicpanda.com>, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Prasanna Kumar Kalever <prasanna.kalever@redhat.com>, 
 Xiubo Li <xiubli@redhat.com>, Ming Lei <ming.lei@redhat.com>, 
 linux-block@vger.kernel.org, nbd@other.debian.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261201-kbug-l951-v1-1-dd4985088130@gmail.com>
References: <20261201-kbug-l951-v1-1-dd4985088130@gmail.com>
Subject: Re: [PATCH] nbd: use sysfs_emit() in backend_show()
Message-Id: <179678653506.15559.15868327590403583516.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:15 -0700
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


On Tue, 01 Dec 2026 21:41:14 -0600, Anh Nguyen Hoang wrote:
> backend_show() prints nbd->backend into the sysfs buffer with
> sprintf(). The string is the NBD_ATTR_BACKEND_IDENTIFIER attribute
> that nbd_genl_connect() stores with nla_strdup(), and the netlink
> policy for that attribute is NLA_STRING without a maximum length, so
> it can be much longer than a page. The sysfs buffer is only PAGE_SIZE
> bytes. If a device was connected with an identifier longer than
> PAGE_SIZE - 2 bytes, reading /sys/block/nbdX/backend writes past the
> end of the buffer.
> 
> [...]

Applied, thanks!

[1/1] nbd: use sysfs_emit() in backend_show()
      commit: c47a6596d8be8f6e79418d7fdd37510a1540cfa2

Best regards,
-- 
Jens Axboe



