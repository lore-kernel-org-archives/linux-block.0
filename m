Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013109;
	b=xe/UIWSEedhUkG1k6+NRSJQjdLI9nd1CzV+NaxjXjW1HVNHi6g2+Lhh2dIKA7ulCCOYy
	 E/ykGfinOeNlaTs+sdgy80MQXQ2ACgXjmtyhP6vI1Kzxjyk/U9S2/4aCjzmEcMW3u0oHW
	 oaycQaPVgI+NludS9Kbu7Y7kKZU/RqceCRTA75R1jUcCoUnrIf/wit8XoZAJk2NXI/nsi
	 Suzz78fJ8K5YNcl+i/2xlD7REouYT1GE90AabXl9wOf7Sf61j9taP2RZSZLfc3zD+ihOr
	 fYWVucv3DLziugxWctYkJ7XYxJm7DBQAjh6KHmklgjYqSGGX5laFSH7G1SZeKj2K5xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
	b=RHfZcclFfjdGl5B/IpC4PdJ92/pG4b7R4KeNoGVXkebX4I8/v4Ffi50Pu8AFLje41bZv
	 UYURKWmncQXbLvA/sOORNsRhJ68Y3VzPQvNb2aPIZ/kc1OozoU0Jgzp+5WMzb3mOlIpHY
	 mUdUUXbPT10nnZRwKz5sHa00O+Sbq04SGt96I+AtT2m8XuRETY5/4Wbh6qShGdWuJXGyw
	 z3Z3TUFKtBfEonDLd9G3VWoXi5oyc0wp9u8jBApsSN13J6tlmNI5a4uJJKGixd+xTmVWS
	 iornEkpNbbhJDzPkNTkN0WmUtLsbBRXdFquR1lgekt1o8Aw0ZUUoBzfKoyVa4J10s7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iDvrLfnJ;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D26606A327
	for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 18:18:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7D26606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iDvrLfnJ
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so540073b3a.2
        for <linux-block@vger.kernel.org>; Fri, 11 Dec 2026 10:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797013107; x=1797617907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=iDvrLfnJrokjFSHZexz55/koiMhQAbY92Md/eKYSiy/WlagX1bOAb5IJXQ5cRtlVTI
         hTcM6UONH1BqzENP8qmSiPFpgl0dPvziZ6d1Rweaf9BoYR4JCv32IxdB44jg4ZPXw49C
         azMfEd3D/aWDr1VK7ZEAODtlvZDws2EzCfDT/AzjubRAmspqEGTY4YM/tAqjptCrPZ7F
         HWQk5pjwRl14GeyefkvC/XfjohFXOWgQSfUd27q+f8RCAFeEx892Br0/NlONd1nJH/L+
         sW2ZeNf0ny4lKWt3gx03ZOSXFTJ5t2+pMubdixX+rgon3oWqNFe0Vd7kGjn6X2sOqGEX
         9KIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013107; x=1797617907;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VEwj9q5i4bIc0UHkxPuVF1fYWnx5z8Krbu8zdNTWQhw=;
        b=2zXDUMi+9S6MuEM8Jf4KU9T4AXVOgTGRBszqGgBIxwJeZ0r4Kwn+deYi7hQvx8PZHK
         a4W7JncjojbXnkM02Kdw9cipImf9kkoCv59fOb2pjaukYg0UJM9/LdL37fO55AL6ykRJ
         RsZF1lzs1HTpvQC+9LKpgQChC7HdHoibnV2lKEmvnhztv7/X9GFl2orDW5tDzr5wFcqc
         nTa7MnYdtFhVENpF7Tm7qM5vyLl02nr0ttPwemaVl74FEbrp9T5CnzuEpzvtDFVYk4jR
         5Ezu3uYvGkA37AnOWDLw750+dYNuUKlvUWmdSAT0rdZqrQjlcelEqNaJrPwL+e32/RRe
         R9UQ==
X-Forwarded-Encrypted: i=1; AL+hErGq71V7EjakZorj7uyhouY9f8I9WMF3PAG/8++W6J+cdsps9hW9xIUd7wlVhrhpyF9TWXz/u6pAusBuRg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGP6W9RC0b6ChNxOiu2cTXOMteBYQNKz2XOAzrPpGbUqt062E+p
	JobEf1K5xJH7w1N2kUBdt4M5h+LjQhTnRdmYL/c6h6puRx5s/TyVTcsHYpK+rcD3trg=
X-Gm-Gg: AZFdTZe69yHLJtCrSbBjy2FnXamoSEg9PAbETMOCtCFS6PRrV9ngEhPBl82yi3cgqMM
	xBdTWdgDX7NceM4ZhXZTkvM4EcfJd427VmVUwjEWiqiBm99L9ERLpJYjQpcWTPsliqsbPp5W5KO
	XlBOMWxuvQCUFZLo9cGw7Q5rIJtt0yoRXxZXoMU7+Woe8k5qGo5v8RpeD0C8l+3tKO+nACO9SyU
	AJAqpssFjw+zjBJHJpkJJGOxJO2uzw/jIE7wYKWz9NtZi05bNUtw2fVBVSTDOjV5pUS647Yh6Im
	8gRT5KhNr+WEV3Ds24CGC+0qYBd0WSBHN9I7CshX4H/4NfFiXZAw53sToiUmmDENVPXSl+wDw1K
	hDXFMPJeWQ4xxvzxhKWTur9YPi7qPjL+fjjcTrG1hXamTTuJaPNaKckaT6U4WnwPBk8TQOferqi
	U3gr0UL6Pau8DqJIMoCsy6EkbfhtQyPaOztrKCLHOIX8ZnR5BmU0YIiY2c1ybH4fz8BZSsQDwTd
	Y/9T1R/7e1dXl/TTc3Sk5hzSYC9lIoaSn12kCOa8BUc8MFNXuJdC0fTzjI4qgXIfrg3j66fPqWP
	6a+tOnBh9WdaVZf4ELsBtB+J5Z11EIlUlfpRokmrbwzP1i8qYiADMqoTyuBf4iL4DwoFMnbpJG1
	9UQ7aYBbtiYcDtDwdBvrktay6DXlbGIaEbiPSjPHJDCOy0d+I
