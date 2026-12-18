Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608699;
	b=dV+kPDmWWdyOeIM1P/oLOL+o5YMLTv29Bqu+d2DzGSttbfFzrwHHGBeqjPP1BGQHFmXY
	 /c46eEHjtJ5U79llMoriEJbM8ZgYV1xEiQWLW0g5b+6eyYBQWZW7Vr+z9Y9GfI5c6ONgh
	 GNHlnL8y97lc8yO+ePr0Y+PYbHRvmypVYAlveHmP2o5zAwKg/+d99WseoVzqKbGJl3Got
	 UPtO0LL9L64O+SNt2+qybL6FksDK+LyYB9LX86SKoiqNvC+wUndBjfJTOXNlHpt2y4rDA
	 ZTYxaBhezmSG4RU394YuuwJgnNwr+IXBVEx9NhIEYJlw3072cGcPV+tlnJ/2JFiOuIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=htgAp+c9UJYw4cja7RsHk65/Pb7IT1PobttcgJzBnSA=;
	b=a94hVMUY787j7jIz4jf28xP0ZiiYj/gUL74s4TKdRK849Y7VA8JhPmqCX2I6NwKhL+i2
	 42RRqgxnk22eDV+Yb4xTpTDj8gimiXr2N1vylmyPgwcAiR0KFPUEVmKcqIoRhfGAdDP/8
	 SXQlo/JBYGLONzJFFdZ1UIyAHWpZtZZSM8C9Zaoiyp+k9Ydl8bNA00qgugQ/khO102AAR
	 +Dfr8wSZg0KcLPg0qa8CjkV/tcWDVoGNyJa+uJXuSyYMYllkvztokErQN4qehDjCiZCN4
	 KsBmLQSRnqUZPEwJ3iZUvABe/rRa1HmKjOZQyhY19oHgIlKmdzWxvj/RtFV3QN+FaJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FUoaiHOk;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DAB2606A32D
	for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 15:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DAB2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FUoaiHOk
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-4d198f1a591so1391689b6e.2
        for <linux-block@vger.kernel.org>; Fri, 18 Dec 2026 07:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797608698; x=1798213498; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htgAp+c9UJYw4cja7RsHk65/Pb7IT1PobttcgJzBnSA=;
        b=FUoaiHOk8YWmWG2vasIqUqb3jPuK+eiyExqwdKrNvKW4L432ri282uH6k3USvdBKgG
         xk8FiW7+Os7qFF3B8Wxfikkjbtwe+AC5/mMLjOGsLvw8FlGO0kLNZFfSa2gJwCGQPGrP
         25pBDzmU5kJaVjgDw99Co2MluujJ0DWnC9vzLUEXOGzSDTbPF+Ozv3a7FON2h4W2UUm9
         +vkvrlzfuEg6vrjKhWucVAZeqAO76iOb3jxl/VSCgLtKM7kJ8Td7b1hGnyVLlQJ+6vt5
         rL3R0sE1kEptRl/D9x4iYztPFZpY4knt+HMcO79ra8CQcWBEPCp+3Mfrea8PTUNKyzUN
         sRvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608698; x=1798213498;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=htgAp+c9UJYw4cja7RsHk65/Pb7IT1PobttcgJzBnSA=;
        b=f35nWII+hhCb4KujRnjIqhLpHMdwi437mJX0tyz6WFtpgH94VbG5gD4BIX3/8kW14W
         2x/clxgl3Nr52hJrSGrWnfzS1ry6Mm+CgRFIJkKW7Tnj0Ee/SX/6CLX9DnzISR2JIpJT
         v1de2DppXokr+KR50KSG6IoUpNiNIvYn/gHr7EcyrCjp7fVRCONkG0AL1XMlfTouMkCm
         Jyb/lCp/rgg4eNpQvKgPXEGQ3Vw9tucweVWoIy+rPc9DfrpojolugD+rv0jhxRgUUWNV
         7Ql0kQaOWY0C9+JYLL0o5fVbnlHc0sq1qF3s23OKrV1CiG/3eoRmhIitz/uRKQ4pyfCo
         AQuQ==
X-Gm-Message-State: AB4q+uEI03LLvkErnXBzJ+VROpXxilmj3EJCWyh9fBLrpJU4pezSQGW6
	3SyIVBsFs9PLjmnSXD8qN/AJ0KZf73e/OGEAWbz+EFA5O0afx4sU+w3Y1kPkTIdZGYo=
