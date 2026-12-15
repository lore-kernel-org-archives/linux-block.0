Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303337;
	b=LxPD45gMrcxPFcAeON2GsL7yLfdq1w86IuiAEkH1DQJQHcpZGMw2eMuAI2xuRMn9Pj8z
	 p46Lz1KgK1fj7w1udr0ev2ZOcqhZGoL9yD+4UNyG7dPzLW9LiPqBY5gifj+QSyyRSp37L
	 thML5Q+QmSZCqVqBZUEHtHx46couyaN6hMY+R96pp3EZiEmLN0zG7AVrs2d3W8ij75nAF
	 O5aJWYm2490J7QivjpbDzWgyw7Y4zXCljc9e5LswOrLV5LxvfaKq6CfRgy6atCyNKLlEI
	 c6sg3KuPsHht/9UkicILK9f+vOyJc5DxE2v7fU4UACLhVsy98CZGAdacGQLgZg3dP8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=nVkxu4J9A3zrTIrjc9Gt/DNeMCBEQlUiSsuncVNrQ54=;
	b=lPuZlAlth/1tbl9r1ZuhqlGxGh4hJ26kbcMfmG9JIhIPVBWrS8cTJJM/cb/Z4pqnB9+x
	 KKOQqGVyQBlKb3hlSJdpu5l4o/fzK9oeT7gREvBl4dYv2wRcNo/GLl8VDdjn7L06P8hQB
	 Kn4G7/JqZcmIQgNkta7FtmdJRV5Gb020nsjxoSDanmsbx1X1keQOM+Q2VNtWIFiGok0Pq
	 h+K4ZrXWcBSVIjyIY5i9BUq18YDWXpW+zikG8Ln5cBeBgnOZUUD1JLBRaz233epC0sU3i
	 JQ+CWCORYsc59/cdhf/w1R6Apgx28VVjhf0ITC/WtQrjL4hTMCoEagbwMjs+Nqdq2Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z59kG+up;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148BE606A31F
	for <linux-block@vger.kernel.org>; Tue, 15 Dec 2026 02:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z59kG+up
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso423068c88.1
        for <linux-block@vger.kernel.org>; Mon, 14 Dec 2026 18:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797303335; x=1797908135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nVkxu4J9A3zrTIrjc9Gt/DNeMCBEQlUiSsuncVNrQ54=;
        b=Z59kG+upUPLu+rYtcmq3rbNhhMf8ZpmP8Tl3rvSOwl7SPJr0l/Tl/+jNkcjZgn/S9c
         EJ0h6uxJENSA6FNRhCm2D1v92yD0oxtg+kpRC1jKzGp7IRCHQQpuWksgD3D5/XY1YfXT
         ZZxFpCQ1IANjSdT440a3VHeytHOLMlsPbKMxX68nibneTXivtA1V5fyZCEuA7jQ6+r7a
         mFeIUUXbardNk6rLTIjgDmsHM//QFF2NpoU66ZAPQAfugQG8w2tcG1uxQriMv7bnJC6c
         Bql+Wzg3I+4MooG/7PkBxMrLHwJ08p0FtfrY5Q2moHKg9seV2+VEHkIV+t01R9fX7U7T
         xHFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303335; x=1797908135;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nVkxu4J9A3zrTIrjc9Gt/DNeMCBEQlUiSsuncVNrQ54=;
        b=rOrG50Ntd7LmUeF8VgiiUszr5GdcSY6VdajtOPpdwZUK/4+e61BIUO6DUoYyfaMbyI
         9vbUVrK4FqHUKBxdD8Fzw6SDcwvz902afV5haiQbszCB64g74pDUxQre16Lan0GbjluN
         gNb1u62zGAojU9OybAH2+kKJwgnEd+pqhUVmNvd7qPkpfxZtFi/xZncDvYlhW0tl2Qk9
         d27bxV5fa6QIT3ADsW5t0qvbFyXxbLF9eCpcm4wzUm1gBc2mVaOAGpxqocfetyfJomGg
         o+2LerRuHFBJ5l1NgMm8g5P4GYNAIqzsoVnotDQ0BZExIePA6rjbgr83O6hCDkGY/1Q0
         Wz5A==
