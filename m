Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715770;
	b=TP9J/e5yBnm46PYsIcV/sPMJ1OwNC5ph+YIq6eeNemLMTMQd2j1+HugZnSssHh/3LaF0
	 FZjSGL6D5t0QifCkpRxPpXO6gRdSam/LmpIWoHwZ5QzGq8B/472+YlvJIuTT4TDVgRBwk
	 vaXmO34cA7dXY7ZYfWMnnScocHjgXUw0HLjFY6l+2kP/yKxF01rhNRmRyh3VNXCBGY03A
	 +dv3JA4anWg2WuQ/28h707/ypr/XWgAhTGjG5jJTmXDXQxNuCEZ0PWr1H33+Cs9VE2wnH
	 LbQIgvLSNzBXLCrSNg5jVY0IQ1WaCZLDTe+RRsMPlMh6bV5SCaDcVG0ACrNOm6aIDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
	b=Nuan3fPLGNs3uxtGjpMNggk6o1FxD+HArE5bWm89bK+ods4/c0ZJO1amt81OEcHvs0qV
	 qOSbnJBEFcyK0XEi4VticW3Um9V8Y/RdyDB1oCjd8HaOfLUFaPNDzQSO+RVee7tKUoseD
	 Rlu6RDzoMuQ78ran/fnck8hMccoj5Yq3Fun7Vi2B38ZvfncXTbvxvpt8HK2iMNdoZ1Je4
	 b0aA2fHQk/3buW7/Xj+GX6b+PFf/J00XQgV3J1aWRNa+PgQ84T8yrZ3nA2WROM/6IZ1Gj
	 R3KAMexTlDNAIHoj2iO3Wk9kovNlk7QyUgbKUzakqQfSuD4KlGBC1OoSnxljGrhDMaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BF9606A32F
	for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 21:29:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BF9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Fx2saCQI
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38aa699ce1cso617691eec.1
        for <linux-block@vger.kernel.org>; Sat, 19 Dec 2026 13:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797715769; x=1798320569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=Fx2saCQIwFbrIAYcVXJciaCnYhKWzb4mzKhiS4MabdS3e0Jd5sEeArDaLZjN0G9qj5
         ZK9ALYgVfjJv1dfja0Zgcfv0mw13D42KTii2t0WPn4Bt0xQ51RrNok5wLOkJuTDcQ3BS
         VtrOXKROk+yE1eI6LCB4JJXTOB5a3UUfwdccxQjq2JE5A6v0bH3C6BqNiKr6vG7Veabc
         d7PLE7D5fEGtzp0AbiO3knb2Ht6fgV8gJHyxMO0QMdsDtbE7nT77orjf45WLL+Hy0Bo+
         jNLfN01lZntbndwYpfDEGMk6LiY0/k2Rjtcy5DCPfEDi0mPOh6QaYZsi+xtawWOVgbrB
         Esyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715769; x=1798320569;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=paXXpPQ02m28HbRvS3dkDBCZsIPfIJclAw5+5pgkFHo=;
        b=VTv9ukblKDUYnGdIesQnp3r0NzyeGDzM3nRiM77CnT8XBKzLyYFBFX41XDm6EsQEAZ
         b+TgsxwqyCpOX1HZ6ybs/nYU0mlr5k0y3xW59dFLrYwEqfBIK5SKJMqX/ci/VPjwISr0
         mzboDjkdkcr4p1Jsrxm4bsVmzNUe4TXY+uuyAe7NcsP3YTYL85eYWofvf8HDonLtE77j
         uk0P5vjsF9ujp5HSq3eUswPWNGHczplMe+ATEyNxoZlyYgBNTrdvWsrt0c5+i7kfoYx0
         RxfTrbSXhXhMbB3aw5uwyKxLMczDl8vRXmyUvmdxzeW3DQmRp2jyMHJnOEU1R5DzBtl3
         r5FQ==