X-Received: by 2002:a17:90b:2d07:b0:3b0:a9de:9884 with SMTP id 98e67ed59e1d1-3b8ba834a49mr3024328a91.40.1797013107081;
        Fri, 11 Dec 2026 10:18:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3ba213sm2983203a91.2.2026.12.11.10.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:18:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, Chuck Lever <cel@kernel.org>, 
 kernel-tls-handshake@lists.linux.dev, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 Dan Williams <djbw@kernel.org>, Vishal Verma <vishal.l.verma@intel.com>, 
 Dave Jiang <dave.jiang@intel.com>, 
 Alison Schofield <alison.schofield@intel.com>, nvdimm@lists.linux.dev, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org, 
 Donald Hunter <donald.hunter@gmail.com>
In-Reply-To: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
References: <20261211175147.688458-1-christoph.boehmwalder@linbit.com>
Subject: Re: [PATCH v6 00/21] drbd: DRBD 9 rework
Message-Id: <179701310545.224513.4553994912975101578.b4-ty@b4>
Date: Fri, 11 Dec 2026 11:18:25 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 18:51:25 +0100, Christoph Böhmwalder wrote:
> As discussed in [0], this is the DRBD 9 rework series, for
> for-7.x/drbd and linux-next, and later the block tree.
> 
> The in-tree driver is DRBD 8.4. Development has continued out of tree
> as DRBD 9 [1] for more than ten years, and the two have diverged a long
> way. This series brings the in-tree driver up to DRBD 9: multi-peer
> replication, a transport abstraction with a TCP transport, the new
> state machine and meta-data format, and an optional DRBD 8.4
> compatibility layer. The patches are grouped by topic. Some of them are
> large, because they replace most of a file.
> 
> [...]

Applied, thanks!

[01/21] drbd: mark as BROKEN during DRBD 9 rework
        commit: 894be69a45c91af298f126c713b9f61ba8ef3505
[02/21] drbd: extend wire protocol definitions for DRBD 9
        commit: 35ebcc2cdce61b940fb54a178f055fbdfe79a174
[03/21] drbd: introduce DRBD 9 on-disk metadata format
        commit: 6a6d50ffb66833017ba5cf7daad2977b7bb6841a
[04/21] drbd: add transport layer abstraction
        commit: b45a1a6de49aad806dbf91d81f74e89e13677dc1
[05/21] drbd: add TCP transport implementation
        commit: 51f6f616c5e0815adaf80949d063c9c62e63b984
[06/21] net/handshake: allow the DRBD TCP transport to enable NET_HANDSHAKE
        commit: a2a3e16f2b4298d2b33aa4ca64e30e3be84d82ca
[07/21] drbd: add DAX/PMEM support for metadata access
        commit: 4a24085dd66565ebdf65887cfb7e2486630eed4a
[08/21] drbd: add optional compatibility layer for DRBD 8.4
        commit: 1004a2b661ad003fadcae1578c3ecd988369043b
[09/21] drbd: add application/resync IO synchronization documentation
        commit: 3bca0312a83ba03c85b0a6e723d9a15047008be7
[10/21] drbd: rework sender for DRBD 9 multi-peer
        commit: 4412307386aeae6fdcc2f8246bad8021e9039a58
[11/21] drbd: replace per-device state model with multi-peer data structures
        commit: cd4fd315fbfa1b3918ab6e8aa4573a1cec9d646a
[12/21] drbd: rewrite state machine for DRBD 9 multi-peer clusters
        commit: 398e6c7c2c0ef7cd3a0afe3400ff43ceeb35e287
[13/21] drbd: rework activity log and bitmap for multi-peer replication
        commit: 466cdf600e8f687250cf0f0839839fa59f4528a3
[14/21] drbd: rework request processing for DRBD 9 multi-peer IO
        commit: 84026f05c0515223f161d20891e8a655e3f223f4
[15/21] drbd: rework module core for DRBD 9 transport and multi-peer
        commit: 0375d719bbc305ec56da236a3673dc6719f1b0a0
[16/21] drbd: rework receiver for DRBD 9 transport and multi-peer protocol
        commit: 51f1a95480b8f08c0f887bf02cef4a4be9d786cc
[17/21] drbd: rework the netlink core for DRBD 9
        commit: 4e54202c982ab38e927d14a2592dff07d364a2c8
[18/21] drbd: serve the "drbd" genl family at version 1 for existing userspace
        commit: d4a205c7379a7da8af6571c5f62a5b6b6e7bbf0b
[19/21] drbd: add the "drbd2" genl family
        commit: 1af33f80c430fa50587dc9bd885a5f8ac49bfea2
[20/21] drbd: update monitoring interfaces for multi-peer topology
        commit: b973b4ece519a2754767d53ffbb288dd1ac30fbc
[21/21] drbd: remove BROKEN for DRBD
        commit: 28528f9c58dca69b99afa308e9e0f5b64693d7a2

Best regards,
-- 
Jens Axboe



