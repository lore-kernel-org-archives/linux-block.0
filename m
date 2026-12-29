Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551555;
	b=PMVRv4TMpFykoNEGOvw/JM6r32ryV+whC/B7y3XfcV1eqCgBUkm2x3flzdz5P5sm6iSn
	 fMhpWMd8/LQySYkQn/GxC79r54SZOa9XkME1QWjsYRxRblWiJAa0s2ycsp4WHcb4WWdq5
	 1bAVazDlSxpOOrLSXPTZ5TO2LeBuFartayT+X/WEEQ8Zq/a4kpTNHJjLIdWbzi8Vwneju
	 U6fj4FYfeLYpgG7VfzL9BXNd+5ojimWJHkpBMp/B1FuNvnbEEBbsdcGQ8K2fNviKO+Lcj
	 UQHAV3l0XESwtBHlPq+gaqUQ8WajRVbb7vYFRzI4+VH+TNJ/SnBekE2I7/nd2rLmc4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=y+taVVoC+obWUv+FlHbu+fjd74VS0qAjhBob2Rys7Pw=;
	b=BJgl26TRzAH0R0fYEnsu0nPgrB+KmNcWOicQfd/x9gMQK1mcYMPOKCaEPnhEhrY2ovq5
	 Ldf/DFEj/AZ6QnGmiMX+YvLxW0V3/XtUxV92KGFV/Qy4L/QWbHhgnXEcVv656y7Pc5r3u
	 N8RjNA4Utl54NhdOaVPEf4psoDAcPGdI2CbljiF4AHnG8SI9wKHSeKlr+7R9yiXMX0yec
	 T5mVt9YY1OYXHe9Hh3goVIVi5fhD8LzwhE66iOFlcBan8UaOGzQ/whhJneOcKTzJmK4yE
	 d6F00vfQHPwKWxSW1lmbxFwJY938ddUdzkLkIIXws5NJPRtyJ3kXPa1s2WAgp1LH+2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oRHpNII+;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778AE606A696
	for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 13:39:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 778AE606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oRHpNII+
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d387cb0a3so2500709eec.1
        for <linux-block@vger.kernel.org>; Tue, 29 Dec 2026 05:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551553; x=1799156353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y+taVVoC+obWUv+FlHbu+fjd74VS0qAjhBob2Rys7Pw=;
        b=oRHpNII+DOLdDnXRFVQyNwpReCgs07oOJhgnb/+K1kqfQLBaJ+RQjAs1M4QndMxV6b
         KunKHGGZ1XRJCGUPK7zhKPdvUczjTYIwsIvzg6ZycB4Wdh0sIOHOx6U3Kh4rBThTGJct
         q4sSJtfiNFw/Hvnj1yKCp8nrH0h2Rkpjkqk1QnJ9AVyPatxRN8lGGoQe42OkjiyqTLtU
         1V/ypLSL/QE56+8BqD0/un9oMoXJBbCQ4QK/CFLTmud27Di582bGWyt3Z8XccQjK5kBe
         6kDz88YmccvCL4V1rp3xQLAqjo9/6TPrvEG4sYxtC5wB7jZzJ8TGRmH89vzjqOknr6Pg
         5FDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551553; x=1799156353;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y+taVVoC+obWUv+FlHbu+fjd74VS0qAjhBob2Rys7Pw=;
        b=yp/cDQet8bJCUtrmOlyCS8n/hpXqfC52g2CyyyqmoZqwNFYLTGVPVMBB2guclYAizR
         k3MsYJs7SgSlw4ejLz9eigeuZYt4I/dPI3oF8Y4g5mR1QEoQ+DpRw77mIiY4xfoRII5W
         Gj2zb8+/malkbfNjEPoRW2GoorPkoZ8u0nzmdVmIaCH8jM1TPAAP3l6r4Frd7cgNDR/f
         EZk3yUAVqWrSPPmf9erSUzo/tfe/xKVRAeUyHOwdUzKUALdyrH5TlsF5W27oKe4X1z5m
         6QfpL/Pa8r0x057i4Drg7Q4Q4tHUuOdG60dvr0of7j1VKvioCpEJN57rlhrdhnaisbPw
         BK1Q==
