Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797998430;
	b=d9tdTqw8JeCn3X037FUeY0W6n+iDRJD3n87if+3A8yGuTSs7WVKYaxZwE4luLcaT8Kpq
	 AieEqVnu4qEy6S/YPa7ZIKrVDWHhTeRW2P030cTbDKHhj4fLW5pFik2Luv4FEiIfM3vXM
	 SX1HvCGat9Eg5Al4HNJflKfgcJHfesjf1vreNCYGlq5r1G0mN33+rpxlw90u/hfW4Zq1D
	 YtIcHxdODlz4yIiupVRhPRNkdLjpC6q8GOgmuJC8ZulVOfQcK6v6JqcjwHwlJ53cuxQmV
	 WfnYvg0Aje3HcTfgKOeM6zbZRZL+T5+rTSdh6bFE/aIM23PbJJ5dnk154F69O3PnSKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797998430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=/Bqzs/b2/Kg05YM12DXe3MjKCvFr3LcUWDl/Kgv75J8=;
	b=JgxQ78GVqBQ7YxM49sOXjcwQVlo+2kpMmQ2uZtQfrRPBOGo5ukabrxFMhRAtJsT0u7yv
	 AHMHby00Dqi3XbGzWnCSlHR1UogzIw0e+QV7HjN9Gk6o0zUObtzJUAy3JZ/S8yk4cm40H
	 QhhZMrL51RHLspjEH1j+1EC0abtGDY9aL6z/IDy4dIURd9ktzzvgnDkO9LY3yg6juvW5H
	 vl9YyhVrXaZjxcCWfMbBXHp/AHfRw1U+uwItbYlF63plbOovLOsN15AkvaSrCz+v6cbAf
	 KYli7pBeW4Vk+uHRImHhVN3RJPOYKkr0PI11eLFKN3d/LLW+dWwpt64/CBPIgn87Jpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jmXogsr9;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6024A606A31A
	for <linux-block@vger.kernel.org>; Wed, 23 Dec 2026 04:00:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6024A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jmXogsr9
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1777692eec.1
        for <linux-block@vger.kernel.org>; Tue, 22 Dec 2026 20:00:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797998429; x=1798603229; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Bqzs/b2/Kg05YM12DXe3MjKCvFr3LcUWDl/Kgv75J8=;
        b=jmXogsr9HuQJsqg0xmNQ3OuiRKo89pxPaYmnn303st9vs2WyAYaD+CVu3vY5BQEwsi
         t0HGPhLqJfIG+Sj43d6a4EpmSN2EbsO19fkR9+GojELzOZ7RU6dNPUbnQUJDHJww/crN
         cfiANBauU4hNArLjksPswgETtYGDcJ+l9lyczSlWqFonSioFlUhEbjNKKXlTMnT66dOQ
         25//6cRgF8CfWoll41stRo3XGLplBxPkCZEN6sccHm88kRzyLl5m22tavG7F/z2+uOrF
         d9OkGtc7ChgrdVwHe4XspJnB1ntPcAs+sQgIRw5q9khTy5k5IFsyUYfpcYKijLN4TDK3
         Fugw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797998429; x=1798603229;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Bqzs/b2/Kg05YM12DXe3MjKCvFr3LcUWDl/Kgv75J8=;
        b=qou720qW+lebdakhyJvO1NQQUUpm12rs/Nw5IE9i4E3fHrpZVEfhVZm/B9r/fuNlhc
         PV0H60GyKoUSW7u8bEQCXYIYrXE4jd8XMymp1NpIngoeLkkkE772zoJ6zWhe1i2iFxPe
         Ldpgz7l562r0346INShtnzDgLoOYFu8+Kx7frba8ELuKEHFCJI0Y6AeRRv3XN5WHlBk+
         kuEwg65IpZe4VipqXHApGt6MtN0yNA6lhDHuG0xcG0TfUsToqqzrHyrHW+oWce45yKWk
         9hbscZhaxCnSNq9T6358glNlg3K9fyCVDiJYYY+1Ll+N7cm/vX9CDqxdInmE8p6eia1v
         0cuA==
