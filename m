Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297544;
	b=o/HBfw2Yms/HOhXMXibxlyJWs7T7myVD094jTpBL+HhWRxX70BawGxdVYDeMyglb9Cz+
	 Mh6J3HxPn3p9sreaMvOpPV5LWHr6N/uOn/nMeykf6sXht6F9exDhvjVCUG/bRAwTtquRx
	 PMlZfg+63sCUN1JOSxdCT5LPkSJApefklgLq+2Mfu9ZT8CAwMBajF6a1Vx2LVyQLJQKEz
	 d2r9biEkf7dMatBw06m1fHAykhWngpdUReHuFfBRadkaXLExElW1EeKS2dflRcxySgJ/W
	 FK5cWkCtzC7clXTfNiBrzWyXGXk8pGtpayINxHkYuA/4CSJSrhFdgqg8J95r+/iE23Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
	b=lCaNGcNbKLHGVrX+3PiMdJV1gbaeyAMQKBj8TP7Y6AKWHDaMsOA9vQliPeF+84j3Yl3C
	 rTn2Y+u5rH3N2U/tS6sEj7t4XQmAXPmifIhMRUhHd1PAllYPTWcdaE77wiofn0Vrg+9UU
	 6A9852UKyinOUA0wg0WZUjx86YmSBe4Qg05ze/GjfHTKFfMEt4j+zQrWgX4litXy18zf7
	 Acpcb5IiIsEAeHNFI7VnNre84H3w2SqtcM5Nkjr9z5vS7PZzHEsUW6zISqFUdFFpUH2lb
	 cFCvEwlcI/xWtf5NOTBBT5b7u7XPF9JNBhrjcrtUuZuYm+T5Lx2jSgSUxgjGZpXneJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="oOR/DWvR";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85120606A31D
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 01:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85120606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oOR/DWvR
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-6806c12999fso311022d50.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 17:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297543; cv=none;
        d=google.com; s=arc-20260327;
        b=GE+iujYybDH3nogbnkDKDUXioAF8nMwCPm5KyEb36DWQZOlJWcjef3rMXWvcVhqvz8
         QTZofbPIyaYtSbT7TjbcNqCgxuZ+5p+nA870kL+rC57C2vJEY0mYHOSUMUh1n/LiCkL0
         3nI1yAaSJF7w8PGk4aH4RTs8nFlJQJQQC1yEYSr2FdvmsuLgQNUZU2ODnlRQCZ98Ye8B
         pnDdFneWzdEOb4BrfMQzuZkAvgmxOwZRiNnv4IcBBK44M6rNV449/pqygdwTTbhkQVR0
         JeI5071QLOS8q3bjEyCynGIzj1oQKvfVGJaQcy5Xp9SZ5sNBqOnNGYGB4WhkF26/z2qh
         41Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
        fh=uR6QABP0rn3B7M9k0fzdGvvtUa4ZmKiAlmwCT2l53jg=;
        b=LvFBPjORvSgkVttz/aH3rsKNfsPcBOip5lcXn9lLrxmCInmBz8uF8XRqJl4sdic57v
         V6w0EvhIYarVfuYPzI8vEmNofm4bU01odhFWxHCJYuAiLtNc2OLl4Z5OGlMyYwojP+43
         AMQPYeCW4xR2VCEn160//OMVVOtCFuNN633Qv1ZwerBSEb/FMeLM+k2lK+WBr19VKlsT
         mJm7dLQAKP4mT2GW4I+tHaeCxO9w5tK3TPjmxMvsO80LaDMM2Re4xeBKUOTs3azFwMIA
         eSATAV3x9BEQhGMIhTah4LBZ3WbaNq52rPWy+ZlUX/GvNBJqFNu5OQR7syKa4TTzdDjO
         VIxQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797297543; x=1797902343; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
        b=oOR/DWvRZ6QcetQ/pmoXa1ofW/Rh2IHK5KJitF+GbMiVbgJVU1V8L7fwG1DthWee2M
         x9i2lVuRE/ILPbtgoc9lHZR75oW/zzLFBbcwBHjjluE0wvhSxB6mEqCDDx2o3Xs/bfGl
         yz0j04ZeMJBECZ2IVV4e8Jb1LZ3POemVDA5Lul84GP8gb1V9IXfNN+sJcrKseG9DP3ob
         S4PucV0tdH/d87PjLMrw0mWY1BgvPfAXuseg9yXudgFcBP7qqv0whmWmrTwqujb2Xerv
         6uxLWjsLooQ0QQ6fsTZcvCs2dRpry2aBETivVx2V+O3vHgaL0LIc8+NKC6z+sr5aJkm6
         CJEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297543; x=1797902343;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+8U6do2vAh27FuRgM2u/Uj4Y5ldYW4R7+sbDp4dZ6Rs=;
        b=Srsd7wq3rOXUANJmICslhoQuAGYiGFDp6Vt5WS2vGLR//5b+F5yqaSVjJXzWYPtXWW
         gudxHNOeRemlnwgYb+8nt4O4nv5epdRjQ0+DFtRLdNEV+0B3BpsQo2c3h9NyjhwrWI+7
         aVRt0EoTKfg/IHi9H5/KnC+LBCmuhcuTm2g2D90fLlE8t96M+rnwly3uekYxcvwPQGqB
         PPQrtST0vnSn1tzfLMgC/NmbcgfloOHSuMRwbXL5103Z36w1NOdclUZBzdhIaGo95e72
         +BMdpVOC+K9+HWnfjY2SbEeQ62BuqHRfyE+N6v72AjRHn+bWPZmpmQwjqPs905ktswv0
         5elg==