X-Gm-Message-State: AB4q+uGztKKho+s66dYcAb85Irbbx1c2zAq63XZmb3CxiNUnMm3Ih7RQ
	6XfQlDcJdum5wQIDIp8M97U+uiqgVvtO7h2XlIy5swknVgroTNUfhWmMclFE2sQWPP0=
X-Gm-Gg: AZFdTZcY35Aat/KwE20iPRfVm9zUqUCA/GN4z75Kg9+UwVfRVL+QpFpMESAtAgLnWLY
	Twz+RgEY6KZBVk+jCIPqFVynnBRETbMirWvYCNG3UMBI8iR1Df7MgKnWBxIsFmD4lQAX3+bkyQc
	N6oIzmO6dquk6GSq+stTH0NL8NMBK8PlBFX6nFy1rvBeMKIz65V/vDMeWHnFwEqvfyQemT8aXVd
	RoH1tyVUZJSQqnD4Tu+0v3+uKTMl7eE6+PNwM24xOgl2KXC0k34hJiGy4uz4y9sj1mSy9SMRjfZ
	GdF5YcN7SYIRgV3XtKmO8VmeoQ70Vz8iQLcdEgvnl/eQqKMCCCaGMMsI9qElwNxd2fBWoMLs5sq
	PEF+ijLKXIRt8uzRwVZmxmWRi4QVmLPy6ET+Oa4+OZMkLiOPhmDXA38ggIZ+vAWthOgb1JqxRTK
	fKU7aHM7ab20XhwDJUP/1thNKtLwQAHwq1xzJx5HIGiwr+17QaYKGZ6wsS7bLRbS4CNmwyfGXLQ
	HRgztzucEEQX8mLMUJyU3HLQMqX7chp24MFlSiR3t+g0GBseIXdvycljTB3kN62cU+0uggtSekf
	/FDilYh40o9EHiUVeiTnN2B7h79bJZuH6ECU7+sU9zhS6Zw1A5fo7L8kQabPWPvuq2LNVUNIr4v
	wR407zQ7DXQaGD817dGm9fiiw4VGwAOpEKvjDGJDPSECMz50/0My205FlpD6JXhgcEq5AwATY
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr39978173eec.8.1798551553425;
        Tue, 29 Dec 2026 05:39:13 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm58424766eec.11.2026.12.29.05.39.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:39:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Bart Van Assche <bvanassche@acm.org>
Cc: linux-block@vger.kernel.org, Christoph Hellwig <hch@infradead.org>, 
 Tejun Heo <tj@kernel.org>, Josef Bacik <josef@bacik.io>, 
 Yu Kuai <yukuai3@huawei.com>
In-Reply-To: <3ec64dfd2c5d9c705e6d35459400c39c19fdcd1c.1798405031.git.bvanassche@acm.org>
References: <3ec64dfd2c5d9c705e6d35459400c39c19fdcd1c.1798405031.git.bvanassche@acm.org>
Subject: Re: [PATCH] blk-cgroup: Unlock bdev->bd_queue->rq_qos_mutex before
 put
Message-Id: <179855155266.250184.13878952124452167533.b4-ty@b4>
Date: Tue, 29 Dec 2026 06:39:12 -0700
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

On Sun, 27 Dec 2026 12:58:32 -0800, Bart Van Assche wrote:
> Unlock bdev->bd_queue->rq_qos_mutex before calling
> blkdev_put_no_open(bdev) on the !disk_live() error path in
> blkg_conf_open_bdev().
> 
> Because bdev is a whole-disk device (!bdev_is_partition(bdev)),
> blkdev_put_no_open() can drop the last device reference on a dead disk
> and trigger disk_release() -> blk_put_queue(disk->queue), freeing the
> request_queue before mutex_unlock() runs. Unlock the mutex first to avoid
> this use-after-free.
> 
> [...]

Applied to block-7.5, thanks!

[1/1] blk-cgroup: Unlock bdev->bd_queue->rq_qos_mutex before put
      commit: 7035f8753c52e734bba180f44d20319d47918def

Best regards,
-- 
Jens Axboe