X-Forwarded-Encrypted: i=1; AL+hErHTPfJ6yNw8xZqVg77puVoXr47C67L3C3JgktT7rD6Q+qS80qeR/J+q37E71G2b1a9+hHPz5px8/PL5TQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEmd9aNiyBGJeypn26WR3J79170y4QHDt7xSJDAFzPZWyAqnYhl
	gx3930gohCbnbH+YonDKZ6PwwXM+JLmNBLF7YiVgUUnS5WyI+moMz0X5Z6Gly9A70vY=
X-Gm-Gg: AZFdTZdYICvzU+RrKnbRDdZ0jEqMO+Xu15jv/NK/ZUrQDuC6ACi5WXQm0x8w5mK9692
	Ad7kJZTcvAZcUm310W74m4eIZE4l5ZtZc96nBWXK7d6lNZWd+THWVGIt5iQwFZB+mbNgAo0o0GS
	KRRtXcVW/a5ChKYmhcx8w5PksC3c9ui9f0TU+LVabklX5FY4TYHD4C+DPm+216zuNy4lDZGkw7/
	cCxViGVsk5wlX+UxEL/f1qxTNt/WWucjrYiXrBi/IUVpv+cVS5++YSy1bKJJLXfldSu/CtClkZ2
	RC575qXloYBBzvlTcwVPk2epmZk+MPfp2lvhk0ppe1Zbj9NvtR774X4OAsfjH1+YMs7y2HpIzLQ
	whPsxInQKaFP4QEb4EfaEDaVWaWPVvfrP6aPmvR1aUA8/+X5rXLv0QJ5TRAYjZZq34YJQHUpMyv
	FRqisadZBqee8Qtpl2ZIf14q0noxFgn/wqi95+h0zcq9bf/p3ndjqqvQskmHeY+euAQzE9tP5D0
	IzqVZWHYrO3le6QB3nfi1EabF623KTZQBsggjs2Mjnki2Nu2HbZzrHYDEyyRz4eQv/GQZn35+Hx
	SH7k5UqjlaUM+RJwRUXn4/VNa6qbCJEtV+zqi7VBQGndiW0gWME0sHRqit06ZaQLmwqJYKtw7Zp
	6LobWtSJYMRVGANwUQpWLg2VhJfxyN9cZKHMkNmvaAvcvejyOkm++JAxVmN/Z8vIXBk5KpFfk
X-Received: by 2002:a05:7300:d0e:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38b27839b8cmr5830401eec.24.1797998429128;
        Tue, 22 Dec 2026 20:00:29 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm40706558eec.13.2026.12.22.20.00.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 20:00:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Yu Kuai <yukuai@fygo.io>, Sasha Levin <sashal@kernel.org>
Cc: Bart Van Assche <bvanassche@acm.org>, Ming Lei <ming.lei@redhat.com>, 
 Muchun Song <muchun.song@linux.dev>, linux-block@vger.kernel.org
In-Reply-To: <20261219114336.1550795-1-sashal@kernel.org>
References: <20261219114336.1550795-1-sashal@kernel.org>
Subject: Re: [PATCH v2 1/2] blk-mq: don't skip a run without delay in
 blk_mq_delay_run_hw_queues()
Message-Id: <179799842832.24443.8339716818117825882.b4-ty@b4>
Date: Tue, 22 Dec 2026 21:00:28 -0700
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

On Sat, 19 Dec 2026 06:43:35 -0500, Sasha Levin wrote:
> blk_mq_delay_run_hw_queues() skips an hctx whose run_work is already
> pending, so that a new delay can't push back a pending run. A call with
> no delay is skipped as well and waits for the pending run, such as the
> BLK_MQ_BUDGET_DELAY retry, while blk_mq_run_hw_queues(q, true) would
> queue the work without delay. Skip a pending run_work only when a delay
> is asked for, since a run without delay can't extend a pending delay.
> No caller passes a zero delay yet; the next patch makes bfq use one.
> 
> [...]

Applied to block-7.5, thanks!

[1/2] blk-mq: don't skip a run without delay in blk_mq_delay_run_hw_queues()
      commit: 55587c73d4304b3b59a935923a11a24cf6256c53
[2/2] block, bfq: don't take queue_lock under bfqd->lock in bfq_schedule_dispatch()
      commit: cc0210eaef31fc885b6aae0acadbfb6b355f93d2

Best regards,
-- 
Jens Axboe



