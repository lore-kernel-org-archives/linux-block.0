Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833878;
	b=qbi7ulsnHi/SPike8iZX30ccOK9LAj2fK3qvlNCBMpNjpYdABHPpPUxKMWEqsnyzJ4A5
	 CySGTMgbmXhsPkGF+xTLCX0cwTcJ4iuUx+duR06S6ZWWU2SUEFmd+KFMnWH2/BQ1j+dZi
	 6OsHY6AwsO1tWzKF/vE981aWnB+MsRcT6UCAv84kF2Z6AuVhtKtTPrsxry+Cfl9k+pU7L
	 kmsjIkFuDnygEp44xruNxzGvpQBMYT1RvMVMzTC4wBpE+hXlz3PAt1OYcFy6y5XyItwv7
	 sBJakNPYZ/0RgwVBAMvp9f77InC3dOtd9ukTykeaufomirc8EAYTgUpN6ssPmjrvzvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
	b=F5flzmFG31fCJbadStw3TiLEMdIzwiKh9yff3frA/qd5cDFjOjw1JtI7mqB+x0XKkSAD
	 H2yNsYL9IZmN1IhWCjwddqUmfkYtG+9iX8hpnGQ+WI6Bbv6e4eRIuaY6+nnuIrGhGPsTp
	 mlkxSM/3QAOzUneLVOIOmqOJriFxj0Q9TgQvAp7RLnhUQwOAjh3DUJFqXvfIMgufQ6PJF
	 loyd3FocYZMOdJmdR/+m6td0z7dIkALdITCZBtceD3ryI3OdGdbRLP0iv0JI4ARW+BHsu
	 FmZFMr535rX1ja3AiaVJx6vVYaE7QnlR9X3cwsPymFUOe4VhH5rbHwOSDA26xbjDNbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUoynP8C;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A01606A683
	for <linux-block@vger.kernel.org>; Fri,  1 Jan 2027 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A01606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tUoynP8C
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so59397685e9.3
        for <linux-block@vger.kernel.org>; Fri, 01 Jan 2027 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798833876; x=1799438676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
        b=tUoynP8CPqz/cUNQrfKarNMttRRty+Qwz2xv9rn3LC2HQZ97dK98bOC/0DPotKafIL
         CtASl/GxWAYC5zFRk2/LB5R1Ikpf/KKBXSAAQBZTxkTV9WPQyd3WoXw1nMeOlck/X648
         sOpBxh3QAkr+8a9WONW8oeuAkDIElxMLFlpcWZUubiCRgukMGMYzLLXcwlHKlE1uoZik
         8YstWhU0Kv3OvaBp5Ue0/W9A1KFMzzQC9qAF0C/XBy/A3ROszIAUCdJ2VOdpPGC4Csbr
         6WaSfcfrh1OKbWoWao9DRFfr4l/A4jC8TBbxX2tMO3rZvkhQJgwsWLw9ZBijYoZf3s6/
         RqkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833876; x=1799438676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tei0z63Z/mHK4nUcc/hJZPj+z7NkCvJzXzHgbvwu9j4=;
        b=Y+PlOX0+grLNIgAe4Rfi+popZ4Wvr7+T1wSY+xhBBihPc1dJfEkc/dvE+Igk+R2txE
         Gpyuk2m9l7AENvvXqjgqyRfxa7Rf6U5KOfbghTl06p7ddax2bsfmvsqw3/LBZD0FRJyw
         YUTOe0WWflrlsh+lA3gFBjxoVM7mP+QJZBGE1ZQkAm6NXOtcbbVOuMwvfMNjx2nAHhvO
         TEWmwzkp8UzVP91QYbAA+KTxhoFjVbB5L7zeo/GN6BQRpo9/HDPAskicpkdQ7gO9Znzl
         2eTX90gOBapxGjrts9imJ83fltvxOqdsf0WUBFhnXSVob5OaahoM8q14BAhHUhKaJhhj
         vDQg==
X-Gm-Message-State: AB4q+uGpwVEqJdvxLLfa3OQnJ3wTc+pFgB/FfHZ2GxCEoHZAyj0/mKa9
	XVCClW0ZPOo27MlaKACH6LmseQzgscBlOp8vJQGg5iQ/AmQrQOYJW2E=