X-Forwarded-Encrypted: i=1; AL+hErHeC/1WK6OWhWCejtOM4o5p+wmhqlwbF2qKyxgtfk0OY9wZ855/6cq1HIn9ijq9THztcBi4/UjyUjUeMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHm8qsBCNCyKIBL7OaxWy7QstBpWMcIJyvYbjZxRWPlmDzad0f0
	CnAzJZIKpmUHLfO2KJvaPPqnCWfKdz482yvhq10vfh4Lv6zdyQ7LgG/ETb3wP8TQD7c=
X-Gm-Gg: AZFdTZeoWwjdiUKrwf+23a5OQkfCAWmxO6kFjh9xbvU0udrUm3cO2gx+fz2TQDJy1R/
	YzwlIR7dcLkvlUKpmQnS9LHoGeQulf2WT07b/+1BA0sOi+C0XdomRYg0PuumM+SipgE8w1/Ff7P
	3x04aR2+91Byd8+ISbJ54bimX47v/ApR2FMMk13kBtZbJsGqt7PtcJ0jEAARSNViYj4/GLkPKCy
	auZYwqnftTlYwjehBXWJA7BdGZxAv7AHJLRwTLeyg376YROXMqtWWI8TADEABCl0FkkQjUo3vN+
	dqZPwEtVgz6rN9h8dj3O5Y0Xdn7eISmAgbyGqkF2TO4c2ZhoIYYm57hpGuhNf86wZMa3YIeP3fo
	CFS5uq6xxvddNwKgKIZyrXYVC5zpGE4EduVGBciU1HwrufVPlO2+yftCOV5oarGueq5J8ww8nfL
	87UyhL6h/H5RCUVtH/MelxokKLqP8BFEA1R9GCRFBbWqbhmcVKDK14Mms3/GSdIsCr5ycIpT9lx
	EQqyeDM/lqcqvlyKCBuh1KjvrXG8VSpc6E/sD7v5RrAZFedhgvGgyGTxEv7qjjK3zHno+i3oPlh
	Wd3OVHpLQmsm4j6J6FK7fIf2TfOF7YOO4UkGu68oyXfAcAyfGN7FFwuuEAtC9LGiJRbLLi+bRiU
	mjDe1fISnFf3xqHss6vex8ZEjWlqyBSXsY8J3P3ACm0DVdIN3LCqbI8SyL0hqLXFzKM8XuQ==
X-Received: by 2002:a05:7300:72c3:b0:38a:3d57:ac0 with SMTP id 5a478bee46e88-38a99c8bdbfmr3760366eec.0.1797715768623;
        Sat, 19 Dec 2026 13:29:28 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394418sm9020621eec.27.2026.12.19.13.29.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:29:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Ming Lei <tom.leiming@gmail.com>, Peter Graham <petegeeg@gmail.com>
Cc: Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261213154052.eebd759fb7418dfc@gmail.com>
References: <20261213154052.eebd759fb7418dfc@gmail.com>
Subject: Re: [PATCH v3 0/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-Id: <179771576737.1184632.5697376169841825704.b4-ty@b4>
Date: Sat, 19 Dec 2026 14:29:27 -0700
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


On Sun, 13 Dec 2026 10:40:52 -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, matching shmem
> zero-copy writes trigger UBLK_IO_RES_NEED_GET_DATA and clobber iod->addr
> while UBLK_IO_F_SHMEM_ZC stays set, failing with -EINVAL or silently
> writing wrong data if the bogus index hits a registered buffer.
> 
> Changes in v3:
> - Patch 1: add Reviewed-by from Ming Lei (unchanged otherwise).
> - Patch 2: simplify skip branches to exit "$UBLK_SKIP_CODE" after the
>   echo and add _get_ublk_dev_flags() helper in test_common.sh (Ming Lei).
> 
> [...]

Applied, thanks!

[1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
      commit: ad78e89530c1569bea8004a43c31213f9125351d
[2/2] selftests: ublk: test shmem zero copy with NEED_GET_DATA
      commit: b4157e095cd34c055d821541deaec9dab2d71209

Best regards,
-- 
Jens Axboe