X-Forwarded-Encrypted: i=1; AL+hErFl0pQb67Eagwu6smdVGt45vyxZZSAhsWnV+RQMdYrToJqeKnLbNE73LGGyRmMwpkpKijzT3gUVLQlreA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+atCDyO9HVNzrwb51QJPTxmB4RznLJGlpQLxWscz9SS2VQ5YaB
	mc7UrtT1xSUTd4VCDvm8jcKmhFCzImw6avN5ada04JIRGH3ueYK2R+6H8o5lrUv/JNc=
X-Gm-Gg: AZFdTZegu2Mr/9KhtECj8DE4M5H6YVcslo7bwTeXQIaNbNwKI9O6gFiIe3GS8ePqNNP
	DJZrBLRgxVWN5fdmnW5LRiMVxMoDF4NRoK2XngN7Ld4GMmLlq8/l3/e14F34zd2c6v9Wchd654G
	pM082k4tIYBu3eQakT3fRbEhw9lpIlCrSzB2IaSqX2kMQwzizXI06pYZFILYQue1PXKnhg4HWZ2
	tk4dQjxQeMhuvCa35rWRDbqQIJhjdcDw/MjcSzU/EOns9QGw3tjQPU2BjNa0VDmQnogodzLvkRk
	Y4pokSliEahhSN8qg7UmGDc7UmSVwjO4Kan99sNn70LS5FoWt6M3sioCsybfQswuFSY0wzlAURJ
	LDz6RMdaHQSD21HCZu8AlcmW9ArQBRkbJNubBWdCkJoYYHE9wbgA5RBTXT6hbnfYlOjWsqx8cQD
	5EyUyunOC49rdT7q7cDL25vMUxfdhgxVgZzrc2uveOMFi2XKLDIYMR2OPYJEs1OIOAijdu1pQmY
	dM6+bxYSAFIXCtVRWDrBUKvIQhu/4jkcJmMe8We3aGrZAo2XdLJB+E86mL61JZBQotlO9ruAJD+
	GI3b6DvNA5/E7g8f55AsP4qyaQyfvLanLER6rVO+hIcaWiEUARJ9qYgn/O1oRMg6aDVl33wHS2X
	dsAASqjFdmK02XrpZIZFIuqB00TktT4TyKe7VgsorN41W0elg6Q==
X-Received: by 2002:a05:7023:c9da:20b0:1b5:f8d2:d2bc with SMTP id a92af1059eb24-1b783bedf3bmr577110c88.12.1797303334959;
        Mon, 14 Dec 2026 18:55:34 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841d92absm1117803c88.13.2026.12.14.18.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:55:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Josef Bacik <josef@bacik.io>, Bin Luo <luob87709@gmail.com>
Cc: Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
 nbd@other.debian.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261214033353.481-1-luob87709@gmail.com>
References: <20261214033353.481-1-luob87709@gmail.com>
Subject: Re: [PATCH v2] nbd: serialize nbd_start_device() across
 config_lock unlock
Message-Id: <179730333396.1232817.13123703758951029034.b4-ty@b4>
Date: Mon, 14 Dec 2026 19:55:33 -0700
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


On Mon, 14 Dec 2026 11:33:53 +0800, Bin Luo wrote:
> Commit 8b428f42f3ed ("nbd: fix lockdep deadlock warning") started
> releasing nbd->config_lock around blk_mq_update_nr_hw_queues() inside
> nbd_start_device() to avoid a lockdep dependency with disk->open_mutex.
> However, none of the preconditions validated before dropping config_lock
> are protected or re-checked once config_lock is re-acquired:
> 
> 1. Two concurrent NBD_DO_IT ioctls both observe nbd->pid == 0 before
>    dropping config_lock.  After the first caller sets nbd->pid, creates
>    the sysfs pid attribute, and spawns recv_work, the second caller
>    re-acquires config_lock, overwrites nbd->pid with its own PID, and
>    calls device_create_file(&pid_attr), triggering a sysfs_warn_dup()
>    warning ("sysfs: cannot create duplicate filename '.../nbd0/pid'")
>    and returning -EEXIST with nbd->pid corrupted (or spawning duplicate
>    recv_work workers when CONFIG_SYSFS=n).
> 
> [...]

Applied, thanks!

[1/1] nbd: serialize nbd_start_device() across config_lock unlock
      commit: 8f4b79df86d9bd336a3cb20d33ef506a16cfa704

Best regards,
-- 
Jens Axboe