X-Gm-Gg: AZFdTZcpkO/s0T5Jc/S/zK6nWGnuZPf03Qq7uL7PcrLWy7OV7UtTsII+GSiJTSTv5iM
	EXCXJCyS8BD/UpXjMTWwZ9SLQFTkyhdHqDZv55q3elrK5VoM4PHrg7nCIgeGr1UFRXtfjKydPJW
	IxoXrgkbUD1V2Drd7O5Q0MVTVyQPdxlYS8u0XCNhdNOqy4qbkQ1QQQ5bim5PCxytizsEqkuZyM7
	J71zfgIuIx1jgOlkCEtBbpRsIDXTG1BIfbrHoOHItqFFVsAVNSwTcXfb6cf8EY6L4rqFUCxcgpz
	4tjmmB5JmU0pfGxk4b16UhFqAgOnyXUh9DpL+P7doN5+KUYtIcJlvZkBaR72Uf13o6iiZs25BrY
	tpi5K2dfrHLQjiE1R4PrC2daXDdTY9TNks4SETZeZVtbMz2Up4siyxDLNRhJxJSkcwtkGMdxtxu
	OgiEuDiFy1d/g1q4KPIU7P+llO5+94zpCO+LDAcbB9ES/KbUCOBdivGvIu/7xn1v9ia9M+EC3kp
	MnYRx1FoE8YJTC4ufo7dnQM88iSuDKyEHzDa5U25nAZu6rSpJ21m356jplMOC+ZtI6iH02DuDfD
	ZcXWmpi541am62JoqHxlkmgDn0lyeeiQxB5cmECTc1K0wpt4My9H4wUwUaJL8+yHIBUjDTPr+wH
	gcAU09eAS
X-Received: by 2002:a05:600c:37cd:b0:4bd:d20f:7996 with SMTP id 5b1f17b1804b1-4bdd20f7c6cmr492888225e9.7.1798833875997;
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
Received: from localhost ([2a01:e0a:1234:700:d3e9:f438:a583:5cbf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb3sm135338925e9.1.2027.01.01.12.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
From: Theo Brigitte <theo.brigitte@gmail.com>
To: Coly Li <colyli@fygo.io>
Cc: linux-block@vger.kernel.org,
	linux-raid@vger.kernel.org,
	nvdimm@lists.linux.dev,
	Jens Axboe <axboe@kernel.dk>,
	NeilBrown <neil@brown.name>,
	Yu Kuai <yukuai@fygo.io>,
	Li Nan <magiclinan@didiglobal.com>,
	Ni Xiao <nixiao@fygo.io>,
	Zheng Qixing <zhengqixing@huawei.com>,
	Vishal Verma <vishal@kernel.org>,
	Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>,
	Hannes Reinecke <hare@kernel.org>
Subject: Re: [PATCH v2 24/32] badblocks: return the actual number of bytes written by badblocks_show()
Date: Fri,  1 Jan 2027 21:02:45 +0100
Message-ID: <20270101200247.4102426-1-theo.brigitte@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101181141.463524-25-colyli@fygo.io>
References: <20270101181141.463524-25-colyli@fygo.io>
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

> When an output line does not fit in the remaining buffer space,
> snprintf() truncates the output but returns the length of the
> complete output line. Adding that length to len can make
> badblocks_show() return PAGE_SIZE or more even though the write
> stays within the buffer.
>
> For example, with six bytes left in a 4 KiB page, a ten-byte output
> line contributes only five bytes of text. badblocks_show() returns
> 4100 instead of 4095. Sysfs warns and clamps the count, while
> configfs rejects a null_blk badblocks read with -EIO in this case.
>
> Use scnprintf() to count the bytes actually written. Stop at
> PAGE_SIZE - 1 when only space for the terminating NUL remains.
> This preserves the existing truncation of the last output line.

I ran into the same problem while adding md bad block metrics to the
Prometheus node_exporter, which would read the bad_blocks file on every
scrape. Since commit f71cc65c01bd ("sysfs: upgrade OOB write by buggy
.show hook into WARNing"), a plain read of a long list panics a machine
that runs with panic_on_warn=1.

I tested this on top of 4282ca8931bb in a QEMU VM, with a RAID1 array on
two brd devices and up to 400 bad ranges added through sysfs:

  patches 1-23: with 400 ranges, reading bad_blocks triggers
                "OOB write or bad count 4108 at rdev_attr_show",
                and a panic with panic_on_warn=1
  patches 1-24: no warning and no panic with panic_on_warn=1
  patches 1-32: same as 1-24

The 4095 bytes that user space reads are the same with and without this
patch. Lists of 0, 1 and 300 ranges fit in the page and read the same
before and after. I did not test the other patches of the series
specifically.

The test was written and run with the help of an AI assistant (Claude
Code).

Tested-by: Theo Brigitte <theo.brigitte@gmail.com>
