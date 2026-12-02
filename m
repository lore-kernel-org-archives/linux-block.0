Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219357;
	b=uGW9Xvi+b37B40QaaFXOtVWp73OfkbPaeCFmkfh6GjrfriW6/iUasuDwDKmZbUXtN6Uv
	 IUli5JMUxhAO7EvPhpTERPHkOwEWLUnUFAZbk95mARdZK1K101lgrU5bLohsx57wkicO5
	 TPrrVnktYOt+FLGmovUwpizUXL+CGLc/j/du/TGjSDUr4ZfNeBcffjI1Dqcnw5ke8ETcx
	 6oilxlrOK6170pv24yS1V5maHwv90uAFruOTg7dGQ+qUK+QW7JB2b+XXjP1Q9iZqwP5rt
	 aw1tUhvvrfIJvkv0RwAnu/gDrzufsMPloe4W8mEF4X3M3/v5ipDGJUbIHgfxJoi0WFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8XvYR42G700DMIPOD/KF4FdYoeMugRqDPQD9HpRxM64=;
	b=YyeOjAX6kWrqCmG/+VorCZhCohUqk5/WjAsNBSFkYxrOkGd9PiyJaZpyiTTLKT6+JQ2D
	 BD6CPiCBbrkCRaiSHI3xtv0uofvM0bCiLb6tH8trfWh05HcxTpplqV33HjzpO1j/CTDbR
	 6rOe25gfgBh6VxcxHGwpV6dQ+QvcsbKH3fe6ByaUP8zxPbJ/YY+4KscH+fJ0mssF0F+XD
	 h6ZCiG9RxLcOEWHjq+gBKVHe6vYSb4XEl+pgn3gH/Q4PeIYWR98jRk8jvu+QnIPRv5/pR
	 2ciXLzGgnd0lia/mU9mRfb/J49J8pGrn+YxFoTkeLkQrI7hEmhvUxoN5XJCx76dC2Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boioFCF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD556606A32E;
	Wed,  2 Dec 2026 13:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=boioFCF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355331F00932;
	Wed,  2 Dec 2026 13:49:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796219357;
	bh=8XvYR42G700DMIPOD/KF4FdYoeMugRqDPQD9HpRxM64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=boioFCF4w/JL89OcyGMZXAgoGSTmJP8rslc+cTqfo68BxnzhdTDi1y0bXp2zx+xPh
	 LDZIuDSCpr9QCfiZpONmMG9WGtb+ZAbEeps6yFaXOPK0xcoJqK1OpGSgKii2iZXwce
	 Whh3DASqGOK1JdpWXPEELRjL2tLwsIwleGCInfvs2XZqgCwG66pspc5YwHLh23R2uz
	 pHMjZt4bomYPO+o3B6l6n1ZFvb5UOO9+KjvJpgCRYau9LU2OGwfO64neWcPs3i7dxV
	 4TUJqGmTtzeVxw2Kf3xJvqJJZhL28GIGfJlP+1cb6JNIjXLR5YB51+2q3jLdUKpa5B
	 4scdWFK7mi5hw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>,
	Jens Axboe <axboe@kernel.dk>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Christoph Hellwig <hch@lst.de>,
	Ming Lei <ming.lei@redhat.com>,
	linux-block@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.12.y v2] block: Remove queue freezing from several sysfs store callbacks
Date: Wed,  2 Dec 2026 08:48:31 -0500
Message-ID: <2026-12-01-1-daily-reply-0018@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-blk-612v2-v2-1-135ec32566d4@certik.com>
References: <20261130-blk-612v2-v2-1-135ec32566d4@certik.com>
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

> +	mutex_lock(&q->limits_lock);
> +	WRITE_ONCE(disk->bdi->ra_pages, ra_kb >> (PAGE_SHIFT - 10));
> +	mutex_unlock(&q->limits_lock);

This takes q->limits_lock while queue_attr_store() still holds q->sysfs_lock.
6.12 has no sysfs_lock -> limits_lock order today, c99f66e4084a ("block: fix
queue freeze vs limits lock order in sysfs store methods") removed it. With
sd_revalidate_disk() entering the queue under limits_lock and del_gendisk()
taking sysfs_lock while it holds the queue's usage counter, lockdep sees a
cycle.

queue_ra_store() on 6.12 took no limits_lock before, so could you send a v3
that drops the lock (keep the WRITE_ONCE()) and names the two folded commits in
the backport note, 5e40f4452dc9 ("block: protect read_ahead_kb using
q->limits_lock") and d23977fee1ee ("block: remove q->sysfs_lock for attributes
which don't need it")?

-- 
Thanks,
Sasha