X-Gm-Gg: AZFdTZfWcEWEvf4iTVc783jqYWRdzABCkLygPr0WtJWp/jPeaTZyBZu8T/UU+uQr9Zz
	XMIapRYJMkf8R7MI3Heb3aVAHyvjLD16+JA28aNZes4IjqeYUrYpeHjRaUgnTZOqkNLParoTvzw
	BOAU9ebZGD90mhhV9fM3d8tYM+OWnwuHy93PZ8X7wP+IxpMwLEsEpjCfQ2o2Rz1BG7Xyif3xe4m
	wTTSD6tmigHWxbViJQEhg5mB63ORHyyxe+xRz4PaORoDSz7OlDfbFW7DRJFxXbVSukL4GnJaDY9
	b9DCw7EF+tZZDs9ZCiIDr6yXoggluV7L/JrajHPrE8FUBIzapzPS/Yq7lwohBV+Y5RynvMbbmpX
	P5VJKaU19siJCZy981Iv4YNH3GzVd1aKaSOkq/8umLrRto2exrQQ8pEuJVyxemBBlUrL0GNWrui
	Ep3K1OJ4K+fQVrqm9hniKtxYkrd2rgDxPKxqoU+b4YetOOMZRe0ZJJVUtg4Sr0Njc8y5toPYimO
	+i3f8FanFsbmn4TaCg+GXzfe+zzEQ3ns5oFucKphVsN/+kEvgmzqf4LORIjdar7nVXhyv/yLPPt
	w188bwYjnADNWbzF9Kr5y21sZB2ILWzwf9zwk8KknjAZEUOojJmH/lHJMjxwmEiqzz41AOVf9I1
	Xz7TlwiBY9G394tEo6n9ZjRsX9ckMI6R4AeowpycyqXEAxLXstkPO3vsl5I2pbdP/NUet
X-Received: by 2002:a05:6808:17a3:b0:580:33ec:97c5 with SMTP id 5614622812f47-58271d25ee6mr4298377b6e.47.1797608698127;
        Fri, 18 Dec 2026 07:44:58 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d4c39bsm9103897b6e.9.2026.12.18.07.44.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:44:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: linux-block@vger.kernel.org, Ming Lei <tom.leiming@gmail.com>
Cc: Caleb Sander Mateos <csander@purestorage.com>, 
 Josef Bacik <josef@bacik.io>, Shao Mingyin <shao.mingyin@zte.com.cn>
In-Reply-To: <cover.1797605771.git.tom.leiming@gmail.com>
References: <cover.1797605771.git.tom.leiming@gmail.com>
Subject: Re: [PATCH v2 0/7] ublk: make QUIESCE_DEV and STOP_DEV wait for
 the right requests
Message-Id: <179760869632.24837.18366110348790091776.b4-ty@b4>
Date: Fri, 18 Dec 2026 08:44:56 -0700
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

On Fri, 18 Dec 2026 16:24:31 +0100, Ming Lei wrote:
> QUIESCE_DEV cancels the io commands of ublk server with one scan, and
> ublk_wait_for_idle_io() is meant to run before it. It never waits, so a
> command which comes back after the scan is left pending, and the device
> doesn't get QUIESCED. After b79225a8965f, Shao Mingyin found two more
> of these cases [1].
> 
> Josef Bacik found that a FUA write waiting for its post-flush stays in
> flight after ublk ends it: STOP_DEV of a recoverable device hangs for
> ever, and QUIESCE_DEV fails with -EBUSY [2]. He also found that the
> quiesce cancel can take away the commands of a new server.
> 
> [...]

Applied to for-7.5/block, thanks!

[1/7] ublk: pin ublk char device over the quiesce cancel
      commit: 6ba9f090d5376e523a39e37ea00b20d01fbc7f16
[2/7] ublk: don't wait for a completed flush data request in STOP_DEV
      commit: 6e20d7392e86ea14c6a3e20a83cce9c2220106ec
[3/7] ublk: don't skip a completed flush data request in ublk_cancel_cmd()
      commit: a302f0c1a03d626d07a5058f6493350ad47f563e
[4/7] ublk: let the cancel helpers take a drained flag
      commit: 7ab0a7ed643108f55682a9e60eb50a7b8c8e2d9e
[5/7] ublk: drain the requests owned by ublk server before quiesce cancels
      commit: 86ca8cabfa5ec5a0ec44d7f2d8ca8d6d0c2bf23c
[6/7] selftests: ublk: test that QUIESCE_DEV drains ublk server's requests
      commit: 68e73540f64167db5061e8e53e215c1a61fa3e7e
[7/7] selftests: ublk: test STOP_DEV, QUIESCE_DEV and kill with emulated FUA writes
      commit: af99002452cb66ecddb6d348c5718c9b04598e8a

Best regards,
-- 
Jens Axboe



