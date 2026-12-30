Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663510;
	b=NeAfribsinkUCjB0PS5H3ZPTVsDWSx/O/ulEwUwIyWnHznCTYN4ll/Kw3FgEFL37CnX1
	 KXwCr1T8sXUtrMz0k4oPypV6YdMVu2lL5K5MlgOMIqkImvpXZII7dpeGPbApPSALcdSDS
	 zJlxOH4+pC9vLyDpxZf+NXV7hrnb9b/Vg8AjOW85JorRTANBkSsoI1KzGBPIMRMI7COUO
	 GqcVzrg+F2Ir/Raf85CQBk6CySOsI5QfFaRlmZ/+cD3YzAIAmRdSoPIPYhfVHFr6PqYIV
	 SXzFtWWTBdSpEIojADUcuB/fgf442fIEDS9YMUAoisTmm+jA5PMsqG2gJjXFWd5jhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UK4h54tNhe6EExeT51fMCEoe8udmjLySKKTUEFP32KM=;
	b=N4gVEMuyudjV/tXRguRZ2FCA4Hk/lfzjuwDCiflP6/ZTZ1NuUvYH0N3J4e+fBFRMc7EH
	 mT8tBMWi/S9O1ZJD4uGN1yTat/MgkIjyrg+kxKuVEnv8HiI8FZ5keDuHa8c62Hem1Sjo5
	 5oklWDXYMTken5+8FbC0jrqECI5BlZ4jfAix9H72nLmBU+KpEMWdOO6WdiGQUJ+twBafz
	 v3+tkhYwKB9oj+IrCvb0V+3cQxpAMS6bZ+qp8Q8ysFTX0r2p6r+EdoCo/xhuwcZSC76HW
	 yrugjSOQnInn0CtfojJfsmKkyzR+y/PRScELnO64VTwHliOEBv4yf62AIo7LfyoZmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCf6PZyE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9785A606A692;
	Wed, 30 Dec 2026 20:45:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCf6PZyE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8432B1F000DB;
	Wed, 30 Dec 2026 20:45:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663510;
	bh=UK4h54tNhe6EExeT51fMCEoe8udmjLySKKTUEFP32KM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hCf6PZyEowh6ErEExcgvAsKlogUEM54EoTTPLY7lBxC/cStQWpl8j6ps8M+5V4Et9
	 fgdGOPqJTc+sX3tYB6xKoiQ4PyeVDi9kEnyS5wgXXZZiGrkw+2356z8HY8OvCXNWV+
	 ZGJ8QmKUWA68SBOHMX6pSX1UORSFKvpdVz2vJy6WN+wkV1Ot0T+Ohj3MviKjTlyB23
	 T3xd4RCn+O9uat7aEl5GUMhoyU1PoBduyJMbsITwUBCn6TIZfjorE4jtstU/Qs0UDK
	 f/9j5omZYOEtcFPuO2JFVx1aQDmhQkMc6GwUa6zag0wfMqob4ldy7H6noAMKbWFKzI
	 8BRwxj2jcar9A==
From: Sasha Levin <sashal@kernel.org>
To: Ming Lei <tom.leiming@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org
Subject: Re: [7.4.y, 7.3.y] Please pick three ublk fixes
Date: Wed, 30 Dec 2026 15:44:38 -0500
Message-ID: <2026-12-30-1-daily-reply-0006@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261229021343.391232-1-tom.leiming@gmail.com>
References: <20261229021343.391232-1-tom.leiming@gmail.com>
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

On Tue, Dec 29, 2026 at 10:13:43AM +0800, Ming Lei wrote:
> Please pick these mainline commits, in the order given.

Queued the two for 7.4 and the three for 7.3, thanks.

> I will send the 6.18.y backports after that.

Your 6.12.y series waits for those: 6.18 still lacks seven of its 15
commits. Could you also send a v2 of it that looks at these?

- 03/15 has the same !(issue_flags & IO_URING_F_TASK_DEAD) check as the
  copy of 845db023a8ae ("ublk: don't issue uring_cmd from fallback task work")
  that I took off 6.12 on December 25. On 6.12 the flag is also set when
  the ring is being closed, so a punted FETCH from the right task gets
  cancelled. If that leaves ubq->ubq_daemon NULL,
  ublk_uring_cmd_cancel_fn() warns and returns without cancelling the
  queue's other commands. This is from reading the code.

- sashiko's findings on 10/15, 11/15 and 12/15 [1].

[1] https://sashiko.dev/#/patchset/20261228135323.3014430-1-tom.leiming%40gmail.com

-- 
Thanks,
Sasha