X-Forwarded-Encrypted: i=1; AL+hErH/ZCr5GODSC1LoMya8GeppFsfThPdBh8lsuQnDDwNU++N1m1B+36gUUtW21B0Cd56UU4AlqAeqxgMgGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEWZGjrhS94sb+JsE0iI56KpZjHTOt50VN0jZyBiCOip5glzubO
	ZyrPoJ50V9ALoFYk23oVbWj+XexwZ9BnhwbVcdwTNdI8DVk7AP4co1UFKvJZsYvmsHbN/WZZ00k
	INQBE7BI0pqJA1Hwwt+03ahAZON9Qoq8=
X-Gm-Gg: AZFdTZdpMFab8iy33JTqrlZCbNczr+o51MtvdwPeoZob4ssiT+geobw4kpG+8UtAuYN
	/Z+qd7tCBRP9K8Ol7qzcu/Moo+BijwNP3Z8yw5omfulIh7kcpEqNMlVY4Hn9lQ3RyYA9R5aMQIE
	xW22DH2+g5ktasl3BiZJ0d2Kp5nvuEEtdMu900GKlZEav5yqc0V17lcXmOmzO3gTWwzGNvIzHIZ
	D3zOcKALPoDmhM5EMj2LqAsyvLrdmYQ4++9gLGD7XNkhqZfH9V/rUtkvKak6yx3zmBbQkJHwLuD
	dPHTNQkLtHYv6e+TNNfpsmhYqPbLdkE6djN1C+Avk24DhuU9hngmHl5WXe62Tq5YFpP29w8fL1f
	P5d2CigZFc+wL6t9cS1/rs1f68u5oYd93jpRb3SBBQpPNRICO8uiHAhARpA5TyvZYPztfiOM=
X-Received: by 2002:a05:690e:400a:b0:67b:fe86:5d5e with SMTP id
 956f58d0204a3-68094422c63mr303938d50.89.1797297543458; Mon, 14 Dec 2026
 17:19:03 -0800 (PST)
X-Mailing-List: linux-block@vger.kernel.org
List-Id: <linux-block.vger.kernel.org>
List-Post: <mailto:linux-block@vger.kernel.org>
List-Help: <mailto:linux-block+help@vger.kernel.org>
List-Subscribe: <mailto:linux-block+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-block+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-block+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: shoshitotitigon mami <shoshitotitigonmami@gmail.com>
Date: Mon, 14 Dec 2026 22:18:51 -0300
X-Gm-Features: Aa3M54rEQrb-VCP5RvShGkZsv5Enjldc8SwiVDnY0v29y4xhDojQWlaFzhwAqZQ
Message-ID: <CAHqYfx+cVa3aCougAnDDdU3nX34q7eCfzEuogYhNGd3WEwkP1g@mail.gmail.com>
Subject: Question about reviewing a ZRAM selftests improvement
To: minchan@kernel.org
Cc: senozhatsky@chromium.org, linux-mm@kvack.org, linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I'm a new contributor working on the Linux kernel ZRAM selftests.

I've prepared an improvement to
tools/testing/selftests/zram/zram_lib.sh, focused on preserving device
state when cleanup operations fail.

I noticed there hasn't been much recent activity around this area, and
I'd like to know whether someone is currently reviewing ZRAM selftests
changes.

Could you point me to the appropriate maintainer or reviewer?

Thank you for your time.

Best regards,
Ciberspar
